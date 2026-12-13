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
primary={'101087f0':0x1010884c,'1010d660':0x1010d7f6,'1010ea60':0x1010ea6f,'1010f8b0':0x1010f8e1,'10110150':0x101101af,'10111130':0x10111133,'10115680':0x101159e6,'10115f90':0x10115f95}
e=dict(module='server',binary=B.as_posix(),sha256=sha(b),target_executed=False,primary=list(primary),source_c=[],ranges=[],raw=[],support_documents=[])
for a,hi in primary.items():
 lo=int(a,16);p=O/(a+'.asm')
 asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(B)],text=True)
 p.write_text(asm,encoding='utf8',newline='\n');pos=lo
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
keep(0x101e04d0,4,'CTriggerRelay COL pointer');keep(0x1020140c,20,'CTriggerRelay COL');keep(0x10201420,16,'CTriggerRelay CHD');keep(0x1021f8c0,8,'CTriggerRelay TypeDescriptor prefix');assert string(0x1021f8c8)=='.?AVCTriggerRelay@@'
bc=struct.unpack('<3I',keep(0x10201430,12,'three base-class descriptors'))
e['rtti_bases']=[]
for a in bc:
 words=struct.unpack('<7I',keep(a,28,'base descriptor'));keep(words[0],8,'base type prefix');e['rtti_bases'].append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
keep(0x101e04d4,0x11c,'bounded relay vtable')
keep(0x101a3478,0x11c,'CBaseDelay vtable for exact override comparison')
slots={0x2c:0x10111130,0x30:0x1000df90,0x34:0x1010d660,0x38:0x10110150,0x3c:0x1010f8b0,0x40:0x1010ea60,0xe8:0x10115680}
for off,t in slots.items():assert struct.unpack('<I',raw(0x101e04d4+off,4))[0]==t
e['vtables']=[dict(address='0x101e04d4',class_name='CTriggerRelay',slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()])]
fields=[]
for i in range(2):
 a=0x1021a5a0+16*i;ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(a,16,'relay persistence field'))
 fields.append(dict(record_va=hex(a),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags))
e['save_tables']=[dict(address='0x1021a5a0',class_name='CTriggerRelay',fields=fields)]
e['keyvalue_switch']=[hex(a)for a in struct.unpack('<8I',keep(0x1010d7f8,32,'triggerstate selector table'))]
for a in [0x101a52a0,0x101e0058,0x101d3f38,0x101e05f0,0x101e0600,0x101e064c,0x101e0670,0x101e06b4,0x101e06dc,0x101e06e8,0x101a53d8,0x101e06f4,0x101e071c,0x101e0738,0x101e0760,0x101e077c,0x101e079c]:string(a)
keep(0x101a1370,4,'float zero for diagnostic delay comparison')
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
for i in range(ed[7]):
 nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
 if raw(nm,14)==b'trigger_relay\0':
  ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
  keep(base+ed[9]+4*i,4,'export name pointer');target=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
  assert target==0x10115f90;e['export']=dict(name=string(nm),target=hex(target),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i);break
else:raise AssertionError('export missing')
paths=['analysis/full-reverse-pass262-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/saverestore.h','analysis/server-queue-b/contract-extra.md','analysis/server-toggle-persistence/contract.md','analysis/server-serializer/contract.md','analysis/server-targets/contract.md','analysis/server-parent-tree/contract.md','analysis/server-calculation-resolvers/contract.md','analysis/server-resource-selectors/contract.md','analysis/server-resource-selectors/audit-use-type.md','analysis/server-staticdecal-lifecycle/native_vm.py','analysis/server-customdecal-senders/native_vm.py']
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(R/'analysis/server-resource-selectors'/n)for n in ['evidence.json','10115680.asm','101168b0.asm']]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-save.md','fixtures_use.py','fixtures_use.md','fixtures_save.py','fixtures_save.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured eight full CTriggerRelay bodies (1535 bytes), RTTI/vtable/export, KV switch, two save fields; static only')
