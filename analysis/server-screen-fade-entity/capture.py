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
primary='10091cc0 10094cb0 10097500 1009ea40 100a13e0 100a96e0 100aa6f0'.split();support='100125e0 1000d9d0 1000e1f0 10119c00 10119c50 10119cc0 10119d40 101166d0 10102a80 1000dba0'.split()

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

e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass229-verification.json','analysis/server-credits-lifecycle/contract.md','analysis/server-credits-lifecycle/evidence.json','analysis/server-multi-manager/contract.md','analysis/server-client-effects/contract.md','analysis/server-unlock-callers/contract.md','analysis/server-unlock-callers/evidence.json','analysis/server-client-effects/evidence.json','analysis/server-coop-changelevel-ready/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/engine/shake.h']]
vp=struct.unpack('<I',keep(0x10091d0a,4,'factory vptr immediate'))[0];col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in [4,8,0x2c,0x30,0x34,0x38,0x3c,0x40,0x58,0x5c,0xe0,0xe4,0xe8]])]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
p=B.parents[1]/'maps/c_cof_cabin.bsp';blob=p.read_bytes();off,n=struct.unpack_from('<ii',blob,4)
prior=json.loads((R/'analysis/server-credits-lifecycle/evidence.json').read_text(encoding='utf8'))['map_followup'];assert sha(blob)==prior['file_sha256']
lump=blob[off:off+n];matches=[]
for i,m in enumerate(re.finditer(rb'\{[^{}]*\}',lump)):
 pairs=re.findall(rb'"([^"\r\n]*)"\s*"([^"\r\n]*)"',m[0])
 if i in [325,326,329,330,339,349,350]:matches.append(dict(index=i,lump_offset=m.start(),text=m[0].decode('cp1251'),pairs=[[k.decode('cp1251'),v.decode('cp1251')]for k,v in pairs]))
assert len(matches)==7
e['map_followup']=dict(binary_path=p.as_posix(),file_sha256=sha(blob),entity_lump_offset=off,entity_lump_size=n,entity_lump_sha256=sha(lump),matches=matches)
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101c19a4,0x101c1ad8]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured env_fade lifecycle, wire helpers, cabin recipients; static only')
