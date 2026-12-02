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

assert e['target_executed'] is False
assert e['primary']==['1009c690','100951c0','100a1d80','100941f0','10092b90','10117800']
assert len(e['source_c'])==17 and len(e['ranges'])==18
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[90,234,374,109,334,210]
assert sizes['0x1016f5ec']==19 and not any(q['entry']=='0x1016f5ec'for q in e['source_c'])
v,=e['vtables'];assert v['address']=='0x101c174c' and v['rtti']=='.?AVCBlood@@'
assert [q['name']for q in v['bases']]==['.?AVCBlood@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101c174c+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in [(0x2c,0x1009c690),(0x34,0x100951c0),(0xe8,0x100a1d80)]:assert struct.unpack('<I',raw(0x101c174c+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101c1748,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
t,=e['save_tables'];assert t['name']=='ENTVARS_SELECTED' and len(t['fields'])==13
expected={'origin':(8,8,0),'movedir':(7,0x44,0),'angles':(7,0x50,0),'solid':(10,0x10c,0),
 'movetype':(10,0x108,0),'effects':(10,0x118,0),'frame':(0,0x134,0),'view_ofs':(7,0x178,0),
 'impulse':(10,0x188,0),'spawnflags':(10,0x1a4,0),'target':(1,0x1cc,1),'netname':(1,0x1d4,0),'dmg':(0,0x1e4,0)}
assert {f['name']for f in t['fields']}==set(expected)
for f in t['fields']:
 ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,flags)==expected[f['name']] and n==f['count']==1
 assert (ty,off,flags)==(f['type_id'],int(f['offset'],16),f['flags'])
 assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {q['value']for q in e['literals']}=={'color','amount','aurora/blood_shot.aur','violence_hblood','violence_ablood'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
rv=e['reference_vector'];assert rv['address']=='0x10222f34' and rv['length']==12
assert any(s[3]<=0x10222f34-base-s[2] and 0x10222f34-base-s[2]+12<=s[1] for s in ss)
assert raw(0x101a1390,4)==struct.pack('<f',1)
# These anchors bind the documented branches, rounding, call ABI and wire order to native bytes.
anchors={
 0x100951cb:'be68181c10',0x1009520c:'83e8017418',0x10095211:'c78188010000f7000000',
 0x10095229:'c78188010000c3000000',0x10095241:'b870181c10',0x1009527d:'d95d08',0x10095285:'f30f1180e4010000',
 0x1016f5ec:'8bff558bec6a00ff7508',
 0x1009c696:'c7800c01000000000000',0x1009c6a3:'c7800801000000000000',
 0x1009c6b0:'c7801801000000000000',0x1009c6bd:'c7803401000000000000',
 0x1009c6d5:'83b88801000000',0x1009c6df:'c78088010000f7000000',
 0x100941f9:'f682a401000001',0x10094215:'8b8ad4010000',0x1009422c:'50ff750c56',0x1009425a:'c20800',
 0x10092b9d:'f682a401000004',0x10092bb5:'ff90d0000000',0x10092bc2:'8bb00c020000',
 0x10092bca:'6a01ff1568302210',0x10092be2:'c744240400002041c70424000020c1',
 0x10092bf7:'d95d0c',0x10092c0f:'d95dfc',0x10092c6a:'d95df8',
 0x10092c27:'f30f108efc010000',0x10092c4e:'f30f108688000000',0x10092c5a:'f30f5886f8010000',
 0x10092c8d:'8b5704',0x10092cac:'8b8acc010000',0x10092cc6:'50ff750c5756',
 0x100a1d90:'f681a401000002',0x100a1d9f:'b84600000081faf70000000f44d0',
 0x100a1dad:'f30f2c81e4010000',0x100a1e06:'f30f2c81e4010000',0x100a1e3a:'f680a401000008',
 0x100a1e7c:'f30f59c8',0x100a1e8e:'f30f58c9',0x100a1e94:'f30f58d2',0x100a1e99:'f30f58db',
 0x100a1ecc:'0f2e0590131a109ff6c4447b15',0x100a1edc:'ffb088010000',0x100a1ef3:'c21000',
 0x10117818:'833dec2e221001',0x10117823:'81fff70000000f44f8',0x10117830:'6a00566a176a04',
 0x1011783d:'6a65',0x10117877:'8b750c',0x101178b0:'b9ff000000394d140f4c4d14',0x101178c9:'ff2504302210'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x10095201:0x1016b55e,0x10095272:0x1016f5ec,0x1009529e:0x1000dba0,0x1016f5f6:0x1016da44,
 0x1009c6ca:0x10102b80,0x10094206:0x101198a0,0x10094235:0x100b8240,0x10092ccc:0x100b8110,
 0x100a1dbe:0x100941f0,0x100a1dcb:0x10092b90,0x100a1dd1:0x10117800,0x100a1e1c:0x100941f0,
 0x100a1e29:0x10092b90,0x100a1e2f:0x10117770,0x100a1e4e:0x100941f0,0x100a1e5a:0x10092b90,
 0x100a1ebf:0x1011a800,0x100a1ee6:0x10117700,0x10117808:0x1011a120}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==6 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 17 C / 18 ASM / {rows} byte rows / 13 ENTVARS fields / 6 cards; static only')

