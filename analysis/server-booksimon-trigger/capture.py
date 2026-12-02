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
primary='10107e90 1010ec60 10110b20 10115dd0'.split();support='1010ba80 10119fe0 10017950 10119900'.split()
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





e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass119-verification.json','analysis/server-booksimon-lifecycle/contract.md','analysis/server-booksimon-think/contract.md','analysis/server-multiplayer-flow/contract.md','analysis/server-multiplayer-flow/evidence.json','analysis/server-changelevel-lifecycle/contract.md','analysis/server-targets/contract.md','analysis/server-wheelchair-possession/contract.md','analysis/server-wheelchair-lifecycle/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-monster-initialization/contract.md','analysis/server-monster-initialization/evidence.json','analysis/server-monster-movement/contract.md']]
vt=0x101e4d44
e['support_documents'] += [ref(R/p)for p in ['analysis/server-multiplayer-flow/100c9ae0-0.asm','analysis/server-wheelchair-possession/evidence.json','analysis/server-wheelchair-possession/10086370-0.asm','analysis/server-wheelchair-possession/10086200-0.asm']]
keep(0x1000db80,3,'concrete IsPlayer false stub')
keep(0x100ca2ab,20,'multiplayer selected trigger arm write')
keep(0x10086492,18,'Embark player wheelchair handle writer')
keep(0x1008631b,17,'Disembark player wheelchair handle clear')
e['vtables']=[dict(class_name='CTriggerBookSimon',address=hex(vt),slots=[dict(offset=hex(i),target=hex(struct.unpack('<I',keep(vt+i,4,'selected native vtable slot'))[0]))for i in [0x2c,0x30,0x38,0x3c,0x40,0xd0,0xe4,0xe8]])]
e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8');api=re.findall(r'\(\*(pfn\w+)\s*\)',header.split('typedef struct enginefuncs_s',1)[1])
e['api_slots']=[dict(address=hex(a),slot=(a-0x10222f48)//4,name=api[(a-0x10222f48)//4])for a in [0x10222f9c,0x10223044,0x10222f50,0x1022302c,0x10222fb8,0x1022303c]]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+24+96)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [0x10115dd0,0x1010ec60]:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 4 primary')
