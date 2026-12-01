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

v=e['vtables'][0]
assert v['rtti']=='.?AVCLightning@@' and v['address']=='0x101c0d5c' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCLightning@@','.?AVCBeam@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
assert len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
expected_slots={0x2c:0x1009ed60,0x30:0x100997d0,0x34:0x10097d30,0x38:0x1009b4d0,0x3c:0x1009a9d0,0x44:0x100923c0,0x5c:0x10094ce0,0x40:0x10098860,0xfc:0x10093370,0x48:0x1000df80}
assert {k:slots[k]for k in expected_slots}==expected_slots
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
fields=e['save_tables'][0]['fields'];assert len(fields)==13 and all(q['count']==1 and q['flags']==0 for q in fields)
assert [int(q['offset'],16)for q in fields]==list(range(0xdc,0x110,4))
assert [q['type_id']for q in fields]==[10,1,1,0,10,10,10,10,0,10,1,10,0]
assert [q['name']for q in fields]==['m_active','m_iszStartEntity','m_iszEndEntity','m_life','m_boltWidth','m_noiseAmplitude','m_brightness','m_speed','m_restrike','m_spriteTexture','m_iszSpriteName','m_frameStart','m_radius']
assert len(e['save_tables'][1]['fields'])==27
assert e['exports']==[dict(name='env_beam',entry='0x100aa660',ordinal=531),dict(name='env_lightning',entry='0x100aa760',ordinal=551)]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 for q in e['exports']:
  if target==int(q['entry'],16):
   nr=struct.unpack('<I',raw(base+ns+4*i,4))[0];assert raw(base+nr,len(q['name'])+1)==q['name'].encode()+b'\0' and ob+oi==q['ordinal'];actual.append(q)
assert actual==e['exports']
assert [q['bytes_hex']for q in e['constants']]==['00000000','0000803f','000080bf','00007f43','0000000000002440','9a9999999999b93f']
assert [q['value']for q in e['keys']]==['LightningStart','LightningEnd','life','BoltWidth','NoiseAmplitude','TextureScroll','StrikeTime','texture','framestart','Radius','damage']
assert e['block_name']=='CLightning' and e['diagnostic']=='env_beam: unknown entity "%s"\n'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'10091f60':92,'1009ed60':461,'1009ff20':1085,'100a0360':101,'100a1480':206,'100a16d0':252,'10092a80':260,'10092930':323,'10095190':41,'1009b4d0':95,'1009a9d0':49,'100aa660':5,'100aa760':5,'10099a50':1082,'10099e90':508,'1009a090':75,'100997d0':43,'10097d30':674,'100923c0':49,'10094ce0':17,'100a9f80':338,'10102a80':60}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x100aa660,'e9fb78feff'),(0x100aa760,'e9fb77feff'),(0x10091f92,'6810010000'),(0x10091fa8,'c7005c0d1c10897004'),(0x10091fb4,'33c0897004'),
 (0x1009ed72,'c74678e0281010'),(0x1009ee3e,'f681a401000008'),(0x1009ee9b,'c7811801000080000000'),(0x1009ee71,'c74678d0160a10'),(0x1009ef17,'c7467820ff0910'),
 (0x10092aaa,'8b46048188a801000000000020'),(0x10092b37,'84c07913'),(0x10092b44,'83c840'),(0x10092b5e,'0d80000000'),(0x10092b7a,'83c820'),
 (0x100929b2,'25f000000083c802'),(0x10092a17,'25f00000000bc6'),(0x10092a2b,'81a04c010000f0000000'),
 (0x100a1525,'0f2fc1761f'),(0x100a1536,'ff5008'),(0x100a16da,'c70424cdcccc3d'),(0x100a173f,'c7808400000001000000'),(0x100a1779,'f781a401000000000800'),(0x100a17ae,'8188a401000000000800'),(0x100a17bd,'81a1a4010000fffff7ff'),
 (0x10102a90,'f30f104510'),(0x10102aa0,'ff750c'),(0x10102aa9,'51ff750803c250'),(0x10102ab9,'c20c00'),
 (0x100a0381,'c786dc00000000000000c7467800000000'),(0x100a0399,'c7467820ff0910'),(0x100a03ad,'f680a401000002'),
 (0x1009a0b0,'536a0043ff15b0302210'),(0x1009a0bd,'83f801570f4cf7'),(0x1009a0d8,'c20400'),
 (0x1009ff58,'f680a401000004'),(0x1009ff82,'f30f5886e8000000'),(0x1009ffa2,'c786dc00000001000000'),(0x100a007f,'f680a401000008'),
 (0x100a008c,'6a006a006a176a00'),(0x100a00c0,'6a18eb026a08'),(0x100a0110,'8bc38bdf8bf8'),(0x100a01f8,'f20f5905f8461a10f20f2cc0'),(0x100a02fa,'f30f5c0590131a10'),
 (0x100a9f86,'6a006a006a176a00'),(0x100aa03a,'f20f5905f8461a10f20f2cc0'),(0x100aa0cf,'c20800'),
 (0x10099cab,'0f2fc80f875cffffff'),(0x10099e17,'f20f5905f81d1a10'),(0x10099e25,'8d442460508b4604ffb00c0200008d44247c6a01508d8424bc00000050'),(0x10099e53,'0f2e0590131a109ff6c4447b10'),(0x10099e60,'4783ff0a0f8cf8fbffff'),
 (0x1009a042,'f20f5905f81d1a10'),(0x1009a04a,'660f2fc17713'),(0x1009a056,'0f2e0590131a109ff6c4447a13'),(0x1009a063,'4683fe0a0f8c36feffff')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009b4db,0x10018000),(0x1009b514,0x1011adc0),(0x1009b524,0x1011adc0),(0x1009a9d9,0x10017f30),(0x1009a9f7,0x10117010),(0x1009294d,0x10118590),(0x1009296c,0x10118590),(0x100929d5,0x1009bfc0),(0x100929ef,0x1009be80),(0x10092ad7,0x10092930),(0x100a14bc,0x10102a80),(0x100a14e7,0x10102a80),(0x100a14ee,0x10092930),(0x100a1723,0x100926e0),(0x100a175f,0x1011a800),(0x100a176d,0x10094d70),(0x100a17a3,0x10101ff0),(0x10102ab0,0x10101ff0),(0x1009ffba,0x10099a50),(0x1009ffe7,0x10099e90),(0x100a002f,0x1009a090),(0x100a004b,0x1009a090),(0x100a02cf,0x1011a800),(0x100a030d,0x100926e0),(0x100a0324,0x10094d70),(0x100a034e,0x10101ff0),(0x100aa0c6,0x10094330),(0x10099e42,0x1011a800),(0x10099e7f,0x100a9f80),(0x1009a07e,0x100a9f80)]:call(a,t)
assert len(e['source_c'])==43 and len(e['ranges'])==44
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==22 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 43 C / 44 ASM / {rows} byte rows / 40 descriptors / 22 cards; static only')
