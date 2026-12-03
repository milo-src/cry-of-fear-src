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
primary='1009f1f0 10092260 100aa810'.split()
ends=[0x1009f218,0x100922bc,0x100aa815]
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
    assert (start<=dst<end or (a==0x100aa810 and dst==0x10092260)) and dst in ins;branches+=1
assert direct_calls==[]

assert struct.unpack('<I',raw(0x101c2f8c,4))[0]==0x101fd3b4
assert struct.unpack('<I',raw(0x101fd3b4+12,4))[0]==0x1021e1a0
assert raw(0x1021e1a8,len(b'.?AVCStaticDecal@@\0'))==b'.?AVCStaticDecal@@\0'
for off,target in [(0x2c,0x1009f1f0),(0x30,0x1000df90),(0x34,0x1000dba0),(0x118,0x1009bc60)]:assert struct.unpack('<I',raw(0x101c2f90+off,4))[0]==target
x=e['export'];assert x['name']=='env_static_decal'and x['target']=='0x100aa810'
ed=struct.unpack('<IIHHIIIIIII',raw(int(x['directory'],16),40));base=0x10000000
nm=base+struct.unpack('<I',raw(base+ed[9]+4*x['name_index'],4))[0]
ordinal=struct.unpack('<H',raw(base+ed[10]+2*x['name_index'],2))[0]
assert ordinal==x['ordinal_index'] and raw(nm,17)==b'env_static_decal\0'
assert base+struct.unpack('<I',raw(base+ed[8]+4*ordinal,4))[0]==0x100aa810
info=json.loads((P/'002-procedure_info.json').read_text(encoding='utf8'))['structuredContent']['normalized_result'];assert info['classification']['thunk']is True and info['classification']['thunk_target']=='0x10092260'
for q in e['save_tables'][0]['fields']:
 typ,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16))
 assert (typ,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']) and raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['name'],q['offset'])for q in e['save_tables'][0]['fields']]==[('solid','0x10c'),('movetype','0x108'),('effects','0x118')]
h=(R/'external/hlsdk-portable/engine/eiface.h').read_text();h=h[h.index('typedef struct enginefuncs_s'):h.index('} enginefuncs_t')]
api=re.findall(r'\(\s*\*\s*(\w+)\s*\)',h)
for a,name in [(0x10222f9c,'pfnCreateEntity'),(0x10223044,'pfnPvAllocEntPrivateData')]:assert api[(a-0x10222f48)//4]==name
h=(R/'external/hlsdk-portable/common/const.h').read_text()
for name,value in [('SOLID_NOT',0),('MOVETYPE_NONE',0),('EF_NODRAW',128)]:assert int(re.search(r'^#define\s+'+name+r'\s+(\d+)',h,re.M)[1])==value
points={0x1009f1f0:'mov eax,DWORD PTR [ecx+0x4]',0x1009f1f3:'mov DWORD PTR [eax+0x10c],0x0',0x1009f200:'mov DWORD PTR [eax+0x108],0x0',0x1009f20d:'or DWORD PTR [eax+0x118],0x80',0x1009f217:'ret',0x10092264:'mov esi,DWORD PTR [ebp+0x8]',0x10092267:'mov DWORD PTR [ebp+0x8],esi',0x1009226e:'call DWORD PTR ds:0x10222f9c',0x10092278:'lea esi,[eax+0x80]',0x10092281:'mov ecx,DWORD PTR [esi+0x20c]',0x1009228b:'mov eax,DWORD PTR [ecx+0x7c]',0x10092290:'jne 0x100922b9',0x10092292:'push 0xdc',0x10092298:'call DWORD PTR ds:0x10223044',0x100922a1:'mov DWORD PTR [ebp+0x8],eax',0x100922a8:'mov DWORD PTR [eax],0x101c2f90',0x100922ae:'mov DWORD PTR [eax+0x4],esi',0x100922b4:'xor eax,eax',0x100922b6:'mov DWORD PTR [eax+0x4],esi',0x100aa810:'jmp 0x10092260'}
for a,t in points.items():at(a,t)
from native_tests import run_tests
fixtures=run_tests();assert fixtures['cases']==107
print(json.dumps(dict(result='PASS',target_executed=False,primary_bodies=3,existing_source_c=3,new_c=0,assembly_ranges=3,verified_byte_rows=rows,primary_bytes=137,branches=branches,direct_calls=0,semantic_checkpoints=len(points),fixtures=fixtures,checks=['PE bytes, hashes, original C index and fresh REA exact body/thunk metadata','native ENTVARS and SDK engine dispatch/constants','RTTI/vtable and original PE export binding','factory reuse/creation/allocation/failure ABI, actual Spawn writes'],unresolved=['engine allocation policy and exceptional paths','map entvars parsing and actual resource availability','end-to-end rendering and remaining server backlog'])))
