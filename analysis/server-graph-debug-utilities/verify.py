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

def expect(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,op,target):
 bs=bytes.fromhex(op);assert raw(a,len(bs))==bs
 assert a+len(bs)+4+struct.unpack('<i',raw(a+len(bs),4))[0]==target
assert e['primary']=='100cf190 10119620 10119330 1011934f 10119420 10119480'.split()
assert len(e['ranges'])==len(e['source_c'])==11 and sum(q['primary']for q in e['source_c'])==6
# Graph readiness, lower bound only, and particle args.
expect(0x100cf199,'833e00');rel(0x100cf19c,'0f84',0x100cf2ec)
expect(0x100cf1a2,'837e0400');rel(0x100cf1a6,'0f84',0x100cf2ec)
expect(0x100cf1ac,'8b4508 85c0 7918');expect(0x100cf1b3,'50 6828681d10 6a02 ff153c302210')
expect(0x100cf1cd,'8b7e0c 6bd858 6a14 68ff000000 68342f2210 03fb 57');rel(0x100cf1e2,'e8',0x10119620)
expect(0x100cf1e7,'8b4720 83c410 85c0 7f13 684c681d10 6a02 ff153c302210 8b4720')
expect(0x100cf211,'8b560c 6a00 6a00 6a17 8b441a24 03c1 6a00 8d0c40 8b4610 6b44c80458')
expect(0x100cf22d,'f30f7e0410 8b441008 660fd645f4 8945fc ff1500302210 6a66 ff1508302210')
for at in [0x100cf25c,0x100cf270,0x100cf28c,0x100cf29c,0x100cf2ac,0x100cf2c4]:expect(at,'ff151c302210')
for at in [0x100cf27f,0x100cf2b7]:expect(at,'f30f5805d81e1a10')
expect(0x100cf2cd,'ff1504302210 8b4d08 41 894d08 3b4f20');rel(0x100cf2dd,'0f8c',0x100cf211)
expect(0x100cf2e9,'c20400');expect(0x100cf2ec,'6890671d10 6a02 ff153c302210')
expect(0x100dc634,'50 b9b0382210');rel(0x100dc63a,'e8',0x100cf190)
# uint32 -> signed-double plus 2**32 correction -> float; two raw double entries.
expect(0x10119623,'8b4514 83ec08 660f6ec0 f30fe6c0 c1e81f f20f5804c5605a1e10 8b4510 660f5ac0')
expect(0x1011964a,'660f6ec0 f30fe6c0 c1e81f f20f5804c5605a1e10 660f5ac0')
expect(0x10119667,'ff750c ff7508 ff15f02f2210 83c410 5d c3')
assert struct.unpack('<2d',raw(0x101e5a60,16))==(0.0,4294967296.0)
for at in [0x100cefda,0x100cf039,0x100cf0a4,0x100cf103,0x100cf171]:rel(at,'e8',0x10119620)
# Split metadata but one stack frame: null return then JNE into continuation.
expect(0x10119330,'55 8bec 6a01 ff1568302210 f30f105d14 83c404 33c9 f30f59db 85c0 7502 5d c3')
expect(0x1011934f,'53 56 57 8b3d88312210 be01000000 39b794000000');rel(0x10119363,'0f8e',0x10119419)
expect(0x10119369,'8b5d10 0588000000 f20f1025481e1a10')
expect(0x10119380,'83b878ffffff00 757e f680a001000028 7475')
expect(0x1011939e,'0f2fc3 7764');expect(0x101193b5,'0f2fd3 774d');expect(0x101193e9,'0f2fc3 7719')
expect(0x101193ba,'f30f1080d0000000 f30f5880c4000000 f30f104b08 0f5ac9 0f5ac0 f20f59c4 f20f5cc8 660f5ac1')
expect(0x101193ee,'8b50f4 85d2 7412 8b7d08 89148f 41 3b4d0c 7d18')
expect(0x10119407,'46 052c030000 3bb794000000');rel(0x10119413,'0f8c',0x10119380)
expect(0x10119419,'5f 5e 8bc1 5b 5d c3')
# The fixed goal snapshot and all four forwarded arguments.
expect(0x10119430,'8b450c ff7514 8b4d08 51 f30f1000 f30f1145f0 f30f104004 f30f1145f4 f30f104008 8d45f0 f30f1145f8 f30f104510 f30f110424 50 51 ff15742f2210')
rel(0x10119474,'e8',0x1013dbb3);expect(0x10119479,'8be5 5d c3')
expect(0x10041796,'6a01');expect(0x1004186e,'50 ffb60c020000');rel(0x10041875,'e8',0x10119420);expect(0x1004187a,'83c410')
# Parametric setup: by-value vectors and caller-supplied skip edict.
expect(0x10119489,'f30f7e450c 8b4514 56 57 8b7d08 8db78c000000 660fd606 894608 8d4518 50')
rel(0x101194a7,'e8',0x10119320);expect(0x101194b1,'f30f100db8541d10')
expect(0x101194cd,'ff7524');expect(0x101194d8,'6a01');rel(0x10119504,'e8',0x1011a800)
expect(0x10119516,'660fd68780000000 898788000000')
expect(0x10119582,'0f5ac2 660f2ec8 7706 f20f51c0 eb05');rel(0x10119591,'e8',0x1016be90)
expect(0x10119596,'0f57c9 f20f5ac8 0f57c0 0f2fc8 f30f114c2418 7647')
expect(0x101195d4,'0f5ac0 660f2ec8 7706 f20f51c0 eb05');rel(0x101195e3,'e8',0x1016be90)
expect(0x101195e8,'f20f5ac0 f30f5e442418')
expect(0x101195f2,'a188312210 8b00 89879c000000 a188312210 f30f5800 f30f118798000000 5f5e 8be5 5d c3')
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
assert fields==6
assert {f['name']:f['offset']for f in e['save_tables'][0]['fields']}==dict(origin='0x8',velocity='0x20',angles='0x50',absmin='0xc4',absmax='0xd0',flags='0x1a8')
all_offsets=[struct.unpack('<IIIhH',raw(0x1021aae0+i*16,16))[2]for i in range(102)]
assert all(a not in all_offsets for a in [0x80,0x8c,0x98,0x9c])
# Independently derive the named SDK prefix offsets used for parametric fields.
header=(R/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
header=re.sub(r'/\*.*?\*/|//[^\n]*','',header,flags=re.S)
prefix=header.split('typedef struct entvars_s',1)[1].split('int\t\tfixangle',1)[0]
layout={};offset=0
for ty,name in re.findall(r'\b(string_t|vec3_t|float)\s+(\w+)\s*;',prefix):
 layout[name]=offset;offset+=12 if ty=='vec3_t' else 4
assert {n:layout[n]for n in ['endpos','startpos','impacttime','starttime']}==dict(endpos=0x80,startpos=0x8c,impacttime=0x98,starttime=0x9c)
for q in e['float_literals']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
for q in e['double_literals']:assert struct.unpack('<d',raw(int(q['address'],16),8))[0]==q['value']
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
api={q['address']:q['name']for q in e['api_slots']}
assert api['0x10222ff0']=='pfnParticleEffect' and api['0x10222f74']=='pfnMoveToOrigin' and api['0x10223068']=='pfnPEntityOfEntIndex'
assert all(x['searched_files']==8000 for x in e['saved_c_references'].values())
for a,x in e['saved_c_references'].items():
 for q in x['matches']:assert sha(R/q['path'])==q['sha256']
assert not e['saved_c_references']['10119330']['matches'] and not e['saved_c_references']['10119480']['matches']
try:raw(0x10222f34,12)
except AssertionError:pass
else:raise AssertionError('particle direction unexpectedly file backed')
# Symbolic edge witnesses, not execution of the target or SSE exception emulation.
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
for value in [0,255,0x7fffffff,0x80000000,0xffffffff]:
 signed=value if value<0x80000000 else value-0x100000000
 result=f32(float(signed)+(4294967296.0 if value>>31 else 0.0));assert result==f32(value)
assert f32(0xffffffff)==4294967296.0
for distance_squared,radius_squared,accepted in [(25.,25.,True),(26.,25.,False),(float('nan'),25.,True),(25.,float('nan'),True)]:
 assert (not(distance_squared>radius_squared))==accepted
for capacity in [-2,0,1,3]:
 count=0
 for _ in range(5):
  count+=1
  if count>=capacity:break
 assert count==max(1,capacity)
for speed in [0.,-1.,float('nan')]:assert not(speed>0.)
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==6 and {x['address'][2:]for x in notes}==set(e['primary'])
print(f'PASS 11 C / 11 ASM / {rows} byte rows / {fields} fields / 6 cards (5 logical procedures); static only')
