"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10107a70': [[269515376, 269515468]], '10108490': [[269517968, 269518060]], '10108d80': [[269520256, 269520396]], '1010ae40': [[269528640, 269528753]], '1010aec0': [[269528768, 269528878]], '1010b5e0': [[269530592, 269530612]], '1010d190': [[269537680, 269537867]], '1010f070': [[269545584, 269545718]], '1010f530': [[269546800, 269546849]], '1010f7f0': [[269547504, 269547553]], '1010fc10': [[269548560, 269548655]], '10110030': [[269549616, 269549711]], '10110e70': [[269553264, 269553358]], '10112930': [[269560112, 269560166]], '10113290': [[269562512, 269562591]], '10115d30': [[269573424, 269573429]], '10115ef0': [[269573872, 269573877]]}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==17 and len(e['ranges'])==17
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
 records=read(d/'evidence.json')['records'];assert len(records)==17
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
  if a in ['10115d30','10115ef0']:assert info['classification']['thunk'] and info['classification']['thunk_target']==('0x10107a70'if a=='10115d30'else'0x10108490')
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
 specs=[('CInOutRegister',0x101e2004,0x101a249c,0x11c,0x102019c0,0x1021fac0,0x102019d4,0x102019e4,['CInOutRegister','CPointEntity','CBaseEntity'],{0x38:0x1010fc10,0x3c:0x1010f530}),('CTriggerInOut',0x101e2124,0x101e1640,0x120,0x10201964,0x1021faa4,0x10201978,0x10201988,['CTriggerInOut','CBaseTrigger','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x2c:0x10110e70,0x34:0x1010d190,0x38:0x10110030,0x3c:0x1010f7f0,0x5c:0x1010b5e0,0xe0:0x10112930,0xe4:0x10113290})]
 for i,(name,vt,parent,size,col,td,chd,bca,bases,slots)in enumerate(specs):
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,len(bases),bca)
  for j,base_name in enumerate(bases):
   bcd=u32(bca+4*j);bt=u32(bcd);literal=('.?AV'+base_name+'@@').encode()+b'\0';assert raw(bt+8,len(literal))==literal
  assert [q['name']for q in e['rtti_bases'][i]['bases']]==['.?AV'+x+'@@'for x in bases]
  assert {off:u32(vt+off)for off in range(0,size,4)if u32(vt+off)!=u32(parent+off)}==slots
 assert u32(0x101e2120)==0x10201964 and raw(0x101e2244,15)==b'CInOutRegister\0'
 assert raw(0x10107aa2,5)==bytes.fromhex('68ec000000') and raw(0x10107ab8,6)==bytes.fromhex('c70004201e10')
 assert raw(0x101084c2,5)==bytes.fromhex('688c010000') and raw(0x101084d8,6)==bytes.fromhex('c70024211e10')
 fields=[(0x1021a190,3,'m_pField',0xdc),(0x1021a1a0,3,'m_pNext',0xe0),(0x1021a1b0,4,'m_hValue',0xe4),(0x1021a1c0,1,'m_iszAltTarget',0x180),(0x1021a1d0,1,'m_iszBothTarget',0x184),(0x1021a1e0,3,'m_pRegister',0x188)]
 assert [(t['address'],t['class_name'],len(t['fields']))for t in e['save_tables']]==[('0x1021a190','CInOutRegister',3),('0x1021a1c0','CTriggerInOut',3)]
 assert struct.unpack('<18I',raw(0x1021b140,72))==(4,4,4,4,4,4,4,12,12,4,4,4,4,2,1,4,4,4)
 for f,(addr,ty,name,off)in zip([f for t in e['save_tables']for f in t['fields']],fields):
  t,nm,o,n,flags=struct.unpack('<IIIhH',raw(addr,16));assert(t,o,n,flags)==(ty,off,1,0)
  assert raw(nm,len(name)+1)==name.encode()+b'\0'
  assert f==dict(record_va=hex(addr),type_id=ty,name=name,offset=hex(off),count=1,flags=0)
 assert [(q['address'],q['name'],q['offset'])for q in e['native_descriptors']]==[('0x1021af40','target','0x1cc'),('0x1021af50','targetname','0x1d0')]
 for q in e['native_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['address'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 expectedexports=[('inout_register',0x10115d30,637),('trigger_inout',0x10115ef0,784),('?Think@CTriggerInOut@@UAEXXZ',0x10112930,325),('?Touch@CTriggerInOut@@UAEXPAVCBaseEntity@@@Z',0x10113290,336)]
 assert len(e['exports'])==4
 for ex,(name,target,ordinal)in zip(e['exports'],expectedexports):
  assert ex['name']==name and ex['target']==hex(target) and ex['ordinal']==ordinal
  ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==ordinal
  nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordidx)==target
 for a,t in {0x101e2244:b'CInOutRegister\0',0x101e2254:b'inout_register\0',0x101e2264:b'CTriggerInOut\0',0x101e0058:b'm_iszAltTarget\0',0x101dfda0:b'm_iszBothTarget\0'}.items():assert raw(a,len(t))==t
 points={
  0x10108d87:'lea ecx,[edi+0xe4]',0x10108d95:'cmp eax,ebx',0x10108d99:'mov ecx,DWORD PTR [edi+0xe0]',0x10108da4:'call 0x10108d80',0x10108da9:'mov DWORD PTR [edi+0xe0],eax',0x10108dcb:'call 0x10017740',0x10108dd0:'mov DWORD PTR [esi+0xe0],edi',0x10108ddc:'mov DWORD PTR [esi+0xdc],ecx',0x10108df8:'mov ecx,DWORD PTR [edi+0xdc]',0x10108dfe:'call 0x1010ae40',0x10108e03:'mov eax,esi',
  0x1010ae51:'call 0x10119060',0x1010ae6a:'push 0x1',0x1010ae7b:'call 0x10101ff0',0x1010ae80:'mov eax,DWORD PTR [esi+0x4]',0x1010ae86:'mov ecx,DWORD PTR [eax+0x1cc]',0x1010ae98:'push 0x3',0x1010aea3:'call 0x10101ff0',
  0x1010aed1:'call 0x10119060',0x1010aeea:'push 0x0',0x1010aefb:'call 0x10101ff0',0x1010af0e:'add eax,DWORD PTR [esi+0x180]',0x1010af1b:'push 0x3',0x1010af20:'call 0x10101ff0',
  0x1010b5e6:'mov eax,DWORD PTR [eax+0xe0]',0x1010b5ee:'sbb eax,eax',0x1010b5f0:'and eax,0x2',
  0x1010d1d1:'call DWORD PTR ds:0x10223054',0x1010d1da:'mov DWORD PTR [ebx+0x180],eax',0x1010d21f:'call DWORD PTR ds:0x10223054',0x1010d228:'mov DWORD PTR [ebx+0x184],eax',0x1010d23f:'call 0x10102480',
  0x1010f07b:'call 0x10017780',0x1010f08a:'call 0x10017790',0x1010f096:'call 0x10017d80',0x1010f0a5:'call 0x10017790',0x1010f0b1:'call 0x1010aec0',0x1010f0bb:'mov DWORD PTR [esi+0x78],0x101028e0',0x1010f0c9:'call DWORD PTR [eax+0x8]',0x1010f0cc:'mov esi,DWORD PTR [esi+0xe0]',0x1010f0e5:'call 0x1010f070',0x1010f0ea:'mov DWORD PTR [esi+0xe0],eax',
  0x1010f539:'call 0x10017f30',0x1010f547:'mov ecx,DWORD PTR [ebp+0x8]',0x1010f557:'call 0x10117010',0x1010f7f9:'call 0x10102890',0x1010f807:'mov ecx,DWORD PTR [ebp+0x8]',0x1010f817:'call 0x10117010',0x1010fc1b:'call 0x10018000',0x1010fc51:'mov ecx,edi',0x1010fc54:'call 0x1011adc0',0x1011003b:'call 0x10102b20',0x10110071:'mov ecx,edi',0x10110074:'call 0x1011adc0',
  0x10110e73:'call 0x1010ba80',0x10110e82:'mov DWORD PTR [esi+0x188],eax',0x10110e90:'call 0x10017740',0x10110eb0:'mov DWORD PTR [eax+0xdc],esi',0x10112939:'call 0x1010f070',0x1011293e:'mov DWORD PTR [esi+0x188],eax',0x10112950:'jmp 0x10017ad0',0x10112961:'call DWORD PTR [eax+0x8]',0x1011329d:'call 0x10109c40',0x101132b5:'mov DWORD PTR [esi+0x188],eax',0x101132bb:'comiss xmm0,DWORD PTR [esi+0x58]',0x101132bf:'jb 0x101132d9',0x101132d6:'call DWORD PTR [eax+0x8]'
 }
 for a,t in points.items():assert ins[a]==t,(hex(a),ins[a],t)
 # Revalidate independently authored audit sidecars, not just their file hashes.
 lifecycle=read(P/'audit-lifecycle.json');assert lifecycle['sha256']==digest and lifecycle['target_executed'] is False
 assert len(lifecycle['primary'])==8 and lifecycle['primary_byte_count']==482
 for q in lifecycle['raw_records']:
  code=bytes.fromhex(q['hex']);assert raw(int(q['address'],16),q['size'])==code and sha(code)==q['sha256']
 for q in lifecycle['primary']:
  assert sha((R/q['source']).read_bytes())==q['source_sha256']
  assert q['ranges']==[dict(start=hex(lo),end_exclusive=hex(hi))for lo,hi in PRIMARY[q['address'][2:]]]
 register=read(P/'audit-register.json');assert register['binary_sha256']==digest and register['target_executed'] is False
 assert register['primary_bodies']==4 and register['primary_bytes']==497 and len(register['ranges'])==4
 for q in register['ranges']:
  a=int(q['entry'],16);end=int(q['end_exclusive'],16);code=bytes.fromhex(q['native_hex'])
  assert raw(a,end-a)==code and sha(code)==q['native_sha256'] and len(code)==q['bytes']
  assert sha((R/q['source']).read_bytes())==q['source_sha256'] and PRIMARY[q['entry'][2:]]==[[a,end]]
 for q in register['dependencies']:assert sha((R/q['path']).read_bytes())==q['sha256']
 for q in register['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 result=subprocess.run([sys.executable,'-X','utf8',str(P/'fixtures_control.py')],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr);fixture=json.loads(result.stdout);assert fixture['result']=='PASS' and fixture['cases']==213 and fixture['steps']==6456 and fixture['covered_instructions']==148
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==17
 return dict(result='PASS',target_executed=False,primary_bodies=17,existing_source_c=17,new_c=0,primary_ranges=17,primary_bytes=1413,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=17,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),native_subset_fixture=fixture,limits='17 complete static bodies. Trigger control instruction fixtures have external mocks; register/lifecycle examined statically. No DLL/game execution or whole-game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
