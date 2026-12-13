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
primary={'10108910': 269519212, '10108a30': 269519500, '1010d820': 269539464, '1010ea70': 269544063, '1010ea80': 269544079, '1010f930': 269547873, '10110210': 269550191, '10111180': 269554051, '101159f0': 269572700, '10115a60': 269572835, '10115fb0': 269574069, '10115fe0': 269574117}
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


e['rtti_bases']=[];e['vtables']=[];e['save_tables']=[]
keep(0x101a235c,4,'CBaseEntity reference COL pointer');keep(0x101f8398,20,'CBaseEntity reference COL');keep(0x101a2360,0x11c,'CBaseEntity reference vtable')
keep(0x101a3478,0x11c,'CBaseDelay reference vtable')
classes=[('CTriggerSetPatrol',0x101e3538,0x10201ef8,0x1021fc88,0x10201f0c,0x10201f1c,3,{0x2c:0x10111180,0x34:0x1010d820,0x38:0x10110210,0x3c:0x1010f930,0x40:0x1010ea70,0xe8:0x101159f0}),('CTriggerTextWindow',0x101e4318,0x102021c0,0x1021fdb0,0x102021d4,0x102021e4,2,{0x40:0x1010ea80,0xe8:0x10115a60})]
for name,vt,col,td,chd,bca,count,slots in classes:
 keep(vt-4,4,name+' COL pointer');keep(col,20,name+' COL');keep(chd,16,name+' CHD');keep(td,8,name+' TypeDescriptor prefix');assert string(td+8)=='.?AV'+name+'@@'
 bases=[]
 for a in struct.unpack('<'+str(count)+'I',keep(bca,count*4,name+' base descriptor pointers')):
  words=struct.unpack('<7I',keep(a,28,'base descriptor'));keep(words[0],8,'base type prefix');bases.append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
 e['rtti_bases'].append(dict(class_name=name,bases=bases))
 keep(vt,0x11c,name+' bounded vtable')
 for off,t in slots.items():assert struct.unpack('<I',raw(vt+off,4))[0]==t
 e['vtables'].append(dict(address=hex(vt),class_name=name,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
assert string(0x101e3654)=='CTriggerSetPatrol'
keep(0x101e4434,4,'next vtable COL pointer (not a TextWindow method)');keep(0x1020220c,20,'next COL boundary')
ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(0x1021a270,16,'CTriggerSetPatrol m_iszPath descriptor'))
e['save_tables'].append(dict(address='0x1021a270',class_name='CTriggerSetPatrol',fields=[dict(record_va='0x1021a270',type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags)]))
keep(0x1000e220,3,'inherited CBaseEntity no-op Spawn; support only')
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('trigger_startpatrol',0x10115fb0),('trigger_textwindow',0x10115fe0)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
# Bounded cross-module message bridge. These supports add no primary REVIEW.
keep(0x100e62ef,30,'TextWindow registration slice');assert string(0x101dac98)=='TextWindow'
CB=Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/client.dll');cb=CB.read_bytes();assert sha(cb)=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
cp=pe_metadata(cb);cbase=int(cp['image_base'],16)
def craw(a,n):
 for sec in cp['sections']:
  d=a-cbase-int(sec['rva'],16)
  if 0<=d and d+n<=sec['raw_size']:return cb[sec['raw_offset']+d:sec['raw_offset']+d+n]
 raise ValueError(hex(a))
c=dict(binary=CB.as_posix(),sha256=sha(cb),sources=[],ranges=[],raw=[],limits='Bounded bridge support only; no new client coverage, no full UI/SEH recovery')
for lo,hi,label in [(0x1006d173,0x1006d183,'hook slice'),(0x1006ebc0,0x1006ebe1,'callback wrapper'),(0x100a9e80,0x100a9f8e,'ordinary decoder without SEH cleanup')]:
 p=O/f'client-{lo:08x}.asm';asm=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel',f'--start-address={lo:#x}',f'--stop-address={hi:#x}',str(CB)],text=True);p.write_text(asm,encoding='utf8',newline='\n');pos=lo
 for line in asm.splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and craw(at,len(code))==code;pos+=len(code)
 assert pos==hi
 c['ranges'].append(dict(start=hex(lo),end_exclusive=hex(hi),label=label,**ref(p),binary_range_sha256=sha(craw(lo,hi-lo))))
assert craw(0x1014e91c,11)==b'TextWindow\0'
c['raw'].append(dict(address='0x1014e91c',bytes_hex=craw(0x1014e91c,11).hex(),label='TextWindow client hook literal'))
e['client_support']=c
paths=['analysis/full-reverse-pass264-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/saverestore.h','analysis/server-queue-b/contract-extra.md','analysis/server-toggle-persistence/contract.md','analysis/server-serializer/contract.md','analysis/server-targets/contract.md','analysis/server-parent-tree/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-monster-attack-policy/contract.md','analysis/server-monster-route-execution/contract.md','analysis/network/usermessage-registry.md','analysis/network/usermessage-registry.json','analysis/network/playsfx-client-contract.md','analysis/graphics/studio-custom-protocol.md','decompiled/server/partial-pass/functions/0x100e5fc0.c','decompiled/client/captures/graphics-client-first/005-pseudocode.c','analysis/server-staticdecal-lifecycle/native_vm.py','analysis/server-customdecal-senders/native_vm.py']
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(R/q['path'])for q in c['ranges']]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-save.md','audit-use.md','audit-bridge.md','fixtures_use.py','fixtures_use.md','fixtures_save.py','fixtures_save.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 12 full patrol/textwindow bodies (714 bytes), RTTI/vtables/exports, saved path; static only')
