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
primary='1001cc70 1001cef0 1001d870 1001e570 100fc170 100c7640 100c79d0 100c79e0'.split()
support='1000aba0 10001310 1010a470 100125e0 10119680'.split()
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




capture('100e5fc0',0x100e69c1,0x100e69df,'register-mpmodel-window')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass114-verification.json','analysis/server-fullpack/evidence.json','analysis/server-fullpack/contract.md','analysis/server-rules-bootstrap/evidence.json','analysis/server-rules-bootstrap/contract.md','analysis/server-world-bootstrap/contract.md','analysis/server-monster-sight/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/server-skill-refresh/contract.md','analysis/server-coop-disconnect/contract.md','decompiled/server/partial-pass/functions/0x100e5fc0.c','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/gamerules.h']]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x102230f0,0x102230f4,0x102230fc,0x10223064,0x1022305c,0x1022302c,0x10223000,0x10223004,0x10223008,0x10223020,0x1022310c,0x10223184,0x10223074]]
dll=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('// Initialize/shutdown',1)[1].split('} DLL_FUNCTIONS;',1)[0])
e['dll_slots']=[dict(slot=i,name=dll[i],address=hex(0x102119f8+4*i),target=hex(struct.unpack('<I',keep(0x102119f8+4*i,4,'DLL_FUNCTIONS callback'))[0]))for i in [15,17,20,48]]
e['vtables']=[]
for cls,vt,offsets in [('CHalfLifeRules',0x101de3b0,[0x34,0x6c]),('CHalfLifeMultiplay',0x101d608c,[0x34,0x6c]),('CBasePlayer',0x101a4da8,[0x6c])]:
 e['vtables'].append(dict(class_name=cls,address=hex(vt),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vt+off,4,cls+' callback'))[0]))for off in offsets]))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101a8dc4,0x101a8dcc,0x101a8de8,0x101a8e10,0x101a84cc,0x101a96e0,0x101a96f0,0x101d6298,0x101d6610,0x101db080]]
keep(0x101d6298,31,'fixed rejection text copy including trailing bytes')
e['model_switch']=list(struct.unpack('<4I',keep(0x100c7d2c,16,'model selection switch data, not code')))
keep(0x101a1390,4,'float one')
# Independently recover the specific import identity from PE descriptors/thunks.
nt=struct.unpack_from('<I',b,60)[0];idir=struct.unpack_from('<I',b,nt+24+104)[0];found=[]
for di in range(256):
 da=base+idir+di*20;desc=struct.unpack('<5I',raw(da,20));lookup,_,_,lib,iat=desc
 if not any(desc):break
 for ix in range(4096):
  ta=base+(lookup or iat)+ix*4;v=struct.unpack('<I',raw(ta,4))[0]
  if v==0:break
  if base+iat+ix*4==0x101a11a4:
   keep(da,20,'import descriptor');keep(ta,4,'import lookup');keep(base+iat+ix*4,4,'import IAT')
   assert not v&0x80000000;keep(base+v,2,'import hint')
   found.append(dict(iat='0x101a11a4',library=string(base+lib),symbol=string(base+v+2)))
e['imports']=found;assert len(found)==1
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(f"PASS {len(e['source_c'])} full C / {len(e['ranges'])} native ranges / {len(primary)} primary")
