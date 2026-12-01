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
assert v['rtti']=='.?AVCLaser@@' and v['address']=='0x101c0644' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCLaser@@','.?AVCBeam@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
assert len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
expected_slots={0x2c:0x1009ed20,0x30:0x10099720,0x34:0x100979d0,0x38:0x1009b470,0x3c:0x1009a990,0x44:0x10017250,0x48:0x10098c90,0x5c:0x10094cc0,0xe8:0x100a9810,0x40:0x10098860,0xfc:0x10093370}
assert {k:slots[k]for k in expected_slots}==expected_slots
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
fields=e['save_tables'][0]['fields'];assert len(fields)==8 and all(q['count']==1 and q['flags']==0 for q in fields)
assert [int(q['offset'],16)for q in fields]==[0xdc,0xe0,0xe4,0xe8,0xec,0xf8,0xfc,0x100]
assert [q['type_id']for q in fields]==[3,3,1,1,8,10,10,1]
assert [q['name']for q in fields]==['m_pStartSprite','m_pEndSprite','m_iszStartSpriteName','m_iszEndSpriteName','m_firePosition','m_iProjection','m_iStoppedBy','m_iszStartPosition']
assert len(e['save_tables'][1]['fields'])==30
assert e['exports']==[dict(name='?StrikeThink@CLaser@@QAEXXZ',entry='0x1009fbf0',ordinal=300),dict(name='env_laser',entry='0x100aa750',ordinal=550)]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 for q in e['exports']:
  if target==int(q['entry'],16):
   nr=struct.unpack('<I',raw(base+ns+4*i,4))[0];assert raw(base+nr,len(q['name'])+1)==q['name'].encode()+b'\0' and ob+oi==q['ordinal'];actual.append(q)
assert actual==e['exports']
assert [q['bytes_hex']for q in e['constants']]==['00000000','0000803f','00002041','00008045']
assert [q['value']for q in e['keys']]==['LaserStart','LaserTarget','m_iTowardsMode','width','NoiseAmplitude','TextureScroll','texture','StartSprite','EndSprite','framestart','damage','m_iProjection','m_iStoppedBy']
assert e['block_name']=='CLaser'
assert [q['value']for q in e['literals']]==['sprites/null.spr','env_sprite','env_laser "%s" found startsprite %s, but can\'t use: not an env_sprite\n','env_laser "%s" found endsprite %s, but can\'t use: not an env_sprite\n']
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'10091f00':92,'1009ed20':61,'1009fbf0':790,'1009b470':95,'1009a990':49,'100aa750':5,'10094860':407,'10099720':165,'100979d0':864,'10098c90':858,'10094cc0':18,'100a9810':63,'100a18b0':167,'100a1a80':154}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x100aa750,'e9ab77feff'),(0x10091f32,'6808010000'),(0x10091f48,'c70044061c10897004'),(0x10091f54,'33c0897004'),
 (0x1009ed2f,'c74678e0281010'),(0x1009ed44,'ff5030'),(0x1009ed4a,'c74678f0fb0910'),(0x1009ed52,'8188a801000000000020'),
 (0x10099772,'3c2e740a'),(0x100997b0,'3c2e7409'),(0x10097ac9,'898304010000'),(0x10097af9,'dd5df8f20f2c45f8'),(0x10097b05,'660f6ec08b43040f5bc0'),
 (0x10098ce6,'89bedc000000'),(0x10098d17,'8bcf'),(0x10098e27,'8bcb'),(0x10098e4b,'c7800801000008000000'),(0x10098f74,'c7800801000008000000'),
 (0x10098e5d,'f780a401000000040000'),(0x10098f23,'f780a401000000040000'),(0x10098fbb,'5050'),(0x10098fcd,'f680a401000001'),
 (0x10094cc0,'8b41048b8018010000c1e806f7d083e002c3'),(0x100a9819,'ff505c'),(0x100a9820,'83f8020f94c3'),(0x100a984c,'c21000'),
 (0x100a18b6,'81881801000080000000'),(0x100a1963,'c7801801000080000000'),(0x100a1a86,'81a0180100007fffffff'),(0x100a1ac7,'84c0790e'),(0x100a1ad4,'83c840'),(0x100a1ae9,'0d80000000'),(0x100a1b00,'83c820'),(0x100a1b0e,'c7042400000000'),
 (0x1009486e,'f780a401000000040000'),(0x100948bd,'f30f101de01e1a10'),(0x100948c7,'f30f59c3f30f59cbf30f59d3'),(0x100949bf,'660fd64108'),(0x100949d1,'660fd64150'),(0x100949f4,'c21000'),
 (0x1009fc6f,'83be0401000000'),(0x1009fce5,'85c07419'),(0x1009fd08,'33db8bf883e70183f8017e0783f8030f9ec343'),(0x1009fd1b,'83bef800000000'),
 (0x1009fdc7,'f30f1005d8611a10'),(0x1009fe0f,'6a00575350'),(0x1009fe67,'c7808400000001000000'),(0x1009fe7a,'8d86ec00000050'),(0x1009fea7,'f7c100000800'),(0x1009fed8,'8188a401000000000800'),(0x1009fee4,'81e1fffff7ff'),(0x1009fef5,'c70424cdcccc3dff5008'),
 (0x1011a832,'81e100010000837d10010f94c00bc8'),(0x100a1ba1,'c7811801000000000000'),(0x100a1be1,'c7467810260910'),(0x100a1c02,'c7813401000000000000')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009b47b,0x10018000),(0x1009b4b4,0x1011adc0),(0x1009b4c4,0x1011adc0),(0x1009a999,0x10017f30),(0x1009a9b7,0x10117010),(0x10099728,0x10116990),(0x10099742,0x10116990),(0x10098cb3,0x10118590),(0x10098cdc,0x1009f400),(0x10098d25,0x10070580),(0x10098dbd,0x10118590),(0x10098ded,0x1009f400),(0x10098e35,0x10070580),(0x10098e78,0x1009f400),(0x10098fa1,0x1009f400),(0x10098f61,0x10094640),(0x10098fbd,0x10098bf0),(0x100a982a,0x100183a0),(0x100a9839,0x100a18b0),(0x100a9844,0x100a1a80),(0x100a18c0,0x10017ad0),(0x100a18cf,0x100a1960),(0x100a1917,0x100a1960),(0x100a1905,0x100c4ed0),(0x100a194d,0x100c4ed0),(0x100a1a9a,0x100a1b20),(0x100a1aa9,0x100a1b20),(0x100948e7,0x100c4ed0),(0x10094942,0x100c4ed0),(0x10094980,0x100c4550),(0x100949af,0x100c4550),(0x100949df,0x100926e0),(0x100949eb,0x10094330),(0x1009fc42,0x100b8110),(0x1009fc81,0x100b8240),(0x1009fcce,0x1009a090),(0x1009fe19,0x1011a820),(0x1009fe4d,0x10094860),(0x1009fe86,0x1011a800),(0x1009fe95,0x10094d70),(0x1009fecd,0x10101ff0)]:call(a,t)
assert len(e['source_c'])==41 and len(e['ranges'])==42
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==14 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 41 C / 42 ASM / {rows} byte rows / 38 descriptors / 14 cards; static only')
