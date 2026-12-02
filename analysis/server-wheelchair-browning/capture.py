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
primary='10018500 10026b80 100269b0 100260f0 1011ee40 1011e7e0 10025f40 10025ef0 10025fc0 10026000 100269a0 10026ad0 10026ae0'.split();support='100dfea0 1000f390 10116940 10116990 10116a30 1011ede0 1011e7a0'.split()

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

e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass218-verification.json','analysis/server-glock-frame/contract.md','analysis/server-glock-deploy/contract.md','analysis/server-weapon-animation/contract.md','analysis/server-resource-precache/contract.md','analysis/server-spread-callers/contract.md','analysis/server-serializer/contract.md','analysis/server-spread-settings/contract.md','analysis/server-studio-events/contract.md','analysis/server-bullet-traces/contract.md','external/hlsdk-portable/engine/eiface.h']]
vp=0x101a79e0;col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'))
e['rtti']=[dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8))]
offsets=[0x2c,0x30,0x38,0x3c,0x13c,0x144,0x14c,0x158,0x198,0x1a4,0x1a8,0x1ac,0x1c0,0x1c4]
e['vtables']=[dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in offsets])]
fields=[]
for i in range(3):
 a=0x1021b5e0+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'native field descriptor'))
 fields.append(dict(record_va=hex(a),name=string(nm),type_id=ty,offset=hex(off),count=n,flags=flags))
e['save_tables']=[dict(name='CBrowningWheelchair',address='0x1021b5e0',fields=fields)]
# Retain literal addresses from native PUSH operands; data loads are selected
# separately after native review, rather than guessed from decompiler types.
addresses=set()
for q in e['ranges']:
 if q['entry'][2:] in primary:
  for line in (R/q['path']).read_text().splitlines():
   m=re.search(r'push\s+0x(10[0-9a-f]{6})',line)
   if m:addresses.add(int(m[1],16))
e['literals']=[]
addresses.update([0x101ab4a0,0x101ab4bc,0x101ab5c4])
for a in sorted(addresses):
 if 0x101a0000<=a<0x1021b000:
  value=string(a);e['literals'].append(dict(address=hex(a),value=value))
e['constants']=[]
for a,fmt in [(0x101a1370,'f'),(0x101a1390,'f'),(0x101a1f60,'f'),(0x101a1e18,'d'),(0x101a1df8,'d')]:
 x=keep(a,struct.calcsize('<'+fmt),'FP constant');e['constants'].append(dict(address=hex(a),format=fmt,value=list(struct.unpack('<'+fmt,x))))
e['support_documents'] += [ref(R/'analysis/weapons/ranged.json')]
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:];e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if base+fr in [int(a,16)for a in primary]:e['exports'].append(dict(name=string(base+nr),ordinal=ob+oi,entry=hex(base+fr)))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 13 wheelchair Browning bodies and seven support bodies; static only')



