"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10107b90': [[269515664, 269515756]], '10107bf0': [[269515760, 269515852]], '101085b0': [[269518256, 269518348]], '10109510': [[269522192, 269522389]], '1010c4e0': [[269534432, 269534749]], '1010d250': [[269537872, 269538387]], '1010ed60': [[269544800, 269544833]], '1010f5b0': [[269546928, 269546977]], '1010f5f0': [[269546992, 269547041]], '1010f830': [[269547568, 269547617]], '1010fcd0': [[269548752, 269548847]], '1010fd30': [[269548848, 269548943]], '10110090': [[269549712, 269549807]], '10111c20': [[269556768, 269559581]], '10113920': [[269564192, 269564359]], '10114a20': [[269568544, 269571182]], '10115d40': [[269573440, 269573445]], '10115d50': [[269573456, 269573461]], '10115f10': [[269573904, 269573909]]}
THUNKS={'10115d40':0x10107b90,'10115d50':0x10047fd0,'10115f10':0x101085b0}
def verify():
 e=read(P/'evidence.json');b=Path(e['binary']).read_bytes()
 digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 assert e['sha256']==sha(b)==digest and e['target_executed'] is False
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 machine,count=struct.unpack_from('<HH',b,nt+4);assert machine==0x14c
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(count)]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in e['source_c']+e['support_documents']+e['ranges']:
  assert sha((R/q['path']).read_bytes())==q['sha256'],q['path']
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==19 and len(e['ranges'])==19
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==7403
 required_support={'analysis/full-reverse-pass269-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-handles/contract.md','analysis/server-targets/contract.md','analysis/server-map-callback-links/contract.md','analysis/server-parent-tree/contract.md','analysis/server-queue-b/contract-parent.md','analysis/server-calculation-resolvers/contract.md','analysis/server-teleport-gravity/contract.md','analysis/server-calc-velocity-polar/contract.md','analysis/server-serializer/contract.md','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-manager.md','audit-manager.json','audit-trigger-motion.md','audit-trigger-motion.json','audit-keyvalue.md','fixtures_trigger_motion.py','fixtures_trigger_motion.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(19)]}
 assert required_support <= {q['path']for q in e['support_documents']}
 assert sha((R/'analysis/server-customdecal-senders/native_vm.py').read_bytes())=='7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6'
 ins={};rows=0
 expected=[(a,lo,hi)for a,rs in PRIMARY.items()for lo,hi in rs]
 for q,(a,lo,end) in zip(e['ranges'],expected):
  assert(q['entry'],q['start'],q['end_exclusive'])==('0x'+a,hex(lo),hex(end))
  assert q['binary_range_sha256']==sha(raw(lo,end-lo));pos=lo
  for line in (R/q['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and raw(at,len(code))==code;pos+=len(code);rows+=1
   fields=line.split('\t')
   if len(fields)>=3 and re.fullmatch('[0-9a-f]{8}:',fields[0]):ins[int(fields[0][:-1],16)]=' '.join(fields[2].split())
  assert pos==end
 for q in e['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 index=read(R/'decompiled/server/partial-pass/index.json');assert index['target_sha256']==digest
 d=P/'rea';assert read(d/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=read(d/'request.json');assert request['sha256']==digest and request['target_executed'] is False
 assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in PRIMARY]
 records=read(d/'evidence.json')['records'];assert len(records)==19
 for i,(a,rs) in enumerate(PRIMARY.items()):
  q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
  assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
  assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
  info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
  assert body['ranges']==[dict(start=hex(lo),end=hex(hi-1))for lo,hi in rs]
  assert body['available'] and body['contains_entry'] and body['non_contiguous']==(len(rs)>1)
  assert body['total_bytes']==sum(hi-lo for lo,hi in rs) and body['span_bytes']==rs[-1][1]-rs[0][0]
  prev=next(x for x in index['functions']if x['address']=='0x'+a);c=e['source_c'][i]
  assert c['entry']==prev['address'] and c['sha256']==prev['sha256'] and prev['body']['ranges']==body['ranges']
  assert c['path']==f'decompiled/server/partial-pass/functions/0x{a}.c' and c['primary'] is True
  if a in THUNKS:assert info['classification']['thunk'] and info['classification']['thunk_target']==hex(THUNKS[a])
 # Independently decode all direct transfers and ensure internal destinations are instruction starts.
 calls=[];branches=[]
 for at,text in ins.items():
  op=raw(at,1)[0];target=None
  if op in [0xe8,0xe9]:target=at+5+struct.unpack('<i',raw(at+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:target=at+2+struct.unpack('<b',raw(at+1,1))[0]
  elif op==0x0f and 0x80<=raw(at+1,1)[0]<=0x8f:target=at+6+struct.unpack('<i',raw(at+2,4))[0]
  if target is not None:
   assert text.endswith(hex(target)),(hex(at),text,hex(target))
   (calls if op==0xe8 else branches).append((at,target))
   for a,lo,end in expected:
    if lo<=target<end:assert target in ins
 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 specs=[
  ('CMotionManager',0x101e3ad4,0x10201fe8,0x1021fce4,0x10201ffc,0x1020200c,{0x34:0x1010c4e0,0x38:0x1010fcd0,0x3c:0x1010f5b0,0x48:0x1010ed60,0xe8:0x10113920}),
  ('CMotionThread',0x101e38b0,0x10201f98,0x1021fcc8,0x10201fac,0x10201fbc,{0x38:0x1010fd30,0x3c:0x1010f5f0,0xe0:0x10111c20}),
  ('CTriggerMotion',0x101e366c,0x10201f48,0x1021fca8,0x10201f5c,0x10201f6c,{0x34:0x1010d250,0x38:0x10110090,0x3c:0x1010f830,0xe8:0x10114a20})]
 assert len(e['rtti_bases'])==len(e['vtables'])==3
 for i,(name,vt,col,td,chd,bca,slots)in enumerate(specs):
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,3,bca)
  bases=[name,'CPointEntity','CBaseEntity']
  for j,base_name in enumerate(bases):
   bcd=u32(bca+4*j);bt=u32(bcd);literal=('.?AV'+base_name+'@@').encode()+b'\0'
   assert raw(bt+8,len(literal))==literal
   assert e['rtti_bases'][i]['bases'][j]==dict(address=hex(bcd),name=literal[:-1].decode(),type_descriptor=hex(bt))
  assert e['rtti_bases'][i]['class_name']==name and len(e['rtti_bases'][i]['bases'])==3
  assert {off:u32(vt+off)for off in range(0,0x11c,4)if u32(vt+off)!=u32(0x101a249c+off)}==slots
  assert e['vtables'][i]==dict(address=hex(vt),class_name=name,parent='0x101a249c',size=0x11c,slots=[dict(offset=hex(o),target=hex(t))for o,t in slots.items()])
  assert raw(vt+0x11c,len(name)+1)==name.encode()+b'\0'
  # Main Activate remains inherited. The own manager slot48 is the post-Activate hook.
  assert u32(vt+0x44)==0x10017250
 common=[(1,'m_iszPosition',0xdc),(10,'m_iPosMode',0xe0)]
 facing=[(1,'m_iszFacing',0xe4),(10,'m_iFaceMode',0xe8)]
 tables=[('CMotionManager',0x1021a360,common+facing),('CMotionThread',0x1021a300,common+facing+[(4,'m_hLocus',0xec),(4,'m_hTarget',0xf4)]),('CTriggerMotion',0x1021a280,common+[(1,'m_iszAngles',0xe4),(10,'m_iAngMode',0xe8),(1,'m_iszVelocity',0xec),(10,'m_iVelMode',0xf0),(1,'m_iszAVelocity',0xf4),(10,'m_iAVelMode',0xf8)])]
 assert [(q['class_name'],q['address'],len(q['fields']))for q in e['save_tables']]==[(n,hex(a),len(fs))for n,a,fs in tables]
 assert struct.unpack('<18I',raw(0x1021b140,72))==(4,4,4,4,4,4,4,12,12,4,4,4,4,2,1,4,4,4)
 for table,(name,a,fields)in zip(e['save_tables'],tables):
  for i,(ty,nm,off)in enumerate(fields):
   addr=a+16*i;t,np,o,n,flags=struct.unpack('<IIIhH',raw(addr,16))
   assert(t,o,n,flags)==(ty,off,1,0) and raw(np,len(nm)+1)==nm.encode()+b'\0'
   assert table['fields'][i]==dict(record_va=hex(addr),type_id=ty,name=nm,offset=hex(off),count=1,flags=0)
 assert [(q['address'],q['name'],q['offset'])for q in e['native_descriptors']]==[('0x1021af40','target','0x1cc'),('0x1021af50','targetname','0x1d0')]
 for q in e['native_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['address'],16),16))
  assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags'])==(1,int(q['offset'],16),1,1)
  assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 expectedexports=[('motion_manager',0x10115d40,717),('motion_thread',0x10115d50,718),('trigger_motion',0x10115f10,787)]
 assert len(e['exports'])==3
 for ex,(name,target,ordinal)in zip(e['exports'],expectedexports):
  assert ex['name']==name and ex['target']==hex(target) and ex['ordinal']==ordinal
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ordinal
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 for a,t in e['literals'].items():assert raw(int(a,16),len(t.encode())+1)==t.encode()+b'\0'
 switches={0x10112720:[0x10111ce0,0x10111e0c,0x10111f10,0x10111fbb,0x101120cc],0x10112734:[0x1011223e,0x1011232d,0x10112462,0x101125da],0x10115470:[0x10114ee3,0x10114f6a,0x10115014,0x1011514b]}
 for a,targets in switches.items():
  assert list(struct.unpack('<'+'I'*len(targets),raw(a,4*len(targets))))==targets
  assert all(t in ins for t in targets) and a not in ins
  assert any(q['address']==hex(a)and q['bytes_hex']==raw(a,4*len(targets)).hex()for q in e['raw'])
 assert raw(0x101a13e0,16)==struct.pack('<4I',*[0x80000000]*4)
 points={
  0x10109555:'call 0x10107bf0',0x10109561:'je 0x101095ce',0x10109566:'lea ecx,[esi+0xec]',0x1010956c:'call 0x10017740',0x10109572:'lea ecx,[esi+0xf4]',0x10109578:'call 0x10017740',0x10109586:'mov DWORD PTR [esi+0xdc],eax',0x10109592:'mov DWORD PTR [esi+0xe0],eax',0x1010959e:'mov DWORD PTR [esi+0xe4],eax',0x101095aa:'mov DWORD PTR [esi+0xe8],eax',0x101095c1:'mov DWORD PTR [ecx+0x1a4],eax',0x101095cb:'call DWORD PTR [eax+0x8]',0x101095d2:'ret 0x8',
  0x1010ed63:'cmp DWORD PTR [eax+0x1d0],0x0',0x1010ed6a:'jne 0x1010ed80',0x1010ed76:'push 0x1',0x1010ed78:'push ecx',0x1010ed79:'push ecx',0x1010ed7a:'call DWORD PTR [eax+0xe8]',
  0x10113929:'mov ecx,DWORD PTR [eax+0x1cc]',0x10113931:'je 0x101139c2',0x1011394d:'call 0x10118500',0x10113980:'push 0x4',0x10113982:'call DWORD PTR ds:0x1022303c',0x1011398f:'ret 0x10',0x10113996:'call 0x10109510',0x101139b2:'call 0x10118500',0x101139c4:'ret 0x10',
  0x10111c39:'call 0x10017780',0x10111c4e:'call 0x10017780',0x10111c67:'call DWORD PTR [eax+0x8]',0x10111cd0:'cmp eax,0x4',0x10111cd9:'jmp DWORD PTR [eax*4+0x10112720]',0x10111d71:'call 0x100b8110',0x10111d81:'call 0x100c4550',0x10111dfd:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x10111e97:'call 0x100b8240',0x10111fa1:'call 0x100b8240',0x10111fb1:'call 0x100c4ed0',0x10112046:'call 0x100b8240',0x101120c2:'call 0x100c4ed0',0x1011216a:'call 0x100b8110',0x101121a5:'call 0x100c4ed0',0x1011222e:'cmp eax,0x3',0x10112237:'jmp DWORD PTR [eax*4+0x10112734]',0x10112288:'call 0x10108b60',0x101122ff:'call 0x1011a8d0',0x10112377:'call 0x10108b60',0x101123f0:'call 0x1011a8d0',0x10112474:'call 0x1011a590',0x1011255d:'call 0x100c48e0',0x101125ec:'call 0x1011a590',0x10112688:'call 0x100c4b90',0x10112713:'call DWORD PTR [eax+0x8]',
  0x10114a47:'call 0x10118500',0x10114b2d:'call 0x100b8240',0x10114bce:'call 0x100b8110',0x10114c36:'and DWORD PTR [eax+0x1a8],0xfffffdff',0x10114c82:'call 0x1011a590',0x10114d1b:'add eax,DWORD PTR [edi+0xec]',0x10114d2b:'call 0x100b8240',0x10114d99:'call 0x1011a8d0',0x10114ed3:'cmp eax,0x3',0x10114edc:'jmp DWORD PTR [eax*4+0x10115470]',0x1011509e:'call 0x10119320',0x10115121:'ucomisd xmm1,xmm0',0x10115125:'ja 0x1011512d',0x10115127:'sqrtsd xmm0,xmm0',0x1011512d:'call 0x1016be90',0x101151b3:'call 0x10119320',0x10115232:'ucomisd xmm1,xmm0',0x10115236:'ja 0x1011523e',0x10115238:'sqrtsd xmm0,xmm0',0x1011523e:'call 0x1016be90',0x1011528b:'xorps xmm0,XMMWORD PTR ds:0x101a13e0',0x10115311:'call 0x1011a590',0x101153b3:'call 0x1011a590',0x1011546b:'ret 0x10'
 }
 # Repeated wrapper layouts are checked at independent fixed offsets, with own size/vptr/tables.
 for a,size,vt in [(0x10107b90,0xec,0x101e3ad4),(0x10107bf0,0xfc,0x101e38b0),(0x101085b0,0xfc,0x101e366c)]:
  points.update({a+0xe:'call DWORD PTR ds:0x10222f9c',a+0x21:'mov ecx,DWORD PTR [esi+0x20c]',a+0x30:f'jne {hex(a+0x59)}',a+0x32:f'push {hex(size)}',a+0x38:'call DWORD PTR ds:0x10223044',a+0x48:f'mov DWORD PTR [eax],{hex(vt)}',a+0x4e:'mov DWORD PTR [eax+0x4],esi',a+0x53:'ret',a+0x54:'xor eax,eax',a+0x56:'mov DWORD PTR [eax+0x4],esi',a+0x5b:'ret'})
 for a,table,count,block in [(0x1010f5b0,0x1021a360,4,0x101e3bf0),(0x1010f5f0,0x1021a300,6,0x101e39cc),(0x1010f830,0x1021a280,8,0x101e3788)]:
  points.update({a+9:'call 0x10017f30',a+0x17:'mov ecx,DWORD PTR [ebp+0x8]',a+0x1a:f'push {hex(count)}',a+0x1c:f'push {hex(table)}',a+0x22:f'push {hex(block)}',a+0x27:'call 0x10117010',a+0x2e:'ret 0x4'})
 for a,table,count,block in [(0x1010fcd0,0x1021a360,4,0x101e3bf0),(0x1010fd30,0x1021a300,6,0x101e39cc),(0x10110090,0x1021a280,8,0x101e3788)]:
  points.update({a+0xb:'call 0x10018000',a+0x22:f'push {hex(count)}',a+0x24:f'push {hex(table)}',a+0x36:f'push {hex(block)}',a+0x41:'mov ecx,edi',a+0x44:'call 0x1011adc0',a+0x4f:'add eax,DWORD PTR [ecx]',a+0x51:'mov ecx,edi',a+0x54:'call 0x1011adc0'})
 for a,t in THUNKS.items():points[int(a,16)]='jmp '+hex(t)
 for a,off in [(0x1010c52a,0xdc),(0x1010c579,0xe0),(0x1010c5c9,0xe4),(0x1010c5fa,0xe8),(0x1010d29a,0xdc),(0x1010d2e9,0xe0),(0x1010d339,0xe4),(0x1010d36a,0xe8),(0x1010d39c,0xec),(0x1010d3cd,0xf0),(0x1010d3ff,0xf4),(0x1010d430,0xf8)]:points[a]=f'mov DWORD PTR [edi+{hex(off)}],eax';points[a+6]='mov DWORD PTR [esi+0xc],0x1'
 points[0x1010c611]='call 0x1000dba0';points[0x1010d447]='call 0x1000dba0'
 for a,t in points.items():assert ins[a]==t,(hex(a),ins.get(a),t)
 # Audit sidecars have independent native/source pins; do not treat their prose as executable proof.
 lifecycle=read(P/'audit-lifecycle.json');assert lifecycle['sha256']==digest and lifecycle['target_executed'] is False
 assert len(lifecycle['primary'])==12 and lifecycle['primary_byte_count']==723 and len(lifecycle['raw_records'])==90
 for q in lifecycle['raw_records']:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),q['size'])==code and sha(code)==q['sha256']
 for q in lifecycle['primary']:
  assert sha((R/q['source']).read_bytes())==q['source_sha256']
  assert q['ranges']==[dict(start=hex(lo),end_exclusive=hex(hi))for lo,hi in PRIMARY[q['address'][2:]]]
 manager=read(P/'audit-manager.json');assert manager['binary_sha256']==digest and manager['target_executed'] is False
 assert manager['primary_bodies']==4 and manager['primary_bytes']==3210 and len(manager['ranges'])==4
 for q in manager['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex'])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['bytes']
  assert sha((R/q['source']).read_bytes())==q['source_sha256'] and PRIMARY[q['entry'][2:]]==[[a,end]]
 for q in manager['dependencies']:assert sha((R/q['path']).read_bytes())==q['sha256']
 for q in manager['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 trigger=read(P/'audit-trigger-motion.json');assert trigger['binary_sha256']==digest and trigger['entry']=='0x10114a20' and trigger['end_exclusive']=='0x1011546e' and trigger['size']==2638
 code=bytes.fromhex(trigger['raw_hex']);assert raw(0x10114a20,2638)==code and sha(code)==trigger['native_sha256']
 assert sha((R/trigger['canonical_C']).read_bytes())==trigger['C_sha256']
 assert len(trigger['instructions'])==trigger['instruction_count']==659
 for q in trigger['instructions']:assert ins[int(q['address'],16)]==q['instruction']
 for q in trigger['literals']+[trigger['padding'],trigger['jump_table'],trigger['sign_mask']]:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),len(code))==code
 result=subprocess.run([sys.executable,'-X','utf8',str(P/'fixtures_trigger_motion.py')],capture_output=True,text=True,encoding='utf8')
 assert result.returncode==0,(result.stdout,result.stderr);fixture=json.loads(result.stdout)
 assert fixture['result']=='PASS' and fixture['cases']==379 and fixture['steps']==75697 and fixture['covered_instructions']==657
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==19
 return dict(result='PASS',target_executed=False,primary_bodies=19,existing_source_c=19,new_c=0,primary_ranges=19,primary_bytes=7403,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=19,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),vtable_slots=213,save_fields=18,jump_tables=3,native_subset_fixture=fixture,limits='19 complete static bodies. TriggerMotion native-subset fixtures use explicit external mocks and cover657/659 instructions; the two exceptional CRT square-root calls remain static only. Manager/worker lifecycle and parsing are statically audited, not instruction-executed. No original DLL/game execution, source reconstruction or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
