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

v=e['vtables'][0];assert v['rtti']=='.?AVCGibShooter@@' and v['address']=='0x101c11e4'
assert [q['name']for q in v['bases']]==['.?AVCGibShooter@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
expected={0x2c:0x1009ea80,0x30:0x10099670,0x34:0x100975e0,0x38:0x1009b350,0x3c:0x1009a8d0,0x11c:0x10093e40}
assert {k:slots[k]for k in expected}==expected
for v in e['vtables']:
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[3,12,6]
assert [q['name']for q in e['save_tables'][1]['fields']]==['m_iGibs','m_iGibCapacity','m_iGibMaterial','m_iGibModelIndex','m_flVariance','m_flGibLife','m_iszTargetname','m_iszPosition','m_iszVelocity','m_iszVelFactor','m_iszSpawnTarget','m_iBloodColor']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals']]==['CGibShooter','models/germanygibs.mdl','models/hgibs.mdl','models/agibs.mdl','violence_hgibs','GibShooter Body is <= 1!\n','m_iGibs','m_flVelocity','m_flVariance','m_flGibLife','m_iszTargetName','m_iszPosition','m_iszVelocity','m_iszVelFactor','m_iszSpawnTarget','m_iBloodColor','gib']
assert [q['bytes_hex']for q in e['constants']]==['00000000','000080bf','000000c0']
assert list(struct.unpack('<9I',raw(0x100ad080,36)))==[0x100ad042,0x100ad022,0x100ad052,0x100ad032,0x100ad062,0x100ad072,0x100ad042,0x100ad042,0x100ad062]
expected_sounds=[('wood',[1,2,3]),('flesh',[1,2,3,5,6,7]),('glass',[1,2,3]),('metal',[1,2,3]),('concrete',[1,2,3])]
for q,(name,indices)in zip(e['sound_arrays'],expected_sounds):
 assert q['names']==[f'debris/{name}{i}.wav'for i in indices]
 assert list(struct.unpack('<'+'I'*len(indices),raw(int(q['address'],16),4*len(indices))))==[int(a,16)for a in q['pointers']]
 for addr,txt in zip(q['pointers'],q['names']):assert raw(int(addr,16),len(txt)+1)==txt.encode()+b'\0'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'10091d20':92,'1009ea80':114,'10099670':74,'100975e0':599,'1009b350':95,'1009a8d0':49,'10093e40':397,'100ad010':111,'100ad0b0':63}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[(0x10091d52,'681c01000051'),(0x10091d68,'c700e4111c10897004'),(0x10091d74,'33c0897004'),
(0x1009ea85,'ff5030'),(0x1009ea8b,'c7800c01000000000000'),(0x1009ea98,'c7801801000080000000'),(0x1009eaaa,'0f2e0570131a10'),(0x1009eab7,'c786000100000000c841'),(0x1009eacf,'83b81401000000'),(0x1009eade,'ff15582f2210'),
(0x10099670,'833dec2e221001'),(0x1009967c,'b810131c1050'),(0x10099692,'81be18010000c3000000'),(0x1009969c,'b970ec1b10b884ec1b100f45c1'),(0x100996b2,'8986f8000000'),
(0x10097629,'8987f00000008987ec000000'),(0x10097677,'0f8428010000'),(0x100976b8,'d99ffc000000'),(0x100976e9,'d99f00010000'),(0x1009771b,'898704010000'),(0x1009774d,'898708010000'),(0x1009777f,'89870c010000'),(0x100977a8,'ff1554302210'),(0x100977b1,'898710010000'),(0x100977e3,'898714010000'),(0x10097814,'898718010000'),
(0x1009b372,'6a0c68a03b2110'),(0x1009b379,'8b91d0010000'),(0x1009b385,'566804131c10'),(0x1009a8ea,'6a0c68a03b2110566804131c10'),
(0x10093e4e,'ff152c302210'),(0x10093e65,'9ff6c4447a09'),(0x10093e71,'c21800'),(0x10093eaf,'3dc3000000'),(0x10093ec0,'b8c3000000'),(0x10093ed5,'8b8718010000'),(0x10093ee2,'b8f7000000'),(0x10093ee7,'8986dc000000'),(0x10093ef0,'83b814010000017f13'),(0x10093f0c,'8b801401000048506a01'),(0x10093f16,'ff15b0302210'),(0x10093f39,'f30f104658f30f5c00'),(0x10093f4d,'d88f00010000'),(0x10093f63,'0f2fc1f30f118ee80000007617'),(0x10093f7d,'c786e800000000000000'),(0x10093fb1,'d9585c'),(0x10093fc0,'d95860'),(0x10093fca,'c21800'),
(0x100ad016,'83f8087757ff248580d00a10'),(0x100ad075,'33c0c70100000000'),(0x100ad0ba,'c745fc00000000'),(0x100ad0d4,'85ff7e10'),(0x100ad0d8,'ff34b3'),(0x100ad0e4,'3bf77cf0')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009eac4,0x10102b80),(0x10099682,0x10116990),(0x100996aa,0x10116990),(0x10097621,0x1016b55e),(0x100976b0,0x1016f5ec),(0x100976e1,0x1016f5ec),(0x1009780c,0x1016b55e),(0x1009782b,0x101023c0),(0x1009b35b,0x10102ac0),(0x1009b394,0x1011adc0),(0x1009b3a4,0x1011adc0),(0x1009a8d9,0x10102850),(0x1009a8f7,0x10117010),(0x10093e77,0x1002a8e0),(0x10093ebb,0x1008ac80),(0x10093ed0,0x1008ac80),(0x10093edd,0x1008ac80),(0x100ad0c5,0x100ad010),(0x100ad0db,0x10116a30)]:call(a,t)
assert len(e['source_c'])==21 and len(e['ranges'])==22
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 21 C / 22 ASM / {rows} byte rows / {len(fields)} descriptors / 18 sounds / 9 cards; static only')
