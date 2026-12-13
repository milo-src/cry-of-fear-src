"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10108910': 269519212, '10108a30': 269519500, '1010d820': 269539464, '1010ea70': 269544063, '1010ea80': 269544079, '1010f930': 269547873, '10110210': 269550191, '10111180': 269554051, '101159f0': 269572700, '10115a60': 269572835, '10115fb0': 269574069, '10115fe0': 269574117}
SUPPORT={}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==12 and len(e['ranges'])==12
 ins={};rows=0
 for q,(a,end) in zip(e['ranges'],{**PRIMARY,**SUPPORT}.items()):
  lo=int(a,16);assert(q['entry'],q['start'],q['end_exclusive'])==('0x'+a,'0x'+a,hex(end))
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
 records=read(d/'evidence.json')['records'];assert len(records)==12
 for i,(a,end) in enumerate(PRIMARY.items()):
  q=read(d/f'{i:03d}-procedure_info.json')['structuredContent'];assert q in records and q['operation']=='procedure_info'
  assert q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==digest
  assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
  info=q['normalized_result'];body=info['body'];assert info['entrypoint']=='0x'+a
  assert body['ranges']==[dict(start='0x'+a,end=hex(end-1))]
  assert body['available'] and body['contains_entry'] and not body['non_contiguous']
  assert body['total_bytes']==body['span_bytes']==end-int(a,16)
  old=next(x for x in index['functions']if x['address']=='0x'+a);c=e['source_c'][i]
  assert c['entry']==old['address'] and c['sha256']==old['sha256'] and old['body']['ranges']==body['ranges']
  if a in ['10115fb0','10115fe0']:assert info['classification']['thunk'] and info['classification']['thunk_target']=={'10115fb0':'0x10108910','10115fe0':'0x10108a30'}[a]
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
   for a,end in PRIMARY.items():
    if int(a,16)<=target<end:assert target in ins
 # Secondary original client PE, independently mapped; support only.
 c=e['client_support'];cb=Path(c['binary']).read_bytes();assert sha(cb)==c['sha256']=='e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360'
 cn=struct.unpack_from('<I',cb,60)[0];co=cn+24;ci=struct.unpack_from('<I',cb,co+28)[0];cs=co+struct.unpack_from('<H',cb,cn+20)[0]
 csec=[struct.unpack_from('<8sIIIIIIHHI',cb,cs+40*i)for i in range(struct.unpack_from('<H',cb,cn+6)[0])]
 def craw(a,n):
  for sec in csec:
   delta=a-ci-sec[2]
   if 0<=delta and delta+n<=sec[3]:return cb[sec[4]+delta:sec[4]+delta+n]
  raise AssertionError((hex(a),n))
 expected=[(0x1006d173,0x1006d183,'59e4ad02b325e64b9b98fcb24256e16de73b1c62af3ec1feb02c805b8ef768b7'),(0x1006ebc0,0x1006ebe1,'0331941cd642f69114d6417d00b9714d8cafa6b3fbd5d1d4c5ce45cb48690531'),(0x100a9e80,0x100a9f8e,'17ca48fbb407602874d5d5da610a8cd9fb9ec7516232c1c474e926730d90b868')]
 assert len(c['ranges'])==3 and c['sources']==[];clientrows=0
 for q,(lo,hi,dig)in zip(c['ranges'],expected):
  assert (q['start'],q['end_exclusive'])==(hex(lo),hex(hi)) and sha(craw(lo,hi-lo))==q['binary_range_sha256']==dig
  pos=lo
  for line in (R/q['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    at=int(m[1],16);code=bytes.fromhex(m[2]);assert at==pos and craw(at,len(code))==code;pos+=len(code);clientrows+=1
  assert pos==hi
 for q in c['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert craw(int(q['address'],16),len(code))==code
 assert raw(0x101dac98,11)==craw(0x1014e91c,11)==b'TextWindow\0'
 assert raw(0x100e62ef,30).hex()=='6aff6898ac1d10a33c652210ff15743022106aff68a4ac1d10a340652210'
 assert craw(0x1006d173,16).hex()=='68c0eb0610681ce91410ff1550261b10'
 assert craw(0x1006ebc0,33).hex()=='558bec8b0d00261b1085c97410ff7510ff750cff7508e8a5b203005dc333c05dc3'
 # Original identity and complete inherited-slot comparison.
 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 specs=[('CTriggerSetPatrol',0x101e3538,0x10201ef8,0x1021fc88,0x10201f0c,0x10201f1c,3,0x101a3478,{0x2c:0x10111180,0x34:0x1010d820,0x38:0x10110210,0x3c:0x1010f930,0x40:0x1010ea70,0xe8:0x101159f0}),('CTriggerTextWindow',0x101e4318,0x102021c0,0x1021fdb0,0x102021d4,0x102021e4,2,0x101a2360,{0x40:0x1010ea80,0xe8:0x10115a60})]
 assert u32(0x101a235c)==0x101f8398 and struct.unpack('<5I',raw(0x101f8398,20))==(0,0,0,0x1021c59c,0x101f83ac)
 assert len(e['vtables'])==len(e['rtti_bases'])==2 and len(e['save_tables'])==1
 for i,(name,vt,col,td,chd,bca,count,parent,overrides)in enumerate(specs):
  assert u32(vt-4)==col and struct.unpack('<5I',raw(col,20))==(0,0,0,td,chd)
  assert struct.unpack('<4I',raw(chd,16))==(0,0,count,bca)
  assert raw(td+8,len(name)+7)==('.?AV'+name+'@@').encode()+b'\0'
  assert [x['name']for x in e['rtti_bases'][i]['bases']]==['.?AV'+name+'@@']+(['.?AVCBaseDelay@@']if i==0 else[])+['.?AVCBaseEntity@@']
  assert {off:u32(vt+off)for off in range(0,0x11c,4)if u32(vt+off)!=u32(parent+off)}==overrides
  for slot in e['vtables'][i]['slots']:assert u32(vt+int(slot['offset'],16))==int(slot['target'],16)
 assert raw(0x101e3654,18)==b'CTriggerSetPatrol\0'
 assert u32(0x101e4434)==0x1020220c # next class COL, not an extra method
 assert struct.unpack('<IIIhH',raw(0x1021a270,16))==(1,0x101dfe28,0xec,1,0)
 assert raw(0x101dfe28,10)==b'm_iszPath\0'
 f=e['save_tables'][0]['fields'];assert len(f)==1 and(f[0]['type_id'],f[0]['name'],int(f[0]['offset'],16),f[0]['count'],f[0]['flags'])==(1,'m_iszPath',0xec,1,0)
 assert u32(0x101e4318+0x2c)==0x1000e220 and raw(0x1000e220,3)==raw(0x10111180,3)==bytes.fromhex('c20000')
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 assert len(e['exports'])==2
 for ex,(name,target,ordinal)in zip(e['exports'],[('trigger_startpatrol',0x10115fb0,798),('trigger_textwindow',0x10115fe0,803)]):
  i=ex['name_index'];ordindex=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];nameva=base+u32(base+ed[9]+4*i)
  assert raw(nameva,len(name)+1)==name.encode()+b'\0' and base+u32(base+ed[8]+4*ordindex)==target
  assert ex['name']==name and ex['ordinal_index']==ordindex and ex['ordinal']==ed[5]+ordindex==ordinal
 assert raw(0x10115fb0,5)==bytes.fromhex('e95b29ffff') and raw(0x10115fe0,5)==bytes.fromhex('e94b2affff')
 # Checkpoints selected from complete original assembly; no generated expected code.
 points="""
10108931 mov ecx,DWORD PTR [esi+0x20c]
10108940 jne 0x10108969
10108942 push 0xf0
10108948 call DWORD PTR ds:0x10223044
10108958 mov DWORD PTR [eax],0x101e3538
1010895e mov DWORD PTR [eax+0x4],esi
10108966 mov DWORD PTR [eax+0x4],esi
10108a51 mov ecx,DWORD PTR [esi+0x20c]
10108a60 jne 0x10108a89
10108a62 push 0xdc
10108a78 mov DWORD PTR [eax],0x101e4318
10108a86 mov DWORD PTR [eax+0x4],esi
1010d827 mov edx,0x101dfe28
1010d85e call DWORD PTR ds:0x10223054
1010d867 mov DWORD PTR [edi+0xec],eax
1010d86d mov DWORD PTR [esi+0xc],0x1
1010d87d call 0x101023c0
1010ea70 mov ecx,DWORD PTR [ecx+0x14]
1010ea79 call DWORD PTR [eax+0x40]
1010ea7c xor eax,eax
1010ea80 mov ecx,DWORD PTR [ecx+0x14]
1010ea89 call DWORD PTR [eax+0x40]
1010ea8c xor eax,eax
1010f939 call 0x10102850
1010f947 mov ecx,DWORD PTR [ebp+0x8]
1010f94a push 0x1
1010f94c push 0x1021a270
1010f952 push 0x101e3654
1010f957 call 0x10117010
10110215 mov edi,DWORD PTR [ebp+0x8]
1011021b call 0x10102ac0
1011022a mov ecx,DWORD PTR [esi+0x4]
10110239 mov edx,DWORD PTR [ecx+0x1d0]
10110251 mov ecx,edi
10110254 call 0x1011adc0
1011025f add eax,DWORD PTR [ecx]
10110264 call 0x1011adc0
10111180 ret 0x0
101159f5 mov esi,DWORD PTR [ebp+0x8]
10115a13 call 0x10118500
10115a18 mov ecx,DWORD PTR ds:0x10223188
10115a1e mov ebx,eax
10115a27 add ecx,DWORD PTR [edi+0xec]
10115a30 call 0x10118500
10115a35 add esp,0x18
10115a3a test ebx,ebx
10115a3e test esi,esi
10115a46 call DWORD PTR [edx+0x78]
10115a4e mov ecx,eax
10115a50 call 0x100c2650
10115a59 ret 0x10
10115a72 call DWORD PTR [eax+0xd0]
10115a78 test eax,eax
10115a7a jne 0x10115aa0
10115a7c push 0x1
10115a7e call DWORD PTR ds:0x10223068
10115a8b push eax
10115a8c call DWORD PTR ds:0x1022305c
10115a99 xor esi,esi
10115a9d mov esi,DWORD PTR [eax+0x7c]
10115aa0 mov eax,DWORD PTR [esi+0x4]
10115aa3 push DWORD PTR [eax+0x20c]
10115aa9 push 0x0
10115aab push DWORD PTR ds:0x10226540
10115ab1 push 0x1
10115ab3 call DWORD PTR ds:0x10223000
10115ab9 mov eax,DWORD PTR [edi+0x4]
10115abc mov ecx,DWORD PTR [eax+0x1d8]
10115ac7 add ecx,DWORD PTR [eax+0x98]
10115ace call DWORD PTR ds:0x10223020
10115ad4 add esp,0x14
10115ad7 call DWORD PTR ds:0x10223004
10115ae0 ret 0x10
10115fb0 jmp 0x10108910
10115fe0 jmp 0x10108a30
"""
 checkpoints=0
 for line in points.strip().splitlines():
  a,text=line.split(' ',1);assert ins[int(a,16)]==text,(a,ins.get(int(a,16)),text);checkpoints+=1
 h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
 api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
 for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x10223068:'pfnPEntityOfEntIndex',0x1022305c:'pfnPEntityOfEntOffset',0x10223000:'pfnMessageBegin',0x10223020:'pfnWriteString',0x10223004:'pfnMessageEnd',0x10223074:'pfnRegUserMsg'}.items():assert api[(a-0x10222f48)//4]==name
 fixtures={}
 for name in ['use','save']:
  q=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(q.stdout,q.stderr)
  fixtures[name]=json.loads(q.stdout);assert fixtures[name]['result']=='PASS'
 assert fixtures['save']['cases']==256 and fixtures['save']['native_subset_steps']==5120
 assert fixtures['use']['cases']==94 and fixtures['use']['steps']==2810 and fixtures['use']['covered_instructions']==86
 notes=read(P/'notes.json')['functions'];assert len(notes)==12 and [q['address']for q in notes]==['0x'+a for a in PRIMARY]
 return dict(result='PASS',target_executed=False,primary_bodies=12,existing_source_c=12,new_c=0,primary_bytes=714,client_support_bytes=319,client_support_assembly_byte_rows=clientrows,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=12,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=checkpoints,save_fields=1,native_subset_fixtures=fixtures,limits='12 bodies fully statically audited. Instruction fixtures cover two Use and two persistence wrappers with explicit external mocks; lifecycle wrappers have native byte/control-flow audits. No DLL execution or reconstructed game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
