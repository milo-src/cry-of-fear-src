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
primary={'10107a70': [[269515376, 269515468]], '10108490': [[269517968, 269518060]], '10108d80': [[269520256, 269520396]], '1010ae40': [[269528640, 269528753]], '1010aec0': [[269528768, 269528878]], '1010b5e0': [[269530592, 269530612]], '1010d190': [[269537680, 269537867]], '1010f070': [[269545584, 269545718]], '1010f530': [[269546800, 269546849]], '1010f7f0': [[269547504, 269547553]], '1010fc10': [[269548560, 269548655]], '10110030': [[269549616, 269549711]], '10110e70': [[269553264, 269553358]], '10112930': [[269560112, 269560166]], '10113290': [[269562512, 269562591]], '10115d30': [[269573424, 269573429]], '10115ef0': [[269573872, 269573877]]}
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
classes=[('CInOutRegister',0x101e2004,0x101a249c,0x11c,{0x38:0x1010fc10,0x3c:0x1010f530}),('CTriggerInOut',0x101e2124,0x101e1640,0x120,{0x2c:0x10110e70,0x34:0x1010d190,0x38:0x10110030,0x3c:0x1010f7f0,0x5c:0x1010b5e0,0xe0:0x10112930,0xe4:0x10113290})]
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
keep(0x1021b140,72,'generic serializer width table; type4 native extent differs')
for a in [0x101e2244,0x101e2254,0x101e2264,0x101e0058,0x101dfda0]:string(a)
for name,table in [('CInOutRegister',0x1021a190),('CTriggerInOut',0x1021a1c0)]:
 fields=[]
 for i in range(3):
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
for name,target in [('inout_register',0x10115d30),('trigger_inout',0x10115ef0),('?Think@CTriggerInOut@@UAEXXZ',0x10112930),('?Touch@CTriggerInOut@@UAEXPAVCBaseEntity@@@Z',0x10113290)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
paths=['analysis/full-reverse-pass268-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-handles/contract.md','analysis/server-entity-use-bounds/contract.md','analysis/server-toggle-persistence/contract.md','analysis/server-parent-tree/contract.md','analysis/server-targets/contract.md','analysis/server-serializer/contract.md','analysis/server-changelevel-lifecycle/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-trigger-activation/contract.md','analysis/server-customdecal-senders/native_vm.py']
paths +=[f'decompiled/server/partial-pass/functions/0x{a}.c' for a in ['10017740','10017780','10017790','10017ba0','10017d80','10017ad0','1000e1f0','1010ba80','10119060','10101ff0','10102890','10102b20','101028e0','10102480','10109c40','10117010','1011adc0','10017f30','10018000']]
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-control.md','audit-register.md','audit-register.json','fixtures_control.py','fixtures_control.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured17 original InOut bodies1413bytes; static only')
