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

expected_bases=[['CTapeRecorder','CBaseAnimating','CBaseDelay','CBaseEntity'],['CEnvShooter','CGibShooter','CBaseDelay','CBaseEntity'],['CEnvWarpBall','CBaseEntity'],['CShot','CSprite','CPointEntity','CBaseEntity']]
assert len(e['vtables'])==4
for t,names in zip(e['vtables'],expected_bases):
 assert [q['name']for q in t['bases']]==['.?AV'+n+'@@'for n in names] and all(q['mdisp']==0 for q in t['bases']) and t['col'][1]==0
 for q in t['slots']:assert struct.unpack('<I',raw(int(t['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
def slot(v,off,target):assert struct.unpack('<I',raw(v+off,4))[0]==target
slot(0x101bc250,0x2c,0x1007c830);slot(0x101c14d0,0x11c,0x10093910);slot(0x101c2218,0xe8,0x100a92d0)
for off,target in [(0x2c,0x1009f110),(0x30,0x10099840),(0x38,0x1009b5f0),(0x3c,0x1009aa90),(0xe8,0x100a9b50)]:slot(0x101c13b0,off,target)
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[4,5,12,25]
fields={t['name']:{f['name']:(f['offset'],f['type_id'],f['count'])for f in t['fields']}for t in e['save_tables']}
assert fields['CTapeRecorder']['m_flGlintTime']==('0x100',15,1)
assert fields['CGibShooter']['m_flGibLife']==('0x100',0,1)
assert fields['CGibShooter']['m_iBloodColor']==('0x118',10,1)
assert fields['CEnvShooter']=={'m_iszTouch':('0x11c',1,1),'m_iszTouchOther':('0x120',1,1),'m_iPhysics':('0x124',10,1),'m_fFriction':('0x128',0,1),'m_vecSize':('0x12c',7,1)}
assert fields['ENTVARS_SELECTED']['friction']==('0x120',0,1)
assert [q['value']for q in e['literals']]==['sprites/glow01.spr','shot','sprites/lgtning.spr','debris/beamstart2.wav','sprites/Fexplo1.spr','sprites/XFlare1.spr']
assert [q['bytes_hex']for q in e['constants']]==['0000803f','00008040','00002041','00000080','00004040']
assert list(struct.unpack('<5I',raw(0x10093e2c,20)))==[0x10093cf6,0x10093d12,0x10093d21,0x10093d30,0x10093d3f]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'1007c440':366,'10093910':1306,'100a92d0':1035};assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x1007c456,'0f2f007612'),(0x1007c45e,'c70424cdcccc3dff5008'),(0x1007c4c4,'c7467860260910'),(0x1007c4cb,'c7813c01000000002041'),(0x1007c4df,'f30f5e05e01e1a10'),(0x1007c503,'c7804c01000005000000'),(0x1007c510,'c7805401000000004043'),(0x1007c59d,'f30f118700010000'),
 (0x1009391c,'83bf24010000010f8f1d020000'),(0x10093975,'83bf2401000000'),(0x100939d5,'c7467cc0ba0810'),(0x100939ed,'ff15b0302210'),(0x10093a08,'85c00f45c8'),(0x10093ac0,'ff15b4302210d88f00010000'),(0x10093ad4,'d95dfc'),(0x10093ae7,'7617'),(0x10093b43,'c21800'),
 (0x10093b53,'ba34ef1b10'),(0x10093b66,'c7810c01000003000000'),(0x10093bc8,'f30f100de0131a10'),(0x10093bd0,'0f57c1'),(0x10093bdd,'0f57c1'),(0x10093bee,'0f57c1'),(0x10093cdb,'898120010000'),(0x10093cef,'ff24852c3e0910'),(0x10093d61,'0f8b8c000000'),(0x10093d6d,'ff15582f2210'),(0x10093d7a,'0f5bc9f30f5c0d90131a10'),(0x10093d97,'765a'),(0x10093da8,'7b1b'),(0x10093dbe,'b860260910'),(0x10093dc5,'b810260910'),(0x10093dd2,'c7042400000000ff5008'),(0x10093de4,'8986dc000000'),(0x10093e02,'7b1c'),(0x10093e06,'c74678e0281010'),
 (0x100a92f3,'0f8646020000'),(0x100a930a,'f30f5905a01e1a10'),(0x100a931c,'0f861d020000'),(0x100a93be,'7706'),(0x100a93c0,'f20f51c0'),(0x100a93dc,'7a10'),(0x100a93f6,'f30f5ec1'),(0x100a9420,'6a006a01'),(0x100a947a,'0f8ba1000000'),(0x100a9480,'68c800000046'),(0x100a94e0,'c7801401000041000000'),(0x100a9513,'c74678e0281010'),(0x100a9539,'0f87c1fdffff'),(0x100a953f,'6a646a00'),(0x100a955a,'6a04'),(0x100a958a,'c7467860260910'),(0x100a9638,'c7467860260910'),(0x100a967b,'c704240000003f'),(0x100a96d8,'c21000'),
 (0x1007c912,'c7467840c40710'),(0x100921e8,'c700b0131c10'),(0x1008ad53,'c74678c0c90810'),(0x1008ad5a,'c7467ca0770810'),(0x1009ea30,'8b01ff6030')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1007c4a2,0x1009f400),(0x10093929,0x1002a8e0),(0x10093970,0x1008ac80),(0x100939cd,0x1011a030),(0x10093b46,0x100921a0),(0x10093bfa,0x1011a030),(0x100a93c6,0x1016be90),(0x100a9461,0x1011a800),(0x100a948f,0x100926a0),(0x100a94a7,0x10098bf0),(0x100a9562,0x100fc9f0),(0x100a9575,0x1009f400),(0x100a9623,0x1009f400)]:call(a,t)
assert len(e['source_c'])==23 and len(e['ranges'])==23
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 23 C / 23 ASM / {rows} byte rows / 46 descriptors / 3 cards; static only')
