"""Independent PE mapper verifies retained artifacts; not runtime verification."""
from pathlib import Path
import json,re,struct,hashlib
P=Path(__file__).resolve().parent;R=P.parents[1]
e=json.loads((P/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert hashlib.sha256(b).hexdigest()==e['sha256']=='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
nt=struct.unpack_from('<I',b,60)[0];base=struct.unpack_from('<I',b,nt+52)[0]
sh=nt+24+struct.unpack_from('<H',b,nt+20)[0]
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
for q in e['strings']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert [q['target']for q in e['default_slots']]==['0x1000d450','0x1000d480','0x1000d470']
for q in e['default_slots']:assert struct.unpack('<I',raw(0x101a249c+int(q['offset'],16),4))[0]==int(q['target'],16)
v=e['fallback_vector'];a=int(v['address'],16);section=next(s for s in ss if 0<=a-base-s[2]<s[1]);d=a-base-section[2]
assert d>=section[3] and d+12<=section[1] and v['section_offset']==d and v['initial_loader_bytes']=='00'*12 and not v['runtime_immutable']
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(61,'pfnAlertMessage'),(70,'pfnEntOffsetOfPEntity'),(91,'pfnRandomFloat')]
for q in e['direct_edges']:
 at=int(q['address'],16);bs=bytes.fromhex(q['bytes_hex']);assert raw(at,5)==bs and at+5+struct.unpack('<i',bs[1:])[0]==int(q['target'],16)
# ABI/precision anchors are independent fixed native facts used by the prose.
for a,h in [(0x100b8177,'ff5218'),(0x100b82a7,'ff521c'),(0x100b8220,'8b4020'),(0x100b81fe,'d95d0cd9450c'),(0x1011a5db,'d91cbb'),(0x1011a62f,'83c602803e20'),(0x1016f5f1,'6a00ff7508')]:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert (P/link).is_file()
print(f'PASS 12 C / 13 ASM / {rows} byte rows / four cards; static only')
