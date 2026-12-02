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


assert e['primary']==['100abfc0','100ac020','100ae110','100ae120','100ad150','100ad3d0','100ad3e0','100ad400','100ad5b0']
assert len(e['source_c'])==19 and len(e['ranges'])==19
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
for a,n in zip(e['primary'],[92,92,5,5,637,15,18,382,61]):assert sizes['0x'+a]==n,(a,sizes['0x'+a])
for v,cls,addr,targets,bases in [(e['vtables'][0],'CBreakable',0x101cb060,[0x100ad910,0x100ad400,0x100acb90,0x100ad850,0x100ad7d0,0x100ad3d0],['CBreakable','CBaseDelay','CBaseEntity']),(e['vtables'][1],'CPushable',0x101cb3ec,[0x100adac0,0x100ad5b0,0x100ace50,0x100ad8b0,0x100ad810,0x100ad3e0],['CPushable','CBreakable','CBaseDelay','CBaseEntity'])]:
 assert v['rtti']=='.?AV'+cls+'@@' and int(v['address'],16)==addr
 assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in bases] and all(q['mdisp']==0 for q in v['bases'])
 slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
 assert [slots[o]for o in [0x2c,0x30,0x34,0x38,0x3c,0x40]]==targets
 for q in v['slots']:assert struct.unpack('<I',raw(addr+int(q['offset'],16),4))[0]==int(q['target'],16)
assert slots[0xe4]==0x100adea0 and slots[0xe8]==0x100ae060
fields=[f for t in e['save_tables']for f in t['fields']]
for q in fields:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[10,2,7]
assert [(q['name'],q['offset'],q['type_id'])for q in e['save_tables'][1]['fields']]==[('m_maxSpeed','0x120',0),('m_soundTime','0x124',15)]
assert [q['offset']for q in e['save_tables'][0]['fields']]==['0xec','0xf0','0xf8','0xfc','0x100','0x104','0x108','0x10c','0x110','0x118']
expected_switch=[0x100ad495,0x100ad41e,0x100ad4b3,0x100ad43f,0x100ad4d1,0x100ad50d,0x100ad460,0x100ad495,0x100ad4ef]
assert list(struct.unpack('<9I',raw(0x100ad580,36)))==expected_switch==[int(a,16)for a in e['material_switch']]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
strings={int(q['address'],16):q['value']for q in e['literals']}
for a,n in [(0x101cb21c,'wood'),(0x101cb260,'flesh'),(0x101cb2f0,'glass'),(0x101cb338,'metalplate'),(0x101cb354,'cinder'),(0x101cb3b8,'ceiling'),(0x101cb2a8,'computer'),(0x101cb3a4,'rock')]:assert strings[a]=='models/'+n+'gibs.mdl'
assert strings[0x101becdc]=='worldspawn'
sound=e['push_sounds'];assert sound['names']==[f'debris/pushbox{i}.wav'for i in [1,2,3]]
assert list(struct.unpack('<3I',raw(0x1021451c,12)))==[int(a,16)for a in sound['pointers']]
for a,n in zip(sound['pointers'],sound['names']):assert raw(int(a,16),len(n)+1)==n.encode()+b'\0'
assert [q['bytes_hex']for q in e['constants']]==['9a9999999999b93f','cdcccc3d','0000803f','0000803e','000000000000e03f','666666666666e63f']
for q in e['constants']:
 bs=bytes.fromhex(q['bytes_hex']);assert q['value']==struct.unpack('<d'if len(bs)==8 else '<f',bs)[0]
# Independently follow the PE export name/ordinal/address arrays.
ex=struct.unpack('<IIHHIIIIIII',raw(base+struct.unpack_from('<I',b,nt+120)[0],40));ob,nf,nn,fs,ns,os=ex[5:];exports={}
for i in range(nn):
 ordinal=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*ordinal,4))[0]
 if target in [0x100ae110,0x100ae120]:
  a=base+struct.unpack('<I',raw(base+ns+4*i,4))[0];name=bytearray();j=0
  while raw(a+j,1)!=b'\0':name+=raw(a+j,1);j+=1
  exports[name.decode()]=(hex(target),ob+ordinal)
assert exports=={'func_breakable':('0x100ae110',572),'func_pushable':('0x100ae120',589)}
assert {q['name']:(q['entry'],q['ordinal'])for q in e['exports']}==exports
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']

def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)

def branch(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[(0x100abff2,'681c01000051'),(0x100ac008,'c70060b01c10897004'),(0x100ac014,'33c0897004'),(0x100ac052,'682801000051'),(0x100ac068,'c700ecb31c10897004'),(0x100ac074,'33c0897004'),
(0x100ad3d0,'8b491485c974058b01ff504033c0c3'),(0x100ad3e0,'8b491485c974058b01ff5040b810000000c3'),
(0x100ad15f,'8b7a04'),(0x100ad16c,'f787a801000000020000'),(0x100ad185,'83e8803bc1'),(0x100ad199,'83b9c8010000ef'),(0x100ad1b0,'0f5ac90f5ac0f20f590df81d1a10'),(0x100ad1be,'f20f58c8660f5ac1f30f114128'),(0x100ad1d8,'ff90d0000000'),(0x100ad1e9,'f6878401000028'),(0x100ad20d,'83b8c401000001'),(0x100ad21a,'83b8c8010000ef'),(0x100ad247,'0f5ac1f20f5905481e1a10660f5ac8'),
(0x100ad25e,'f30f59c1f30f584020f30f114020'),(0x100ad274,'f30f59c1f30f584024f30f114024'),(0x100ad2aa,'660f2ec87706f20f51c0'),(0x100ad2c2,'85db743c'),(0x100ad2ce,'0f2fca762f'),(0x100ad2d9,'f30f59c28b4604f30f5ec1'),(0x100ad2f1,'f30f598620010000f30f5ec1'),
(0x100ad31f,'a188312210f30f1010'),(0x100ad32b,'f30f5c86240100000f5ac0'),(0x100ad336,'660f2f05581e1a100f8680000000'),(0x100ad347,'f30f1196240100000f2fc8763a'),(0x100ad363,'6a026a00ff15b0302210'),(0x100ad370,'89861c010000'),(0x100ad37d,'c7442404cdcc4c3fc704240000003f'),(0x100ad38e,'8b861c0100006a646a20'),(0x100ad3aa,'ff34851c4521108b46046a01ffb00c020000'),
(0x100ad400,'558bec5156578bf9'),(0x100ad408,'8b87ec00000083f8080f870a010000ff248580d50a10'),(0x100ad521,'8b75fcffb7ec000000'),(0x100ad52f,'8b8ffc00000083c40485c9740d'),(0x100ad54f,'8b8f0001000083c4048987f4000000'),(0x100ad5b4,'be1c452110'),(0x100ad5cd,'81fe284521107ceb'),(0x100ad5d5,'8b4704f680a4010000807409'),
(0x100ad872,'6a0a6828452110'),(0x100ad8d2,'6a0268c8452110'),(0x100adee9,'6a0157'),(0x100ae0c4,'6a00568bcf')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x100ad3bc,0x100fc9f0),(0x100ad52a,0x100ad0b0),(0x100ad54a,0x10116990),(0x100ad572,0x10119790),(0x100ad5c2,0x10116a30),(0x100adeec,0x100ad150),(0x100ae0c9,0x100ad150)]:branch(a,t)
for a,t in [(0x100ae110,0x100abfc0),(0x100ae120,0x100ac020),(0x100ad5e5,0x100ad400)]:branch(a,t,0xe9)
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 19 C / 19 ASM / {rows} byte rows / {len(fields)} descriptors / 9 cards; static only')
