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
primary={'10108010': [[269516816, 269516908]], '1010e9f0': [[269543920, 269543935]], '1010ea40': [[269544000, 269544015]], '1010f730': [[269547312, 269547361]], '1010ff10': [[269549328, 269549423]], '101128b0': [[269559984, 269560107]], '10114550': [[269567312, 269567608]], '10115c80': [[269573248, 269573253]], '10115e10': [[269573648, 269573653]], '10115f20': [[269573920, 269573925]], '10115f30': [[269573936, 269573941]]}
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
classes=[('CTriggerChangeCVar',0x101e4028,0x101a2360,0x11c,{0x38:0x1010ff10,0x3c:0x1010f730,0x40:0x1010e9f0,0xe0:0x101128b0,0xe8:0x10114550}),('CTriggerMP3',0x101e4438,0x101a2360,0x11c,{0x40:0x1010ea40,0xe8:0x101148b0})]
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
for a in [0x101e4144,0x101e4158,0x101e4164]:string(a)
keep(0x101a1370,4,'float zero')
keep(0x1021b178,4,'native FIELD_CHARACTER width1')
keep(0x100183a0,46,'existing ShouldToggle body; support not recounted')
e['native_descriptors']=[]
for addr,label,offset in [(0x1021af10,'armorvalue',0x1c0),(0x1021aea0,'spawnflags',0x1a4),(0x1021af50,'targetname',0x1d0),(0x1021af60,'netname',0x1d4),(0x1021af70,'message',0x1d8)]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(addr,16,'native descriptor '+label));assert off==offset and string(nm)==label
 e['native_descriptors'].append(dict(address=hex(addr),type_id=ty,name=label,offset=hex(off),count=n,flags=flags))
a=0x1021a3c0;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'CTriggerChangeCVar save table'))
assert (ty,off,n,flags)==(14,0xdc,256,0)
e['save_tables']=[dict(address=hex(a),class_name='CTriggerChangeCVar',fields=[dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags)])]
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('trigger_changecvar',0x10115e10),('?Think@CTriggerChangeCVar@@UAEXXZ',0x101128b0),('ambient_fmodstream',0x10115c80),('trigger_mp3',0x10115f20),('trigger_mp3audio',0x10115f30)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
paths=['analysis/full-reverse-pass267-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-parent-tree/contract.md','analysis/server-serializer/contract.md','analysis/server-bubbling-lifecycle/contract.md','analysis/graphics/server-effects.md','analysis/server-inventory-key-use/contract.md','analysis/server-button-variants/contract.md','analysis/server-customdecal-senders/native_vm.py','analysis/graphics/music-server-state-contract.md','analysis/graphics/music-server-protocol.md','analysis/graphics/music-message-contract.md']
paths +=[f'decompiled/server/partial-pass/functions/0x{a}.c' for a in ['100183a0','1001f160','10017f30','10018000','10117010','1011adc0','101084f0','101148b0']]
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-mp3.md','audit-mp3.json','audit-lifecycle.md','audit-lifecycle.json','audit-control.md','fixtures_control.py','fixtures_control.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured11 original CVar/MP3 bodies705bytes; static only')
