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
primary={'10108670': [[269518448, 269518540]], '10109a20': [[269523488, 269524022]], '1010b600': [[269530624, 269530660]], '1010ea50': [[269544016, 269544031]], '10110f80': [[269553536, 269553651]], '101129a0': [[269560224, 269560468]], '10115b30': [[269572912, 269573163], [269573168, 269573245]], '10115f60': [[269573984, 269573989]]}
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
keep(0x101a3478,0x11c,'CBaseDelay reference vtable')
name='CTriggerOnSight';vt=0x101e2f58;col=0x10201d38;td=0x1021fbe8;chd=0x10201d4c;bca=0x10201d5c
keep(vt-4,4,'COL pointer');keep(col,20,'COL');keep(chd,16,'CHD');keep(td,8,'type prefix');assert string(td+8)=='.?AV'+name+'@@'
bases=[]
for a in struct.unpack('<3I',keep(bca,12,'base descriptor pointers')):
 words=struct.unpack('<7I',keep(a,28,'base descriptor'));keep(words[0],8,'base type prefix');bases.append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
e['rtti_bases'].append(dict(class_name=name,bases=bases))
keep(vt,0x11c,'bounded vtable');slots={0x2c:0x10110f80,0x40:0x1010ea50,0x5c:0x1010b600,0xe0:0x101129a0}
for off,t in slots.items():assert struct.unpack('<I',raw(vt+off,4))[0]==t
e['vtables'].append(dict(address=hex(vt),class_name=name,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
for a in [0x101e3074,0x101a2130]:string(a)
for a,n,label in [(0x101a1370,4,'float zero'),(0x101a1390,4,'float one'),(0x101a13cc,4,'float360'),(0x101a13d0,4,'float-1'),(0x101a1dd8,4,'float half'),(0x101a13a0,8,'double pi'),(0x101a13a8,8,'double180'),(0x10115c2b,5,'selector alignment gap excluded from function')]:keep(a,n,label)
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('trigger_onsight',0x10115f60)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
# Original ENTVARS field names, authoritative over potentially different SDK layouts.
e['entvars_descriptors']=[]
for addr,label,offset in [(0x1021adc0,'health',0x164),(0x1021add0,'frags',0x168),(0x1021aee0,'max_health',0x1b4),(0x1021aea0,'spawnflags',0x1a4),(0x1021af40,'target',0x1cc),(0x1021afc0,'noise',0x1ec),(0x1021afd0,'noise1',0x1f0)]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(addr,16,'ENTVARS '+label));assert off==offset and string(nm)==label
 e['entvars_descriptors'].append(dict(address=hex(addr),type_id=ty,name=label,offset=hex(off),count=n,flags=flags))
paths=['analysis/full-reverse-pass265-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','analysis/server-targets/contract.md','analysis/server-client-effects/contract.md','analysis/server-calc-position/contract.md','analysis/server-pm-foundation/contract.md','analysis/server-event-effects/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-entity-predicates/contract.md','analysis/server-customdecal-senders/native_vm.py']
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-control.md','audit-visibility.md','audit-selector.md','fixtures_control.py','fixtures_visibility.py','fixtures_selector.py','fixtures_control.md','fixtures_visibility.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured8 full OnSight bodies in9ranges (1369bytes), RTTI/vtable/export; static only')
