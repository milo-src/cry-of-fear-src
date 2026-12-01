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
assert v['rtti']=='.?AVCTapeRecorder@@' and v['address']=='0x101bc250' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCTapeRecorder@@','.?AVCBaseAnimating@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
assert len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
expected_slots={0x2c:0x1007c830,0x30:0x1007c730,0x34:0x1007c5b0,0x38:0x1007c7d0,0x3c:0x1007c790,0x40:0x1007c710,0xe8:0x1000e2e0}
assert {k:slots[k]for k in expected_slots}==expected_slots
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [len(t['fields'])for t in e['save_tables']]==[4,2,5,7]
fields=e['save_tables'][0]['fields'];assert all(q['count']==1 and q['flags']==0 for q in fields)
assert [(q['name'],q['type_id'],q['offset'])for q in fields]==[('m_useTime',15,'0x104'),('m_flGlintTime',15,'0x100'),('m_bTapeReminder',12,'0x10c'),('custommessage',1,'0x108')]
assert [(q['name'],q['type_id'],q['offset'])for q in e['save_tables'][1]['fields']]==[('m_bHasSaved',12,'0x21d8'),('m_iTapes',10,'0x1ef4')]
assert e['exports']==[dict(name='?TapeUse@CTapeRecorder@@AAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z',entry='0x1007c930',ordinal=316),dict(name='tape_recorder',entry='0x1007cb90',ordinal=754)]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 for q in e['exports']:
  if target==int(q['entry'],16):
   nr=struct.unpack('<I',raw(base+ns+4*i,4))[0];assert raw(base+nr,len(q['name'])+1)==q['name'].encode()+b'\0' and ob+oi==q['ordinal'];actual.append(q)
assert actual==e['exports']
assert [q['value']for q in e['literals']]==['CTapeRecorder','custommsg','movewith','skill','style','models/tape_recorder.mdl','sprites/glow01.spr','save/save_no.wav','save/save_yes.wav','save/save_sequence.wav','difficulty','inventoryitems/cassettetape.txt','Unknown area','SaveLoad']
assert len(e['localized_literals'])==5
for q in e['localized_literals']:
 x=bytes.fromhex(q['bytes_hex']);assert x[-1]==0 and x[:-1].decode(q['encoding'])==q['text'] and raw(int(q['address'],16),len(x))==x
assert '%i' in e['localized_literals'][-1]['text'] and '`' in e['localized_literals'][0]['text']
assert [q['bytes_hex']for q in e['constants']]==['0000803f','00000040','00008040']
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'1007c3e0':92,'1007cb90':5,'1007c5b0':339,'1007c710':28,'1007c730':83,'1007c790':49,'1007c7d0':95,'1007c830':248,'1007c930':605}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target,opcode=0xe8):
 q=raw(a,5);assert q[0]==opcode and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x1007c412,'6810010000'),(0x1007c428,'c70050c21b10897004'),(0x1007c434,'33c0897004'),
 (0x1007c5f1,'ff1554302210'),(0x1007c5fa,'898308010000'),(0x1007c641,'ff1554302210'),(0x1007c64a,'894318'),(0x1007c696,'894360'),(0x1007c6e4,'894364'),(0x1007c6f5,'c7470c00000000'),(0x1007c700,'c20400'),
 (0x1007c719,'ff504083e00283c808'),(0x1007c723,'b80200000083c808'),(0x1007c74c,'b8c84a1b10'),(0x1007c77f,'83c414c3'),
 (0x1007c7aa,'6a0468102f2110'),(0x1007c7f2,'6a0468102f2110'),(0x1007c83b,'ff5030'),(0x1007c866,'ff15502f2210'),(0x1007c875,'5056'),(0x1007c87f,'c745f400002041c745f80000c040c745fc0000003f'),(0x1007c8a5,'c745e8000020c1'),(0x1007c8b0,'c745ec0000c0c0c745f0000000bf'),(0x1007c8c9,'f680a401000002'),(0x1007c8ed,'ff15b02f2210'),(0x1007c8fb,'c7868000000030c90710'),(0x1007c905,'c704240000803fff5008'),(0x1007c912,'c7467840c40710'),(0x1007c91a,'c78060010000a7000000'),
 (0x1007c95f,'0f2f000f8713020000'),(0x1007c96c,'ff90d0000000'),(0x1007c987,'80bfd821000000'),(0x1007c993,'f681a401000001'),(0x1007c9c1,'6a006a055057'),(0x1007c9cc,'c687d821000001'),(0x1007c9df,'f30f580590131a10'),(0x1007c9f1,'ff152c302210'),(0x1007ca08,'0f2e05b81e1a10'),(0x1007ca13,'0f8a8e000000'),(0x1007ca19,'83bff41e000000'),(0x1007ca22,'6a0068a8c41b10'),(0x1007ca34,'80be0c01000000'),(0x1007ca43,'83f801'),(0x1007ca7d,'c6860c01000001'),(0x1007ca90,'6a006a0268c8c41b1057'),
 (0x1007cab3,'83b8d801000000'),(0x1007caba,'6a00ff35d46522106a01'),(0x1007cac6,'ff1500302210'),(0x1007cace,'ff1508302210'),(0x1007caeb,'ff1500302210'),(0x1007caf3,'ff1508302210'),(0x1007caf9,'6858c51b10'),(0x1007cafe,'ff1520302210'),(0x1007cb07,'ff1504302210'),(0x1007cb0d,'6a0568ff000000'),(0x1007cb3b,'c744240400002041c70424cdcccc3d'),(0x1007cb51,'c6860c01000000'),(0x1007cb5b,'c687d821000001'),(0x1007cb6b,'f30f580580131a10'),(0x1007cb73,'f30f118604010000'),(0x1007cb8a,'c21000'),
 (0x100e6604,'6aff6850ae1d10'),(0x100e6610,'ff1574302210'),(0x100e6619,'a3d4652210')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1007c68e,0x1016b55e),(0x1007c6dc,0x1016b55e),(0x1007c752,0x10116990),(0x1007c75c,0x10116990),(0x1007c766,0x10116a30),(0x1007c770,0x10116a30),(0x1007c77a,0x10116a30),(0x1007c799,0x1000ea60),(0x1007c7b7,0x10117010),(0x1007c7db,0x1000eaa0),(0x1007c814,0x1011adc0),(0x1007c824,0x1011adc0),(0x1007c877,0x10119fe0),(0x1007c8be,0x1011a030),(0x1007c97d,0x100125e0),(0x1007c9c7,0x10119810),(0x1007ca2b,0x100e2240),(0x1007ca54,0x1001f160),(0x1007ca6b,0x1001f160),(0x1007ca86,0x10119810),(0x1007ca9a,0x10119810),(0x1007cb4c,0x10119c00),(0x1007cb82,0x1013dbb3)]:call(a,t)
call(0x1007cb90,0x1007c3e0,0xe9)
assert len(e['source_c'])==23 and len(e['ranges'])==23
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 23 C / 23 ASM / {rows} byte rows / 18 descriptors / 9 cards; static only')
