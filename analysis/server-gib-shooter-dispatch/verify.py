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

expected_vtables=[('0x101c11e4','.?AVCGibShooter@@',['.?AVCGibShooter@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'],0x10093e40),('0x101c14d0','.?AVCEnvShooter@@',['.?AVCEnvShooter@@','.?AVCGibShooter@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'],0x10093910)]
for v,(addr,name,bases,creator)in zip(e['vtables'],expected_vtables):
 assert v['address']==addr and v['rtti']==name and v['col'][1]==0
 assert [q['name']for q in v['bases']]==bases and all(q['mdisp']==0 for q in v['bases'])
 actual={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert actual[0xe8]==0x100a97e0 and actual[0x11c]==creator
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[3,12,6]
assert [(q['name'],q['offset'],q['type_id'])for q in e['save_tables'][0]['fields']]==[('m_flDelay','0xdc',0),('m_iszKillTarget','0xe0',1),('m_hActivator','0xe4',4)]
assert [(q['name'],q['offset'])for q in e['save_tables'][1]['fields']]==[('m_iGibs','0xec'),('m_iGibCapacity','0xf0'),('m_iGibMaterial','0xf4'),('m_iGibModelIndex','0xf8'),('m_flVariance','0xfc'),('m_flGibLife','0x100'),('m_iszTargetname','0x104'),('m_iszPosition','0x108'),('m_iszVelocity','0x10c'),('m_iszVelFactor','0x110'),('m_iszSpawnTarget','0x114'),('m_iBloodColor','0x118')]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert 'creates a shot at %f %f %f; vel %f %f %f' in e['literals'][0]['value']
assert [q['bytes_hex']for q in e['constants']]==['00000000','0000803f']
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert e['primary']==['100a97e0','1009c010'] and sizes['0x100a97e0']==47 and sizes['0x1009c010']==1523
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
(0x100a97e9,'8d8ee4000000'),(0x100a97f9,'c7467810c00910'),(0x100a9800,'c7042400000000ff5008'),(0x100a980c,'c21000'),
(0x1009c013,'83e4c083ec74'),(0x1009c01e,'f30f1086dc000000'),(0x1009c02d,'9ff6c4447a16'),(0x1009c033,'8b86ec000000'),(0x1009c03f,'85c00f8e72050000'),(0x1009c04b,'bb01000000'),(0x1009c055,'f30f110424ff5008'),
(0x1009c060,'8b8e10010000'),(0x1009c077,'8d8ee400000050'),(0x1009c083,'50'),(0x1009c089,'d95c2438'),(0x1009c0a0,'8b8e0c010000'),(0x1009c0cd,'508d4424705650'),
(0x1009c153,'0f28c1f30f59442420'),(0x1009c163,'f6c4447a24'),(0x1009c194,'f30f5ec1'),(0x1009c1d4,'8b4604f30f7e40448b404c'),
(0x1009c1ec,'c74424040000803fc70424000080bf'),(0x1009c1fb,'ff15b4302210'),(0x1009c218,'f30f105840'),(0x1009c266,'ff15b4302210'),(0x1009c283,'f30f105828'),(0x1009c2d1,'ff15b4302210'),(0x1009c2f2,'f30f105f34'),
(0x1009c321,'f30f5854242c'),(0x1009c32b,'f30f58542428f30f58d0'),(0x1009c36c,'f30f59c8'),(0x1009c37a,'0f28c2f30f59c2f30f58c8'),(0x1009c3aa,'f20f5ac8'),(0x1009c3b4,'9ff6c4447a16'),
(0x1009c400,'8b8e08010000'),(0x1009c410,'8b8798000000'),(0x1009c424,'508d44247c5650'),(0x1009c43c,'8b4604f30f7e40088b4010'),
(0x1009c470,'f30f59c383ec0cf30f59cb'),(0x1009c4b1,'ff901c010000'),(0x1009c4b9,'85ff0f84da000000'),(0x1009c4ca,'898ad0010000'),(0x1009c4d3,'f683a401000004'),(0x1009c560,'6a01ff153c302210'),
(0x1009c56b,'8b8e14010000'),(0x1009c57b,'c70424000000006a03'),(0x1009c58a,'5603c15750'),
(0x1009c59b,'8b86ec0000004b48'),(0x1009c5a7,'8986ec000000'),(0x1009c5ad,'85db0f8fabfaffff'),(0x1009c5b5,'85c07f43'),(0x1009c5bc,'f680a401000001'),(0x1009c5c5,'8b86f00000008bce8986ec000000'),(0x1009c5d3,'c7467800000000'),(0x1009c5eb,'c74678e0281010'),(0x1009c5f2,'c7042400000000ff5008')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100a97ef,0x10017740),(0x1009c07e,0x10017790),(0x1009c084,0x100b81e0),(0x1009c0c8,0x10017790),(0x1009c0d4,0x100b8240),(0x1009c140,0x1016be90),(0x1009c3a2,0x1016be90),(0x1009c41f,0x10017790),(0x1009c42b,0x100b8110),(0x1009c58f,0x10101ff0),(0x1009c5da,0x10017ad0)]:call(a,t)
assert len(e['source_c'])==17 and len(e['ranges'])==17
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==2 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 17 C / 17 ASM / {rows} byte rows / {len(fields)} descriptors / 2 cards; static only')
