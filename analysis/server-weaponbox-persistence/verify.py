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

def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,d):assert raw(a,5)==b'\xe8'+struct.pack('<i',d-a-5),hex(a)
rel(0x1011f56b,0x10018000)
at(0x1011f570,'85c075065f5e5dc204008b4e04a1883122106a0568f0b421108b91d00100008b80980000005668b8661e1085d2741003c28bcf50')
rel(0x1011f5a4,0x1011adc0)
at(0x1011f5a9,'5f5e5dc2040003018bcf50')
rel(0x1011f5b4,0x1011adc0);at(0x1011f5b9,'5f5e5dc20400')
rel(0x1011eca9,0x10017f30)
at(0x1011ecae,'85c075055e5dc204008b4d086a0568f0b421105668b8661e10')
rel(0x1011ecc7,0x10117010);at(0x1011eccc,'5e5dc20400')
# Full derived body: rule dispatch, four GiveAmmo args, exact -1 comparison,
# pickup entity sound source and unmodified caller-visible full EAX boolean.
at(0x10045640,'558bec568bf18b0de42e221085c9745c8b01ff502085c074536a006a2d8b4d086818df1a106a0f8b01ff909400000083f8ff74418b46046a646a0083ec08c7442404cdcc4c3fc704240000803f683cb51a106a03ffb00c020000')
rel(0x1004569a,0x100fc9f0)
at(0x1004569f,'83c41cb8010000005e5dc204006a006896000000eba833c05e5dc20400')
at(0x100fc430,'33c0c3');at(0x100c90b0,'b801000000c3')
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==7
assert [(f['name'],f['offset'],f['type_id'],f['count'],f['flags'])for f in e['save_tables'][0]['fields']]==[('m_rgAmmo','0x178',10,32,0),('m_rgiszAmmo','0xf8',1,32,0),('m_rgpPlayerItems','0xe0',3,6,0),('m_cAmmoTypes','0x1f8',10,1,0),('weaponmodel','0xdc',1,1,0)]
assert {(f['name'],f['offset'])for f in e['save_tables'][1]['fields']}=={('classname','0x0'),('targetname','0x1d0')}
assert {q['text']for q in e['literals']}=={'CWeaponBox','glock','weapons/item_get.wav'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
vts={q['rtti']:q for q in e['vtables']};assert len(vts)==5
for v in vts.values():
 vt=int(v['address'],16);col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
 for i,q in enumerate(v['bases']):
  desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
  assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
  assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
for name,mapping in [('.?AVCWeaponBox@@',{0x38:0x1011f560,0x3c:0x1011eca0}),('.?AVCGlockAmmo@@',{0x11c:0x10045640}),('.?AVCBasePlayer@@',{0x94:0x100e04d0}),('.?AVCHalfLifeRules@@',{0x20:0x100fc430}),('.?AVCHalfLifeMultiplay@@',{0x20:0x100c90b0})]:
 for off,dst in mapping.items():assert int(vts[name]['slots'][off//4]['target'],16)==dst
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 11 C / 11 ASM / {rows} byte rows / 7 save fields / 5 RTTI owners / 3 cards; static only')

