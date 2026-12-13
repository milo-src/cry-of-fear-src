"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'101087f0':0x1010884c,'1010d660':0x1010d7f6,'1010ea60':0x1010ea6f,'1010f8b0':0x1010f8e1,'10110150':0x101101af,'10111130':0x10111133,'10115680':0x101159e6,'10115f90':0x10115f95}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==8 and len(e['ranges'])==8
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
 records=read(d/'evidence.json')['records'];assert len(records)==8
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
  if a=='10115f90':assert info['classification']['thunk'] and info['classification']['thunk_target']=='0x101087f0'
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
 # Class identity and every inherited slot, not just a plausible name string.
 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 assert u32(0x101e04d0)==0x1020140c
 assert struct.unpack('<5I',raw(0x1020140c,20))==(0,0,0,0x1021f8c0,0x10201420)
 assert struct.unpack('<4I',raw(0x10201420,16))==(0,0,3,0x10201430)
 assert [x['name']for x in e['rtti_bases']]==['.?AVCTriggerRelay@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
 overrides={0x2c:0x10111130,0x34:0x1010d660,0x38:0x10110150,0x3c:0x1010f8b0,0x40:0x1010ea60,0xe8:0x10115680}
 assert {off:u32(0x101e04d4+off)for off in range(0,0x11c,4)if u32(0x101e04d4+off)!=u32(0x101a3478+off)}==overrides
 assert raw(0x101e04d4+0x11c,4)==b'CTri'
 for q in e['vtables']:
  for slot in q['slots']:assert u32(int(q['address'],16)+int(slot['offset'],16))==int(slot['target'],16)
 # Rewalk original export arrays.
 exportdir=base+struct.unpack_from('<I',b,nt+24+96)[0]
 ed=struct.unpack('<IIHHIIIIIII',raw(exportdir,40));ex=e['export'];i=ex['name_index'];ordindex=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0]
 nameva=base+u32(base+ed[9]+4*i)
 assert raw(nameva,14)==b'trigger_relay\0' and base+u32(base+ed[8]+4*ordindex)==0x10115f90
 assert ex['name']=='trigger_relay' and ex['ordinal_index']==ordindex and ex['ordinal']==ed[5]+ordindex==795
 assert raw(0x10115f90,5)==bytes.fromhex('e95b28ffff')
 assert raw(0x10111130,3)==bytes.fromhex('c20000')
 # Descriptor values, serializer argument counts and KV translation table.
 expected_fields=[(10,0x101e0048,0xec,1,0,'m_triggerType'),(1,0x101a477c,0xf0,1,0,'m_sMaster')]
 assert len(e['save_tables'])==1 and len(e['save_tables'][0]['fields'])==2
 for i,(ty,nm,off,n,flags,name)in enumerate(expected_fields):
  assert struct.unpack('<IIIhH',raw(0x1021a5a0+16*i,16))==(ty,nm,off,n,flags)
  assert raw(nm,len(name)+1)==name.encode()+b'\0'
  f=e['save_tables'][0]['fields'][i];assert (f['type_id'],f['name'],int(f['offset'],16),f['count'],f['flags'])==(ty,name,off,n,flags)
 table=[0x1010d757,0x1010d7cf,0x1010d76f,0x1010d7cf,0x1010d787,0x1010d79f,0x1010d7cf,0x1010d7b7]
 assert list(struct.unpack('<8I',raw(0x1010d7f8,32)))==table and e['keyvalue_switch']==list(map(hex,table))
 for a,value in zip(table,[0,1,3,1,4,5,1,2]):assert raw(a,10)==bytes.fromhex('c787ec000000')+struct.pack('<I',value)
 for a in [0x101a52a0,0x101e0058,0x101d3f38,0x101e05f0]:
  name={0x101a52a0:'master',0x101e0058:'m_iszAltTarget',0x101d3f38:'triggerstate',0x101e05f0:'CTriggerRelay'}[a]
  assert e['literals'][hex(a)]==name and raw(a,len(name)+1)==name.encode()+b'\0'
 assert e['literals']['0x101e064c']=='trigger_relay "%s" removes itself.\n'
 # Fixed native checkpoints chosen by full manual read; not generated from the current dump.
 points='''
101087fc jne 0x10108811
10108806 je 0x1010880e
10108811 mov ecx,DWORD PTR [esi+0x20c]
10108820 jne 0x10108849
10108822 push 0xf8
10108828 call DWORD PTR ds:0x10223044
10108838 mov DWORD PTR [eax],0x101e04d4
1010883e mov DWORD PTR [eax+0x4],esi
10108844 xor eax,eax
10108846 mov DWORD PTR [eax+0x4],esi
1010d670 mov esi,DWORD PTR [ebx+0x4]
1010d6a1 call DWORD PTR ds:0x10223054
1010d6aa mov DWORD PTR [edi+0xf0],eax
1010d6b0 mov DWORD PTR [ebx+0xc],0x1
1010d6f1 call DWORD PTR ds:0x10223054
1010d6fa mov DWORD PTR [edi+0xf4],eax
1010d700 mov DWORD PTR [ebx+0xc],0x1
1010d743 call 0x1016b55e
1010d74b cmp eax,0x7
1010d74e ja 0x1010d7cf
1010d750 jmp DWORD PTR [eax*4+0x1010d7f8]
1010d7ea call 0x101023c0
1010d7f3 ret 0x4
1010ea60 mov ecx,DWORD PTR [ecx+0x14]
1010ea69 call DWORD PTR [eax+0x40]
1010ea6c xor eax,eax
1010f8b9 call 0x10102850
1010f8c0 jne 0x1010f8c7
1010f8c7 mov ecx,DWORD PTR [ebp+0x8]
1010f8ca push 0x2
1010f8d7 call 0x10117010
1010f8de ret 0x4
10110155 mov edi,DWORD PTR [ebp+0x8]
1011015b call 0x10102ac0
10110162 jne 0x1011016a
1011016a mov ecx,DWORD PTR [esi+0x4]
10110179 mov edx,DWORD PTR [ecx+0x1d0]
1011018d je 0x1011019f
10110191 mov ecx,edi
10110194 call 0x1011adc0
1011019f add eax,DWORD PTR [ecx]
101101a1 mov ecx,edi
101101a4 call 0x1011adc0
101101ac ret 0x4
10111130 ret 0x0
10115692 call 0x10119060
101156b3 cmp DWORD PTR [edx+0x1a4],0x0
101156c8 jl 0x101156d0
101156ca mov ecx,DWORD PTR [esi+0xec]
101156d1 mov DWORD PTR [esp],0x0
101156de call 0x10101ff0
10115725 mov edx,DWORD PTR [esi+0x4]
101157fa cmp DWORD PTR [eax+0x1cc],0x0
10115803 cmp DWORD PTR [esi+0xe0],0x0
10115849 call 0x100b81e0
10115854 fstp DWORD PTR [ebp+0x14]
10115857 mov ecx,DWORD PTR [esi+0xec]
1011585d cmp ecx,0x5
10115873 ucomiss xmm0,DWORD PTR ds:0x101a1370
1011587e jnp 0x101158af
101158d6 cmp ecx,0x2
1011599d xorps xmm0,xmm0
101159a0 mov edi,DWORD PTR [esi+0xec]
101159a7 movss DWORD PTR [esp],xmm0
101159b0 call 0x10102930
101159b5 mov eax,DWORD PTR [esi+0x4]
101159b8 mov eax,DWORD PTR [eax+0x1a4]
101159be test al,0x1
101159c2 test al,0x2
101159c6 push 0x101e064c
101159cb push 0x1
101159cd call DWORD PTR ds:0x1022303c
101159d3 add esp,0x8
101159d7 call 0x10119900
101159e3 ret 0x10
'''
 checkpoints=0
 for line in points.strip().splitlines():
  a,text=line.split(' ',1);assert ins[int(a,16)]==text,(a,ins.get(int(a,16)),text);checkpoints+=1
 h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
 api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
 for a,name in {0x10222f9c:'pfnCreateEntity',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x1022303c:'pfnAlertMessage'}.items():assert api[(a-0x10222f48)//4]==name
 fixtures={}
 for name in ['use','save']:
  p=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert p.returncode==0,(p.stdout,p.stderr)
  fixtures[name]=json.loads(p.stdout);assert fixtures[name]['result']=='PASS'
 assert fixtures['use']['cases']==1472 and fixtures['use']['steps']==115421 and fixtures['use']['covered_use_instructions']==252
 assert fixtures['save']['cases']==256 and fixtures['save']['native_subset_steps']==5120
 notes=read(P/'notes.json')['functions'];assert len(notes)==8 and [q['address']for q in notes]==['0x'+a for a in PRIMARY]
 return dict(result='PASS',target_executed=False,primary_bodies=8,existing_source_c=8,new_c=0,primary_bytes=1535,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=8,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=checkpoints,save_fields=2,table_selectors=8,native_subset_fixtures=fixtures,limits='Eight bodies fully statically audited; fixtures cover Use and two persistence wrappers with explicit external mocks. Factory/KeyValue/caps/Spawn/export are full native byte/control-flow audits, not runtime fixtures. No original DLL execution or reconstructed game equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
