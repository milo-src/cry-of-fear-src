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
primary=['1005b400'];support=['10119320','100dfea0']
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

e['support_documents']=[ref(R/p) for p in ['analysis/full-reverse-pass171-verification.json','analysis/server-inventory-drop/evidence.json','analysis/server-mp5-frame/contract.md','analysis/server-mp5-lifecycle/contract.md','analysis/server-mp5-precache-reload/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-glock-attacks/evidence.json','analysis/server-bullet-traces/contract.md','analysis/server-bullet-traces/evidence.json','analysis/server-event-effects/contract.md','analysis/server-player-animation-request/contract.md','analysis/network/playsfx-server-contract.md','analysis/network/playsfx-server-evidence.json','analysis/network/playsfx-server-notes.json','analysis/weapons/ranged.json','analysis/weapons/catalog-notes.json','external/hlsdk-portable/engine/eiface.h']]
e['prior_reviews']=ref(O/'prior-reviews.json')
e['vtables']=[dict(address='0x101b4288',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101b4288+o,4,'CMp5 slot'))[0]))for o in [0x190,0x198,0x1a4,0x1c0]])]
keep(0x101b4284,4,'RTTI pointer');keep(0x101fb088,20,'RTTI COL');string(0x1021d62c)
e['vtables'].append(dict(address='0x101a4da8',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101a4da8+o,4,'CBasePlayer vector slot'))[0]))for o in [0x104,0x228]]))
e['support_documents'] += [ref(R/p) for p in ['external/hlsdk-portable/engine/progdefs.h','analysis/network/usermessage-registry.json','analysis/server-weapon-melee/contract.md','analysis/server-dual-flare-cleanup/contract.md','analysis/server-dual-flare-cleanup/100e5fc0-0.asm','decompiled/server/partial-pass/functions/0x100af810.c']]
for a in ['1011cf70','100e01e0','1000d5a0','100f9100','100f91b0','1011e4a0']:
 e['support_documents'] += [ref(R/f'analysis/server-glock-attacks/{a}-0.asm'),ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')]
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ITEM':[0x128,0x140,0x160,0x168],'WEAPON':[0x178,0x18c,0x198,0x19c,0x1a0,0x1a8,0x1cc,0x1d0,0x1d8,0x1e4],'PLAYER':[0x21ea,0x2298,0x2814],'ENTVARS':[0x8,0x50,0x68,0x74,0x118,0x178,0x1a8,0x1c4,0x280]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
e['constants']=[]
for a,fmt in [(0x101a1e18,'d'),(0x101ab670,'f'),(0x101a1f28,'f'),(0x101ab674,'f'),(0x101a1eec,'f'),(0x101a1f14,'f'),(0x101a9728,'f'),(0x101a1380,'f'),(0x101a1dcc,'f'),(0x101a9724,'f'),(0x101ae074,'f'),(0x101ae06c,'f'),(0x101a1e28,'d'),(0x101a1390,'f'),(0x101a1e10,'d'),(0x101aeca0,'d')]:
 e['constants'].append(dict(address=hex(a),format=fmt,value=struct.unpack('<'+fmt,keep(a,struct.calcsize(fmt),'native FP constant'))[0]))
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101ab5e4,0x101b44e4,0x101b45e8,0x101ce070,0x101daf8c]]
# Short native producer slices; not full reviews of their parent entries.
capture('100af810',0x100afd14,0x100afd24,'damage-producer')
capture('100e5fc0',0x100e681a,0x100e6838,'kill-particle-registry')
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured CMp5 full primary native body with two small support wrappers')
