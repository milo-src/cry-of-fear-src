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
primary={'10107b90': [[269515664, 269515756]], '10107bf0': [[269515760, 269515852]], '101085b0': [[269518256, 269518348]], '10109510': [[269522192, 269522389]], '1010c4e0': [[269534432, 269534749]], '1010d250': [[269537872, 269538387]], '1010ed60': [[269544800, 269544833]], '1010f5b0': [[269546928, 269546977]], '1010f5f0': [[269546992, 269547041]], '1010f830': [[269547568, 269547617]], '1010fcd0': [[269548752, 269548847]], '1010fd30': [[269548848, 269548943]], '10110090': [[269549712, 269549807]], '10111c20': [[269556768, 269559581]], '10113920': [[269564192, 269564359]], '10114a20': [[269568544, 269571182]], '10115d40': [[269573440, 269573445]], '10115d50': [[269573456, 269573461]], '10115f10': [[269573904, 269573909]]}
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
classes=[('CMotionManager',0x101e3ad4,0x101a249c,0x11c,{0x34:0x1010c4e0,0x38:0x1010fcd0,0x3c:0x1010f5b0,0x48:0x1010ed60,0xe8:0x10113920}),('CMotionThread',0x101e38b0,0x101a249c,0x11c,{0x38:0x1010fd30,0x3c:0x1010f5f0,0xe0:0x10111c20}),('CTriggerMotion',0x101e366c,0x101a249c,0x11c,{0x34:0x1010d250,0x38:0x10110090,0x3c:0x1010f830,0xe8:0x10114a20})]
for name,vt,parent,size,slots in classes:
 col=u32(vt-4);td=u32(col+12);chd=u32(col+16);count=u32(chd+8);bca=u32(chd+12)
 keep(parent,size,name+' reference vtable');keep(parent-4,4,'reference COL pointer');keep(u32(parent-4),20,'reference COL');string(u32(u32(parent-4)+12)+8)
 keep(vt-4,4,'COL pointer');keep(col,20,'COL');keep(chd,16,'CHD');keep(td,8,'type prefix');assert string(td+8)=='.?AV'+name+'@@'
 bases=[]
 for a in struct.unpack('<'+str(count)+'I',keep(bca,count*4,'base descriptor pointers')):
  words=struct.unpack('<6I',keep(a,24,'base descriptor'));keep(words[0],8,'base type prefix');bases.append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
 e['rtti_bases'].append(dict(class_name=name,bases=bases))
 keep(vt,size,'bounded vtable');keep(vt+size,4,'next boundary DWORD');string(vt+size)
 assert {off:u32(vt+off)for off in range(0,size,4)if u32(vt+off)!=u32(parent+off)}==slots
 e['vtables'].append(dict(address=hex(vt),class_name=name,parent=hex(parent),size=size,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
keep(0x1021b140,72,'generic serializer width table; type4 native extent differs')
for a in [0x101bfa78,0x101dfe34,0x101dfe80,0x101dfe8c,0x101dfe40,0x101dfe4c,0x101bfa88,0x101dfe58,0x101dfe64,0x101dfe74]:string(a)
for name,table,count in [('CMotionManager',0x1021a360,4),('CMotionThread',0x1021a300,6),('CTriggerMotion',0x1021a280,8)]:
 fields=[]
 for i in range(count):
  a=table+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,name+' save descriptor'))
  fields.append(dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
 e['save_tables'].append(dict(address=hex(table),class_name=name,fields=fields))
e['native_descriptors']=[]
for addr,label,offset in [(0x1021af40,'target',0x1cc),(0x1021af50,'targetname',0x1d0)]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(addr,16,'native descriptor '+label));assert off==offset and string(nm)==label
 e['native_descriptors'].append(dict(address=hex(addr),type_id=ty,name=label,offset=hex(off),count=n,flags=flags))
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('motion_manager',0x10115d40),('motion_thread',0x10115d50),('trigger_motion',0x10115f10)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
# Independently capture literal/table support found in the complete control audits.
for report in ['audit-manager.json','audit-trigger-motion.json']:
 d=json.loads((O/report).read_text(encoding='utf8'))
 for q in d.get('raw',[]):
  a=int(q['address'],16);keep(a,len(bytes.fromhex(q['bytes_hex'])),'control support')
  if 'literal' in q:string(a)
 for q in d.get('literals',[]):string(int(q['address'],16))
 if 'jump_table' in d:
  q=d['jump_table'];keep(int(q['address'],16),len(bytes.fromhex(q['hex'])),'trigger velocity switch')
 if 'sign_mask' in d:
  q=d['sign_mask'];keep(int(q['address'],16),16,'packed IEEE sign mask')
paths=['analysis/full-reverse-pass269-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-handles/contract.md','analysis/server-targets/contract.md','analysis/server-map-callback-links/contract.md','analysis/server-parent-tree/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-calculation-resolvers/contract.md','analysis/server-teleport-gravity/contract.md','analysis/server-calc-velocity-polar/contract.md','analysis/server-serializer/contract.md','analysis/server-calc-subvelocity/contract.md','analysis/server-customdecal-senders/native_vm.py']
paths +=[f'decompiled/server/partial-pass/functions/0x{a}.c' for a in ['10047fd0','10017740','10017780','10017790','100177a0','10017250','10017bc0','1000e1f0','10118500','1000aba0','1000dba0','100b8110','100b8240','100c4550','100c48e0','100c4ed0','100c4b90','10108b60','1011a8d0','1011a590','10119320','10117010','1011adc0','10017f30','10018000']]
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-manager.md','audit-manager.json','audit-trigger-motion.md','audit-trigger-motion.json','audit-keyvalue.md','fixtures_trigger_motion.py','fixtures_trigger_motion.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured19 original motion bodies7403bytes; static only')
