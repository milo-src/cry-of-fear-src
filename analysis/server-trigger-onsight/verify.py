"""Independent PE/provenance checks; no original executable is loaded."""
from pathlib import Path
import hashlib,json,re,struct,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
PRIMARY={'10108670': [[269518448, 269518540]], '10109a20': [[269523488, 269524022]], '1010b600': [[269530624, 269530660]], '1010ea50': [[269544016, 269544031]], '10110f80': [[269553536, 269553651]], '101129a0': [[269560224, 269560468]], '10115b30': [[269572912, 269573163], [269573168, 269573245]], '10115f60': [[269573984, 269573989]]}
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
 assert e['primary']==list(PRIMARY) and len(e['source_c'])==8 and len(e['ranges'])==9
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
 records=read(d/'evidence.json')['records'];assert len(records)==8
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
  if a=='10115f60':assert info['classification']['thunk'] and info['classification']['thunk_target']=='0x10108670'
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
 assert u32(0x101e2f54)==0x10201d38
 assert struct.unpack('<5I',raw(0x10201d38,20))==(0,0,0,0x1021fbe8,0x10201d4c)
 assert struct.unpack('<4I',raw(0x10201d4c,16))==(0,0,3,0x10201d5c)
 assert raw(0x1021fbf0,len(b'.?AVCTriggerOnSight@@\0'))==b'.?AVCTriggerOnSight@@\0'
 assert [x['name']for x in e['rtti_bases'][0]['bases']]==['.?AVCTriggerOnSight@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
 assert {off:u32(0x101e2f58+off)for off in range(0,0x11c,4)if u32(0x101e2f58+off)!=u32(0x101a3478+off)}=={0x2c:0x10110f80,0x40:0x1010ea50,0x5c:0x1010b600,0xe0:0x101129a0}
 assert e['save_tables']==[]
 for q in e['entvars_descriptors']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['address'],16),16));assert (ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
 assert [(q['name'],q['offset'])for q in e['entvars_descriptors']]==[('health','0x164'),('frags','0x168'),('max_health','0x1b4'),('spawnflags','0x1a4'),('target','0x1cc'),('noise','0x1ec'),('noise1','0x1f0')]
 ed=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,opt+96)[0],40))
 assert len(e['exports'])==1
 ex=e['exports'][0];assert ex['name']=='trigger_onsight' and ex['ordinal']==792 and ex['target']=='0x10115f60'
 ni=ex['name_index'];ordidx=struct.unpack('<H',raw(base+ed[10]+2*ni,2))[0];assert ordidx==ex['ordinal_index'] and ed[5]+ordidx==792
 nm=base+u32(base+ed[9]+4*ni);assert raw(nm,len(b'trigger_onsight\0'))==b'trigger_onsight\0' and base+u32(base+ed[8]+4*ordidx)==0x10115f60
 assert raw(0x10115f60,5).hex()=='e90b27ffff'
 assert raw(0x10115c2b,5).hex()=='0f1f440000' and all(a not in ins for a in range(0x10115c2b,0x10115c30))
 points={
  0x101086a2:'push 0xec',0x101086b8:'mov DWORD PTR [eax],0x101e2f58',0x101086c6:'mov DWORD PTR [eax+0x4],esi',
  0x1010ea59:'call DWORD PTR [eax+0x40]',0x1010ea5c:'xor eax,eax',
  0x10110f86:'cmp DWORD PTR [eax+0x1cc],0x0',0x10110f8f:'cmp DWORD PTR [eax+0x1ec],0x0',0x10110f98:'or DWORD PTR [eax+0x1a4],0x10000',0x10110fa7:'mov DWORD PTR [esp],0x3f800000',0x10110fae:'call DWORD PTR [eax+0x8]',0x10110fb1:'mov esi,DWORD PTR [esi+0x4]',0x10110fc3:'jbe 0x10110ff1',0x10110fe0:'call 0x1016bb00',0x10110fe9:'movss DWORD PTR [esi+0x164],xmm0',
  0x1010b609:'test eax,0x10000',0x1010b610:'call 0x10115b30',0x1010b615:'neg eax',0x1010b617:'sbb eax,eax',0x1010b619:'and eax,0x2',0x1010b61d:'shr eax,0xe',
  0x101129a4:'mov DWORD PTR [esp],0x3dcccccd',0x101129ad:'call DWORD PTR [eax+0x8]',0x101129b2:'call 0x10115b30',0x101129be:'test DWORD PTR [ecx+0x1a4],0x8000',0x101129ec:'call 0x10101ff0',0x10112a14:'call 0x10101ff0',0x10112a1f:'or DWORD PTR [eax+0x1a4],0x8000',0x10112a55:'call 0x10101ff0',0x10112a7d:'call 0x10101ff0',0x10112a88:'and DWORD PTR [eax+0x1a4],0xffff7fff',
  0x10115b56:'call 0x10118590',0x10115b62:'je 0x10115c61',0x10115b89:'call 0x10118590',0x10115b95:'jne 0x10115c30',0x10115bb1:'call 0x10118460',0x10115bc7:'call 0x10109a20',0x10115bea:'call 0x10118460',0x10115c03:'call 0x10118460',0x10115c1c:'call DWORD PTR ds:0x1022303c',0x10115c34:'call 0x10109a20',0x10115c53:'call 0x10118590',0x10115c69:'mov eax,0x1',0x10115c74:'call 0x10109a20',
  0x10109a37:'movss xmm0,DWORD PTR [ecx+0x168]',0x10109a4a:'jnp 0x10109aaf',0x10109aa9:'ja 0x10109c1d',0x10109abe:'jbe 0x10109bc2',0x10109ac7:'movss xmm0,DWORD PTR [ecx+0x164]',0x10109ad9:'call 0x10119320',0x10109b9a:'jp 0x10109bb7',0x10109ba0:'call DWORD PTR [eax+0x78]',0x10109ba7:'movss xmm0,DWORD PTR [eax+0x208]',0x10109bc0:'jae 0x10109c1d',0x10109bc5:'test BYTE PTR [eax+0x1a4],0x1',0x10109bf0:'call DWORD PTR [eax+0x100]',0x10109bf7:'call 0x1011a820',0x10109c0c:'jbe 0x10109c28',0x10109c15:'cmp eax,DWORD PTR [ecx+0x20c]',0x10109c25:'ret 0x8',0x10109c33:'ret 0x8'
 }
 for a,t in points.items():assert ins[a]==t,(hex(a),ins[a],t)
 assert [struct.unpack('<f',raw(a,4))[0]for a in [0x101a1370,0x101a1390,0x101a13cc,0x101a13d0,0x101a1dd8]]==[0.,1.,360.,-1.,.5]
 assert struct.unpack('<d',raw(0x101a13a0,8))[0]==3.141592653589793 and struct.unpack('<d',raw(0x101a13a8,8))[0]==180.
 fixtures={}
 for name in ['selector','control','visibility']:
  result=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert result.returncode==0,(result.stdout,result.stderr);fixtures[name]=json.loads(result.stdout);assert fixtures[name]['result']=='PASS'
 assert fixtures['visibility']['cases']==321 and fixtures['visibility']['steps']==22788 and fixtures['visibility']['covered_instructions']==147 and fixtures['visibility']['total_instructions']==149 and fixtures['visibility']['uncovered_instructions']==['10109a96','10109b2b']
 assert fixtures['control']['cases']==210 and fixtures['control']['native_subset_steps']==4530 and fixtures['control']['instructions']==79
 assert fixtures['selector']['cases']==53 and fixtures['selector']['steps']==2556 and fixtures['selector']['covered_instructions']==115
 notes=read(P/'notes.json')['functions'];assert [q['address']for q in notes]==['0x'+a for a in PRIMARY] and len(notes)==8
 return dict(result='PASS',target_executed=False,primary_bodies=8,existing_source_c=8,new_c=0,primary_ranges=9,primary_bytes=1369,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=8,direct_calls=len(calls),direct_branches=len(branches),semantic_checkpoints=len(points),native_subset_fixtures=fixtures,limits='Eight full static bodies; instruction fixtures use explicit external mocks. No original DLL execution or reconstructed game equivalence.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
