"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'101079b0': [[269515184, 269515276]], '1010eb90': [[269544336, 269544536]], '101107d0': [[269551568, 269551601]], '10115d10': [[269573392, 269573397]]}
THUNKS={'10115d10':0x101079b0}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==4 and len(e['ranges'])==4
 assert sum(hi-lo for rs in PRIMARY.values()for lo,hi in rs)==330
 required_support={'analysis/full-reverse-pass271-verification.json','decompiled/server/partial-pass/index.json','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm','analysis/server-changelevel-lifecycle/contract.md','analysis/server-toggle-persistence/contract.md','analysis/server-client-effects/contract.md','analysis/server-skill-refresh/contract.md','analysis/server-customdecal-senders/native_vm.py'}
 required_support|={(P/n).relative_to(R).as_posix()for n in ['audit-lifecycle.md','audit-lifecycle.json','audit-touch.md','audit-touch.json','audit-clock.md','audit-clock.json','fixtures_touch.py','fixtures_touch.md','fixtures_clock.py','fixtures_clock.md']}
 required_support|={(P/'rea'/n).relative_to(R).as_posix()for n in ['request.json','evidence.json','verification.json']+[f'{i:03d}-procedure_info.json'for i in range(5)]}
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
 assert request['queries']==[dict(name='procedure_info',arguments=dict(procedure='ram:0x'+a))for a in list(PRIMARY)+['10174f1b']]
 records=read(d/'evidence.json')['records'];assert len(records)==5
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
 q=read(P/'rea/004-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info' and q['parameters']['procedure']=='ram:0x10174f1b' and q['subject']['digest']['sha256']==digest
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
 info=q['normalized_result'];assert info['entrypoint']=='0x10174f1b' and info['body']['ranges']==[dict(start='0x10174f1b',end='0x10174f36')] and info['body']['total_bytes']==28
 vt,col,td,chd,bca,parent=0x101e4a84,0x10202398,0x1021fe64,0x102023ac,0x102023bc,0x101e1640
 assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
 assert struct.unpack('<4I',raw(chd,16))==(0,0,6,bca)
 names=['CFuncTimer','CBaseTrigger','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity']
 assert len(e['rtti_bases'])==len(e['vtables'])==1 and e['rtti_bases'][0]['class_name']=='CFuncTimer'
 assert len(e['rtti_bases'][0]['bases'])==6
 for j,name in enumerate(names):
  bcd=u32(bca+4*j);bt=u32(bcd);literal=('.?AV'+name+'@@').encode()+b'\0'
  assert raw(bt+8,len(literal))==literal and struct.unpack('<6I',raw(bcd,24))[1:]==(5-j,0,0xffffffff,0,0x40)
  assert e['rtti_bases'][0]['bases'][j]==dict(address=hex(bcd),name=literal[:-1].decode(),type_descriptor=hex(bt))
 assert u32(parent-4)==0x10201690 and u32(0x10201690+12)==0x1021f9ac
 assert raw(0x1021f9b4,len(b'.?AVCBaseTrigger@@\0'))==b'.?AVCBaseTrigger@@\0'
 assert {o:u32(vt+o)for o in range(0,0x120,4)if u32(vt+o)!=u32(parent+o)}=={0x2c:0x101107d0}
 assert e['vtables'][0]==dict(address=hex(vt),class_name='CFuncTimer',parent=hex(parent),size=0x120,slots=[dict(offset='0x2c',target='0x101107d0')])
 assert [u32(vt+o)for o in [0x34,0x38,0x3c,0xe4]]==[0x10102480,0x10102b20,0x10102890,0x1000e2b0]
 assert e['save_tables']==[] and e['native_descriptors']==[]
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 expectedexports=[('func_timer',0x10115d10,595),('?PlayerTouch@CFuncTimer@@QAEXPAVCBaseEntity@@@Z',0x1010eb90,224)]
 assert len(e['exports'])==2
 for ex,(name,target,ordinal)in zip(e['exports'],expectedexports):
  assert ex['name']==name and ex['target']==hex(target) and ex['ordinal']==ordinal
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ordinal
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 for a,t in e['literals'].items():assert raw(int(a,16),len(t.encode())+1)==t.encode()+b'\0'
 points={0x101107d3:'call 0x1010ba80',0x101107d8:'mov eax,DWORD PTR [esi+0x4]',0x101107db:'add eax,0x8',0x101107de:'mov DWORD PTR [esi+0x7c],0x1010eb90',0x101107e5:'push eax',0x101107e6:'push esi',0x101107e7:'call 0x10119fe0',0x101107ec:'add esp,0x8',0x10115d10:'jmp 0x101079b0',0x1010ebac:'je 0x1010ec46',0x1010ebb6:'call DWORD PTR [eax+0xd0]',0x1010ebbe:'je 0x1010ec46',0x1010ebc8:'call 0x10174f1b',0x1010ebcd:'mov eax,DWORD PTR [edi+0x4]',0x1010ebd3:'cmp DWORD PTR [eax+0x248],0x0',0x1010ebe4:'jne 0x1010ec0d',0x1010ebe6:'push 0x101e4ba4',0x1010ebec:'call 0x1001f160',0x1010ebf1:'push 0x0',0x1010ebf3:'push 0x2',0x1010ebfc:'push esi',0x1010ebfd:'call 0x10119810',0x1010ec06:'push 0x101e4bcc',0x1010ec0d:'push 0x101e4be0',0x1010ec13:'call 0x1001f160',0x1010ec24:'call 0x10119810',0x1010ec2d:'push 0x101e4c08',0x1010ec32:'push 0x1',0x1010ec34:'call DWORD PTR ds:0x1022303c',0x1010ec3a:'add esp,0x28',0x1010ec3d:'push edi',0x1010ec3e:'call 0x10119900',0x1010ec43:'add esp,0x4',0x1010ec4d:'call 0x1013dbb3',0x1010ec55:'ret 0x4'}
 a=0x101079b0
 points.update({a+0xe:'call DWORD PTR ds:0x10222f9c',a+0x21:'mov ecx,DWORD PTR [esi+0x20c]',a+0x30:f'jne {hex(a+0x59)}',a+0x32:'push 0x180',a+0x38:'call DWORD PTR ds:0x10223044',a+0x48:'mov DWORD PTR [eax],0x101e4a84',a+0x4e:'mov DWORD PTR [eax+0x4],esi',a+0x53:'ret',a+0x54:'xor eax,eax',a+0x56:'mov DWORD PTR [eax+0x4],esi',a+0x5b:'ret'})
 for a,t in points.items():assert ins[a]==t,(hex(a),ins.get(a),t)
 lifecycle=read(P/'audit-lifecycle.json');assert lifecycle['sha256']==digest and lifecycle['target_executed'] is False
 for q in lifecycle['support_bodies']:assert sha((R/q['source']).read_bytes())==q['source_sha256']
 for q in lifecycle['descriptors_support']:
  a=int(q['descriptor'],16);ty,np,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  assert (ty,np,off,n,flags)==(q['type'],int(q['name_pointer'],16),int(q['offset'],16),q['count'],q['flags']) and raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 assert len(lifecycle['raw_records'])==42
 assert len(lifecycle['primary'])==3 and lifecycle['primary_byte_count']==130
 audited=set()
 for q in lifecycle['raw_records']:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),q['size'])==code and sha(code)==q['sha256']
 for q in lifecycle['primary']:
  assert sha((R/q['source']).read_bytes())==q['source_sha256'];a=q['address'][2:];audited.add(a)
  assert q['ranges']==[dict(start=hex(lo),end_exclusive=hex(hi))for lo,hi in PRIMARY[a]]
  code=bytes.fromhex(q['native_hex']);assert raw(int(a,16),q['byte_count'])==code and sha(code)==q['native_sha256']
 touch=read(P/'audit-touch.json');assert touch['binary_sha256']==digest and touch['target_executed'] is False
 assert touch['primary_bodies']==1 and touch['primary_bytes']==200 and len(touch['ranges'])==1
 for q in touch['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex']);audited.add(q['entry'][2:])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['bytes']
  assert sha((R/q['source']).read_bytes())==q['source_sha256'] and PRIMARY[q['entry'][2:]]==[[a,end]]
 for q in touch['dependencies']:assert sha((R/q['path']).read_bytes())==q['sha256']
 for q in touch['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 assert audited==set(PRIMARY)
 clock=read(P/'audit-clock.json');assert clock['binary_sha256']==digest and clock['target_executed'] is False and clock['new_primary_credit']==0
 support={}
 for q in clock['bodies']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['raw_hex'])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['size'];pos=a
  for line in q['assembly'].splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);bc=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bc))==bc;pos+=len(bc)
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):support[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==end
 assert len(clock['bodies'])==6
 for q in clock['bodies']:
  if q.get('canonical_C') is not None:assert sha((R/q['canonical_C']).read_bytes())==q['C_sha256']
  else:assert q['C_sha256'] is None
 assert any(q['entry']=='0x10174f1b'and q['size']==28 for q in clock['bodies']) and any(q['entry']=='0x10174da4'and q['size']==174 for q in clock['bodies'])
 # Independent PE import lookup, not just string matching near the IAT.
 imports=base+struct.unpack_from('<I',b,opt+104)[0];found=[]
 for off in range(0,2000,20):
  desc=struct.unpack('<5I',raw(imports+off,20))
  if desc==(0,0,0,0,0):break
  oft,_,_,nm,iat=desc
  for i in range(5000):
   v=u32(base+(oft or iat)+4*i)
   if not v:break
   if base+iat+4*i==0x101a1104:
    assert raw(base+nm,13)==b'KERNEL32.dll\0' and not v&0x80000000
    assert raw(base+v+2,13)==b'GetLocalTime\0';found.append((imports+off,base+(oft or iat)+4*i,base+v+2))
 assert found==[(0x10210020,0x10210174,0x10210700)]
 assert len(clock['imports'])==1
 q=clock['imports'][0]
 for addr,key in [('descriptor','descriptor_raw'),('lookup_slot','lookup_raw'),('iat_slot','iat_raw')]:
  code=bytes.fromhex(q[key]);assert raw(int(q[addr],16),len(code))==code
 for k in ['dll','function']:
  x=q[k];code=bytes.fromhex(x['raw_hex']);assert raw(int(x['address'],16),len(code))==code==x['value'].encode()+b'\0'
 assert q['hint']==struct.unpack('<H',raw(0x102106fe,2))[0]==612
 f=clock['field'];assert f['descriptor']=='0x1021b040' and raw(0x1021b040,16)==bytes.fromhex(f['raw_hex'])==struct.pack('<IIIhH',10,0x101e543c,0x248,1,0)
 assert f['name']['value']=='iuser1' and raw(0x101e543c,7)==b'iuser1\0'
 for q in clock['literals']:
  code=bytes.fromhex(q['raw_hex']);assert raw(int(q['address'],16),len(code))==code==q['value'].encode()+b'\0'
 crtpoints={0x10174f20:'push 0x9',0x10174f25:'call 0x10174da4',0x10174f2a:'neg eax',0x10174f2d:'sbb eax,eax',0x10174f2f:'not eax',0x10174f31:'and eax,DWORD PTR [ebp+0x8]',0x10174dc3:'jbe 0x10174e33',0x10174dc5:'cmp DWORD PTR [ebp+0xc],0x9',0x10174dc9:'mov BYTE PTR [edi],0x0',0x10174dcc:'jae 0x10174dd7',0x10174dd3:'push 0x22',0x10174ddc:'call DWORD PTR ds:0x101a1104',0x10174de2:'movzx eax,WORD PTR [ebp-0xc]',0x10174ded:'movzx ecx,WORD PTR [ebp-0xa]',0x10174df3:'movzx esi,WORD PTR [ebp-0x8]',0x10174e1e:'mov BYTE PTR [edi+0x8],0x0',0x10174e33:'call 0x10175fa9',0x10174e38:'push 0x16',0x10174e3b:'mov DWORD PTR [eax],esi',0x10174e3d:'call 0x1016fa52',0x10174e42:'mov eax,esi',0x10174e4b:'call 0x1013dbb3'}
 for a,t in crtpoints.items():assert support[a]==t,(hex(a),support.get(a),t)
 fixtures={}
 for path in sorted(P.glob('fixtures_*.py')):
  result=subprocess.run([sys.executable,'-X','utf8',str(path)],capture_output=True,text=True,encoding='utf8')
  assert result.returncode==0,(result.stdout,result.stderr);fixture=json.loads(result.stdout);assert fixture['result']=='PASS';fixtures[path.name]=fixture
 assert set(fixtures)=={'fixtures_touch.py','fixtures_clock.py'}
 f=fixtures['fixtures_clock.py'];assert tuple(f[k]for k in ['cases','steps','covered_instructions','total_instructions'])==(521,34875,84,84)
 f=fixtures['fixtures_touch.py'];assert tuple(f[k]for k in ['cases','steps','covered_instructions','total_instructions'])==(94,4810,66,66)
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==4
 return dict(result='PASS',target_executed=False,primary_bodies=4,existing_source_c=4,new_c=0,primary_ranges=4,primary_bytes=330,assembly_byte_rows=rows,decoded_instructions=len(ins),raw_records=len(e['raw']),rea_queries=5,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),vtable_slots=72,save_fields=0,crt_support_bytes=202,crt_checkpoints=len(crtpoints),native_subset_fixtures=fixtures,limits='Four complete static game bodies; CRT clock helpers are bounded support without extra catalog credit. Native subset fixtures use explicit external mocks. No DLL/game execution, reconstructed source or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
