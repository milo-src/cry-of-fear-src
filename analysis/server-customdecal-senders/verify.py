from pathlib import Path
import hashlib,json,re,struct
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def module(doc,digest):
 b=Path(doc['binary']).read_bytes();assert hashlib.sha256(b).hexdigest()==doc['sha256']==digest
 nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIIIIIHHI',b,sh+i*40)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in sections:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 for q in doc.get('source_c',[])+doc.get('sources',[])+doc.get('support_documents',[]):assert sha(R/q['path'])==q['sha256'],q['path']
 ins={};rows=0
 for q in doc['ranges']:
  p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
  assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
  for line in p.read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bs=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bs))==bs;pos+=len(bs);rows+=1
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):ins[int(parts[0][:-1],16)]=' '.join(parts[2].split())
  assert pos==hi
 for q in doc['raw']:
  bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
 return raw,ins,rows

raw,ins,rows=module(e,'751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
primary='10098980 1009bc60 10117fe0'.split()
ends=[0x10098afc,0x1009be1a,0x101180ab]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==len(e['ranges'])==3
assert json.loads((P/'rea-verification.json').read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
data=json.loads((P/'rea-evidence.json').read_text(encoding='utf8'));records=data['records'];assert len(records)==3
index=json.loads((R/'decompiled/server/partial-pass/index.json').read_text(encoding='utf8'));assert index['target_sha256']==e['sha256']
for i,(a,end)in enumerate(zip(primary,ends)):
 q=json.loads((P/f'{i:03d}-procedure_info.json').read_text(encoding='utf8'))['structuredContent']
 assert q in records and q['operation']=='procedure_info' and q['parameters']['procedure']=='ram:0x'+a and q['subject']['digest']['sha256']==e['sha256']
 assert q['provider']['id']=='ghidra' and q['provider']['version']=='12.1.4'
 info=q['normalized_result'];assert info['entrypoint']=='0x'+a and info['body']['ranges']==[dict(start='0x'+a,end=hex(end-1))] and info['body']['total_bytes']==end-int(a,16) and not info['body']['non_contiguous']
 old=next(x for x in index['functions']if x['address']=='0x'+a)
 assert old['sha256']==e['source_c'][i]['sha256'] and old['body']['ranges']==info['body']['ranges']
 c=(R/e['source_c'][i]['path']).read_text(encoding='utf8')
 assert '// body: available' in c and f'// range: 0x{a}-{hex(end-1)} inclusive'in c and '// non_contiguous: false'in c
# Independently decode all direct transfers and ensure branches remain in their exact primary body.
branches=0;direct_calls=[]
for start,end in zip(map(lambda a:int(a,16),primary),ends):
 for a,t in ins.items():
  if not start<=a<end:continue
  op=raw(a,1)[0];dst=None
  if op in (0xe8,0xe9):dst=a+5+struct.unpack('<i',raw(a+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dst=a+2+struct.unpack('<b',raw(a+1,1))[0]
  elif op==0x0f and 0x80<=raw(a+1,1)[0]<=0x8f:dst=a+6+struct.unpack('<i',raw(a+2,4))[0]
  if dst is not None:
   assert t.endswith(' '+hex(dst)),(hex(a),t,dst)
   if op==0xe8:direct_calls.append((a,dst))
   else:
    assert start<=dst<end and dst in ins;branches+=1
assert {d for a,d in direct_calls}=={0x1011a800,0x10098980}

expected_strings={0x101c30ac:'Invalid dir value in static decal entity!\n',0x1021e1a8:'.?AVCStaticDecal@@'}
assert {int(q['address'],16):q['text']for q in e['literals']}==expected_strings
for a,t in expected_strings.items():assert raw(a,len(t)+1)==t.encode()+b'\0'
assert raw(0x101a1390,4)==struct.pack('<f',1.)
assert struct.unpack('<I',raw(0x101c2f8c,4))[0]==0x101fd3b4
assert struct.unpack('<I',raw(0x101fd3b4+12,4))[0]==0x1021e1a0
assert struct.unpack('<I',raw(0x101c30a8,4))[0]==0x1009bc60
assert 0x100aa810+5+struct.unpack('<i',raw(0x100aa811,4))[0]==0x10092260 and raw(0x100aa810,1)==b'\xe9'
assert raw(0x100922a8,9)==bytes.fromhex('c700902f1c10897004')
for q in e['save_tables'][0]['fields']:
 typ,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16))
 assert (typ,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']) and raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['name'],q['offset'])for q in e['save_tables'][0]['fields']]==[('skin','0x110'),('netname','0x1d4')]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
for a,name in [(0x10223000,'pfnMessageBegin'),(0x10223004,'pfnMessageEnd'),(0x10223008,'pfnWriteByte'),(0x1022301c,'pfnWriteCoord'),(0x10223020,'pfnWriteString'),(0x1022303c,'pfnAlertMessage'),(0x10223064,'pfnIndexOfEdict')]:assert api[(a-0x10222f48)//4]==name
points={0x100989b4:'cdq',0x100989b5:'sub eax,edx',0x100989bd:'sar eax,1',0x100989c0:'movss DWORD PTR [ebp+eax*4-0xc],xmm0',0x10098a1d:'jnp 0x10098af3',0x10098a36:'jne 0x10098af3',0x10098abb:'push 0x1',0x10098ac6:'mov ecx,DWORD PTR [eax+0x1d4]',0x10098ae7:'mov eax,0x1',0x10098af0:'ret 0x8',0x10098af9:'ret 0x8',0x1009bc6c:'mov eax,DWORD PTR [eax+0x110]',0x1009bc79:'jle 0x1009bc92',0x1009bc95:'dec eax',0x1009bc97:'call 0x10098980',0x1009bcdd:'shr eax,1',0x1009bd3c:'jnp 0x1009bd53',0x1009bd54:'cmp ebx,0x6',0x1009bd57:'jl 0x1009bcb0',0x1009be17:'ret 0x4',0x10117ff7:'jnp 0x101180a8',0x10118010:'jne 0x101180a8',0x1011808b:'push DWORD PTR [ebp+0x10]',0x10118094:'push DWORD PTR [ebp+0xc]',0x101180a2:'jmp DWORD PTR ds:0x10223004',0x101180aa:'ret'}
for a,t in points.items():at(a,t)
from native_tests import run_tests
fixtures=run_tests();assert fixtures['cases']==406
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=3,existing_source_c=3,new_c=0,assembly_ranges=3,verified_byte_rows=rows,primary_bytes=1025,branches=branches,direct_calls=len(direct_calls),semantic_checkpoints=len(points),fixtures=fixtures,checks=['PE bytes, hashes, full original C bounds, fresh REA exact entry/body metadata','engine SDK dispatch and native ENTVARS offsets','RTTI/vtable/export/factory binding','thiscall ABI, signed direction, trace acceptance and message order'],unresolved=['entity Spawn/KeyValue and remaining callers','engine collision and actual delivery/rendering','exceptional writer inputs and malformed direction reachability'])))
