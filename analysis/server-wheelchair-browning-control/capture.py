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
primary=['10018440'];support='10018500 10026880 10026000 1011bfc0 1011c560 1000aba0'.split()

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

for a in ['10018d60','10026180']:
 e['source_c'].append(dict(entry='0x'+a,primary=False,native_scope='bounded only',**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
capture('10018d60',0x1001ab68,0x1001aea1,'commands-bounded')
capture('10026180',0x10026640,0x10026790,'shot-origin-bounded')
e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass219-verification.json','analysis/server-wheelchair-browning/contract.md','analysis/server-wheelchair-browning/evidence.json','analysis/server-glock-frame/contract.md','analysis/server-bullet-traces/contract.md','analysis/server-bullet-traces/evidence.json','analysis/server-wheelchair-driving/contract.md','analysis/server-spread-callers/contract.md','analysis/server-serializer/contract.md','analysis/weapons/ranged.json','external/hlsdk-portable/engine/eiface.h']]
e['support_documents'] += [ref(R/'analysis/server-glock-deploy/contract.md')]
vp=struct.unpack('<I',keep(0x1001848a,4,'factory vptr immediate'))[0];col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101a8a68,0x101a8a7c,0x101a8a8c,0x101ab654,0x101ab59c]]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured one weapon factory, six support bodies and two bounded state bridges; static only')



