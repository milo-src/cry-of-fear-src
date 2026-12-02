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

expected_vtables=[('0x101c14d0','.?AVCEnvShooter@@',['.?AVCEnvShooter@@','.?AVCGibShooter@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'],{0x2c:0x1009ea10,0x30:0x100995f0,0x34:0x10097250,0x38:0x1009b2f0,0x3c:0x1009a890,0x11c:0x10093910}),('0x101c13b0','.?AVCShot@@',['.?AVCShot@@','.?AVCSprite@@','.?AVCPointEntity@@','.?AVCBaseEntity@@'],{0xe4:0x100a15d0,0x2c:0x1009f110,0x30:0x10099840,0x38:0x1009b5f0,0x3c:0x1009aa90,0xe8:0x100a9b50})]
for v,(addr,name,bases,slots) in zip(e['vtables'],expected_vtables):
 assert v['address']==addr and v['rtti']==name and v['col'][1]==0
 assert [q['name']for q in v['bases']]==bases and all(q['mdisp']==0 for q in v['bases'])
 actual={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert {k:actual[k]for k in slots}==slots
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for table in e['save_tables']for f in table['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[5,12,7]
assert [(q['name'],q['type_id'],q['offset'],q['count'],q['flags'])for q in e['save_tables'][0]['fields']]==[('m_iszTouch',1,'0x11c',1,0),('m_iszTouchOther',1,'0x120',1,0),('m_iPhysics',10,'0x124',1,0),('m_fFriction',0,'0x128',1,0),('m_vecSize',7,'0x12c',1,0)]
assert [q['value']for q in e['literals']]==['CEnvShooter','shootmodel','shootsounds','m_iszTouch','m_iszTouchOther','m_iPhysics','m_fFriction','m_vecSize']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['bytes_hex']for q in e['constants']]==['9a9999999999b93f','0000003f','00000000']
assert e['shootsounds_switch']==[hex(a)for a in struct.unpack('<5I',raw(0x100974e4,20))]==['0x1009730b','0x1009731e','0x10097331','0x10097344','0x10097357']
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'10091ba0':92,'100921a0':92,'1009ea10':30,'100995f0':60,'10097250':658,'1009b2f0':95,'1009a890':49,'100a15d0':172}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
assert sizes['0x1016f5ec']==19
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
(0x10091bd2,'683801000051'),(0x10091be8,'c700d0141c10897004'),(0x10091bf4,'33c0897004'),
(0x100921d2,'68e400000051'),(0x100921e8,'c700b0131c10897004'),(0x100921f4,'33c0897004'),
(0x1009ea17,'8bb014010000'),(0x1009ea22,'8b47045f89b014010000'),
(0x100995f6,'8b88b800000085c9'),(0x10099616,'8986f8000000ffb6f4000000'),
(0x10097294,'ff1554302210'),(0x100972a0,'8981b8000000'),(0x100972f8,'c7470c0100000083f8047766'),(0x10097304,'ff2485e4740910'),
(0x1009730c,'c786f400000000000000'),(0x1009731f,'c786f400000001000000'),(0x10097332,'c786f400000002000000'),(0x10097345,'c786f400000003000000'),(0x10097358,'c786f400000008000000'),(0x1009736b,'c786f400000009000000'),
(0x100973b9,'89861c010000'),(0x100973ed,'898620010000'),(0x10097420,'898624010000'),(0x10097453,'d99e28010000'),(0x1009747e,'81c62c01000056'),(0x100974a3,'f30f59d9f30f59d1f30f59c1'),(0x100974af,'0f14da660fd61e'),(0x100974be,'894608'),(0x100974d1,'578bce'),
(0x1009b312,'6a0568703c2110'),(0x1009b319,'8b91d0010000'),(0x1009b325,'5668f0151c10'),(0x1009b33f,'03018bcf50'),(0x1009a8aa,'6a0568703c21105668f0151c10'),
(0x100a15ea,'0f2fc10f8784000000'),(0x100a15f3,'0f5ac1f20f5805f81d1a10660f5ac0'),(0x100a1602,'f30f1181b8010000'),
(0x100a161d,'c70424000000006a03'),(0x100a162c,'5603c25650'),(0x100a1636,'8b4e0483c414'),(0x100a163c,'8b89d8010000'),(0x100a1649,'85c0742a'),(0x100a164d,'3b05903122107422'),(0x100a1656,'c70424000000006a035650'),(0x100a1679,'c20400')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009ea1d,0x1009ea80),(0x1009960e,0x10116990),(0x10099622,0x100ad0b0),(0x100972f0,0x1016b55e),(0x100973d5,0x1000aba0),(0x10097409,0x1000aba0),(0x10097418,0x1016b55e),(0x1009743c,0x1000aba0),(0x1009744b,0x1016f5ec),(0x1009746f,0x1000aba0),(0x10097485,0x1011a6c0),(0x100974d4,0x100975e0),(0x1009b2fb,0x1009b350),(0x1009b334,0x1011adc0),(0x1009b344,0x1011adc0),(0x1009a899,0x1009a8d0),(0x1009a8b7,0x10117010),(0x100a1631,0x10101ff0),(0x100a166f,0x10101ff0),(0x1016f5f6,0x1016da44)]:call(a,t)
assert len(e['source_c'])==21 and len(e['ranges'])==22
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 21 C / 22 ASM / {rows} byte rows / {len(fields)} descriptors / 8 cards; static only')
