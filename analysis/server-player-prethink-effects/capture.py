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
primary='100f67f0 1001f0a0 1011bb50 100f92a0 100e6b20 10065db0 100125e0'.split();support='100f91b0 100fc9f0'.split()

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



e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass179-verification.json','analysis/network/usermessage-registry.md','analysis/server-inventory-drop/evidence.json','decompiled/server/partial-pass/functions/0x100ef2d0.c','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h']]

e['support_documents'] += [ref(R/p)for p in ['analysis/server-weapon-melee/contract.md','analysis/server-weapon-melee/evidence.json','analysis/server-spread-callers/contract.md','analysis/server-spread-callers/evidence.json','analysis/movement/physics.md']]
for lo,hi,label in [(0x100ef34d,0x100ef35f,'prethink-rifle-factory'),(0x100ef706,0x100ef727,'prethink-reset-respawn'),(0x100ef7b2,0x100ef800,'prethink-kick-vomit'),(0x100efad2,0x100efb00,'prethink-lowhealth-vocal')]:
 capture('100ef2d0',lo,hi,label)
e['bounded_support']=['prethink-rifle-factory','prethink-reset-respawn','prethink-kick-vomit','prethink-lowhealth-vocal']
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack(f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x101a1370,'<f'),(0x101a1390,'<f'),(0x101a1380,'<f'),(0x101a1ea0,'<f'),(0x101a1eb8,'<f'),(0x101a9724,'<f'),(0x101a5e1c,'<f'),(0x101b79e0,'<f'),(0x101a1ed8,'<f'),(0x101a1edc,'<f'),(0x101a1ee0,'<f'),(0x101a1e88,'<d'),(0x101a1dd8,'<f'),(0x101a1df8,'<d'),(0x101a1e18,'<d'),(0x101a1eec,'<f')]]
e['kick_bands']=[dict(level=i+1,address=hex(a),bits=hex(struct.unpack('<I',keep(a,4,'accuracy band'))[0]))for i,a in enumerate([0x101ab65c,0x101e6854,0x101ab660,0x101ab664,0x101e6858,0x101ab668,0x101e685c,0x101e6860,0x101e6864,0x101ab66c])]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101a8490,0x101dc978,0x101a8e8c]]
e['sound_arrays']=[]
for a,n in [(0x10217ee0,1),(0x10217ee4,5),(0x10217f5c,4),(0x10217fd0,5)]:
 ptr=struct.unpack('<'+'I'*n,keep(a,n*4,'vocal array'));e['sound_arrays'].append(dict(address=hex(a),entries=[dict(address=hex(x),value=string(x))for x in ptr]))
e['rtti']=[]
for vp in [0x101b7470,0x101a4da8]:
 col=struct.unpack('<I',keep(vp-4,4,'RTTI COL ptr'))[0];cf=struct.unpack('<5I',keep(col,20,'RTTI COL'));e['rtti'].append(dict(vptr=hex(vp),col=hex(col),type=hex(cf[3]),name=string(cf[3]+8)))
e['vtables']=[dict(address='0x101a4da8',slots=[dict(offset='0x2c',target=hex(struct.unpack('<I',keep(0x101a4dd4,4,'player Spawn slot'))[0]))])]
e['field_descriptors']=[]
x=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
wanted={'ENTVARS':[0x20,0xb8,0x1a8,0x268],'ITEM':[0x106,0x128,0x140,0x160,0x168],'WEAPON':[0x18c,0x19c,0x1a0],'PLAYER':[0x2270,0x2278,0x2280,0x2814]}
for t in x['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured PreThink effects and weapon spread bodies')
