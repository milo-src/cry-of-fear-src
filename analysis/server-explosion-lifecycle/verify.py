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

assert e['primary']==['100aa8e0','100aa9a0','100aaa50','100aabc0','100aac00','100aac60','100aad10','100ab000','100ab3f0']
assert len(e['source_c'])==24 and len(e['ranges'])==25
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[92,165,339,49,95,171,91,1000,5]
v=e['vtables'][0];assert v['address']=='0x101ca988' and v['rtti']=='.?AVCEnvExplosion@@'
assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in ['CEnvExplosion','CBaseMonster','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity']]
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==93
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert [slots[o]for o in [4,8,0x2c,0x34,0x38,0x3c,0xe8]]==[0x10017110,0x1000e1f0,0x100aad10,0x100aaa50,0x100aac00,0x100aabc0,0x100ab000]
for q in v['slots']:assert struct.unpack('<I',raw(0x101ca988+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16))
 assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags'])
 assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[2,4,10]
assert [(q['name'],q['offset'],q['type_id'])for q in e['save_tables'][0]['fields']]==[('m_iMagnitude','0x368',10),('m_spriteScale','0x36c',10)]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals']]==['env_explosion','%3d','iMagnitude','CEnvExplosion','movewith','skill','style','aurora/explosion.aur','aurora/blacksmoke.aur','spark_shower','mydlight']
assert [q['bytes_hex']for q in e['constants']]==['333333333333e33f','9a99193f','00002041','00000042','00000041','0000803f','0000003f','0000000000000440']
for q in e['constants']:
 bs=bytes.fromhex(q['bytes_hex']);assert q['value']==struct.unpack('<d'if len(bs)==8 else '<f',bs)[0]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']

def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x100aa90b,'8b417c85c07527'),(0x100aa912,'687003000051'),(0x100aa928,'c70088a91c10897004'),(0x100aa934,'33c0897004'),
 (0x100aa9ca,'ff7514'),(0x100aa9d5,'6820ac1c1050'),(0x100aa9e3,'c78570ffffffdcab1c10'),(0x100aa9ff,'8b06518bceff5034'),
 (0x100aaa07,'837d1800750a'),(0x100aaa10,'8388a401000001'),(0x100aaa1b,'ff502c'),(0x100aaa2a,'6a036a006a00ff90e8000000'),
 (0x100aaa99,'898368030000'),(0x100aaae9,'894318'),(0x100aab35,'894360'),(0x100aab84,'894364'),(0x100aab95,'c7470c00000000'),
 (0x100aabce,'85c07505'),(0x100aabda,'6a0268504421105668ccab1c10'),(0x100aac29,'8b91d0010000'),(0x100aac3b,'85d27410'),
 (0x100aad28,'c7801801000080000000'),(0x100aad45,'83e832660f6ec0f30fe6c0f20f590500941b10'),(0x100aad58,'660f5ac0f30f5fc8f30f2cc189816c030000'),
 (0x100ab00d,'c780b800000000000000'),(0x100ab01a,'c7800c01000000000000'),(0x100ab048,'50ff75088d45e05650'),
 (0x100ab0dc,'0f2e0590131a109ff6c4447b74'),(0x100ab0f4,'83e818'),(0x100ab110,'0f5bc0f30f59c8f30f59d0f30f59d8'),
 (0x100ab11f,'f30f100524ac1c10f30f59c8f30f59d0f30f59d8'),(0x100ab170,'f680a401000010'),
 (0x100ab19c,'d95d0883c4080f2f450876046a0beb026a0c'),(0x100ab1ba,'f680a401000004'),
 (0x100ab1cf,'c744240800000000c744240400000000c704240000000056'),
 (0x100ab1e8,'c70424cdcccc3d6a00'),(0x100ab21f,'83c420'),(0x100ab225,'c744240800000000c744240400000000c704240000000056'),
 (0x100ab27b,'ff355c6522106a05'),(0x100ab28c,'83c438'),(0x100ab2c5,'6a19'),(0x100ab2cd,'6a0f'),(0x100ab2d5,'6a1e'),
 (0x100ab2e2,'6a00526a176a05'),(0x100ab2ef,'6a03'),(0x100ab333,'0fbf05101f2310'),(0x100ab341,'6a00'),(0x100ab349,'6a0f'),(0x100ab351,'6a00'),
 (0x100ab365,'f680a401000001'),(0x100ab376,'6a400f5bc06a00518bcef30f1104245050'),
 (0x100ab391,'c7467860ac0a10c704249a99993eff5008'),(0x100ab3a5,'f680a401000020'),(0x100ab3ae,'6a036a00'),
 (0x100ab3bd,'85ff7e1f'),(0x100ab3c1,'6a008d45cc50'),(0x100ab3ce,'6800ac1c10'),(0x100ab3e5,'c21000'),
 (0x100aac66,'f680a401000008'),(0x100aac79,'6a176a05'),(0x100aac83,'6a05'),(0x100aacc7,'0fbf05141f2310'),
 (0x100aacd5,'0fb6866c030000'),(0x100aace3,'6a0c'),(0x100aacf7,'f680a401000002750956'),
 (0x100e6370,'6aff68e8ac1d10'),(0x100e637c,'ff1574302210'),(0x100e6389,'a35c652210'),
 (0x1011a805,'837d10010f94c08945105dff25c42f2210'),(0x1008a9fa,'f20f5905908e1b10')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100aa9c5,0x10017950),(0x100aa9db,0x1001f160),(0x100aaa91,0x1016b55e),(0x100aab2d,0x1016b55e),(0x100aab7c,0x1016b55e),
 (0x100aabc9,0x100c19a0),(0x100aabe7,0x10117010),(0x100aac0b,0x100c1ec0),(0x100aac44,0x1011adc0),(0x100aac54,0x1011adc0),
 (0x100ab051,0x100b8110),(0x100ab0cf,0x1011a800),(0x100ab1af,0x101180b0),(0x100ab217,0x10094060),(0x100ab26d,0x10094060),
 (0x100ab387,0x1008a9e0),(0x100ab3d3,0x10017950),(0x100aad01,0x10119900),(0x100179c2,0x100167d0)]:call(a,t)
call(0x100ab3f0,0x100aa8e0,0xe9)
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 24 C / 25 ASM / {rows} byte rows / {len(fields)} descriptors / 9 cards; static only')



