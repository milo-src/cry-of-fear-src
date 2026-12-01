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
assert v['rtti']=='.?AVCBeam@@' and v['address']=='0x101c0524' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCBeam@@','.?AVCBaseEntity@@'] and all(q['mdisp']==0 for q in v['bases'])
assert len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
slots={int(q['offset'],16):int(q['target'],16)for q in v['slots']}
assert {k:slots[k]for k in [0x2c,0x30,0x40,0xfc]}=={0x2c:0x1009c670,0x30:0x10099010,0x40:0x10098860,0xfc:0x10093370}
for q in [f for table in e['save_tables'] for f in table['fields']]:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
fields={q['name']:int(q['offset'],16)for q in e['save_tables'][0]['fields']}
assert len(fields)==15 and {k:fields[k]for k in ['solid','netname','dmg','dmgtime','frags','flags']}=={'solid':0x10c,'netname':0x1d4,'dmg':0x1e4,'dmgtime':0x1e8,'frags':0x168,'flags':0x1a8}
assert e['exports']==[dict(name='?TriggerTouch@CBeam@@QAEXPAVCBaseEntity@@@Z',entry='0x100a1680',ordinal=343),dict(name='beam',entry='0x100aa0f0',ordinal=391)]
er=struct.unpack_from('<I',b,nt+120)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ob,nf,nn,fs,ns,os=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+os+2*i,2))[0];target=base+struct.unpack('<I',raw(base+fs+4*oi,4))[0]
 for q in e['exports']:
  if target==int(q['entry'],16):
   nr=struct.unpack('<I',raw(base+ns+4*i,4))[0];assert raw(base+nr,len(q['name'])+1)==q['name'].encode()+b'\0' and ob+oi==q['ordinal'];actual.append(q)
assert actual==e['exports']
assert [(q['label'],q['bytes_hex'])for q in e['constants']]==[('half','0000003f'),('one','0000803f'),('zero','00000000'),('sign mask','00000080000000800000008000000080')]
assert e['touch_diagnostic']=='Firing targets!!!\n'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(71,'pfnIndexOfEdict'),(61,'pfnAlertMessage'),(90,'pfnRandomLong'),(46,'pfnMessageBegin'),(47,'pfnMessageEnd'),(48,'pfnWriteByte'),(50,'pfnWriteShort'),(53,'pfnWriteCoord')]
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
expected={'1009c670':18,'10099010':67,'10098860':42,'10093370':94,'100a1680':78,'100aa0f0':5,'100926e0':354,'10094330':64,'10094d70':140}
assert set(e['primary'])==set(expected)
for a,n in expected.items():assert sizes['0x'+a]==n
def anchor(a,h):
 q=bytes.fromhex(h);assert raw(a,len(q))==q,hex(a)
def call(a,target):
 q=raw(a,5);assert q[0]==0xe8 and a+5+struct.unpack('<i',q[1:])[0]==target,(hex(a),hex(target))
anchors=[
 (0x1009c670,'8b4104c7800c010000000000008b01ff6030'),(0x100aa0f0,'e92b55feff'),
 (0x10099016,'8b889c01000085c97415'),(0x10099035,'8b809801000085c07412'),
 (0x10098863,'8b4914568bb0a4010000'),(0x1009886d,'81e600800000f7de1bf681e600000080'),(0x10098881,'8b11ff52408bc65ec3'),
 (0x1009338b,'f30f100dd81d1a10'),(0x10093396,'f30f5801f30f59c1f30f1100'),(0x100933cb,'c20400'),
 (0x100a168c,'f680a8010000287434'),(0x100a16a2,'8b497c51c70424000000006a03'),(0x100a16b3,'ff90e8000000'),(0x100a16b9,'68440d1c106a01ff153c302210'),
 (0x1009433f,'f6c1307427f6c110740e'),(0x10094357,'f680a401000020740b'),(0x1011a297,'6a00566a176a04'),(0x1011a2a4,'6a09'),(0x1011a2e3,'ff2504302210'),
 (0x10094d7e,'0f2e0590131a109ff6c4447b68'),(0x10094d8b,'8b763085f674618b767c85f6745a'),(0x10094d9c,'8b88d401000085c9750c'),(0x10094da9,'f680a801000028'),
 (0x100926f9,'0f2e0590131a109ff6c4440f8b1e010000'),(0x1009270b,'8b7e3085ff'),(0x10092716,'8b7f7c85ff'),(0x1009272f,'0f2f0d70131a100f86c0000000'),
 (0x10092774,'f30f2c8068010000'),(0x10092781,'50ff750883ec0c54'),(0x1009279a,'f30f5c86e8010000'),(0x100927a4,'f30f5986e4010000'),(0x100927b1,'56ff5060'),
 (0x100927b8,'8b46045050'),(0x100927c8,'f680a401000040'),(0x100927d5,'8b80c0000000ffd085c0'),(0x100927e1,'6a046a00ff15b030221083c01c'),
 (0x10092803,'6a0051'),(0x10092814,'f30f59c10f5705e0131a10'),(0x10092824,'ff5268'),(0x1009282c,'8b4804a1883122108b008981e8010000'),(0x1009283f,'c20400'),
 (0x1011c070,'c705341f231000000000c705381f231000000000c7053c1f231000000000c3'),(0x1011b919,'ff5064'),
 (0x10017ec0,'0f2ec89ff6c4448bc17a1b'),(0x1011817a,'6a176a00'),(0x101181e0,'ff2504302210')]
for a,h in anchors:anchor(a,h)
for a,t in [(0x1009902d,0x1009bfc0),(0x1009904c,0x1009be80),(0x10093377,0x10094ac0),(0x10093380,0x10094b10),(0x1009434c,0x1011a290),(0x10094363,0x1011a290),(0x10094dc5,0x1000aaf0),(0x10094dde,0x1000aba0),(0x100926ec,0x1009a0e0),(0x1009273c,0x1011c070),(0x10092789,0x10017e70),(0x100927bd,0x1011b8f0),(0x100927f2,0x101180b0)]:call(a,t)
assert len(e['source_c'])==len(e['ranges'])==22
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 22 C / 22 ASM / {rows} byte rows / 15 descriptors / nine cards; static only')
