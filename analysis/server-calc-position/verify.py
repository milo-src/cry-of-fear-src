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
v=e['vtables'][0];assert v['rtti']=='.?AVCCalcPosition@@' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCCalcPosition@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
expected=[0x100b837b,0x100b83bf,0x100b8439,0x100b84c3,0x100b853d,0x100b8585,0x100b85cd,0x100b8615,0x100b865d]
assert list(struct.unpack('<9I',raw(0x100b875c,36)))==expected==[int(q['target'],16)for q in e['cases']]
assert struct.unpack('<f',raw(0x101a1dd8,4))[0]==e['half']==.5
for q in e['save_tables'][0]['fields']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(21,'pfnCreateEntity'),(63,'pfnPvAllocEntPrivateData'),(85,'pfnGetAttachment'),(91,'pfnRandomFloat')]
for a,h in [(0x100b7de2,'68dc000000'),(0x100b7df8,'c700ac2e1d10'),(0x100b7e04,'33c0897004'),(0x100b9fc0,'e9ebddffff'),(0x100b836a,'4883f808'),(0x100b8383,'ff9000010000'),(0x100b8687,'d95d0c'),(0x100b86ae,'d95dfc'),(0x100b86db,'d95df8')]:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs
assert e['exports']==[dict(name='calc_position',entry='0x100b9fc0',ordinal=398)]
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 8 C / 8 ASM / {rows} byte rows / 9 descriptors / three cards; static only')
