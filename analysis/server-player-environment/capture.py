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
primary='100f9370 100dce80 100dce60 100f9010 10117cb0 1011aa30 100f6a40'.split();support='10119320 10119780 10013560 1000d5f0 100f64f0'.split()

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


e['support_documents']=[ref(R/p)for p in ['analysis/full-reverse-pass178-verification.json','analysis/server-player-state-hooks/contract.md','analysis/server-inventory-drop/evidence.json','analysis/network/usermessage-registry.md','decompiled/server/partial-pass/functions/0x100ef2d0.c','decompiled/server/partial-pass/functions/0x100fc9f0.c','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/common/const.h','external/hlsdk-portable/dlls/player.h','external/hlsdk-portable/dlls/cbase.h','analysis/movement/health-stamina.md','analysis/server-entity-defaults/contract.md','decompiled/server/partial-pass/functions/0x100f6030.c']]

for a,lo,hi,label in [('100ef2d0',0x100f020b,0x100f0265,'prethink-environment-calls'),('100ef2d0',0x100f0440,0x100f0465,'prethink-train-call')]:
 capture(a,lo,hi,label)
e['bounded_support']=['prethink-environment-calls','prethink-train-call']
e['constants']=[dict(address=hex(a),value=struct.unpack(fmt,keep(a,struct.calcsize(fmt),label))[0],label=label) for a,fmt,label in [(0x101a1390,'<f','one'),(0x101a9724,'<f','drown cap five'),(0x101ddadc,'<f','air twelve'),(0x101a1ee0,'<f','bubble offset ten'),(0x101a9728,'<f','bubble height32'),(0x101a1eb8,'<f','breathe delay four'),(0x101a1380,'<f','time damage interval two'),(0x101a1e18,'<d','Geiger delay quarter double'),(0x101ae074,'<f','Geiger range quarter float'),(0x101a1dd8,'<f','bubble midpoint half float'),(0x101afed4,'<f','water search span1024'),(0x101a1e48,'<d','water midpoint half double'),(0x101a9900,'<d','train low threshold'),(0x101a9b50,'<d','train high threshold')]]
keep(0x101a1f80,16,'absolute value mask')
e['time_damage_switch']=[hex(x) for x in struct.unpack('<8I',keep(0x100dcfd8,32,'time damage jump table'))]
e['literals']=[dict(address=hex(0x101a1d40),value=string(0x101a1d40))]
e['vtables']=[dict(address='0x101a4da8',slots=[dict(offset=hex(o),target=hex(struct.unpack('<I',keep(0x101a4da8+o,4,'player virtual target'))[0]))for o in [0x64,0x68,0xbc,0x100,0x258]])]
fields=json.loads((R/'analysis/server-inventory-drop/evidence.json').read_text(encoding='utf8'));e['field_descriptors']=[]
wanted={'ENTVARS':[0x68,0x74,0x108,0x164,0x16c,0x188,0x1a8,0x1c4,0x1c8,0x1e4,0x1e8,0x1fc,0x200,0x204],'MONSTER':[0x30c,0x310],'PLAYER':[0x249c,0x24a0,0x24a4,0x24a8,0x24c0,0x24c4,0x22d0,0x21dc,0x21e0,0x24d4]}
for t in fields['save_tables']:
 for i,f in enumerate(t['fields']):
  if int(f['offset'],16)in wanted.get(t['name'],[]):
   va=int(t['address'],16)+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(va,16,'native '+t['name']+' descriptor'));assert string(nm)==f['name'];e['field_descriptors'].append(dict(table=t['name'],record_va=hex(va),**f))
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured player water, periodic damage, Geiger, bubble protocol and train categories')
