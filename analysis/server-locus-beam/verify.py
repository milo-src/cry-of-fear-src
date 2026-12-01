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

expected_bases=[['.?AVCLocusBeam@@','.?AVCPointEntity@@','.?AVCBaseEntity@@'],['.?AVCBeam@@','.?AVCBaseEntity@@']]
for v,bases in zip(e['vtables'],expected_bases):
 assert [q['name']for q in v['bases']]==bases and v['rtti']==bases[0] and v['col'][1]==0
 assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
 for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
 slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert {k:slots[k]for k in [4,8,0xd0]}=={4:0x10017110,8:0x1000e1f0,0xd0:0x1000db80}
 if v['rtti']=='.?AVCLocusBeam@@':
  assert {k:slots[k]for k in [0x2c,0x30,0x34,0x38,0x3c,0xe8]}=={0x2c:0x100b98f0,0x30:0x100b96f0,0x34:0x100b9270,0x38:0x100b9830,0x3c:0x100b9750,0xe8:0x100b99c0}
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
fields=e['save_tables'][0]['fields']
assert [q['name']for q in fields]==['m_iszSprite','m_iszTargetName','m_iszStart','m_iszEnd','m_iWidth','m_iDistortion','m_fFrame','m_iScrollRate','m_fDuration','m_fDamage','m_iDamageType','m_iFlags']
assert [int(q['offset'],16)for q in fields]==list(range(0xdc,0x10c,4))
assert [q['type_id']for q in fields]==[1,1,1,1,10,10,0,10,0,0,10,10]
assert all(q['count']==1 and q['flags']==0 for q in fields)
assert [q['value']for q in e['keys']]==[q['name']for q in fields[:-1]]
for q in e['keys']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['cases']==['0x100b99e4','0x100b9a8b','0x100b9b24','0x100b9bb5']
assert list(struct.unpack('<4I',raw(0x100b9de8,16)))==[int(x,16)for x in e['cases']]
assert e['block_name']=='CLocusBeam' and raw(0x101d2e9c,11)==b'CLocusBeam\0'
assert e['beam_class']=='beam' and raw(0x101c0d3c,5)==b'beam\0'
assert e['exports']==[dict(name='locus_beam',entry='0x100ba020',ordinal=663)]
# Re-resolve the named PE export, not just its JSON label.
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
found=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 if target==0x100ba020:
  nr=struct.unpack('<I',raw(base+ns+4*i,4))[0]
  assert raw(base+nr,11)==b'locus_beam\0';found.append(ob+oi)
assert found==[663]
expected_api=[(0,'pfnPrecacheModel'),(5,'pfnSetSize'),(21,'pfnCreateEntity'),(22,'pfnRemoveEntity'),(28,'pfnSetOrigin'),(63,'pfnPvAllocEntPrivateData'),(67,'pfnAllocString'),(71,'pfnIndexOfEdict'),(72,'pfnPEntityOfEntIndex'),(95,'pfnLoadFileForMe'),(96,'pfnFreeFile')]
assert [(q['slot'],q['name'])for q in e['api_slots']]==expected_api
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'100b7ff0':92,'100ba020':5,'100b98f0':121,'100b96f0':25,'100b9270':662,'100b9830':95,'100b9750':49,'100b99c0':1062,'100926a0':56,'10094640':85,'10098b90':96,'10098bf0':99,'1008f620':92,'10092850':216,'1009bfc0':70,'1009be80':70,'1009a0e0':327,'10094b10':46,'10094ac0':67}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x100b8022,'680c010000'),(0x100b8038,'c700802d1d10'),(0x100b8044,'33c0897004'),(0x100ba020,'e9cbdfffff'),
 (0x1008f652,'68dc000000'),(0x1008f668,'c70024051c10'),(0x1008f674,'33c0897004'),
 (0x100b98f5,'ff5030'),(0x100b98fd,'c7860801000000000000'),(0x100b990d,'84c97915'),
 (0x100b9926,'f7c100010000'),(0x100b993f,'f7c100040000'),(0x100b9956,'f7c100020000'),
 (0x100b9852,'6a0c68386c2110'),(0x100b9866,'689c2e1d10'),(0x100b9767,'8b4d086a0c68386c211056689c2e1d10'),
 (0x100b99d4,'83f8030f8793020000ff2485e89d0b10'),(0x100b9c70,'8b7508'),
 (0x100b9c76,'f30f2c905c010000'),(0x100b9c86,'f30f2c8054010000'),(0x100b9d0d,'f30f118038010000'),
 (0x100b9d1e,'81e1f0000000'),(0x100b9d2a,'83e00f0bc8898a4c010000'),(0x100b9d52,'f30f118068010000'),
 (0x100b9d69,'83e0780981a4010000'),(0x100b9d7a,'0f2ec89ff6c4447b1c'),
 (0x100b9d83,'8b06c74678e0281010'),(0x100b9d9c,'ff5008'),(0x100b9dc1,'c70424000000006a03'),(0x100b9de3,'c21000'),
 (0x100926b6,'ba3c0d1c102b9198000000'),(0x1009285f,'8188a801000000000020'),(0x1009286c,'c7805401000000007f43'),
 (0x100928e3,'660f6e450c0f5bc0'),(0x10092925,'c20800'),
 (0x1009bfdc,'81e600f00000c1e60c0bf0'),(0x1009bfed,'ff1568302210'),(0x1009bffb,'89819c010000'),
 (0x1009be9c,'81e600f00000c1e60c0bf0'),(0x1009bead,'ff1568302210'),(0x1009bebb,'898198010000'),
 (0x10094b19,'240f3c02'),(0x10094b34,'0588000000c3'),(0x10094acc,'83e00f742d83f8037428'),(0x10094aeb,'85c07407'),(0x10094af6,'8b460483c050'),
 (0x10094652,'25f000000083c802'),(0x10098ba2,'25f000000083c801'),(0x10098bf9,'81a04c010000f0000000'),
 (0x10098bb6,'f30f7e00660fd642088b4008894210'),(0x10098c1e,'f30f7e00660fd641508b4008894158'),
 (0x1009a101,'f30f5d02'),(0x1009a112,'f30f5d4204'),(0x1009a127,'f30f5d4208'),
 (0x1009a13b,'f30f5f02'),(0x1009a14f,'f30f5f4204'),(0x1009a164,'f30f5f4208'),
 (0x1000e1fa,'6a0051f30f110424ff5004'),(0x1001716f,'c20800'),(0x1000db80,'33c0c3'),
 (0x10119feb,'ff90d0000000'),(0x1011a017,'ff15b82f2210'),(0x1011a042,'ff155c2f2210'),
 (0x1016f5f1,'6a00ff7508'),(0x1016b567,'6a016a0a51518bcc6a00')]
for a,h in anchors:anchor(a,h)
calls=[(0x100b9702,0x10116990),(0x100b983b,0x10018000),(0x100b9874,0x1011adc0),(0x100b9884,0x1011adc0),(0x100b9759,0x10017f30),(0x100b9777,0x10117010),
 (0x100b99fc,0x10118500),(0x100b9a1a,0x10118500),(0x100b9a4f,0x100926a0),(0x100b9a81,0x10094640),
 (0x100b9aa6,0x100b8110),(0x100b9acf,0x10118500),(0x100b9afa,0x100926a0),(0x100b9b1a,0x10098b90),
 (0x100b9b3f,0x100b8110),(0x100b9b6b,0x100b8110),(0x100b9b97,0x100926a0),(0x100b9bab,0x10098bf0),
 (0x100b9bd0,0x100b8110),(0x100b9bfc,0x100b8240),(0x100b9c28,0x100926a0),(0x100b9c69,0x10098bf0),(0x100b9dd5,0x10101ff0),
 (0x100926a6,0x1008f620),(0x100926ce,0x10092850),(0x100928d8,0x10116990),
 (0x10094660,0x1009bfc0),(0x1009466a,0x1009be80),(0x1009468b,0x1009a0e0),(0x10098bc5,0x1009be80),(0x10098be6,0x1009a0e0),(0x10098c49,0x1009a0e0),
 (0x1009a0ea,0x10094b10),(0x1009a0f3,0x10094ac0),(0x1009a20c,0x1011a030),(0x1009a219,0x10119fe0),
 (0x101028e3,0x10102c50),(0x1016f5f6,0x1016da44),(0x1016b577,0x1016a01f)]
for a,t in calls:call(a,t)
# KV write destinations/parser ABI and handled flag for every accepted key.
for a,off,kind in [(0x100b92ba,0xdc,'int'),(0x100b930a,0xe0,'int'),(0x100b935a,0xe4,'int'),(0x100b938c,0xe8,'int'),(0x100b93bd,0xec,'int'),(0x100b93ee,0xf0,'int'),(0x100b941f,0xf4,'float'),(0x100b9450,0xf8,'int'),(0x100b9481,0xfc,'float'),(0x100b94b2,0x100,'float'),(0x100b94e3,0x104,'int')]:
 assert raw(a,6)==bytes.fromhex('d99f' if kind=='float' else '8987')+struct.pack('<I',off)
 anchor(a+6,'c7460c01000000')
for a in [0x100b93b5,0x100b93e6,0x100b9448,0x100b94db]:call(a,0x1016b55e)
for a in [0x100b9417,0x100b9479,0x100b94aa]:call(a,0x1016f5ec)
call(0x100b94fa,0x1000dba0)
assert len(e['source_c'])==34 and len(e['ranges'])==35
assert len(e['save_tables'][1]['fields'])==25
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==19 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 34 C / 35 ASM / {rows} byte rows / 37 descriptors / nineteen cards; static only')
