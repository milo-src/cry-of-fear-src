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
primary={'10108070':0x101080cc,'101080d0':0x1010812c,'1010ce90':0x1010cef8,'1010cf00':0x1010cf68,'1010ea00':0x1010ea0f,'1010ea10':0x1010ea1f,'1010f770':0x1010f7a1,'1010f7b0':0x1010f7e1,'1010ff70':0x1010ffcf,'1010ffd0':0x1011002f,'10110c20':0x10110c23,'10114680':0x1011475a,'10114760':0x101147d3,'10115e30':0x10115e35,'10115e40':0x10115e45}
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
keep(0x101a3478,0x11c,'CBaseDelay vtable for exact override comparison')
classes=[('CTriggerChangeTarget',0x101e3c68,0x10202038,0x1021fd04,0x1020204c,0x1020205c,0x1021a3a0,{0x2c:0x10110c20,0x34:0x1010ce90,0x38:0x1010ff70,0x3c:0x1010f770,0x40:0x1010ea00,0xe8:0x10114680}),('CTriggerChangeValue',0x101e3dd0,0x10202088,0x1021fd28,0x1020209c,0x102020ac,0x1021a3b0,{0x34:0x1010cf00,0x38:0x1010ffd0,0x3c:0x1010f7b0,0x40:0x1010ea10,0xe8:0x10114760})]
for name,vt,col,td,chd,bca,table,slots in classes:
 keep(vt-4,4,name+' COL pointer');keep(col,20,name+' COL');keep(chd,16,name+' CHD');keep(td,8,name+' TypeDescriptor prefix');assert string(td+8)=='.?AV'+name+'@@'
 bases=[]
 for a in struct.unpack('<3I',keep(bca,12,name+' base descriptor pointers')):
  words=struct.unpack('<7I',keep(a,28,'base descriptor'));keep(words[0],8,'base type prefix');bases.append(dict(address=hex(a),name=string(words[0]+8),type_descriptor=hex(words[0])))
 e['rtti_bases'].append(dict(class_name=name,bases=bases))
 keep(vt,0x11c,name+' bounded vtable');assert string(vt+0x11c)==name
 for off,t in slots.items():assert struct.unpack('<I',raw(vt+off,4))[0]==t
 e['vtables'].append(dict(address=hex(vt),class_name=name,slots=[dict(offset=hex(off),target=hex(t))for off,t in slots.items()]))
 ty,nm,off,n,flags=struct.unpack('<IIIhH',keep(table,16,name+' persistence field'))
 e['save_tables'].append(dict(address=hex(table),class_name=name,fields=[dict(record_va=hex(table),type_id=ty,name=string(nm),offset=hex(off),count=n,flags=flags)]))
for a in [0x101a2d8c,0x101e3d9c]:string(a)
keep(0x10211760,16,'CBaseEntity m_pGoalEnt descriptor');assert string(0x101a5e24)=='m_pGoalEnt'
keep(0x1000e220,3,'inherited CBaseEntity no-op Spawn; support only')
nt=struct.unpack_from('<I',b,60)[0];directory=base+struct.unpack_from('<I',b,nt+24+96)[0]
ed=struct.unpack('<IIHHIIIIIII',keep(directory,40,'PE export directory'))
e['exports']=[]
for name,target in [('trigger_changetarget',0x10115e30),('trigger_changevalue',0x10115e40)]:
 for i in range(ed[7]):
  nm=base+struct.unpack('<I',raw(base+ed[9]+4*i,4))[0]
  if raw(nm,len(name)+1)==name.encode()+b'\0':
   ordinal=struct.unpack('<H',keep(base+ed[10]+2*i,2,'export ordinal index'))[0]
   keep(base+ed[9]+4*i,4,'export name pointer');found=base+struct.unpack('<I',keep(base+ed[8]+4*ordinal,4,'export target RVA'))[0]
   assert found==target;e['exports'].append(dict(name=string(nm),target=hex(found),ordinal_index=ordinal,ordinal=ed[5]+ordinal,name_index=i));break
 else:raise AssertionError('export missing '+name)
paths=['analysis/full-reverse-pass263-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','external/hlsdk-portable/engine/progdefs.h','external/hlsdk-portable/dlls/cbase.h','external/hlsdk-portable/dlls/saverestore.h','analysis/server-queue-b/contract-extra.md','analysis/server-toggle-persistence/contract.md','analysis/server-serializer/contract.md','analysis/server-targets/contract.md','analysis/server-parent-tree/contract.md','analysis/server-parent-tree/evidence.json','analysis/server-visibility-policy/contract.md','analysis/server-monster-attack-policy/contract.md','analysis/server-entity-predicates/contract.md','analysis/server-staticdecal-lifecycle/native_vm.py','analysis/server-customdecal-senders/native_vm.py']
e['support_documents']=[ref(R/p)for p in paths]+[ref(p)for p in sorted((O/'rea').glob('*.json'))]
e['support_documents'] += [ref(O/n)for n in ['audit-lifecycle.md','audit-save.md','audit-use.md','fixtures_use.py','fixtures_use.md','fixtures_save.py','fixtures_save.md']]
(O/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured 15 full trigger-change bodies (1056 bytes), both RTTI/vtables/exports, two saved fields; static only')
