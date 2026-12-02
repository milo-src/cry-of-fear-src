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

# Semantic anchors independently transcribed from the complete native bodies.
def expect(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,op,target):
 bs=bytes.fromhex(op);assert raw(a,len(bs))==bs
 assert a+len(bs)+4+struct.unpack('<i',raw(a+len(bs),4))[0]==target
assert e['primary']==['100f3bf0','1013f5f0','101413ce']
assert len(e['source_c'])==len(e['ranges'])==11
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[385,611,189]
expect(0x100f3bf5,'8d4508 c7042400008044')
rel(0x100f3c02,'e8',0x101186b0);rel(0x100f3d5a,'e8',0x101186b0)
rel(0x100f3c86,'e8',0x1013f5f0);rel(0x100f3d45,'e8',0x10119fe0)
expect(0x100f3ced,'ff90bc000000 85c0 7456')
expect(0x100f3cfb,'ff5078 8bd0 85d2 7449')
expect(0x100f3d12,'0f2e05342f2210 9f f6c444 7a24')
expect(0x100f3d24,'0f2e05382f2210 9f f6c444 7a12')
expect(0x100f3d36,'0f2e053c2f2210 9f f6c444 7b0a')
expect(0x10013550,'8b4904 33c0 83b97401000002 0f95c0 c3')
expect(0x10013ef0,'8bc1 c3')
expect(0x101186d7,'ff15882f2210');expect(0x101186e7,'ff1560302210')
expect(0x101186f0,'85c0 7406 8b467c');expect(0x1011a017,'ff15b82f2210')
rel(0x100eb4f0,'e8',0x100f3bf0)
expect(0x100eb4ca,'803d7664221000');expect(0x100eb4ff,'c6057664221000')
expect(0x100f17b4,'c6057664221001')
rel(0x100f196f,'e8',0x1011adc0)
expect(0x100f1974,'c786c804000000000000 5e5d c20400')
expect(0x100eb50d,'c787c804000000000000')
expect(0x10109df1,'c787c804000039050000')
expect(0x1013f5fb,'833dec28231001')
rel(0x1013f602,'0f82',0x1013f7d6);rel(0x1013f608,'0f87',0x1013f70b)
expect(0x1013f645,'660f6f11');expect(0x1013f655,'bf0f000000')
expect(0x1013f6ba,'f30f6f0a 660f6f11 660f74ca 660f74d0 660f74c8 660febd1 660fd7da')
expect(0x1013f727,'bb0f000000 0fb631 83c101 660f3a20c60f 660f73d801')
expect(0x1013f76c,'83c010 660f3a6340f00c 77d5 738b')
expect(0x1013f7a1,'f30f6f0a 83c610 83c210 660f3a634ef00c 7192 79cd')
expect(0x1013f83a,'33c0 5e5b5f 8ac2');rel(0x1013f841,'e9',0x101413ce)
expect(0x101413ce,'53 8bd8 c1e008 8b542408 f7c203000000 7415 8a0a')
expect(0x10141402,'bffffefe7e')
expect(0x1014141e,'81e100010181 7521 2500010181 74d3 2500010101 7508 81e600000080 75c4')
expect(0x10141447,'8b42fc 3ac3 7436 84c0 74ea 3ae3 7427 84e4 74e2')
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  a=int(f['record_va'],16);ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(a,16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  fields[(t['name'],f['name'])]=(off,ty,n,flags)
assert fields=={('ENTVARS','classname'):(0,1,1,0),('ENTVARS','origin'):(8,8,1,0),('MONSTER','m_vOriginalOrigin'):(0x1e4,7,1,0),('PLAYER','m_iPlayerSaveLock'):(0x4c8,10,1,0)}
for t in e['vtables']:
 for s in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(s['offset'],16),4))[0]==int(s['target'],16)
assert struct.unpack('<I',raw(0x101ce36c+0xbc,4))[0]==0x10013550
assert struct.unpack('<I',raw(0x101ce36c+0x78,4))[0]==0x10013ef0
assert [(x['address'],x['text'])for x in e['literals']]==[('0x101b0df0','monster_spitter'),('0x101a60d8','monster_'),('0x101a60e4','monster_generic')]
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
table=header[header.index('typedef struct enginefuncs_s'):]
table=table[:table.index('} enginefuncs_t;')]
names=re.findall(r'\(\*\s*(\w+)\s*\)',re.sub(r'/\*.*?\*/|//[^\n]*','',table,flags=re.S))
for q in e['api_slots']:
 assert int(q['address'],16)==0x10222f48+4*q['slot'] and names[q['slot']]==q['name']
audit=e['direct_reference_audit'];assert len(audit['field_offset_candidates'])==25
positive=audit['positive_field_candidates'];assert len(positive)==3
assert [x.split(':')[0]for x in positive]==['100eb50d','100f1974','10109df1']
assert all('-0x4c8]'in x for x in audit['field_offset_candidates']if x not in positive)
assert [x.split(':')[0]for x in audit['restore_pending_candidates']]==['100eb4ca','100eb4ff','100f17b4']
for line in positive+audit['restore_pending_candidates']:
 m=re.match(r'^([0-9a-f]{8}):\s*((?:[0-9a-f]{2}\s+)+)',line);assert m,line
 bs=bytes.fromhex(m[2]);assert raw(int(m[1],16),len(bs))==bs
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [q['address']for q in notes]==['0x'+a for a in e['primary']]
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS 11 C / 11 ASM / {rows} byte rows / 4 save fields / 2 RTTI owners / 3 cards; static only')

