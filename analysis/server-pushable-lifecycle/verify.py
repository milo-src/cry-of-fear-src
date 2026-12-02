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



assert e['primary']==['100ad910','100adac0','100acb90','100ace50','100ad850','100ad8b0','100ad7d0','100ad810','100adea0','100ae060','100acb80']
assert len(e['source_c'])==24 and len(e['ranges'])==24
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
for a,n in zip(e['primary'],[424,293,694,438,95,95,49,49,87,166,13]):assert sizes['0x'+a]==n,(a,sizes['0x'+a])
for v,cls,addr,targets,bases in [(e['vtables'][0],'CBreakable',0x101cb060,[0x100ad910,0x100ad400,0x100acb90,0x100ad850,0x100ad7d0,0x100ad3d0],['CBreakable','CBaseDelay','CBaseEntity']),(e['vtables'][1],'CPushable',0x101cb3ec,[0x100adac0,0x100ad5b0,0x100ace50,0x100ad8b0,0x100ad810,0x100ad3e0],['CPushable','CBreakable','CBaseDelay','CBaseEntity'])]:
 assert v['rtti']=='.?AV'+cls+'@@' and int(v['address'],16)==addr
 assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in bases] and all(q['mdisp']==0 for q in v['bases'])
 slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert [slots[o]for o in [0x2c,0x30,0x34,0x38,0x3c,0x40]]==targets
 for q in v['slots']:assert struct.unpack('<I',raw(addr+int(q['offset'],16),4))[0]==int(q['target'],16)
assert slots[0xe4]==0x100adea0 and slots[0xe8]==0x100ae060
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[3,10,2,20]
assert [(q['name'],q['offset'],q['type_id'])for q in e['save_tables'][2]['fields']]==[('m_maxSpeed','0x120',0),('m_soundTime','0x124',15)]
assert [q['offset']for q in e['save_tables'][1]['fields']]==['0xec','0xf0','0xf8','0xfc','0x100','0x104','0x108','0x10c','0x110','0x118']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals']]==['explosion','directed','random','material','deadmodel','shards','gibmodel','spawnobject','explodemagnitude','lip','respawn','whenhit','m_iClass','CBreakable','z','a','CPushable','size','buoyancy','worldspawn','BASE']
assert [q['bytes_hex']for q in e['constants']]==['0000003f','0000803f','0080c743','0000c843','fca9f1d24d62403f']
for q in e['constants']:
 bs=bytes.fromhex(q['bytes_hex']);assert q['value']==struct.unpack('<d'if len(bs)==8 else '<f',bs)[0]
ptrs=struct.unpack('<25I',raw(0x102144b8,100));assert len(e['spawn_objects'])==25
for i,q in enumerate(e['spawn_objects']):
 assert q['index']==i and int(q['pointer'],16)==ptrs[i]
 if not i:assert q['name']is None and ptrs[i]==0;continue
 bs=bytes.fromhex(q['bytes_hex']);assert raw(ptrs[i],len(bs))==bs and bs[-1:]==b'\0'and b'\0'not in bs[:-1]and bs[:-1].decode('cp1251')==q['name']
assert e['spawn_objects'][9]['bytes_hex']=='616d6d6f5fe4f0eee1eee2e8eae000'
assert e['spawn_objects'][23]['name']=='ammo_aksammo_aksboxweapon_apsammo_apsammo_apsboxweapon_valammo_valammo_valboxweapon_rpk'
assert e['spawn_objects'][24]['name']=='ammo_rpkammo_rpkboxweapon_ak74ammo_ak74ammo_ak74boxweapon_grozaammo_grozaammo_grozabox'
a=int(e['reference_vector']['address'],16)
assert any(s[3]<=a-base-s[2] and a-base-s[2]+12<=s[1] for s in ss)
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']

def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)

def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[(0x100acb80,'33c083b9ec000000070f95c0c3'),
(0x100acbe2,'c783f000000001000000'),(0x100acc0a,'c783f000000000000000'),(0x100acc64,'b90100000083f8090f46c8898bec000000'),(0x100accb5,'85c00f842fffffff'),(0x100acccb,'85c00f8519ffffff'),(0x100acd22,'85c00f8ec2feffff83f8190f83b9feffff'),(0x100acd33,'8b0c85b8442110'),(0x100acd40,'2b8898000000898b00010000'),(0x100acd7a,'898188010000'),(0x100acd9b,'85c00f8549feffff'),(0x100acdc0,'898304010000'),(0x100acdf2,'898318010000'),(0x100ace23,'898314010000'),
(0x100acea0,'c7430c01000000'),(0x100acebd,'c745f400008041'),(0x100aced3,'c745fc00001042'),(0x100aceda,'c745e8000080c1'),(0x100acee8,'c745f0000010c2'),(0x100acf00,'c745e800008041'),(0x100acf0e,'c745f000009041'),(0x100acf2c,'c745e800000042'),(0x100acf3a,'c745f000001042'),(0x100acf58,'c745e800000041'),(0x100acf6d,'c745f4000000c1'),(0x100acfe1,'898110010000c7430c01000000'),
(0x100ad91c,'ff5030'),(0x100ad925,'f680a401000001'),(0x100ad936,'f30f118070010000'),(0x100ad93e,'83be1401000000'),(0x100ad952,'8388a801000020'),(0x100ad98c,'f30f59d9f30f59d1f30f59c1'),(0x100ad9b4,'c7800c01000004000000'),(0x100ad9c1,'c7800801000007000000'),(0x100ad9ce,'8b41548986f8000000c7415400000000'),(0x100ad9e8,'f30f2c8264010000'),(0x100ad9f6,'f30f2c8250010000'),(0x100ada12,'c7821002000001000000'),(0x100ada43,'c7467c80c00a10c78680000000e0c10a10'),(0x100ada5d,'c7467c00000000'),(0x100ada77,'818fa801000000000002'),(0x100ada86,'83f8207c13'),(0x100ada9e,'83f8e07f11f7d8'),
(0x100adac6,'f680a4010000807407'),(0x100adade,'c780080100000d000000'),(0x100adaeb,'c7800c01000002000000'),(0x100adb24,'0f2f0530b51c10760d'),(0x100adb2d,'c780200100000080c743'),(0x100adb3a,'f30f1005ccfe1a10f30f5c8020010000f30f118620010000'),(0x100adb52,'8188a801000000800000'),(0x100adb5f,'c7802001000000000000'),(0x100adb71,'f30f580590131a10'),(0x100adba9,'0f5bc0f30f59c8'),(0x100adbc0,'f30f59c80f5ac1f20f590528b51c10f20f2cc0'),(0x100adbd3,'898110010000c7862401000000000000'),
(0x100ad872,'6a0a6828452110'),(0x100ad886,'6808b21c10'),(0x100ad8d2,'6a0268c8452110'),(0x100ad8e6,'6808b51c10'),(0x100ad7ea,'6a0a6828452110566808b21c10'),(0x100ad82a,'6a0268c8452110566808b51c10'),
(0x100adee5,'85c074086a0157'),(0x100ae06a,'85f67466'),(0x100ae072,'ff90d0000000'),(0x100ae07f,'f780a401000000020000'),(0x100ae093,'0f2e05342f22109ff6c4447a24'),(0x100ae0a5,'0f2e05382f22109ff6c4447a12'),(0x100ae0b7,'0f2e053c2f22109ff6c4447b3c'),(0x100ae0c4,'6a00568bcf'),(0x100ae0d7,'f680a4010000807420'),(0x100ae0e0,'8b878000000085c07416'),(0x100ae0f0,'f30f1104248bcfff7510ff750c56ffd0')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100acbd6,0x1017bcbb),(0x100acc02,0x1017bcbb),(0x100acc5c,0x1016b55e),(0x100acd1a,0x1016b55e),(0x100ace3a,0x101023c0),(0x100aceef,0x1011a030),(0x100acf8d,0x1011a030),(0x100acfcf,0x1016f5ec),(0x100acfd7,0x1013df50),(0x100acff8,0x100acb90),(0x100ada66,0x100acb80),(0x100adacf,0x100ad910),(0x100adb86,0x10119fe0),(0x100ad85b,0x10018000),(0x100ad894,0x1011adc0),(0x100ad8a4,0x1011adc0),(0x100ad8bb,0x100ad850),(0x100ad8f4,0x1011adc0),(0x100ad904,0x1011adc0),(0x100ad7d9,0x10017f30),(0x100ad7f7,0x10117010),(0x100ad819,0x100ad7d0),(0x100ad837,0x10117010),(0x100adeec,0x100ad150),(0x100ae0c9,0x100ad150)]:call(a,t)
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==11 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 24 C / 24 ASM / {rows} byte rows / {len(fields)} descriptors / 25 spawn slots / 11 cards; static only')
