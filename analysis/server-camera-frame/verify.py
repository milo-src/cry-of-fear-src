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

assert len(e['source_c'])==len(e['ranges'])==9 and e['primary']==['10026db0']
body=next(q for q in e['ranges']if q['entry']=='0x10026db0')
assert body['start']=='0x10026db0' and body['end_exclusive']=='0x1002721c'
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def call(a,dst):
 assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==dst,hex(a)
for a,h in {
0x10026dbe:'8bbe2801000083ff02751583bef001000000750cc786280100000000000033ff',
0x10026de7:'f30f104824f30f104020f30f59c0f30f59c9f30f58c10f57c90f5ac0660f2ec87706f20f51c0eb05',
0x10026e14:'83bef001000000f20f5ac0f30f114424140f85e303000083ff020f84da030000',
0x10026e3d:'0f2f86cc0100000f86c4030000',0x10026e4a:'8bcb',
0x10026e51:'8b8e2801000085c00f849100000085c90f851a010000',
0x10026e67:'8b06516a016a058bcec7862801000005000000ff9098010000',
0x10026eb7:'d99ecc010000',0x10026ee3:'d800d99e2c010000',
0x10026ef0:'83f9050f8588000000',0x10026efd:'6a006a016a06ff9098010000',
0x10026f40:'d99ecc010000',0x10026f6c:'d800c7862801000000000000d99ed8010000',
0x10026f81:'f30f104c24140f57c00f2fc80f86c0000000',
0x10026f9c:'f780a8010000000004000f84a7000000',
0x10026fb2:'83f8050f849800000083f8010f848f000000',
0x10026fc8:'6a006a016a0ac7862801000001000000ff9098010000',
0x1002700d:'d95c2410f30f105424100f5acaf30f1000f20f590d481e1a100f5ac0f20f58c8660f5ac1',
0x10027037:'f30f1186cc0100000f57c0a188312210f30f5810f30f11962c010000',
0x10027053:'8b8e600100008bf98b5104',0x1002705e:'f782a8010000000004000f84cf000000',
0x1002706e:'0f2fc80f86c6000000',0x1002707d:'83f8050f84b700000083f8010f85ae000000',
0x10027098:'0f2f862c0100000f8698000000',
0x100270a5:'f30f104a24f30f104220f30f59c0f30f59c9f30f58c10f57c90f5ac0660f2ec87706f20f51c0eb05',
0x100270d2:'f20f5ac00f57c90f2ec19ff6c4447b5e',
0x100270e6:'6a006a016a0bff9098010000',
0x10027121:'8bbe60010000d95c2410f30f10442410f30f5800f30f11862c010000',
0x10027140:'8b4704f780a801000000000400740b0f2f4c24140f82b4000000',
0x10027163:'0f2f862c0100000f869e000000',
0x10027176:'83f8050f848f00000083f8010f8586000000',
0x1002718c:'6a006a016a0cff9098010000',0x100271c4:'ddd8',
0x100271c9:'f30f10000f5ac0f20f580500991a10660f5ac0f30f1186cc010000',
0x100271e9:'f30f10000f5ac0c7862801000000000000f20f5805281e1a10660f5ac0f30f1186d8010000',
0x1002720e:'8bce',0x10027215:'5f5e5b8be55dc3',
0x100f5da0:'33c03881aa0300000f95c0c3',0x100277c0:'b801000000c3',
0x1011d587:'8b07ff90d4010000',
0x1011da74:'8b078bcfff90cc01000085c0741383bf6801000011750a8b078bcfff90c4010000',
}.items():at(a,h)
for a,d in [(0x10026e0f,0x1016be90),(0x100270cd,0x1016be90),(0x10026e4c,0x100f5da0),(0x10027210,0x1011d560)]:call(a,d)
for a in [0x10026ea2,0x10026ed9,0x10026f2b,0x10026f62,0x10027000,0x10027114,0x100271ba]:call(a,0x1000f390)
# The seven identical push sequences prove which residual argument belongs to duration.
for a in [0x10026e89,0x10026ec0,0x10026f12,0x10026f49,0x10026fe7,0x100270fb,0x100271a1]:
 at(a,'ffb01c0200008b4604ffb00c020000ff157030221083c40450')
assert {int(q['address'],16):q['value']for q in e['constants']}=={0x101a1e48:0.5,0x101a9900:0.33,0x101a1e28:0.35}
for q in e['constants']:assert struct.unpack('<d',raw(int(q['address'],16),8))[0]==q['value']
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==10
assert {(f['name'],f['offset'],f['type_id'])for f in fields}>={('velocity','0x20',7),('flags','0x1a8',0),('m_iNextSprintAnim','0x12c',15),('m_bJustJumped','0x3aa',12)}
assert not any(f['offset']=='0x1f0' for f in fields)
assert len(e['vtables'])==2
for v in e['vtables']:
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
v=e['vtables'][0];assert v['rtti']=='.?AVCCamera@@'
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert all(slots[k]==v for k,v in {0x158:0x10026db0,0x198:0x1011f5d0,0x1cc:0x100277c0,0x1d4:0x10026c50,0x1c4:0x10027900}.items())
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==1 and notes[0]['address']=='0x10026db0' and e['target_executed'] is False
print(f'PASS 9 C / 9 ASM / {rows} byte rows / 10 save fields / 2 RTTI owners / 1 card; static only')

