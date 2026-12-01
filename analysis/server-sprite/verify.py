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
assert v['rtti']=='.?AVCSprite@@' and v['address']=='0x101c0404' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCSprite@@','.?AVCPointEntity@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
assert len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
expected_slots={4:0x10017110,8:0x1000e1f0,0x2c:0x1009f110,0x30:0x10099840,0x34:0x1000dba0,0x38:0x1009b5f0,0x3c:0x1009aa90,0x40:0x10098950,0x44:0x10017250,0x48:0x1000df80,0x5c:0x10094d10,0xe8:0x100a9b50}
assert {k:slots[k]for k in expected_slots}==expected_slots
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
fields=e['save_tables'][0]['fields'];assert len(fields)==2 and all(q['count']==1 and q['flags']==0 for q in fields)
assert [(q['name'],q['type_id'],q['offset'])for q in fields]==[('m_lastTime',15,'0xdc'),('m_maxFrame',0,'0xe0')]
assert len(e['save_tables'][1]['fields'])==32
assert e['exports']==[dict(name='?AnimateThink@CSprite@@QAEXXZ',entry='0x10092610',ordinal=9),dict(name='?AnimateUntilDead@CSprite@@QAEXXZ',entry='0x10092660',ordinal=10),dict(name='?ExpandThink@CSprite@@QAEXXZ',entry='0x100946f0',ordinal=111),dict(name='env_sprite',entry='0x100aa800',ordinal=564)]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 for q in e['exports']:
  if target==int(q['entry'],16):
   nr=struct.unpack('<I',raw(base+ns+4*i,4))[0];assert raw(base+nr,len(q['name'])+1)==q['name'].encode()+b'\0' and ob+oi==q['ordinal'];actual.append(q)
assert actual==e['exports']
assert e['block_name']=='CSprite' and [q['value']for q in e['literals']]==['env_sprite']
assert [q['bytes_hex']for q in e['constants']]==['00000000','0000803f']
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'10092200':92,'100aa800':5,'1009f460':56,'1009f400':95,'1009f110':222,'10099840':133,'10098950':42,'10094d10':18,'100a9b50':100,'1009b5f0':95,'1009aa90':49,'10092590':125,'10092610':72,'10092660':57,'100946a0':76,'100946f0':150,'100a1b20':238,'100a1960':18}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x10092232,'68e4000000'),(0x10092248,'c70004041c10897004'),(0x10092254,'33c0897004'),
 (0x1009f46b,'2b9098000000'),(0x1009f491,'ff502c'),(0x1009f495,'c20800'),(0x1009f423,'ba300f1c10'),(0x1009f447,'c7800801000008000000'),
 (0x1009f149,'ff5030'),(0x1009f167,'ff15502f2210'),(0x1009f176,'ff15582f2210'),(0x1009f186,'0f5bc0f30f5c0590131a10'),(0x1009f1a2,'f680a401000001'),(0x1009f1cd,'7b1d'),(0x1009f1db,'7a0f'),
 (0x1009986f,'8bb014010000'),(0x10099876,'ff1564302210'),(0x100998a0,'c780080100000c000000'),(0x100998ab,'c7801001000000000000'),(0x100998ba,'c7801401000000000000'),
 (0x1009895d,'81e600800000f7de1bf681e600000080'),(0x10098973,'ff5240'),(0x10094d19,'c1e806f7d083e002'),
 (0x100a9b62,'81ff800000000f95c0'),(0x100a9b82,'81ff80000000'),(0x100a9b9c,'c21000'),(0x100a9b9f,'6a0156'),
 (0x1009b612,'6a026830432110'),(0x1009aaaa,'6a026830432110'),
 (0x100925c2,'0f2fc1763f'),(0x100925c7,'f686a401000002'),(0x100925dc,'0f2f0d70131a107621'),(0x10092600,'d99e34010000'),(0x1009260a,'c20400'),
 (0x1009263f,'c70424cdcccc3dff5008'),(0x10092650,'8986dc000000'),(0x1009266f,'0f2f82e8010000760b'),(0x1009268d,'c7042400000000ff5008'),
 (0x100946b6,'f30f1180fc010000'),(0x100946c6,'f30f118064010000'),(0x100946d0,'c74678f0460910'),(0x100946e9,'c20800'),
 (0x1009474c,'0f2f80500100007215'),(0x10094756,'c7805001000000000000'),(0x1009476d,'c70424cdcccc3dff5008'),
 (0x100a1b4a,'0f84bc000000'),(0x100a1b5e,'f30f2c9968010000'),(0x100a1b66,'85ff7435'),(0x100a1b92,'c780080100000c000000'),(0x100a1ba1,'c7811801000000000000'),(0x100a1bc0,'7b11'),(0x100a1bca,'0f2f0590131a107709'),(0x100a1bd3,'f681a401000002'),(0x100a1be1,'c7467810260910'),(0x100a1c02,'c7813401000000000000'),(0x100a1963,'c7801801000080000000'),
 (0x10171670,'ba50de1e10'),(0x10171680,'d9c9d9f89bdfe09b9e7af7ddd9c3'),(0x101875cd,'ff23')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009f406,0x10092200),(0x1009f418,0x1009f460),(0x1009f455,0x100a1b20),(0x1009f1ad,0x100a1960),(0x1009f1b6,0x100a1b20),(0x10099859,0x10116990),(0x100a9b6f,0x100183a0),(0x100a9b8d,0x10102a80),(0x100a9b94,0x100a1960),(0x100a9ba2,0x10102a80),(0x100a9ba9,0x100a1b20),(0x1009b5fb,0x10018000),(0x1009b634,0x1011adc0),(0x1009b644,0x1011adc0),(0x1009aa99,0x10017f30),(0x1009aab7,0x10117010),(0x100925d0,0x100a1960),(0x100925fb,0x10171670),(0x10092635,0x10092590),(0x10092679,0x10119900),(0x10092683,0x10092610),(0x10094760,0x10119900),(0x100a1b40,0x10118590),(0x1018231d,0x10187535)]:call(a,t)
for a,t in [(0x100aa800,0x10092200),(0x100a196d,0x10017ad0),(0x10171675,0x101822f0)]:call(a,t,0xe9)
assert raw(0x101ede50,6)==b'\x04fmod\0'
# Reproduce only the native finite-normal dispatch classification, not CRT error policy.
lut=raw(0x101f1c1e,16)
def classification(high):
 x=(high<<1)&255;x=(x>>1)|(x&128);x=((x<<1)|(x>>7))&255
 return lut[x&15]
assert [classification(h)for h in [4,6]]==[0,0]
for h1 in [4,6]:
 for h2 in [4,6]:
  index=classification(h1)|(classification(h2)<<2)
  assert index==0 and struct.unpack('<I',raw(0x101ede50+16+index,4))[0]==0x10171680
assert len(e['source_c'])==29 and len(e['ranges'])==33
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==18 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 29 C / 33 ASM / {rows} byte rows / 34 descriptors / 18 cards; static only')
