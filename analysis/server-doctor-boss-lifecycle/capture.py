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
primary='1002c9b0 1002ca10 1002ca20 1002d7f0 1002e850 1002e930 1002e940 1002ea90 1002ec50 1002ed40 1002ed60 1002edc0 1002edd0 1002ede0 1002edf0 1002ee70 1002f010'.split();support=[]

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






e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass147-verification.json','analysis/server-doctor-boss-support/contract.md','analysis/server-doctor-boss-decision/contract.md','analysis/server-doctor-boss-think/contract.md','analysis/server-monster-initialization/contract.md','analysis/server-monster-damage/contract.md','analysis/server-monster-events/contract.md','analysis/server-monster-scheduler/contract.md','decompiled/server/partial-pass/functions/0x10119900.c','analysis/server-monster-hearing/contract.md','analysis/server-targets/contract.md','analysis/server-queue-b/contract-extra.md','analysis/server-resource-precache/contract.md','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']]

keep(0x101acc60,0x240,'DoctorBoss COL pointer and checked vtable prefix')
keep(0x101f9930,20,'DoctorBoss complete object locator')
keep(0x1021cd00,27,'DoctorBoss type descriptor')
for v,col,td,name,size in [(0x101ad144,0x101f998c,0x1021cd1c,'CDoctorHelper',0x240),(0x101ad38c,0x101f99e8,0x1021cd38,'CDoctorBossShoot',0x120)]:
 keep(v-4,size,name+' COL pointer and vtable prefix')
 keep(col,20,name+' complete object locator')
 keep(td,8+len('.?AV'+name+'@@')+1,name+' type descriptor')
keep(0x1002ed24,16,'Helper retreat switch')
keep(0x1002eff8,16,'Shoot box switch')
# Native descriptor records give names to fields; SDK source alone is not a layout proof.
init=json.loads((R/'analysis/server-monster-initialization/evidence.json').read_text(encoding='utf8'))
e['field_descriptors']=[]
selected={'ENTVARS':{0xb0,0x108,0x10c,0x118,0x164,0x170,0x19c,0x1a4,0x1b8,0x248,0x24c},'MONSTER':{0x208,0x224,0x31c},'BASE':{0x14}}
for t in init['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16) in selected.get(t['name'],set()):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'))
   name=string(nm);assert (ty,name,off,n,flags)==(f['type_id'],f['name'],int(f['offset'],16),f['count'],f['flags'])
   e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['support_documents'] += [ref(R/p) for p in ['analysis/server-monster-initialization/evidence.json','analysis/server-event-effects/contract.md','analysis/server-unlock-actions/contract.md','analysis/server-alias-state/contract.md','analysis/server-toggle-persistence/contract.md','external/hlsdk-portable/common/const.h']]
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
print('Captured',len(e['source_c']),'C /',len(e['ranges']),'ASM / 17 new primary')
