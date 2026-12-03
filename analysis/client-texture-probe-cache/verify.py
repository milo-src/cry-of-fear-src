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
primary='100692d0 1006a1f0 100630e0'.split()
ends=[0x100693ce,0x1006a30c,0x10063148]
assert e['primary']==primary and e['target_executed']is False
assert len(e['source_c'])==3 and len(e['ranges'])==5
meta=json.loads((R/'decompiled/client/captures/texture-probe-cache-native/capture.json').read_text());assert len(meta['functions'])==3 and meta['binary_sha256']==e['sha256']
all_records=[]
for prefix,n in [('rea',4),('rea-scale',2)]:
 assert json.loads((P/(prefix+'-verification.json')).read_text())==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 request=json.loads((P/(prefix+'-request.json')).read_text());assert len(request['queries'])==n and request['target_executed']is False
 data=json.loads((P/(prefix+'-evidence.json')).read_text(encoding='utf8'));assert len(data['records'])==n;all_records+=data['records']
records={x['evidence_id']:x for x in all_records}
for f,start,end in zip(meta['functions'],map(lambda a:int(a,16),primary),ends):
 q=records[f['evidence_id']];assert q['operation']=='procedure_pseudo_code' and q['parameters']['procedure']==f['procedure']=='ram:'+hex(start) and q['subject']['digest']['sha256']==e['sha256']
 p=R/'decompiled/client/captures/texture-probe-cache-native'/f['file'];assert sha(p)==f['sha256']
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
assert {d for a,d in direct_calls}=={0x10053c70,0x10069630,0x1007d400}
expected_strings={0x1014e318:'Error: LoadCacheTexture failed: MAX_CACHED_TEXTURES exceeded!\n',0x1014e148:'_detail.txt',0x1014e258:'Loaded texture data for %s\n',0x1014e274:'gfx/bumpmaps/%s.tga',0x1014e288:'gfx/bumpmaps/%s_gloss.tga'}
assert {int(q['address'],16):q['text']for q in e['literals']}==expected_strings
for a,t in expected_strings.items():assert raw(a,len(t)+1)==t.encode()+b'\0'
h=(R/'external/hlsdk-portable/engine/cdll_int.h').read_text();h=h[h.index('typedef struct cl_enginefuncs_s'):h.index('} cl_enginefunc_t')];api=[]
for line in h.splitlines():
 m=re.search(r'\(\s*\*\s*(\w+)\s*\)',line)or re.search(r'\*\s*(p\w+)\s*;',line)
 if m:api.append(m[1])
for a,n in [(0x101b2744,'COM_LoadFile'),(0x101b274c,'COM_FreeFile'),(0x101b2730,'pfnGetLevelName'),(0x101b2748,'COM_ParseFile')]:assert api[(a-0x101b2608)//4]==n
gl=json.loads((R/'analysis/graphics/native-gl-dispatch-map.json').read_text())
assert gl['binary_sha256']==e['sha256']
for api_name,addr in [('glGetIntegerv','0x101be6b8'),('glTexParameteri','0x101be738'),('glMatrixMode','0x101be6d4'),('glLoadIdentity','0x101be6cc'),('glScalef','0x101be700')]:
 q=next(x for x in gl['entries']if x['api']==api_name);assert addr in q.values(),q
optional=json.loads((R/'analysis/graphics/gl-optional-dispatch-map.json').read_text())
q=next(x for x in optional['assignments']if x['api']=='glActiveTextureARB')
assert optional['binary_sha256']==e['sha256'] and q['native_address']=='0x101be764' and q['offset']=='0x16c'
assert sha(R/q['source_file'])==q['source_sha256']
points={0x100692d6:'mov ecx,0x101be5f8',0x100692f4:'push 0x5',0x1006930c:'cmp BYTE PTR [esi+0x2],0x2',0x10069318:'cmp BYTE PTR [esi+0x10],0x18',0x10069326:'push 0xd33',0x100693aa:'mov eax,0x1',0x100693b5:'call DWORD PTR ds:0x101b274c',0x1006a1fb:'cmp DWORD PTR ds:0x104e8154,edi',0x1006a23e:'add ebx,0x44',0x1006a241:'cmp edi,DWORD PTR ds:0x104e8154',0x1006a249:'cmp edi,0x100',0x1006a24f:'jne 0x1006a28b',0x1006a267:'mov DWORD PTR ds:0x104ec558,0x1',0x1006a28b:'push 0x0',0x1006a2a3:'mov DWORD PTR [ecx+0x104e8198],eax',0x1006a2c7:'mov BYTE PTR [ecx+esi*1-0x1],al',0x1006a2cf:'inc DWORD PTR ds:0x104e8154',0x1006a2d5:'cmp DWORD PTR [ebp+0x10],0x0',0x1006a2ea:'call DWORD PTR ds:0x101be738',0x1006a2ff:'call DWORD PTR ds:0x101be738',0x1006a305:'mov eax,DWORD PTR [edi]',0x1006a433:'mov DWORD PTR ds:0x104e8150,0x0',0x1006a599:'call 0x100f9a9c',0x1006a5ab:'call 0x100f9a9c',0x1006a5cb:'cmp ecx,0x10',0x1006a5e9:'cmp ecx,0x20',0x1006a645:'mov DWORD PTR [esi+0x104e1180],eax',0x1006a651:'mov DWORD PTR [esi+0x104e1184],eax',0x1006a697:'cmp edx,0x200',0x1006a6cb:'mov eax,0x1',0x100695d0:'mov DWORD PTR [esi+0x14],eax',0x100695d9:'mov DWORD PTR [esi+0x20],eax',0x100695e2:'mov DWORD PTR [esi+0x24],eax',0x100695e8:'mov DWORD PTR [eax+0x2c],esi',0x100695ee:'mov DWORD PTR [eax+0x24],0xfffffd66'}
for a,t in points.items():at(a,t)
from native_tests import run_tests
fixtures=run_tests()
from scale_verify import run_scale_tests
scale=run_scale_tests()
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=3,source_c=3,reused_reviewed_support=2,assembly_ranges=len(e['ranges']),verified_byte_rows=rows,primary_bytes=sum(end-int(start,16)for start,end in zip(primary,ends)),semantic_checkpoints=len(points),branches=branches,direct_calls=len(direct_calls),fixtures=fixtures,scale=scale,checks=['PE/SHA/continuous bytes/complete C/exact provider boundaries','SDK engine and pinned original GL dispatch mapping','probe disposal asymmetry and all accepted dimensions','cache exact path key/limit/name overflow/callback order','known mapping parser and attachment field bridge statically re-read'],unresolved=['generic cache reset/lifetime and probe reachability','engine file allocator/GL driver/runtime behavior','atoi internals and complete parser transport limits','all original alias/bulk lifetime writers'])) )
