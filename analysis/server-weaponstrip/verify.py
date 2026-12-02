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
assert e['primary']=='100da200 100e5470 100f1820 100f19f0 100f8f20 100fa190 100f0f60 1011cd20 100f0fa0'.split()
assert len(e['ranges'])==len(e['source_c'])==21
expect(0x100da232,'6828010000 51 ff1544302210')
expect(0x100da248,'c700d4bf1d10 897004 5e5d c3 33c0 897004')
rel(0x100fa190,'e9',0x100da200)
rel(0x100f1829,'e8',0x10017f30)
expect(0x100f182e,'85c0 7505 5e5d c20400')
expect(0x100f183a,'6a13 68e88c2110 56 68f0c01d10')
rel(0x100f1847,'e8',0x10117010);expect(0x100f184c,'5e5d c20400')
rel(0x100f19fb,'e8',0x10018000)
expect(0x100f1a00,'85c0 7506 5f5e5d c20400')
expect(0x100f1a19,'8b91d0010000');expect(0x100f1a2b,'85d2 7410 03c2');expect(0x100f1a3f,'0301')
for a in [0x100f1a34,0x100f1a44]:rel(a,'e8',0x1011adc0)
expect(0x100f8f32,'ff90d0000000 85c0 7547')
expect(0x100f8f4c,'ff5024 85c0');expect(0x100f8f57,'6a01 ff1568302210')
expect(0x100f8f62,'85c0 7512 50 ff155c302210')
expect(0x100f8f78,'8b707c 85f6')
rel(0x100f9000,'e8',0x100f0fa0);expect(0x100f9008,'c21000')
use_offsets=[0x124,0x120,0x11c,0x118,0x114,0x110,0x10c,0x108,0x104,0x100,0xfc,0xf8,0xf4,0xf0,0xec,0xe8,0xe4,0xe0,0xdc]
expect(0x100f8f83,'ffb724010000 8b4704 8bce')
for i,off in enumerate(use_offsets[1:]):assert raw(0x100f8f8e+6*i,6)==b'\xff\xb7'+struct.pack('<I',off)
expect(0x100f8ffa,'ffb0a4010000')
expect(0x100f0f6a,'83fefd 7428 83feff 7423')
rel(0x100f0f77,'e8',0x100dfe60)
expect(0x100f0f7f,'85f6 7e09 29b48740250000 790b c784874025000000000000')
expect(0x100f0f9a,'c20800')
expect(0x1011cd29,'ff9068010000 8bf0 83feff')
expect(0x1011cecf,'85c0 7e0a 2987e4010000 7911 eb05 83f8ff 7c0a c787e401000000000000')
expect(0x1011ceec,'837d0c00 7510 8b4508 8b8fe4010000 898cb040250000')
expect(0x1011cf05,'c24c00')
# Prove the surprising receiver/dataflow; do not infer receiver from C call spelling.
expect(0x100f10c3,'8db714250000 897538 c7455406000000')
expect(0x100f10e0,'8b1e 85db')
expect(0x100f10ea,'8b8b64010000 8db364010000 8bd3 85c9')
expect(0x100f1103,'8b8968010000 ff754c d3e0 8bcb')
expect(0x100f113d,'854508 7532 6a00 57')
rel(0x100f1145,'e8',0x1011cd20)
expect(0x100f114a,'8b0e 8b01 ff905c010000')
expect(0x100f1168,'8b06 8b8064010000 8906 eb0a 6a01 57')
rel(0x100f1177,'e8',0x1011cd20)
expect(0x100f117c,'8b1e 8b8b64010000 8db364010000 b801000000')
expect(0x100f1197,'8b7538 8b16 eb03 8b7538')
expect(0x100f11a4,'8b8a68010000 ff754c d3e0 8bcb')
rel(0x100f11e6,'e8',0x1011cd20);rel(0x100f1218,'e8',0x1011cd20)
expect(0x100f11eb,'8b0e 8b01 ff905c010000')
expect(0x100f1238,'8b916c010000 8bc2 25ffffff7f 89816c010000')
expect(0x100f124e,'21986c010000 85d2 7912 f6c301 750d')
expect(0x100f1260,'81886c01000000000080')
rel(0x100f128f,'e8',0x100f1440)
expect(0x100f1294,'8b8f2c250000 8b01 ff904c010000')
expect(0x100f12a7,'c780bc00000000000000');expect(0x100f12b4,'c780c000000000000000')
expect(0x100f12c0,'c7872c25000000000000 ff9058020000')
expect(0x100f12db,'ff35cc642210 6a01 ff1500302210')
for a in [0x100f12e9,0x100f12f1,0x100f12f9]:expect(a,'6a00 ff1508302210')
expect(0x100f1315,'ff90a0010000 85c0 7511');rel(0x100f131f,'e8',0x1011ab20)
expect(0x100f1324,'8b872c250000 d998d8010000')
expect(0x100f1334,'ff9058020000 5f5e5b5d c25000')
expect(0x100e5fda,'6a03 68d0aa1d10');expect(0x100e5ff3,'a3cc642210')

# Each key literal, parser call, target offset, and handled store is verified.
key_loads=[0x100e547b,0x100e54cd,0x100e551c,0x100e556b,0x100e559c,0x100e55cd,0x100e55fe,0x100e562f,0x100e5660,0x100e5691,0x100e56c2,0x100e56f3,0x100e5724,0x100e5755,0x100e5786,0x100e57b7,0x100e5819,0x100e57e8,0x100e584a]
parse_calls=[0x100e54b1,0x100e5500,0x100e554f,0x100e5580,0x100e55b1,0x100e55e2,0x100e5613,0x100e5644,0x100e5675,0x100e56a6,0x100e56d7,0x100e5708,0x100e5739,0x100e576a,0x100e579b,0x100e57cc,0x100e582e,0x100e57fd,0x100e585f]
mapping=e['key_ammo_map'];assert len(mapping)==19
assert [q['key']for q in mapping]==['bullets','magnum','shotgun','crossbow','argrenades','rockets','uranium','satchels','snarks','tripmines','handgrenades','hornetgun','aps','barret','ak','asval','rpk','groza','painkillers']
for i,(q,ld,call)in enumerate(zip(mapping,key_loads,parse_calls)):
 assert int(q['offset'],16)==0xdc+i*4
 assert raw(ld,5)==(b'\xb9'if i<3 else b'\x68')+struct.pack('<I',int(q['key_va'],16))
 rel(call,'e8',0x1016b55e)
 assert raw(call+8,6)==b'\x89\x87'+struct.pack('<I',0xdc+i*4)
 expect(call+14,'c7460c01000000')
 for name,k in [('key','key_va'),('ammo_name','ammo_va')]:assert raw(int(q[k],16),len(q[name].encode('cp1251'))+1)==q[name].encode('cp1251')+b'\0'
expect(0x101b91e0,'e4f0eee1eee2e8eae000')
rel(0x100e587e,'e8',0x1000dba0)
order=[0,1,2,3,4,6,5,7,8,9,10,11,12,13,14,15,16,17,18]
for i,j in enumerate(order):
 call=0x100f0fb0+15*i;rel(call,'e8',0x100f0f60)
 assert raw(call-10,3)==b'\xff\x75'+bytes([0xc+j*4])
 assert raw(call-5,5)==b'\x68'+struct.pack('<I',int(mapping[j]['ammo_va'],16))
clip_calls=[0x1011cd3f,0x1011cd58,0x1011cd71,0x1011cd8a,0x1011cda3,0x1011cdbc,0x1011cdd5,0x1011cdee,0x1011ce07,0x1011ce20,0x1011ce39,0x1011ce52,0x1011ce68,0x1011ce7e,0x1011ce94,0x1011ceaa,0x1011cec0]
clip_arg_loads=[0x1011cd4b,0x1011cd64,0x1011cd7d,0x1011cd96,0x1011cdaf,0x1011cdc8,0x1011cde1,0x1011cdfa,0x1011ce13,0x1011ce2c,0x1011ce45,0x1011ce5e,0x1011ce74,0x1011ce8a,0x1011cea0,0x1011ceb6,0x1011cecc]
clip_order=[j for j in order if j not in [11,18]]
for call,ld,j in zip(clip_calls,clip_arg_loads,clip_order):
 rel(call,'e8',0x100dfe60)
 assert raw(call-5,5)==b'\x68'+struct.pack('<I',int(mapping[j]['ammo_va'],16))
 arg=0x10+4*(j if j<11 else j-1)
 assert raw(ld,3)==b'\x8b\x45'+bytes([arg])
fields={}
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0'
  fields[(t['name'],f['name'])]=(off,ty,n,flags)
assert len(fields)==34
assert [f['offset']for f in e['save_tables'][1]['fields']]==[q['offset']for q in mapping]
assert all((f['type_id'],f['count'],f['flags'])==(10,1,0)for f in e['save_tables'][1]['fields'])
assert fields[('PLAYER','m_rgpPlayerItems')]==(0x2514,3,6,0)
assert fields[('PLAYER','m_pStoredActionItem')]==(0x253c,3,1,0)
assert fields[('PLAYER','m_rgAmmo')]==(0x2540,10,32,0)
assert fields[('WEAPON','m_iClip')][:3]==(0x1e4,10,1)
for v in e['vtables']:
 for s in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(s['offset'],16),4))[0]==int(s['target'],16)
for off,a in {0x34:0x100e5470,0x38:0x100f19f0,0x3c:0x100f1820,0xe8:0x100f8f20}.items():assert struct.unpack('<I',raw(0x101dbfd4+off,4))[0]==a
assert struct.unpack('<I',raw(0x101a4da8+0x258,4))[0]==0x100f6ca0
expect(0x100135b0,'b801000000 c3');expect(0x100fc420,'33c0 c3');expect(0x100c90a0,'b801000000 c3')
q=e['exports'][0];assert(q['name'],q['ordinal'],q['target'])==('player_weaponstrip',732,'0x100fa190')
assert base+struct.unpack('<I',raw(int(q['eat_slot'],16),4))[0]==int(q['target'],16)
assert raw(int(q['name_va'],16),len(q['name'])+1)==q['name'].encode()+b'\0'
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
table=header[header.index('typedef struct enginefuncs_s'):];table=table[:table.index('} enginefuncs_t;')]
names=re.findall(r'\(\*\s*(\w+)\s*\)',re.sub(r'/\*.*?\*/|//[^\n]*','',table,flags=re.S))
for q in e['api_slots']:assert int(q['address'],16)==0x10222f48+4*q['slot'] and names[q['slot']]==q['name']
notes=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert [q['address']for q in notes]==['0x'+a for a in e['primary']]
assert all((R/f).is_file()for q in notes for f in q['evidence_paths'])
print(f'PASS 21 C / 21 ASM / {rows} byte rows / 34 save fields / 4 RTTI owners / 1 PE export / 9 cards; static only')

