from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0];sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
ss=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
def raw(a,n):
 for s in ss:
  d=a-base-s[2]
  if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
 raise AssertionError((hex(a),n))
for q in e['source_c']+e['support_documents']:assert sha(R/q['path'])==q['sha256']
rows=0
for q in e['ranges']:
 p=R/q['path'];assert sha(p)==q['sha256'];lo=int(q['start'],16);hi=int(q['end_exclusive'],16);pos=lo
 assert hashlib.sha256(raw(lo,hi-lo)).hexdigest()==q['binary_range_sha256']
 for line in p.read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
  if m:
   at=int(m[1],16);bs=bytes.fromhex(m[2]);assert at==pos and raw(at,len(bs))==bs;pos+=len(bs);rows+=1
 assert pos==hi
for q in e['raw']:
 bs=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(bs))==bs
v=e['vtables'][0];assert v['rtti']=='.?AVCLocusAlias@@' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCLocusAlias@@','.?AVCBaseAlias@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(21,'pfnCreateEntity'),(63,'pfnPvAllocEntPrivateData'),(70,'pfnEntOffsetOfPEntity')]
assert e['exports']==[dict(name='locus_alias',entry='0x100ba010',ordinal=662)]
assert e['block_name']=='CLocusAlias' and raw(0x101d2d70,12)==b'CLocusAlias\0'
assert len(v['slots'])==75
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert {k:slots[k]for k in [0x24,0x38,0x3c,0x48,0xe8,0x11c,0x120,0x124,0x128]}=={0x24:0x1000dab0,0x38:0x100b97d0,0x3c:0x100b9710,0x48:0x100b96c0,0xe8:0x100b9990,0x11c:0x100b9200,0x120:0x1000d530,0x124:0x1000d500,0x128:0x100b91e0}
assert [(q['name'],q['offset'],q['type_id'],q['count'],q['flags'])for q in e['save_tables'][1]['fields']]==[('m_hValue','0xe0',4,1,0),('m_hChangeTo','0xe8',4,1,0)]
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'0x100b7f90':92,'0x100ba010':5,'0x100b97d0':95,'0x100b9710':49,'0x100b96c0':48,'0x100b9990':34,'0x100b9200':98,'0x100b91e0':29}
assert {a:sizes[a]for a in expected}==expected
anchors=[
 (0x100b7fc2,'68f0000000'),(0x100b7fd8,'c700442c1d10'),(0x100b7fe4,'33c0897004'),(0x100ba010,'e97bdfffff'),
 (0x100b96da,'e8b1ee0500'),(0x100b96e2,'8d8ee000000050e852e0f5ff'),
 (0x100b9994,'ff7508'),(0x100b9999,'8d8ee8000000e89cddf5ff'),(0x100b99a4,'56e836d90500'),(0x100b99af,'c21000'),
 (0x100b91e0,'8b81e80000008d89e80000008941f88b41048941fc6a00e844e5f5ffc3'),
 (0x100b9205,'8db9e0000000'),(0x100b920d,'e86ee5f5ff'),(0x100b921b,'7430'),
 (0x100b9220,'e87be5f5ff'),(0x100b922e,'ff1560302210'),(0x100b923f,'ff1560302210'),
 (0x100b9248,'3bf05e7e0d'),(0x100b924f,'e83ce5f5ff'),(0x100b9257,'c20400'),
 (0x100b97db,'e8e048f5ff'),(0x100b97e0,'85c07506'),(0x100b97f2,'6a0268186c2110'),
 (0x100b97f9,'8b91d0010000'),(0x100b9806,'68702d1d10'),(0x100b9814,'e8a7150600'),(0x100b9824,'e897150600'),
 (0x100b9719,'e8e248f5ff'),(0x100b9727,'8b4d086a0268186c21105668702d1d10'),(0x100b9737,'e8d4d80500'),
 (0x10117301,'81496000100000'),(0x10118732,'ff9228010000'),(0x10118738,'a1903122108b80fc000000'),
 (0x10017ba0,'8b0185c074088b50043b5104740233c0c3')]
for a,h in anchors:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
assert len(e['source_c'])==len(e['ranges'])==18
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 18 C / 18 ASM / {rows} byte rows / 6 descriptors / eight cards; static only')
