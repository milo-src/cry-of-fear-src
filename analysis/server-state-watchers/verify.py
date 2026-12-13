"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10107dd0': [[269516240, 269516332]], '10108af0': [[269519600, 269519692]], '1010a930': [[269527344, 269527673]], '1010b5b0': [[269530544, 269530566]], '1010b5d0': [[269530576, 269530591]], '1010b630': [[269530672, 269530688]], '1010c9c0': [[269535680, 269536062]], '1010e9d0': [[269543888, 269543903]], '1010ea90': [[269544080, 269544095]], '1010f6b0': [[269547184, 269547233]], '1010fe50': [[269549136, 269549231]], '10110ab0': [[269552304, 269552343]], '10111240': [[269554240, 269554267]], '10112750': [[269559632, 269559799]], '10112dd0': [[269561296, 269561685]], '10115d70': [[269573488, 269573493]], '10116000': [[269574144, 269574149]], '10116010': [[269574160, 269574165]]}
THUNKS={'10115d70':0x10107dd0,'10116000':0x10107dd0,'10116010':0x10108af0}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==18 and len(e['ranges'])==18
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==1759
 required_support={'analysis/full-reverse-pass270-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-targets/contract.md','analysis/server-map-callback-links/contract.md','analysis/server-queue-b/contract-extra.md','analysis/server-save-dispatch/contract.md','analysis/server-toggle-persistence/contract.md','analysis/server-serializer/contract.md','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-state.md','audit-state.json','audit-count.md','audit-count.json','fixtures_state.py','fixtures_state.md','fixtures_count.py','fixtures_count.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(18)]}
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
 records=read(d/'evidence.json')['records'];assert len(records)==18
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
  ('CStateWatcher',0x101e0db0,0x102014f8,0x1021f918,0x1020150c,0x1020151c,{0x2c:0x10110ab0,0x34:0x1010c9c0,0x38:0x1010fe50,0x3c:0x1010f6b0,0x40:0x1010e9d0,0x58:0x1010b5b0,0x5c:0x1010b5d0,0xe0:0x10112750}),
  ('CWatcherCount',0x101e0f5c,0x10201550,0x1021f934,0x10201564,0x10201574,{0x2c:0x10111240,0x40:0x1010ea90,0x5c:0x1010b630,0xe0:0x10112dd0})]
 assert len(e['rtti_bases'])==len(e['vtables'])==2
 assert u32(0x101a36b8)==0x101f865c and u32(0x101f865c+12)==0x1021c6a4
 assert raw(0x1021c6ac,18)==b'.?AVCBaseToggle@@\0'
 for i,(name,vt,col,td,chd,bca,slots)in enumerate(specs):
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,5,bca)
  bases=[name,'CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity']
  for j,base_name in enumerate(bases):
   bcd=u32(bca+4*j);bt=u32(bcd);literal=('.?AV'+base_name+'@@').encode()+b'\0'
   assert raw(bt+8,len(literal))==literal
   assert struct.unpack('<6I',raw(bcd,24))[1:]==(4-j,0,0xffffffff,0,0x40)
   assert e['rtti_bases'][i]['bases'][j]==dict(address=hex(bcd),name=literal[:-1].decode(),type_descriptor=hex(bt))
  assert e['rtti_bases'][i]['class_name']==name and len(e['rtti_bases'][i]['bases'])==5
  assert {off:u32(vt+off)for off in range(0,0x120,4)if u32(vt+off)!=u32(0x101a36bc+off)}==slots
  assert e['vtables'][i]==dict(address=hex(vt),class_name=name,parent='0x101a36bc',size=0x120,slots=[dict(offset=hex(o),target=hex(t))for o,t in slots.items()])
 assert raw(0x101e0ed0,14)==b'CStateWatcher\0' and u32(0x101e107c)==0x102015a8
 assert [u32(0x101e0f5c+o) for o in (0x34,0x38,0x3c)]==[0x10102480,0x10102b20,0x10102890]
 assert len(e['save_tables'])==1
 table=e['save_tables'][0];assert table['class_name']=='CStateWatcher' and table['address']=='0x10219fc0'
 assert struct.unpack('<18I',raw(0x1021b140,72))==(4,4,4,4,4,4,4,12,12,4,4,4,4,2,1,4,4,4)
 fields=[(10,'m_fLogic',0x180,1),(10,'m_cTargets',0x184,1),(1,'m_iTargetName',0x188,16)]
 assert len(table['fields'])==3
 for i,(ty,nm,off,cnt)in enumerate(fields):
  addr=0x10219fc0+16*i;t,np,o,n,flags=struct.unpack('<IIIhH',raw(addr,16))
  assert(t,o,n,flags)==(ty,off,cnt,0) and raw(np,len(nm)+1)==nm.encode()+b'\0'
  assert table['fields'][i]==dict(record_va=hex(addr),type_id=ty,name=nm,offset=hex(off),count=cnt,flags=0)
 descriptors=[(0x1021add0,'frags',0x168,0,0),(0x1021ae30,'impulse',0x188,10,0),(0x1021af40,'target',0x1cc,1,1),(0x1021af50,'targetname',0x1d0,1,1),(0x1021afc0,'noise',0x1ec,17,0)]
 assert len(e['native_descriptors'])==len(descriptors)
 for q,(addr,name,offset,ty,flags)in zip(e['native_descriptors'],descriptors):
  t,np,o,n,f=struct.unpack('<IIIhH',raw(addr,16))
  assert (t,o,n,f)==(ty,offset,1,flags) and raw(np,len(name)+1)==name.encode()+b'\0'
  assert q==dict(address=hex(addr),type_id=ty,name=name,offset=hex(offset),count=1,flags=flags)
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 expectedexports=[('multi_watcher',0x10115d70,721),('watcher',0x10116000,806),('watcher_count',0x10116010,807)]
 assert len(e['exports'])==3
 for ex,(name,target,ordinal)in zip(e['exports'],expectedexports):
  assert ex['name']==name and ex['target']==hex(target) and ex['ordinal']==ordinal
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ordinal
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 for a,t in e['literals'].items():assert raw(int(a,16),len(t.encode())+1)==t.encode()+b'\0'
 switches={0x1010aa7c:[0x1010a9c0,0x1010a9ce,0x1010a998,0x1010a9ce,0x1010a9dc],0x1010aa90:[0x1010aa45,0x1010aa1a,0x1010aa6e,0x1010a9f0,0x1010aa00],0x1010aaa4:[0x1010aa45,0x1010aa6e,0x1010aa6e,0x1010aa45,0x1010aa53,0x1010aa5e]}
 for a,targets in switches.items():
  assert list(struct.unpack('<'+'I'*len(targets),raw(a,4*len(targets))))==targets
  assert all(t in ins for t in targets) and a not in ins
  assert any(q['address']==hex(a)and q['bytes_hex']==raw(a,4*len(targets)).hex()for q in e['raw'])
 points={
  0x1010a948:'jle 0x1010aa33',0x1010a965:'push DWORD PTR [ebp+0x8]',0x1010a973:'call 0x10118500',0x1010a97f:'je 0x1010aa1a',0x1010a989:'call DWORD PTR [eax+0x5c]',0x1010a991:'jmp DWORD PTR [eax*4+0x1010aa7c]',0x1010a9a4:'not esi',0x1010a9b9:'jmp DWORD PTR [eax*4+0x1010aa90]',0x1010a9df:'test BYTE PTR [eax+0x1a4],0x80',0x1010a9f4:'jne 0x1010aa6e',0x1010aa04:'jne 0x1010aa45',0x1010aa27:'cmp ebx,DWORD PTR [edi+0x184]',0x1010aa2d:'jl 0x1010a960',0x1010aa3e:'jmp DWORD PTR [eax*4+0x1010aaa4]',
  0x10112755:'mov DWORD PTR [esp],0x3dcccccd',0x1011275e:'call DWORD PTR [eax+0x8]',0x1011276e:'and edi,0x200',0x10112774:'call 0x1010a930',0x10112780:'or DWORD PTR [ecx+0x1a4],0x200',0x1011278c:'and DWORD PTR [ecx+0x1a4],0xfffffdff',0x101127ae:'test cl,0x4',0x101127c2:'push 0x3',0x101127c4:'push esi',0x101127c5:'call 0x10102930',0x101127cd:'push 0x0',0x101127d0:'call 0x10102930',0x101127d8:'test cl,0x2',0x101127ec:'push 0x1',0x101127ef:'call 0x10102930',
  0x10112dd5:'mov DWORD PTR [esp],0x3dcccccd',0x10112dde:'call DWORD PTR [eax+0x8]',0x10112df9:'call 0x10118590',0x10112e1d:'call 0x10118590',0x10112e32:'test ecx,0x8000',0x10112e4d:'comiss xmm0,xmm1',0x10112e50:'jbe 0x10112e9f',0x10112e5c:'jge 0x10112e93',0x10112e65:'comiss xmm1,xmm0',0x10112e68:'jb 0x10112e93',0x10112e88:'call 0x10101ff0',0x10112e94:'mov ecx,DWORD PTR [ecx+0x1f0]',0x10112ea2:'jbe 0x10112f40',0x10112eb2:'jl 0x10112ee9',0x10112ebb:'comiss xmm0,xmm1',0x10112ebe:'jbe 0x10112ee9',0x10112ede:'call 0x10101ff0',0x10112eea:'mov ecx,DWORD PTR [ecx+0x1f4]',0x10112ef2:'or ecx,0x8000',0x10112f01:'test BYTE PTR [ecx+0x1a4],0x1',0x10112f11:'jge 0x10112f1b',0x10112f13:'mov ecx,DWORD PTR [ecx+0x1d4]',0x10112f1b:'mov ecx,DWORD PTR [ecx+0x1d8]',0x10112f38:'call 0x10101ff0',0x10112f4c:'movss DWORD PTR [eax+0x168],xmm0'
 }
 for a,size,vt in [(0x10107dd0,0x1c8,0x101e0db0),(0x10108af0,0x180,0x101e0f5c)]:
  points.update({a+0xe:'call DWORD PTR ds:0x10222f9c',a+0x21:'mov ecx,DWORD PTR [esi+0x20c]',a+0x30:f'jne {hex(a+0x59)}',a+0x32:f'push {hex(size)}',a+0x38:'call DWORD PTR ds:0x10223044',a+0x48:f'mov DWORD PTR [eax],{hex(vt)}',a+0x4e:'mov DWORD PTR [eax+0x4],esi',a+0x53:'ret',a+0x54:'xor eax,eax',a+0x56:'mov DWORD PTR [eax+0x4],esi',a+0x5b:'ret'})
 a=0x1010f6b0
 points.update({a+9:'call 0x10102890',a+0x17:'mov ecx,DWORD PTR [ebp+0x8]',a+0x1a:'push 0x3',a+0x1c:'push 0x10219fc0',a+0x22:'push 0x101e0ed0',a+0x27:'call 0x10117010',a+0x2e:'ret 0x4'})
 a=0x1010fe50
 points.update({a+0xb:'call 0x10102b20',a+0x22:'push 0x3',a+0x24:'push 0x10219fc0',a+0x36:'push 0x101e0ed0',a+0x41:'mov ecx,edi',a+0x44:'call 0x1011adc0',a+0x4f:'add eax,DWORD PTR [ecx]',a+0x51:'mov ecx,edi',a+0x54:'call 0x1011adc0'})
 for a,t in THUNKS.items():points[int(a,16)]='jmp '+hex(t)
 points.update({0x1010c9db:'mov edx,0x101dfc58',0x1010ca11:'call 0x1016f5ec',0x1010ca19:'call 0x1013df50',0x1010ca1e:'mov DWORD PTR [esi+0x180],eax',0x1010ca24:'mov DWORD PTR [edi+0xc],0x1',0x1010ca3e:'mov ecx,0x101e0ee0',0x1010ca77:'jge 0x1010ca87',0x1010ca7c:'call DWORD PTR ds:0x10223054',0x1010cab0:'jge 0x1010cafc',0x1010caba:'call 0x1011a760',0x1010cac6:'call DWORD PTR ds:0x10223054',0x1010cacf:'mov ecx,DWORD PTR [esi+0x184]',0x1010cad5:'mov DWORD PTR [esi+ecx*4+0x188],eax',0x1010cadc:'inc DWORD PTR [esi+0x184]',0x1010cae2:'mov DWORD PTR [edi+0xc],0x1',0x1010cb22:'call DWORD PTR ds:0x1022303c',0x1010cb2b:'add esp,0x18',0x1010b5b3:'push DWORD PTR [ebp+0x8]',0x1010b5b6:'call 0x1010a930',0x1010b5bf:'and eax,0x2',0x1010b5c3:'ret 0x4',0x1010b5d0:'push 0x0',0x1010b5d2:'call 0x1010a930',0x1010b5db:'and eax,0x2',0x1010b639:'shr eax,0x8',0x1010b63c:'and eax,0x2',0x10110ab3:'mov DWORD PTR [eax+0x10c],0x0',0x10110ac0:'cmp DWORD PTR [eax+0x1cc],0x0',0x10110acc:'mov DWORD PTR [esp],0x3f000000',0x10110ad3:'call DWORD PTR [eax+0x8]',0x10111244:'mov DWORD PTR [esp],0x3f000000',0x1011124b:'mov DWORD PTR [eax+0x10c],0x0',0x10111257:'call DWORD PTR [eax+0x8]'})
 for a in [0x1010e9d0,0x1010ea90]:points.update({a:'mov ecx,DWORD PTR [ecx+0x14]',a+9:'call DWORD PTR [eax+0x40]',a+12:'xor eax,eax'})
 for a,t in points.items():assert ins[a]==t,(hex(a),ins.get(a),t)
 # Independent audit native bytes and source pins. Prose is a contract, not executable proof.
 lifecycle=read(P/'audit-lifecycle.json');assert lifecycle['sha256']==digest and lifecycle['target_executed'] is False
 assert len(lifecycle['primary'])==7 and lifecycle['primary_byte_count']==343 and len(lifecycle['raw_records'])==62
 audited=set()
 for q in lifecycle['raw_records']:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),q['size'])==code and sha(code)==q['sha256']
 for q in lifecycle['primary']:
  assert sha((R/q['source']).read_bytes())==q['source_sha256'];a=q['address'][2:];audited.add(a)
  assert q['ranges']==[dict(start=hex(lo),end_exclusive=hex(hi))for lo,hi in PRIMARY[a]]
  code=bytes.fromhex(q['native_hex']);assert raw(int(a,16),q['byte_count'])==code and sha(code)==q['native_sha256']
 state=read(P/'audit-state.json');assert state['binary_sha256']==digest and state['target_executed'] is False
 assert state['primary_bodies']==7 and state['primary_bytes']==969 and len(state['ranges'])==7
 for q in state['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex']);audited.add(q['entry'][2:])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['bytes']
  assert sha((R/q['source']).read_bytes())==q['source_sha256'] and PRIMARY[q['entry'][2:]]==[[a,end]]
 for q in state['dependencies']:assert sha((R/q['path']).read_bytes())==q['sha256']
 for q in state['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 q=state['numeric_conversion_support'];code=bytes.fromhex(q['native_hex'])
 assert q['entry']=='0x1013df50' and q['bytes']==124 and q['counted_primary'] is False
 assert raw(0x1013df50,124)==code and sha(code)==q['native_sha256']
 count=read(P/'audit-count.json');assert count['binary_sha256']==digest and len(count['bodies'])==4
 assert sum(q['size']for q in count['bodies'])==447
 for q in count['bodies']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['raw_hex']);audited.add(q['entry'][2:])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['size']
  assert sha((R/q['canonical_C']).read_bytes())==q['C_sha256'] and PRIMARY[q['entry'][2:]]==[[a,end]]
  assert len(q['instructions'])==q['instruction_count']
  for item in q['instructions']:assert ins[int(item['address'],16)]==item['instruction']
 for q in count['support_descriptors']:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),len(code))==code
 assert audited==set(PRIMARY)
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8')
  assert result.returncode==0,(result.stdout,result.stderr);fixture=json.loads(result.stdout)
  assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_count.py','fixtures_state.py'}
 for name,metrics in [('count',(1635,110863,108,132)),('state',(1845,143213,203,203))]:
  f=fixtures['fixtures_'+name+'.py'];assert tuple(f[k] for k in ['cases','steps','covered_instructions','total_instructions'])==metrics
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==18
 return dict(result='PASS',target_executed=False,primary_bodies=18,existing_source_c=18,new_c=0,primary_ranges=18,primary_bytes=1759,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=18,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),vtable_slots=144,save_fields=3,jump_tables=3,native_subset_fixtures=fixtures,limits='18 complete static bodies. Instruction fixtures, where present, have explicit external mocks and bounded arithmetic semantics; consult fixture limits. Numeric parser and engine dependencies do not receive runtime equivalence claims. No original DLL/game execution, source reconstruction or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
