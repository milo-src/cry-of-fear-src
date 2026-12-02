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
primary='1003ac00 1003ace0 1003ada0 1003ae20 1003ae60 1003b130 1003b420'.split();support='1000f390 100f5da0'.split()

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











e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass189-verification.json','analysis/server-famas-lifecycle/contract.md','analysis/server-famas-lifecycle/evidence.json','analysis/server-vp70-lifecycle/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-glock-iron-entry/contract.md','analysis/server-client-effects/contract.md','analysis/server-item-lifecycle/contract.md','analysis/server-inventory-drop/evidence.json','analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/dlls/weapons.h','decompiled/server/partial-pass/functions/0x1011d560.c']]
capture('1011d560',0x1011d587,0x1011d58f,'shared-frame-random-idle-call')
e['bounded_support']=['shared-frame-random-idle-call']
e['literals']=[dict(address=hex(a),value=string(a)) for a in [0x101aebf8,0x101aec30,0x101ab5d8,0x101a9af4,0x101aebb4,0x101aec28,0x101aec48,0x101aec5c,0x101aec6c,0x101aec7c,0x101a8b30]]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack(f,keep(a,struct.calcsize(f),'numeric constant'))[0]) for a,f in [(0x101a1e48,'<d'),(0x101a1378,'<d'),(0x101a9900,'<d'),(0x101a1e28,'<d')]]
e['rtti']=[];e['vtables']=[]
vp=0x101ae8dc
col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'));e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
slots=[0x12c,0x130,0x13c,0x140,0x144,0x14c,0x158,0x178,0x17c,0x198,0x1c0,0x1d4]
e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in slots]))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
