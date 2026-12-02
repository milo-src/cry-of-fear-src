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
assert e['primary']=='100da1a0 100f4c30 100f66c0 101196c0 100e2a60'.split()
assert len(e['ranges'])==len(e['source_c'])==12
assert sum(q['primary']for q in e['source_c'])==5
expect(0x100da1ae,'ff159c2f2210');expect(0x100da1c1,'8b8e0c020000 85c9 7407 8b417c 85c0 7527')
expect(0x100da1d2,'68dc000000 51 ff1544302210');expect(0x100da1e8,'c70014b61d10 897004 5e5d c3 33c0 897004 5e5d c3')
v=e['vtables'][0];assert v['rtti']=='.?AVCSprayCan@@' and [q['name']for q in v['bases']]==['.?AVCSprayCan@@','.?AVCBaseEntity@@']
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert slots[8]==0x1000e1f0 and slots[4]==0x10017110 and slots[0xe0]==0x100f66c0
# Fixed-height initializer: actual float additions, angles vs v_angle, owner/frame, RET4.
expect(0x100f4c39,'0f57c0');expect(0x100f4c49,'f30f58d0');expect(0x100f4c50,'f30f58c8')
expect(0x100f4c59,'f30f580528971a10');assert struct.unpack('<f',raw(0x101a9728,4))[0]==32
expect(0x100f4c77,'f30f7e4274 660fd64150 8b427c 894158')
expect(0x100f4c8a,'8b820c020000 51 c70424cdcccc3d 89819c010000')
expect(0x100f4ca3,'c7803401000000000000 8b06 ff5008 5e 8be5 5d c20400')
expect(0x1000e1fa,'6a00 51 f30f110424 ff5004 5d c20400')
# Think owner getter, unconditional IndexOfEdict, ray, frames, removal then schedule.
expect(0x100f66ce,'8bb89c010000 85ff 7410 8b4f7c 85c9 7409');rel(0x100f66df,'e8',0x100dff60)
expect(0x100f66e4,'8bd8 eb03 83cbff 57 ff1564302210')
expect(0x100f66f2,'8b4e04 8bf8 83c150 51');rel(0x100f66fb,'e8',0x10119320)
assert struct.unpack('<f',raw(0x101afec4,4))[0]==128
expect(0x100f6753,'ffb29c010000 6a01 51 50');rel(0x100f675d,'e8',0x1011a800)
expect(0x100f6765,'83fbff 7516 8d45bc 6a0a 50');rel(0x100f6770,'e8',0x101180b0);rel(0x100f6776,'e8',0x10119900)
expect(0x100f6780,'8b4604 6a01 f30f2c8034010000 50 8d45bc 57 50');rel(0x100f6793,'e8',0x101196c0)
expect(0x100f6798,'8b4e04 8d43ff 660f6ec8 83c410 0f5bc9 f30f109134010000 0f2fd1')
expect(0x100f67b3,'0f28c2 f30f580590131a10 f30f118134010000 7209 56');rel(0x100f67c9,'e8',0x10119900)
expect(0x100f67d1,'8b06 51 8bce c70424cdcccc3d ff5008 5f5e5b 8be5 5d c3')
expect(0x10119aa7,'8188a801000000000040');expect(0x10119ab4,'c780d001000000000000')
# Player decal helper: custom skips lookup, ordered-equality return, exact wire widths.
expect(0x101196c3,'837d1400 56 8b7510 7517 85f6');rel(0x101196cf,'0f88',0x10119771)
expect(0x101196d5,'8b34f544b92110 85f6');rel(0x101196de,'0f88',0x10119771)
expect(0x101196e8,'f30f104710 0f2e0590131a10 9f f6c444 7b76')
expect(0x101196fa,'6a00 6a00 6a17 6a00 ff1500302210 6a70 ff1508302210 ff750c ff1508302210')
for at in [0x10119726,0x10119736,0x10119746]:expect(at,'ff151c302210')
expect(0x1011974c,'ff7730 ff1564302210 98 50 ff1510302210 56 ff1508302210 83c410 5f5e5d ff2504302210 5f5e5d c3')
# Full jump-table cases and guard exits.
assert {q['impulse']:q['target']for q in e['impulse_cases']if q['selector']!=4}=={99:'0x100e2b86',100:'0x100e2bec',201:'0x100e2d61',204:'0x100e2ea4'}
assert len(e['impulse_cases'])==106
for q in e['impulse_cases']:
 n=raw(0x100e2ef0+q['impulse']-99,1)[0];assert n==q['selector'] and struct.unpack('<I',raw(0x100e2edc+n*4,4))[0]==int(q['target'],16)
for at,target in [(0x100e2aa8,0x100e2ed5),(0x100e2add,0x100e2ed4),(0x100e2b17,0x100e2ed4),(0x100e2b49,0x100e2ed4)]:rel(at,'0f84',target)
expect(0x100e2b4f,'83bfa01e000000');rel(0x100e2b56,'0f85',0x100e2ed4)
expect(0x100e2b5c,'8bcf');rel(0x100e2b5e,'e8',0x100ea630)
expect(0x100e2b63,'8b4f04 8b9188010000 8d429d 83f869');rel(0x100e2b72,'0f87',0x100e2ebf)
expect(0x100e2b78,'0fb680f02e0e10 ff2485dc2e0e10')
expect(0x100e2b86,'a1e0642210 85c0 751c 8d7001 56 6850b91d10 ff1574302210 a3e0642210')
expect(0x100e2bab,'33f6 ffb10c020000 6a00 50 6a01 ff1500302210 56 ff1508302210')
expect(0x100e2bce,'85f6');rel(0x100e2bd0,'0f85',0x100e2ec7);expect(0x100e2bd6,'8935e0642210')
rel(0x100e2bf0,'e8',0x10119320);rel(0x100e2cbe,'e8',0x1011a800)
expect(0x100e2cc3,'8b45dc 83c418 85c0');expect(0x100e2cd1,'f30f1080f0010000 0f2e0570131a10 9f f6c444')
rel(0x100e2ce4,'0f8b',0x100e2ec7)
expect(0x100e2cef,'8b4f04 8b8098000000 0301 50 6858b91d10')
expect(0x100e2d08,'8b4704 8b88b8000000');expect(0x100e2d30,'f680a801000020')
expect(0x100e2d66,'f30f108764260000 0f2f00');rel(0x100e2d71,'0f87',0x100e2ec7)
rel(0x100e2d7b,'e8',0x10119320);rel(0x100e2e49,'e8',0x1011a800)
expect(0x100e2e56,'0f2e0590131a10 9f f6c444 7b64')
expect(0x100e2e68,'6a00 f30f1000 f30f5805bc462110 f30f118764260000');rel(0x100e2e7e,'e8',0x100da1a0)
expect(0x100e2e83,'83c404 8bc8 ff7704');rel(0x100e2e8b,'e8',0x100f4c30)
rel(0x100e2ea6,'e8',0x100dfb80);expect(0x100e2ebf,'52 8bcf');rel(0x100e2ec2,'e8',0x100dc0d0)
expect(0x100e2ec7,'8b4704 c7808801000000000000 5b5f5e 8be5 5d c3')
fields=0
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16));assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields+=1
for q in e['float_literals']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
for lit in e['literals']:assert raw(int(lit['address'],16),len(lit['text'])+1)==lit['text'].encode()+b'\0'
cv=e['cooldown_cvar'];nm,st,flags,value,nxt=struct.unpack('<5I',raw(0x102146b0,20));assert flags==cv['flags']==4 and value==nxt==0
assert raw(nm,15)==b'decalfrequency\0' and raw(st,3)==b'30\0'
# x86 flag truth table: zero/sign relationships independently clarify Ghidra NaN loss.
for relation,cf,zf,pf in [('less',1,0,0),('equal',0,1,0),('greater',0,0,0),('unordered',1,1,1)]:
 bits=(zf<<6)|(pf<<2);jnp=(bits.bit_count()%2)==1
 assert jnp==(relation=='equal')
 assert (not cf and not zf)==(relation=='greater')
 assert bool(cf)==(relation in ['less','unordered'])
for n in range(1,8):
 emitted=[];frame=0
 while True:
  emitted.append(frame);old=frame;frame+=1
  if old>=n-1:break
 assert emitted==list(range(n))
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert {n['address'][2:]for n in notes}==set(e['primary']) and len(notes)==5
assert fields==12
print(f'PASS 12 C / 12 ASM / {rows} byte rows / {fields} fields / 106 impulse entries / 5 cards; static only')
