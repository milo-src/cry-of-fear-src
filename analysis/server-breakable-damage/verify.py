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



assert e['primary']==['100ac080','100ac1e0','100ac290','100ac440','100ad5f0','100ad660','100ad780','100adbf0','100adf00','100ade60']
assert len(e['source_c'])==24 and len(e['ranges'])==26
sizes={}
for q in e['ranges']:sizes[q['entry']]=sizes.get(q['entry'],0)+int(q['end_exclusive'],16)-int(q['start'],16)
for a,n in zip(e['primary'],[348,95,384,1773,103,278,72,622,343,53]):assert sizes['0x'+a]==n,(a,sizes['0x'+a])
spans=sorted((int(q['start'],16),int(q['end_exclusive'],16))for q in e['ranges']if q['entry']=='0x100ac290')
assert spans==[(0x100ac290,0x100ac336),(0x100ac336,0x100ac3bb),(0x100ac3bb,0x100ac410)]
for v,cls,addr,damage,bases in [(e['vtables'][0],'CBreakable',0x101cb060,0x100adbf0,['CBreakable','CBaseDelay','CBaseEntity']),(e['vtables'][1],'CPushable',0x101cb3ec,0x100ade60,['CPushable','CBreakable','CBaseDelay','CBaseEntity'])]:
 assert v['rtti']=='.?AV'+cls+'@@' and int(v['address'],16)==addr
 assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in bases] and all(q['mdisp']==0 for q in v['bases'])
 slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert [slots[o]for o in [4,8,0x60,0x64,0xfc]]==[0x10017110,0x1000e1f0,0x100adf00,damage,0x1000d4a0]
 for q in v['slots']:assert struct.unpack('<I',raw(addr+int(q['offset'],16),4))[0]==int(q['target'],16)
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[3,3,10,2,22]
assert e['save_tables'][0]['fields'][0]['name']=='m_flDelay' and e['save_tables'][0]['fields'][0]['offset']=='0xdc'
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert [q['value']for q in e['literals'][:18]]==['debris/glass1.wav','debris/glass2.wav','debris/glass3.wav','debris/wood1.wav','debris/wood2.wav','debris/wood3.wav','debris/flesh1.wav','debris/flesh2.wav','debris/flesh3.wav','debris/flesh5.wav','debris/flesh6.wav','debris/flesh7.wav','debris/metal1.wav','debris/metal3.wav','debris/metal2.wav','debris/concrete1.wav','debris/concrete2.wav','debris/concrete3.wav']
expected=[[0x100ac336,0x100ac352,0x100ac307,0x100ac36e,0x100ac39f,0x100ac3ff,0x100ac336,0x100ac336,0x100ac39f],[0x100ac4ef,0x100ac564,0x100ac5d9,0x100ac64e,0x100ac6c3,0x100ac735,0x100ac5d9,0x100ac75d,0x100ac6c3]]
for q,x in zip(e['switches'],expected):assert list(struct.unpack('<9I',raw(int(q['address'],16),36)))==x==[int(a,16)for a in q['targets']]
assert [q['bytes_hex']for q in e['constants']]==['7b14ae47e17a843f','0000803e','00000040','00000000','cdcccc3d','9a9999999999b93f','0000000000005940','00004843','0000003f','00000041','00004842']
for q in e['constants']:
 bs=bytes.fromhex(q['bytes_hex']);assert q['value']==struct.unpack('<d'if len(bs)==8 else '<f',bs)[0]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']

def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)

def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[(0x100ac093,'8b5f04ff90d0000000'),(0x100ac0b8,'f681a401000002'),(0x100ac104,'f20f5ac0f30f5ac0f20f5905f0461a10f20f5ac0'),(0x100ac118,'0f2f8164010000f30f1144240c723d'),(0x100ac135,'c7467c00000000ff5064'),(0x100ac13f,'f30f1044240cf30f590574e01a10'),(0x100ac15e,'ff5264'),(0x100ac164,'f680a401000004'),(0x100ac175,'f30f5c0d80131a10'),(0x100ac185,'0f2fc17249'),(0x100ac1a0,'c7467840c40a10c7467c00000000'),(0x100ac1ae,'9ff6c4447a12'),(0x100ac1bc,'c786dc000000cdcccc3d'),
(0x100ac1e6,'83be04010000007406837d10017445'),(0x100ac201,'8b86f8000000894154'),(0x100ac225,'660fd605282f2210'),
(0x100ac2a9,'8bbbec000000'),(0x100ac2b8,'85c07407be64000000'),(0x100ac2c3,'6a226a00ff15b0302210'),(0x100ac2ee,'d95de0'),(0x100ac305,'7428'),(0x100ac30e,'b802000000'),(0x100ac313,'c745e8b8af1c10c745eca4af1c10'),(0x100ac329,'0f878c000000ff24bd10c40a10'),(0x100ac3bb,'8b45e085c0743d'),(0x100ac3c2,'f30f1045e048566a00'),(0x100ac3de,'ff15b030221083c4088b4485e4'),
(0x100adc19,'f682a801000008'),(0x100adc8f,'f780a401000000010000'),(0x100adc9b,'84db7973'),(0x100add32,'84db790af30f58c0'),(0x100add40,'f7c300000200'),(0x100add48,'0f5ac0f20f5905f81d1a10660f5ac0'),(0x100add71,'f30f58c8'),(0x100adda1,'0f2ec29ff6c4447a1a'),(0x100addba,'c74424240000803f'),(0x100addcc,'f30f5ec8'),(0x100ade23,'f30f5c44240cf30f118064010000'),(0x100ade34,'0f2f9064010000720f'),(0x100ade52,'b801000000'),(0x100ade66,'f680a401000080741d'),(0x100ade8c,'b801000000'),
(0x100adf05,'6a016a00'),(0x100adf19,'0f84cb000000'),(0x100adf1f,'8b86ec00000083e806743883e801'),(0x100adf84,'d95d1c'),(0x100ae001,'6a038b80980000005603c15650'),(0x100ae016,'ff7520f30f10451057'),(0x100ae054,'c21c00'),
(0x100ac455,'6a1d6a00'),(0x100ac478,'8d4f9e83f9040f46f8'),(0x100ac484,'8985f4fbffff'),(0x100ac4a7,'dd9decfbffff'),(0x100ac4cf,'660f5ac0f30f5dc8'),(0x100ac4e8,'ff248530cb0a10'),(0x100ac55a,'bf01000000'),(0x100ac5cf,'bf08000000'),(0x100ac644,'bf02000000'),(0x100ac6b9,'bf04000000'),(0x100ac72e,'bf40000000'),(0x100ac75d,'33ff83bef000000001'),(0x100ac773,'f30f1005281f1a10'),(0x100ac834,'6a17'),(0x100ac842,'6a04'),(0x100ac85a,'6a6c'),(0x100ac919,'6a0a'),(0x100ac921,'ffb6f4000000'),(0x100ac92d,'6a00'),(0x100ac935,'6a19'),(0x100ac93d,'57ff1508302210ff1504302210'),
(0x100ac995,'6800020000'),(0x100ac9c1,'6800010000'),(0x100ac9ed,'81a0a8010000fffdffff'),(0x100aca02,'c780a001000000000000'),(0x100aca10,'83be0401000000750d'),(0x100aca44,'81881801000080000000'),(0x100aca51,'c7807001000000000000'),(0x100aca66,'83f9ff750c'),(0x100aca6b,'c7868000000080d70a10'),(0x100aca85,'c7467860d60a10'),(0x100aca93,'c74678e0281010'),(0x100acaf0,'85c97e296a0151'),(0x100acb0c,'8b80fc000000ffd0'),
(0x100ad669,'6a28'),(0x100ad66e,'8d82e8000000508d82dc00000050'),(0x100ad67f,'6a0250'),(0x100ad68a,'85c0741b'),(0x100ad693,'c7467860d60a10c7042400000040'),(0x100ad6ac,'f680a401000008'),(0x100ad6ba,'c74678f0d50a10'),(0x100ad6ce,'c7805001000000000000'),(0x100ad6ee,'c7860c010000ff000000'),(0x100ad6fb,'c7800c01000004000000'),(0x100ad708,'81a0180100007fffffff'),(0x100ad72b,'c78680000000e0c10a10'),(0x100ad73e,'c781700100000000803f'),(0x100ad751,'8b89d4010000'),
(0x100ad606,'f30f580dfc1e1a10f30f5dc8f30f2cc1'),(0x100ad61a,'0f5bc0f30f118250010000'),(0x100ad633,'0f2f8250010000760e'),(0x100ad64a,'8b811001000089824c010000'),(0x100ad783,'837d10007527'),(0x100ad78f,'85d27e31'),(0x100ad79d,'c7417860d60a10'),(0x100ad7b3,'c70424cdcccc3dc7417860d60a10')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100ac0a6,0x100acb80),(0x100ac18c,0x100ac290),(0x100ac1f5,0x100acb80),(0x100ac211,0x10119320),(0x100ac235,0x100ac440),(0x100ac3f7,0x100fc9f0),(0x100add1f,0x100acb80),(0x100ade3d,0x100ac440),(0x100ade4c,0x100ac290),(0x100ade83,0x100adbf0),(0x100adf55,0x10119ad0),(0x100adf66,0x1011a290),(0x100adfe2,0x100fc9f0),(0x100ae00e,0x10101ff0),(0x100ae04c,0x1008c390),(0x100ac9cf,0x10118390),(0x100aca5b,0x10102930),(0x100acac4,0x10012420),(0x100acadf,0x10017950),(0x100acb15,0x100aa9a0),(0x100ad682,0x10118390),(0x100ad769,0x10101ff0)]:call(a,t)
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==10 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 24 C / 26 ASM / {rows} byte rows / {len(fields)} descriptors / 133 recovered switch bytes / 10 cards; static only')
