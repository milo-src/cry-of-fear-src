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
primary='10098980 1009bc60 10117fe0'.split()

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
for a,hi in zip(primary,[0x10098afc,0x1009be1a,0x101180ab]):capture(a,int(a,16),hi,a)
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass256-verification.json','analysis/client-decal-input-detail-cache/contract.md','analysis/graphics/engine-wire-contract.md','decompiled/server/partial-pass/functions/0x100e5fc0.c','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','analysis/server-client-effects/contract.md','analysis/server-targets/contract.md','analysis/graphics/engine-message-buffer-contract.md','analysis/network/usermessage-registry.md','analysis/doors/review.md','analysis/player-map-bootstrap/contract.md','decompiled/server/partial-pass/index.json']+[f'analysis/server-customdecal-senders/rea-{n}.json'for n in ['evidence','request','verification']]+[f'analysis/server-customdecal-senders/{i:03d}-procedure_info.json'for i in range(3)]]
keep(0x101a1390,4,'float one')
e['literals']=[dict(address=hex(a),text=string(a))for a in [0x101c30ac,0x1021e1a8]]
for a,n,label in [(0x101c2f8c,4,'vtable preceding COL'),(0x101c2f90+0x118,4,'CStaticDecal virtual118'),(0x101fd3b4,20,'CStaticDecal COL'),(0x101fd3c8,16,'CStaticDecal class hierarchy'),(0x101fd3d8,12,'CStaticDecal base array'),(0x100aa810,5,'env_static_decal export jump'),(0x100922a8,9,'factory vptr and pev writes')]:keep(a,n,label)
e['save_tables']=[dict(address='0x1021aae0',label='ENTVARS selected descriptors',fields=[])]
for a in [0x1021acb0,0x1021af60]:
 typ,nm,off,count,flags=struct.unpack('<IIIhH',keep(a,16,'ENTVARS descriptor'))
 e['save_tables'][0]['fields'].append(dict(record_va=hex(a),name=string(nm),type_id=typ,offset=hex(off),count=count,flags=flags))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured three existing server bodies, static only')
