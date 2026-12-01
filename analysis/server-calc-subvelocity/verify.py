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
v=e['vtables'][0];assert v['rtti']=='.?AVCCalcSubVelocity@@' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCCalcSubVelocity@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
assert struct.unpack('<f',raw(0x101a1390,4))[0]==e['one']==1.0
assert list(struct.unpack('<4I',raw(0x101a13e0,16)))==e['sign_mask'] and e['sign_mask'][0]==0x80000000
for q in e['save_tables'][0]['fields']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(19,'pfnMakeVectors'),(21,'pfnCreateEntity'),(63,'pfnPvAllocEntPrivateData'),(85,'pfnGetAttachment')]
assert e['exports']==[dict(name='calc_subvelocity',entry='0x100b9fe0',ordinal=400)]
assert [int(q['target'],16)for q in e['cases']]==list(struct.unpack('<8I',raw(0x100b8b24,32)))==[0x100b8a28,0x100b8a57,0x100b8af3,0x100b8af3,0x100b8a86,0x100b8acf,0x100b8adb,0x100b8ae7]
assert [(q['name'],q['offset'])for q in e['save_tables'][0]['fields']]==[('velocity','0x20'),('angles','0x50'),('v_angle','0x74'),('impulse','0x188'),('spawnflags','0x1a4'),('netname','0x1d4'),('message','0x1d8'),('noise','0x1ec')]
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert {a:sizes[a]for a in ['0x100b7e70','0x100b9fe0','0x100b89e0','0x100b9020','0x100b91a0']}=={'0x100b7e70':92,'0x100b9fe0':5,'0x100b89e0':322,'0x100b9020':373,'0x100b91a0':64}
anchors=[
 (0x100b7ea2,'68dc000000'),(0x100b7eb8,'c700ec301d10'),(0x100b7ec4,'33c0897004'),(0x100b9fe0,'e98bdeffff'),
 (0x100b8a04,'e8f7fa0500'),(0x100b8a17,'4983f9070f87d2000000'),(0x100b8a21,'ff248d248b0b10'),
 (0x100b8a30,'8b4250'),(0x100b8a5f,'8b4274'),(0x100b8afb,'8b4220'),
 (0x100b8a8e,'6a008bcee8295df5ff'),(0x100b8ad7,'6a01'),(0x100b8ae3,'6a02'),(0x100b8aef,'6a03'),
 (0x100b8a97,'f30f1045f4'),(0x100b8aa3,'568b7508'),(0x100b8b1f,'c20800'),
 (0x100b9030,'f686a401000001'),(0x100b9066,'660f2ec87706f20f51c0'),
 (0x100b9072,'e8192e0b00'),(0x100b907a,'f20f5ad0'),(0x100b9081,'0f2ed09ff6c4447a1a'),
 (0x100b909a,'c74424140000803f'),(0x100b90ac,'f30f5eca'),(0x100b90bf,'0f28c1f30f594514'),
 (0x100b90e6,'660fd64510894518'),(0x100b90f3,'8b8eec010000'),(0x100b9111,'d95c2410'),
 (0x100b911b,'0381d8010000'),(0x100b9129,'e812f1ffff'),(0x100b914c,'f681a401000002'),
 (0x100b917f,'740c0f5705e0131a10'),(0x100b9192,'c21400'),
 (0x100b91a4,'8d4510'),(0x100b91aa,'e871010600'),(0x100b91ba,'8b4228'),
 (0x100b91c2,'8b422c'),(0x100b91cb,'8b4230'),(0x100b91d3,'e848feffff'),(0x100b91dd,'c21400'),
 (0x10119320,'ff25942f2210'),(0x1000e7d5,'ff159c302210'),
 (0x1016be9c,'25807f00003d801f0000'),(0x1016beb3,'83e07f83f87f'),
 (0x1016bf37,'baf5030000'),(0x1016bf4d,'ba31000000'),(0x1016bf69,'e819660100'),(0x1016bf7d,'e81e6b0100')]
for a,h in anchors:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
header=(R/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
prefix=header.split('typedef struct',1)[1].split('v_forward',1)[0]
assert len(re.findall(r'(?:float|string_t)\s+\w+;',prefix))==10
assert len(e['source_c'])==len(e['ranges'])==12
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==5 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 12 C / 12 ASM / {rows} byte rows / 8 descriptors / five cards; static only')
