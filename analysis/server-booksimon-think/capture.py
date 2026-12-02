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
primary=['1006f070'];support='1000e800 1000e7c0 10017790 1000eb70 100c2760 10017e70'.split()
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




e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass118-verification.json','analysis/server-booksimon-lifecycle/contract.md','analysis/server-booksimon-lifecycle/evidence.json','analysis/server-monster-damage/contract.md','analysis/server-monster-death/contract.md','analysis/server-animation-state/contract.md','analysis/server-targets/contract.md','analysis/server-derived-death/evidence.json','analysis/server-fullpack/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/common/const.h']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-monster-attack-dispatch/contract.md','external/hlsdk-portable/dlls/basemonster.h']]
e['support_documents'] += [ref(R/p)for p in ['analysis/server-booksimon-combat/contract.md','analysis/server-bullet-traces/contract.md','analysis/server-spread-callers/contract.md','analysis/server-sprite/contract.md','analysis/server-monster-initialization/contract.md','analysis/network/usermessage-registry.json']]
e['support_documents'] += [ref(R/p) for p in ['analysis/server-monster-death-activity/evidence.json','decompiled/server/partial-pass/functions/0x100e5fc0.c']]
# Native player save descriptor: do not confuse this handle with monster enemy+184.
descriptor=0x10217fe8+164*16
ty,nm,off,count,flags=struct.unpack('<IIIhH',keep(descriptor,16,'player m_pWheelchair save descriptor'))
assert (ty,off,count,flags)==(4,0x390,1,0)
assert string(nm)=='m_pWheelchair'
e['save_tables']=[dict(name='player selected descriptor',address=hex(descriptor),fields=[dict(record_va=hex(descriptor),type_id=ty,name='m_pWheelchair',offset=hex(off),count=count,flags=flags)])]
vt=0x101b9480;x=keep(vt,0x240,'CBookSimon vtable')
e['vtables']=[dict(class_name='CBookSimon',address=hex(vt),slots=[dict(offset=hex(i),target=hex(struct.unpack_from('<I',x,i)[0]))for i in range(0,0x240,4)])]
e['literals']=[];seen=set()
for r in e['ranges']:
 t=(R/r['path']).read_text(encoding='utf8')
 for m in re.finditer(r'(DWORD|QWORD) PTR ds:0x(101[a-f][0-9a-f]{4})',t):keep(int(m[2],16),4 if m[1]=='DWORD'else 8,'native constant operand')
 for a in [int(v,16)for v in re.findall(r'(?:push|mov\s+e[a-z]{2},)\s*0x(101[a-f][0-9a-f]{4})',t)]:
  if a in seen:continue
  seen.add(a);v=raw(a,256).split(b'\0',1)[0]
  if v and all(c in (9,10,13)or 32<=c<127 for c in v):e['literals'].append(dict(address=hex(a),value=string(a)))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 1 primary')
