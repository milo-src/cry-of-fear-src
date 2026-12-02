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
primary='10084ce0 10083850 10084c20 10085700 100839c0 10084880 10083600 100857f0'.split();support='10119320 100dfea0 1011f680 1011ab20 1000e1f0 100e01e0'.split()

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



e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass180-verification.json','analysis/weapons/ranged.json','analysis/server-player-prethink-effects/contract.md','analysis/server-spread-callers/contract.md','analysis/server-inventory-drop/evidence.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h']]
e['support_documents'] += [ref(R/p)for p in ['analysis/weapons/catalog-notes.json','analysis/server-weapon-animation/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-bullet-traces/contract.md','analysis/server-spread-settings/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-client-effects/contract.md','analysis/server-player-animation-request/contract.md','analysis/server-weapon-melee/contract.md']]
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack(f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x101ab670,'<f'),(0x101a1f28,'<f'),(0x101ab674,'<f'),(0x101a1eec,'<f'),(0x101a1f14,'<f'),(0x101a1380,'<f'),(0x101a1dcc,'<f'),(0x101a9724,'<f'),(0x101ae074,'<f'),(0x101ae06c,'<f'),(0x101a9728,'<f'),(0x101a1390,'<f'),(0x101a1370,'<f'),(0x101a1e18,'<d'),(0x101a1e28,'<d'),(0x101a1e10,'<d'),(0x101a1e68,'<d'),(0x101b0a10,'<d'),(0x101b9400,'<d'),(0x101a1e48,'<d')]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101ab5e4,0x101add8c,0x101be464,0x101be37c,0x101be458,0x101aec8c]]
e['rtti']=[]
for vp in [0x101be1a4,0x101a4da8]:
 col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'));e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
e['vtables']=[]
for vp,slots in [(0x101be1a4,[8,0x12c,0x130,0x14c,0x190,0x198,0x1a4,0x1a8,0x1ac,0x1c0]),(0x101a4da8,[4,8,0x228])]:
 e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'vtable slot'))[0]))for off in slots]))
e['field_descriptors']=[]
x=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
wanted={'ENTVARS':[8,0x54,0x68,0x74,0x104,0x118,0x178,0x1a8,0x1c4,0x20c],'ITEM':[0x128,0x140,0x160,0x168,0x178],'WEAPON':[0x18c,0x198,0x19c,0x1a0,0x1b0,0x1b8,0x1cc,0x1d0,0x1d4,0x1d8,0x1e4],'PLAYER':[0x308,0x21ea,0x2288,0x2298,0x22a0,0x22b0,0x2814]}
for t in x['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
nt=struct.unpack_from('<I',b,60)[0];erv=struct.unpack_from('<I',b,nt+120)[0]
ex=struct.unpack('<IIHHIIIIIII',keep(base+erv,40,'export directory'));ob,nf,nn,funcs,names,ords=ex[5:]
e['exports']=[]
for i in range(nn):
 nr=struct.unpack('<I',raw(base+names+4*i,4))[0];oi=struct.unpack('<H',raw(base+ords+2*i,2))[0];fr=struct.unpack('<I',raw(base+funcs+4*oi,4))[0]
 if f'{base+fr:08x}' in primary:
  keep(base+names+4*i,4,'export name RVA');keep(base+ords+2*i,2,'export ordinal');keep(base+funcs+4*oi,4,'export function RVA')
  e['exports'].append(dict(name=string(base+nr),entry=hex(base+fr),ordinal=ob+oi))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured VP70 burst and control bodies')
