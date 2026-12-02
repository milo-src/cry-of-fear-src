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
primary='100852a0 10084790 10083940 10083740 10083fc0 10083cd0 10083a00 100857c0 10084ad0'.split();support='100f5da0 1000f390 1011ab20'.split()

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




e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass181-verification.json','analysis/server-vp70-burst/contract.md','analysis/server-vp70-burst/evidence.json','analysis/weapons/ranged.json','analysis/weapons/catalog-notes.json','analysis/server-glock-deploy/contract.md','analysis/server-glock-attacks/contract.md','analysis/server-glock-frame/contract.md','analysis/server-glock-iron-entry/contract.md','analysis/server-resource-precache/contract.md','analysis/server-weapon-animation/contract.md','analysis/server-inventory-drop/evidence.json','analysis/network/usermessage-registry.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/weapons.h']]

e['support_documents'] += [ref(R/p)for p in ['analysis/server-item-lifecycle/contract.md','analysis/server-client-effects/contract.md','analysis/server-player-animation-request/contract.md','decompiled/server/partial-pass/functions/0x1011d560.c']]
capture('1011d560',0x1011d587,0x1011d58f,'shared-frame-random-idle-call')
e['bounded_support']=['shared-frame-random-idle-call']
e['constants']=[dict(address=hex(a),format=f,value=struct.unpack(f,keep(a,struct.calcsize(f),'numeric constant'))[0])for a,f in [(0x101a1370,'<f'),(0x101a1f60,'<f'),(0x101a1378,'<d'),(0x101a9900,'<d'),(0x101a1e28,'<d'),(0x101a1e48,'<d'),(0x101a1dd8,'<f')]]
e['literals']=[dict(address=hex(a),value=string(a))for a in [0x101be398,0x101be3a4,0x101be3c4,0x101add8c,0x101a9af4,0x101be3ec,0x101ab528,0x101aec10,0x101ab53c,0x101be414,0x101adf6c,0x101adfc8,0x101be430,0x101be37c,0x101adf64,0x101af530,0x101be470,0x101be47c,0x101aec48,0x101aec5c,0x101aec6c,0x101aec7c,0x101aec8c,0x101a8b30]]
e['vtables']=[]
vp=0x101be1a4
slots=[8,0x2c,0x30,0x12c,0x130,0x13c,0x140,0x144,0x158,0x178,0x17c,0x198,0x1c0,0x1c4,0x1d0,0x1d4]
e['vtables'].append(dict(address=hex(vp),slots=[dict(offset=hex(off),target=hex(struct.unpack('<I',keep(vp+off,4,'CVP70 virtual slot'))[0]))for off in slots]))
e['field_descriptors']=[]
x=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'))
wanted={'ENTVARS':[0,0x160,0x168,0x184,0x1a8,0x21c,0x274],'ITEM':[0x10c,0x110,0x128,0x12c,0x13c,0x140,0x144,0x148,0x158,0x15c,0x160,0x168,0x16c,0x170,0x174,0x178,0x17c,0x180,0x184,0x188],'WEAPON':[0x178,0x17c,0x180,0x184,0x188,0x198,0x1a4,0x1cc,0x1d0,0x1d4,0x1d8,0x1dc,0x1e4,0x1f0,0x1f4],'PLAYER':[0x308,0x3aa,0x3f4,0x1ee4,0x1ee8,0x22b0,0x22b4]}
for t in x['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))

(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured VP70 lifecycle bodies')
