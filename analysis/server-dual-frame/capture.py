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
primary='10038fc0 10038f40 10038f10 100deec0 10034480 10035800 1002f180'.split();support='100f2e10'.split()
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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass126-verification.json','analysis/server-nightstick-hit/contract.md','analysis/server-nightstick-hit/evidence.json','analysis/server-player-death-entry/contract.md','analysis/server-player-death-entry/evidence.json','analysis/server-sentence-lifecycle/contract.md','analysis/network/usermessage-registry.json','analysis/network/usermessage-registry.md','external/hlsdk-portable/engine/eiface.h']]
for a in ['100e7af0','100e87d0','100e80b0','100e8440','100e6e90','10036620']:
 e['support_documents'].append(ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c'))
keep(0x1003937c,44,'right deferred code switch1..11')
keep(0x100393a8,20,'right idle jump table')
keep(0x100393bc,19,'right idle code remap1..19')
for a,n,label in [(0x100344ec,48,'primary route jump table'),(0x1003451c,21,'primary route remap1..21'),(0x1003586c,48,'secondary route jump table'),(0x1003589c,21,'secondary route remap1..21')]:keep(a,n,label)
for off in [0x158,0x1a4,0x1a8]:keep(0x101ad704+off,4,'CDualWeapon vtable slot '+hex(off))
p=R/'decompiled/server/partial-pass/functions/0x100e5fc0.c'
e['source_c'].append(dict(entry='0x100e5fc0',primary=False,scope='registry fragment only',**ref(p)))
capture('100e5fc0',0x100e6697,0x100e66ca,'dual-message-registration')
e['dispatch_tables']=[]
for label,remap,jumps,n in [('PrimaryAttack',0x1003451c,0x100344ec,21),('SecondaryAttack',0x1003589c,0x1003586c,21),('RightIdle',0x100393bc,0x100393a8,19)]:
 rows=[]
 for i in range(n):
  ix=raw(remap+i,1)[0];target=struct.unpack('<I',raw(jumps+ix*4,4))[0]
  rows.append(dict(id=i+1,index=ix,target=hex(target)))
 e['dispatch_tables'].append(dict(label=label,remap=hex(remap),jumps=hex(jumps),rows=rows))


e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 7 new primary')
