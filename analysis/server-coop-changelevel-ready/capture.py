"""Reproducible static evidence; never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2]; O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll'); b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b); base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary='101081f0 1010bb40 10110c40 10115e70'.split();support='1010a400 10118390 10017d80 1000e1f0 10017110 1000e2a0 10119fe0 10102b80 100125e0'.split()

e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=primary,source_c=[],ranges=[],raw=[],support_documents=[])
def capture(a,start,end,label):
 cmd=[shutil.which('objdump'),'-d','-M','intel',f'--start-address={start:#x}',f'--stop-address={end:#x}',str(B)]
 asm=subprocess.check_output(cmd,text=True); out=O/(label+'.asm');out.write_text(asm,encoding='utf8',newline='\n');pos=start
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16); chunk=bytes.fromhex(m[2]);assert at==pos and raw(at,len(chunk))==chunk;pos+=len(chunk)
 assert pos==end
 e['ranges'].append(dict(entry='0x'+a,start=hex(start),end_exclusive=hex(end),**ref(out),binary_range_sha256=sha(raw(start,end-start))))
for a in primary+support:
 p=R/f'decompiled/server/partial-pass/functions/0x{a}.c'; text=p.read_text(encoding='utf8');e['source_c'].append(dict(entry='0x'+a,primary=a in primary,**ref(p)))
 for k,(lo,hi) in enumerate(re.findall(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',text)):
  capture(a,int(lo,16),int(hi,16)+1,f'{a}-{k}')


def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass223-verification.json','analysis/server-coop-player-area/contract.md','analysis/server-parent-tree/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-entity-use-bounds/contract.md','analysis/server-targets/contract.md','analysis/server-monster-sight/contract.md','analysis/server-changelevel-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]
vp=struct.unpack('<I',keep(0x1010823a,4,'factory vptr immediate'))[0];col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0xbc,0xd0,0xe0,0xe4,0xe8]])]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
# Three concrete on-disk BSP entity bindings; no game launch or map mutation.
e['map_bindings']=[]
for name in ['c_cof_bridge','c_cof_cabin','c_cof_gasstation']:
 p=B.parents[1]/'maps'/(name+'.bsp');blob=p.read_bytes();ver,off,n=struct.unpack_from('<iii',blob)
 assert ver==30 and 124<=off and off+n<=len(blob)
 lump=blob[off:off+n];text=lump.rstrip(b'\0').decode('cp1251');entries=[];pos=0
 for i,m in enumerate(re.finditer(r'\{([^{}]*)\}',text)):
  assert not text[pos:m.start()].strip();pos=m.end()
  body=m[1];pairs=[];cursor=0
  for kv in re.finditer(r'"([^"\r\n]*)"\s*"([^"\r\n]*)"',body):
   assert not body[cursor:kv.start()].strip();cursor=kv.end();pairs.append(list(kv.groups()))
  assert not body[cursor:].strip()
  entries.append(dict(index=i,lump_offset=m.start(),text=m[0],pairs=pairs))
 assert not text[pos:].strip()
 readers=[q for q in entries if dict(q['pairs']).get('classname')=='func_coopallplayersbutton'];assert len(readers)==1
 reader=readers[0];kv=dict(reader['pairs'])
 matches=[q for q in entries if dict(q['pairs']).get('targetname')==kv['message']];assert len(matches)==1 and dict(matches[0]['pairs'])['classname']=='trigger_coop_changelevel'
 receivers=[q for q in entries if dict(q['pairs']).get('targetname')==kv['target']];assert receivers
 e['map_bindings'].append(dict(binary_path=p.as_posix(),file_sha256=sha(blob),bsp_version=ver,entity_lump_offset=off,entity_lump_size=n,entity_lump_sha256=sha(lump),entity_count=len(entries),reader=reader,readiness_matches=matches,button_target_matches=receivers))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured coop changelevel readiness packet; static only')
