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
primary=['1002d800'];support=[]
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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass146-verification.json','analysis/server-doctor-boss-support/contract.md','analysis/server-doctor-boss-decision/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-entity-defaults/contract.md','analysis/server-visibility-policy/contract.md','analysis/server-client-effects/contract.md','analysis/server-ambient-routing/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-monster-decisions/contract.md','analysis/server-monster-attack-policy/contract.md','analysis/server-handles/contract.md','analysis/player-pending-weapon-consumer/contract.md','analysis/network/usermessage-registry.json','decompiled/server/partial-pass/functions/0x100125e0.c','analysis/server-monster-state/contract.md','analysis/server-monster-navigation/contract.md','analysis/server-monster-route-execution/contract.md','analysis/server-monster-damage/contract.md','analysis/server-studio-events/contract.md','analysis/server-studio-controls/contract.md','analysis/server-animation-state/contract.md','analysis/server-monster-events/contract.md','analysis/server-monster-scheduler/contract.md','decompiled/server/partial-pass/functions/0x10119900.c','analysis/server-monster-hearing/contract.md','analysis/server-targets/contract.md','analysis/server-queue-b/contract-extra.md','analysis/server-resource-precache/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']]
keep(0x1002e76c,48,'Think empty-magazine and shoot transition switches')
keep(0x101a4da8+0x100,4,'Player EyePosition vslot100')
keep(0x101a4da8+0xd0,4,'Player predicate vslotd0')
keep(0x101acc60,0x240,'DoctorBoss COL pointer and checked vtable prefix')
keep(0x101f9930,20,'DoctorBoss complete object locator')
keep(0x1021cd00,27,'DoctorBoss type descriptor')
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


model=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/models/doctor_boss.mdl');mb=model.read_bytes()
assert sha(mb)=='6c973d98a8213a9e9816c3332311dedf76555f46030284babe3b167ef4f05002'
n,off=struct.unpack_from('<ii',mb,164);assert mb[:8]==b'IDST\x0a\0\0\0' and n==26
e['model_asset']=dict(path=model.as_posix(),sha256=sha(mb),size=len(mb),header_hex=mb[:244].hex(),sequence_count=n,sequences=[])
for i in range(n):
 a=off+176*i;r=mb[a:a+176]
 e['model_asset']['sequences'].append(dict(index=i,offset=a,record_hex=r.hex(),name=r[:32].split(b'\0')[0].decode(),fps=struct.unpack_from('<f',r,32)[0],flags=struct.unpack_from('<i',r,36)[0],activity=struct.unpack_from('<i',r,40)[0],weight=struct.unpack_from('<i',r,44)[0],frames=struct.unpack_from('<i',r,56)[0]))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 1 new primary')
