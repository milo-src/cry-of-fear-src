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
v=e['vtables'][0];assert v['rtti']=='.?AVCCalcVelocityPath@@' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCCalcVelocityPath@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
for q in e['save_tables'][0]['fields']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(21,'pfnCreateEntity'),(31,'pfnTraceLine'),(63,'pfnPvAllocEntPrivateData')]
assert e['exports']==[dict(name='calc_velocity_path',entry='0x100b9ff0',ordinal=401)]
assert [int(q['target'],16)for q in e['cases']]==list(struct.unpack('<4I',raw(0x100b8e40,16)))==[0x100b8cc1,0x100b8cde,0x100b8ce4,0x100b8d13]
assert [(q['name'],q['offset'])for q in e['save_tables'][0]['fields']]==[('health','0x164'),('frags','0x168'),('armorvalue','0x1c0'),('target','0x1cc'),('netname','0x1d4'),('noise','0x1ec')]
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert {a:sizes[a]for a in ['0x100b7ed0','0x100b9ff0','0x100b8b50','0x1011a820']}=={'0x100b7ed0':92,'0x100b9ff0':5,'0x100b8b50':749,'0x1011a820':51}
anchors=[
 (0x100b7f02,'68dc000000'),(0x100b7f18,'c7000c321d10'),(0x100b7f24,'33c0897004'),(0x100b9ff0,'e9dbdeffff'),
 (0x100b8b53,'83e4f0'),(0x100b8b6e,'0382cc010000'),(0x100b8b7c,'e88ff5ffff'),
 (0x100b8b8f,'0381ec010000'),(0x100b8b97,'e844f6ffff'),(0x100b8ba5,'d95c2410'),
 (0x100b8ba9,'f30f2c81c0010000'),(0x100b8bb1,'83e800743783e8010f8586000000'),
 (0x100b8bdb,'e860f6ffff'),(0x100b8c09,'e802f5ffff'),(0x100b8c45,'8b7f04'),
 (0x100b8c53,'0f2ec19ff6c4440f8be2000000'),(0x100b8c90,'660f2ec87706f20f51c0'),
 (0x100b8c9c,'e8ef310b00'),(0x100b8ca1,'f30f2c8764010000'),
 (0x100b8cba,'ff2485408e0b10'),(0x100b8cd0,'f30f5ec1f30f5ed1f30f5ed9'),
 (0x100b8cde,'f30f59c9ebdd'),(0x100b8cec,'f30f59c1'),(0x100b8cf5,'f30f59c1'),
 (0x100b8d22,'f30f59c1f30f59d1f30f59d9'),(0x100b8d68,'f30f108768010000'),
 (0x100b8d7a,'0f2ec1660fd61e8946089ff6c4440f8ba5000000'),
 (0x100b8d8e,'f30f2cc0b9010000008bd1'),(0x100b8d99,'83e802740e2bc174062bc1750833c933d2eb0233c9'),
 (0x100b8dbc,'506a005152'),(0x100b8df3,'e8281a0600'),(0x100b8e0d,'f30f5c542414'),
 (0x100b8e3a,'c20800'),(0x1011a832,'81e100010000837d10010f94c00bc8'),(0x1011a848,'ff15c42f2210')]
for a,h in anchors:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
header=(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8')
trace=header.split('// Returned by TraceLine',1)[1].split('vecEndPos',1)[0]
assert len(re.findall(r'(?:int|float)\s+\w+;',trace))==5
assert len(e['source_c'])==len(e['ranges'])==10
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 10 C / 10 ASM / {rows} byte rows / 6 descriptors / three cards; static only')
