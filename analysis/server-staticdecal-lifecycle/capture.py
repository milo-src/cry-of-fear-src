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
primary='1009f1f0 10092260 100aa810'.split()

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
def keep(a,n,label):
 x=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=x.hex(),label=label));return x
def string(a):
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 return keep(a,n+1,'literal').decode('cp1251')[:-1]











sources=[(a,f'decompiled/server/partial-pass/functions/0x{a}.c')for a in primary]
for a,p in sources:e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/p)))
for a,hi in zip(primary,[0x1009f218,0x100922bc,0x100aa815]):capture(a,int(a,16),hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass257-verification.json','analysis/server-customdecal-senders/contract.md','analysis/server-targets/contract.md','analysis/player-map-bootstrap/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','decompiled/server/partial-pass/index.json','external/hlsdk-portable/common/const.h','analysis/graphics/server-effects.md','decompiled/server/partial-pass/functions/0x1000dba0.c','decompiled/server/partial-pass/functions/0x100167d0.c']+[f'analysis/server-staticdecal-lifecycle/rea-{n}.json'for n in ['evidence','request','verification']]+[f'analysis/server-staticdecal-lifecycle/{i:03d}-procedure_info.json'for i in range(3)]]
e['literals']=[dict(address='0x1021e1a8',text=string(0x1021e1a8))]
for a,n,label in [(0x101c2f8c,4,'COL pointer'),(0x101fd3b4,20,'COL'),(0x101c2f90+0x2c,12,'Spawn Precache KeyValue slots'),(0x101c2f90+0x118,4,'SendToClient slot')]:keep(a,n,label)
e['save_tables']=[dict(address='0x1021aae0',label='ENTVARS selected descriptors',fields=[])]
for a in [0x1021ac90,0x1021aca0,0x1021acd0]:
 typ,nm,off,count,flags=struct.unpack('<IIIhH',keep(a,16,'ENTVARS descriptor'))
 e['save_tables'][0]['fields'].append(dict(record_va=hex(a),name=string(nm),type_id=typ,offset=hex(off),count=count,flags=flags))
nt=struct.unpack_from('<I',b,60)[0];export_rva=struct.unpack_from('<I',b,nt+24+96)[0];directory=base+export_rva
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
nnames=ed[7];funcs=base+ed[8];names=base+ed[9];ords=base+ed[10]
for i in range(nnames):
 nm=base+struct.unpack('<I',raw(names+4*i,4))[0]
 if raw(nm,17)==b'env_static_decal\0':
  ordinal=struct.unpack('<H',keep(ords+2*i,2,'export ordinal index'))[0]
  keep(names+4*i,4,'export name pointer');target=base+struct.unpack('<I',keep(funcs+4*ordinal,4,'export target RVA'))[0]
  e['export']=dict(name=string(nm),target=hex(target),directory=hex(directory),ordinal_index=ordinal,name_index=i);break
else:raise AssertionError('export missing')
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured three existing static-decal lifecycle bodies; no DLL execution')
