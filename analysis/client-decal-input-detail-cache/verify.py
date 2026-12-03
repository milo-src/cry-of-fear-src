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

raw,ins,rows=module(e,'e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360')
def at(a,t):assert ins[a]==t,(hex(a),ins.get(a),t)
def rel(a,d,op=0xe8):
 assert raw(a,1)==bytes([op]) and a+5+struct.unpack('<i',raw(a+1,4))[0]==d
 at(a,('call 'if op==0xe8 else 'jmp ')+hex(d))
primary='10059450 10059500 100584f0 10069ef0 1006a030'.split()
ends=[0x100594f5,0x100595ea,0x10058532,0x10069f42,0x1006a1ef]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==5 and len(e['ranges'])==6
meta=json.loads((R/'decompiled/client/captures/decal-input-detail-cache-native/capture.json').read_text());assert len(meta['functions'])==5 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',10)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/decal-input-detail-cache-native'/f['file'];assert sha(p)==f['sha256']
 assert p.read_bytes()==q['normalized_result'].replace('\r\n','\n').replace('\r','\n').encode('utf8')
 assert q['provider']['id']=='ghidra'and q['provider']['version']=='12.1.4'
 info=next(x['normalized_result']for x in all_records if x['operation']=='procedure_info'and x['parameters']['procedure']==f['procedure'])
 expected=[dict(start=hex(start),end=hex(end-1))]
 assert info['entrypoint']==hex(start)and info['body']['ranges']==expected and info['body']['total_bytes']==sum(int(q['end'],16)-int(q['start'],16)+1 for q in expected)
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
assert {d for a,d in direct_calls}=={0x10080850,0x10080910,0x100808b0,0x10080a60,0x10057da0,0x100584f0,0x10057d40,0x100b42c0,0x1000c900,0x10069630,0x1007d400,0x100b44cb,0x10069210,0x1007d4d0}
assert raw(0x1014c530,4)==struct.pack('<f',1024.)
expected_strings={0x1014c478:'usage: pastedecal <decal name>\n',0x1014e1ec:'gfx/%s.tga',0x1014e1f8:'Detail texture %s not found!\n',0x1014e218:'Loaded detail texture %s\n'}
assert {int(q['address'],16):q['text']for q in e['literals']}==expected_strings
for a,t in expected_strings.items():assert raw(a,len(t)+1)==t.encode()+b'\0'
h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')];api=[]
for line in h.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
 if m:api.append(m[1])
for a,n in [(0x101b26a0,'Cmd_Argc'),(0x101b26a4,'Cmd_Argv'),(0x101b26a8,'Con_Printf'),(0x101b2668,'pfnAngleVectors'),(0x101b2758,'pEventAPI')]:assert api[(a-0x101b2608)//4]==n
h=(R/'external/hlsdk-portable/common/event_api.h').read_text();event=re.findall(r'\(\s*\*\s*(EV_\w+)\s*\)',h)
assert event[(0x38-4)//4]=='EV_SetTraceHull' and event[(0x3c-4)//4]=='EV_PlayerTrace' # initial version int
points={0x10059499:'push eax',0x1005949a:'call 0x10080a60',0x100594e9:'add esp,0x20',0x100594ec:'mov eax,0x1',0x1005950f:'jg 0x10059523',0x1005954a:'push 0x0',0x1005957a:'add esp,0x4',0x100595e3:'add esp,0x20',0x10058512:'mov eax,ds:0x101b2758',0x1005852b:'add esp,0x24',0x10069f2f:'mov esi,DWORD PTR [esi+0x28]',0x1006a04b:'mov DWORD PTR [ecx],0x0',0x1006a053:'mov ebx,DWORD PTR ds:0x104e8150',0x1006a0aa:'add edi,0x38',0x1006a0e4:'mov DWORD PTR [edx],eax',0x1006a0ef:'mov DWORD PTR [edx],eax',0x1006a12d:'mov esi,DWORD PTR [esi+0x24]',0x1006a146:'push 0x0',0x1006a14e:'push 0x1',0x1006a15f:'mov DWORD PTR [esi],eax',0x1006a18c:'mov eax,DWORD PTR [esi+0x20]',0x1006a198:'mov eax,0x1',0x1006a1ad:'push 0x28',0x1006a1bf:'je 0x1006a1cb',0x1006a1c1:'push DWORD PTR [esi]',0x1006a1de:'mov eax,0x1'}
for a,t in points.items():at(a,t)
from cache_verify import run_cache_tests
cache=run_cache_tests()
# input_verify supplied by independent analyst; its native instruction fixtures
# exercise call ordering and ABI, with external engine/reader/consumer mocks.
import input_verify
inputs=input_verify.run_input_tests()
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=5,source_c=5,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,primary_bytes=sum(end-int(start,16)for start,end in zip(primary,ends)),semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),cache=cache,inputs=inputs,checks=['independentPE/SHA/REA exact boundaries','SDKengine/event API slots and literal constants','native ABI vs misleading C signatures','actual cache constructor plus loader and allocation mocks'],unresolved=['mapping table parser and consumers/full resource lifecycle','second list payload roles','view state producer and server customdecal sender','runtime/hardware/GL/heap exception behavior'])))
