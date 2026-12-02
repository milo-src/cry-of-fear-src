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

assert e['primary']==['100aa940','100aabb0','100aad70','100aaef0','100aaf70','100ab400','1011a290']
assert len(e['source_c'])==13 and len(e['ranges'])==13
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[92,6,370,126,139,5,89]
v=e['vtables'][0];assert v['address']=='0x101ca854' and v['rtti']=='.?AVCShower@@'
assert [q['name']for q in v['bases']]==['.?AVCShower@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert [slots[o]for o in [4,8,0x2c,0x38,0x3c,0x40,0xe0,0xe4]]==[0x10017110,0x1000e1f0,0x100aad70,0x10018000,0x10017f30,0x100aabb0,0x100aaef0,0x100aaf70]
for q in v['slots']:assert struct.unpack('<I',raw(0x101ca854+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']];assert len(fields)==9
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16))
 assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags'])
 assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['name'],q['offset'])for q in fields]==[('origin','0x8'),('velocity','0x20'),('angles','0x50'),('solid','0x10c'),('movetype','0x108'),('effects','0x118'),('gravity','0x11c'),('flags','0x1a8'),('speed','0x1fc')]
assert e['literals']==[{'address':'0x101ca970','value':'models/grenade.mdl'}]
assert raw(0x101ca970,19)==b'models/grenade.mdl\0'
assert [q['bytes_hex']for q in e['constants']]==['00004843','9a9999999999b93f','cdcccc3d','9a99193f','00002041']
for q in e['constants']:
 bs=bytes.fromhex(q['bytes_hex']);assert q['value']==struct.unpack('<d'if len(bs)==8 else '<f',bs)[0]
assert e['reference_vector']['address']=='0x10222f34' and e['reference_vector']['length']==12
assert any(s[3]<=0x10222f34-base-s[2] and 0x10222f34-base-s[2]+12<=s[1] for s in ss)
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']

def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x100aa96b,'8b417c85c07527'),(0x100aa972,'68dc00000051'),(0x100aa988,'c70054a81c10897004'),(0x100aa994,'33c0897004'),
 (0x100aabb0,'b800000080c3'),(0x100aad80,'c744240400009643c7042400004843'),(0x100aada7,'d95dfc'),
 (0x100aade8,'d84620'),(0x100aadfa,'d95e20'),(0x100aae06,'d84624'),(0x100aae0c,'d95e24'),
 (0x100aae17,'0f2f0570131a10720a'),(0x100aae20,'f30f5805281f1a10'),(0x100aae2a,'f30f5c05281f1a10'),
 (0x100aae3d,'c70424cdcccc3dc780080100000a000000'),(0x100aae51,'c7801c0100000000003f'),(0x100aae5d,'ff5008'),
 (0x100aae63,'6870a91c10c7800c01000000000000'),(0x100aae7b,'ff15502f2210'),(0x100aae81,'68342f221068342f2210ff7704'),
 (0x100aae99,'81881801000080000000'),(0x100aaea3,'c74424040000c03fc704240000003f'),(0x100aaebe,'d998fc010000'),
 (0x100aaec7,'f30f7e05342f2210'),(0x100aaed1,'660fd64150a13c2f2210894158'),
 (0x100aaf0d,'0f5ac0f20f5c05f81d1a10660f5ac0'),(0x100aaf2f,'0f2f0570131a10761e'),(0x100aaf3d,'c70424cdcccc3dff5008'),
 (0x100aaf4b,'81a0a8010000fffdffff'),(0x100aaf62,'81a0a8010000fffdffff'),
 (0x100aaf79,'f782a801000000020000'),(0x100aaf94,'f30f100dcc1d1a10'),(0x100aaf9e,'f30f100d24ac1c10'),
 (0x100aafa6,'f30f59c1f30f59d1f30f59d9'),(0x100aafd2,'f30f59c0f30f59c9f30f58c8'),(0x100aafe6,'0f2fc1760a'),
 (0x100aafeb,'c780fc01000000000000'),(0x100aaff8,'c20400'),
 (0x1011a297,'6a00566a176a04'),(0x1011a2a4,'6a09'),(0x1011a2e3,'ff2504302210')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100aae8e,0x1011a030),(0x100aaefa,0x1011a290),(0x100aaf57,0x10119900)]:call(a,t)
call(0x100ab400,0x100aa940,0xe9)
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==7 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 13 C / 13 ASM / {rows} byte rows / {len(fields)} descriptors / 7 cards; static only')

