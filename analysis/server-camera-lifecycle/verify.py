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

assert len(e['source_c'])==len(e['ranges'])==18
assert e['primary']=='100277d0 10027220 10026bf0 10026d70 10026d10 10027760 100277c0 10027900 10026c50'.split()
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def call(a,dst):
 assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==dst,hex(a)
for a,h in {
0x100277d5:'ba54b81a10',0x100277dd:'2b9098000000',0x100277ea:'ff5030',
0x100277ed:'8b8e70010000c7866801000005000000',0x1002781f:'ff15502f2210',
0x10027828:'c786e4010000ffffffff',0x10027839:'83be1001000000',
0x10027840:'c786580100000b000000c7865c0100009a020000',
0x10027860:'a188312210b988b81a102b8898000000898e1001000074e8',
0x10027878:'8b867401000085c07406898610010000',
0x10027890:'c7806001000063000000',0x1002789f:'2b8898000000898e0c010000',
0x10027255:'8b866c01000083c41485c07409',0x1002726b:'8b86700100005e85c07407',
0x10026bf0:'8b91680100008b8160010000',0x10026bfe:'c7812801000000000000',
0x10026c0a:'80bc02f403000000',0x10026c12:'68489b1a10751a',
0x10026c19:'6a0168f49a1a1068b4b81a10',0x10026c25:'c68402f403000001',
0x10026c33:'6a0768f49a1a1068b4b81a10',
0x10026d73:'6a006a016a02',0x10026d7b:'ff9098010000',0x10026d90:'0f5ac0',
0x10026d94:'f20f5805481e1a10',0x10026d9c:'660f5ac0f30f118008030000',
0x10026d26:'894818c7400800000000c7400cffffffffc7401000000000c74014ffffffffc7401cffffffffc70006000000c7400400000000c7402005000000c7402801000000b8010000005dc20400',
0x10027760:'c20000',0x100277c0:'b801000000c3',0x1011ab20:'a188312210d900c3',
0x10027917:'0f2f45fc7773',0x1002792e:'0f2fc1775d',0x1002793b:'0f2fc17750',
0x10027940:'83be28010000007547',0x1002794d:'6a006a016a00ff9098010000',
0x10027962:'ffb01c0200008b4604ffb00c020000ff157030221083c40450',
0x10027988:'d800d99ed8010000',
0x10026c64:'0f2fc10f8794000000',0x10026c75:'0f2fc10f8783000000',
0x10026c86:'0f2fc17776',0x10026c8b:'83be2801000000756d83be40010000007564',
0x10026c9d:'68570200006a00ff15b0302210',0x10026cad:'83f832754f6a026a00ff15b0302210',
0x10026cbf:'83e800742d83e801741683e8017533',
0x10026cce:'508b068bce6a016a09ff9098010000',
0x10026ce3:'6a006a016a08ff9098010000',0x10026cf5:'6a006a016a04ff9098010000',
}.items():at(a,h)
for a,d in [(0x10027834,0x1011d150),(0x10027228,0x10116990),(0x10027232,0x10116990),(0x1002723c,0x10116990),(0x10027246,0x10116a30),(0x10027250,0x10116a30),(0x10027263,0x10116940),(0x10027277,0x10116940),(0x10026c2d,0x1011c1a0),(0x10026c3f,0x1011c1a0),(0x10027907,0x1011ab20),(0x1002797b,0x1000f390)]:call(a,d)
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==0.5
literals={0x101ab854:'weapon_camera',0x101ab864:'models/weapons/camera/w_camera.mdl',0x101ab888:'inventoryitems/weapons/weapon_camera.txt',0x101ab8b4:'models/weapons/camera/v_camera.mdl',0x101a9af4:'models/null.mdl',0x101a9b48:'crowbar',0x101ab8d8:'weapons/camera/flash_charge.wav',0x101ab8f8:'weapons/camera/take_photo.wav'}
assert {int(q['address'],16):q['value']for q in e['literals']}==literals
for a,s in literals.items():assert raw(a,len(s)+1)==s.encode()+b'\0'
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==16
assert sorted((f['type_id'],f['count'])for f in fields if f['name']=='m_iSprintIdleAnim1')==[(10,1),(15,1)]
assert all(f['offset']=='0x158'for f in fields if f['name']=='m_iSprintIdleAnim1')
assert [(f['offset'],f['type_id'],f['count'])for f in fields if f['name']=='m_bFirstDeploy']==[('0x3f4',12,33)]
assert len(e['vtables'])==2
for v in e['vtables']:
 assert all(q['mdisp']==0 for q in v['bases'])
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
v=e['vtables'][0];assert v['rtti']=='.?AVCCamera@@'
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
for off,dst in {0x2c:0x100277d0,0x30:0x10027220,0x13c:0x10026d10,0x144:0x10026bf0,0x14c:0x10026d70,0x158:0x10026db0,0x198:0x1011f5d0,0x1a4:0x10027280,0x1a8:0x10027760,0x1c4:0x10027900,0x1cc:0x100277c0,0x1d4:0x10026c50}.items():assert slots[off]==dst
assert [q['name']for q in e['api_slots']]==['pfnSetModel','pfnGetModelPtr','pfnRandomLong']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(notes)==9 and {q['address'][2:]for q in notes}==set(e['primary'])
assert e['target_executed'] is False
print(f'PASS 18 C / 18 ASM / {rows} byte rows / 16 save fields / 2 RTTI owners / 9 cards; static only')

