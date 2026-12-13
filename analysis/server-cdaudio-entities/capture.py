"""Static original server evidence. Never loads or executes the target DLL."""
from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess,sys
R=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'tools'))
from index_evidence import pe_metadata
B=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll');b=B.read_bytes()
sha=lambda x:hashlib.sha256(x).hexdigest()
assert sha(b)=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
pe=pe_metadata(b);base=int(pe['image_base'],16)
def raw(a,n):
 for s in pe['sections']:
  d=a-base-int(s['rva'],16)
  if 0<=d and d+n<=s['raw_size']:return b[s['raw_offset']+d:s['raw_offset']+d+n]
 raise ValueError(hex(a))
def ref(p):return dict(path=p.relative_to(R).as_posix(),sha256=sha(p.read_bytes()))
primary={'10107e30': [[269516336, 269516428]], '10107f50': [[269516624, 269516716]], '1010cb40': [[269536064, 269536180]], '1010eaa0': [[269544096, 269544127]], '1010eac0': [[269544128, 269544283]], '1010eb60': [[269544288, 269544326]], '10110ae0': [[269552352, 269552412]], '10110b70': [[269552496, 269552501]], '10112800': [[269559808, 269559971]], '101130e0': [[269562080, 269562113]], '10113b40': [[269564736, 269564744]], '10113b50': [[269564752, 269564760]], '10115d90': [[269573520, 269573525]], '10115e00': [[269573632, 269573637]]}
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=list(primary),source_c=[],ranges=[],raw=[],support_documents=[])
for a,rs in primary.items():
 for lo,hi in rs:
  p=O/(f'{lo:08x}.asm');asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True);p.write_text(asm,encoding='utf8',newline='\n');pos=lo
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);q=bytes.fromhex(m[2]);assert at==pos and raw(at,len(q))==q;pos+=len(q)
  assert pos==hi
  e['ranges'].append(dict(entry='0x'+a,start=hex(lo),end_exclusive=hex(hi),**ref(p),binary_range_sha256=sha(raw(lo,hi-lo))))
 e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/f'decompiled/server/partial-pass/functions/0x{a}.c')))
def keep(a,n,label):
 q=raw(a,n);e['raw'].append(dict(address=hex(a),bytes_hex=q.hex(),label=label));return q
e['literals']={}
def string(a):
 if hex(a)in e['literals']:return e['literals'][hex(a)]
 n=0
 while raw(a+n,1)!=b'\0':n+=1;assert n<2048
 value=keep(a,n+1,'literal').decode('ascii')[:-1];e['literals'][hex(a)]=value;return value


e['rtti_bases']=[];e['vtables']=[];e['save_tables']=[]
u32=lambda a:struct.unpack('<I',raw(a,4))[0]
classes=[('CTargetCDAudio',0x101e1c8c,0x101a249c,0x11c,{0x2c:0x10110ae0,0x34:0x1010cb40,0xe0:0x10112800,0xe8:0x10113b40}),('CTriggerCDAudio',0x101e1b24,0x101e1640,0x120,{0x2c:0x10110b70,0xe4:0x101130e0,0xe8:0x10113b50})]
for name,vt,parent,size,slots in classes:
 col=u32(vt-4);td=u32(col+12);chd=u32(col+16);count=u32(chd+8);bca=u32(chd+12)
 keep(parent,size,name+' reference vtable');keep(parent-4,4,'reference COL pointer');keep(u32(parent-4),20,'reference COL');string(u32(u32(parent-4)+12)+8)
 keep(vt-4,4,'COL pointer');keep(col,20,'COL');keep(chd,16,'CHD');keep(td,8,'type prefix');assert string(td+8)=='.?AV'+name+'@@'
 bases=[]
 for a in struct.unpack('<'+str(count)+'I',keep(bca,count*4,'base descriptor pointers')):
  words=struct.unpack('<7I',keep(a,28,'base descriptor'));keep(words[0],8,'base type prefix');bases.append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
 e['rtti_bases'].append(dict(class_name=name,bases=bases))
 keep(vt,size,'bounded vtable');keep(vt+size,4,'next boundary DWORD')
 assert {off:u32(vt+off)for off in range(0,size,4)if u32(vt+off)!=u32(parent+off)}==slots
 e['vtables'].append(dict(address=hex(vt),class_name=name,parent=hex(parent),size=size,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
for a in [0x101c19b0,0x101e1c44,0x101e1c6c,0x101e1c78]:string(a)
keep(0x101a1370,4,'float zero')
e['native_descriptors']=[]
for addr,label,offset in [(0x1021adc0,'health',0x164),(0x1021ad20,'scale',0x148),(0x1021ac90,'solid',0x10c),(0x1021aca0,'movetype',0x108),(0x10211850,'m_pfnTouch',0x7c)]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(addr,16,'native descriptor '+label));assert off==offset and string(nm)==label
 e['native_descriptors'].append(dict(address=hex(addr),type_id=ty,name=label,offset=hex(off),count=n,flags=flags))
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('target_cdaudio',0x10115d90),('trigger_cdaudio',0x10115e00)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
paths=['analysis/full-reverse-pass266-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/server-changelevel-lifecycle/contract.md','analysis/server-env-sound/contract.md','analysis/server-bubbling-lifecycle/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-trigger-physics/contract.md','analysis/server-trigger-activation/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-customdecal-senders/native_vm.py','decompiled/server/partial-pass/functions/0x10119900.c','decompiled/server/partial-pass/functions/0x1001f160.c']
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-control.md','audit-dispatch.md','audit-helpers.md','fixtures_control.py','fixtures_dispatch.py','fixtures_helpers.py','bridge.json','verify_bridge.py']]
subprocess.run([sys.executable,'-X','utf8',str(O/'verify_bridge.py'),'--capture'],check=True,capture_output=True,text=True)
e['support_documents'] += [ref(p)for p in sorted((O/'bridge-native').glob('*.asm'))]
bridge=json.loads((O/'bridge.json').read_text(encoding='utf8'))
e['support_documents'] += [ref(R/p)for p in bridge['sources']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured14 CDAudio bodies (811bytes), class ownership/export/native descriptors; static only')
