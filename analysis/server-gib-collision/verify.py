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

assert e['primary']==['100ad0f0'] and len(e['source_c'])==14 and len(e['ranges'])==14
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']};assert sizes['0x100ad0f0']==96
v=e['vtables'][0];assert v['rtti']=='.?AVCGib@@' and v['address']=='0x101ac480'
assert [q['name']for q in v['bases']]==['.?AVCGib@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
for a,h in [(0x100ad0f8,'c745fc00000000'),(0x100ad100,'ff750c'),(0x100ad110,'85c97437'),(0x100ad114,'49516a00'),(0x100ad118,'ff15b0302210'),(0x100ad11e,'f30f104510'),(0x100ad126,'8b04866a646a0083ec08'),(0x100ad130,'c74424040000803f'),(0x100ad138,'f30f110424506a04ff7508'),(0x100ad148,'83c41c5e8be55dc3')]:anchor(a,h)
call(0x100ad103,0x100ad010);call(0x100ad143,0x100fc9f0)
# Navigation reconciliation, not new primary credit.
cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
prior=dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',cat,re.M|re.S))
existing=['1002a8e0','1008ac80','1008c9c0','100877a0','1008bac0','1008b7a0']
for a in existing:assert 'server:0x'+a in prior and a not in e['primary']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==1 and cards[0]['address']=='0x100ad0f0'
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 14 C / 14 ASM / {rows} byte rows / {len(fields)} descriptors / 1 new card; 6 existing routes reconciled; static only')
