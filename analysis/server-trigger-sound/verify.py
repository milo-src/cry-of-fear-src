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

assert e['target_executed'] is False
assert e['primary']==['101004e0','100fc890','100feaa0','100fd590','100fe7d0','100fdeb0','100fd670','100ffef0']
assert len(e['source_c'])==13 and len(e['ranges'])==14
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,82,186,95,49,15,259]
assert sizes['0x1016f5ec']==19
v,=e['vtables'];assert v['address']=='0x101de84c' and v['rtti']=='.?AVCTriggerSound@@'
assert [q['name']for q in v['bases']]==['.?AVCTriggerSound@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101de84c+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {0x2c:0x100feaa0,0x30:0x1000df90,0x34:0x100fd590,0x38:0x100fe7d0,0x3c:0x100fdeb0,0x40:0x100fd670,0xe0:0x1000e2a0,0xe4:0x100ffef0,0xe8:0x1000e2e0}.items():assert struct.unpack('<I',raw(0x101de84c+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101de848,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
expected=[('CTriggerSound',0x102199f8,[('m_flRoomtype',0,0xec,1,0),('m_iszMaster',0,0xf0,1,0)]),
 ('DELAY',0x10219a68,[('m_flDelay',0,0xdc,1,0),('m_iszKillTarget',1,0xe0,1,0),('m_hActivator',4,0xe4,1,0)]),
 ('PLAYER_SELECTED',0x10217fe8,[('m_iHeadShieldOn',10,0x2300,1,0)])]
for t,(name,at,fs) in zip(e['save_tables'],expected):
 assert t['name']==name and int(t['address'],16)==at
 assert [(f['name'],f['type_id'],int(f['offset'],16),f['count'],f['flags'])for f in t['fields']]==fs
ent=e['save_tables'][3];assert len(e['save_tables'])==4 and ent['name']=='ENTVARS_SELECTED'
ef={'classname':(1,0,0),'model':(16,0xb8,1),'solid':(10,0x10c,0),'movetype':(10,0x108,0),'effects':(10,0x118,0),'targetname':(1,0x1d0,1),'vuser1':(7,0x268,0)}
assert {f['name']for f in ent['fields']}==set(ef)
for f in ent['fields']:assert (f['type_id'],int(f['offset'],16),f['flags'])==ef[f['name']] and f['count']==1
assert sum(len(t['fields'])for t in e['save_tables'])==13
for t in e['save_tables']:
 for f in t['fields']:
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert [(q['address'],q['value'])for q in e['literals']]==[('0x101de83c','roomtype'),('0x101a52a0','master'),('0x101de968','CTriggerSound')]
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
anchors={
 0x100fc89e:'ff159c2f2210',0x100fc8a4:'85c074068db080000000897508',
 0x100fc8b1:'8b8e0c02000085c974078b417c85c07527',0x100fc8c2:'68f400000051ff1544302210',
 0x100fc8d4:'85c0740cc7004ce81d108970045e5dc333c08970045e5dc3',
 0x100feaa7:'c7800c01000001000000',0x100feab4:'c7800801000000000000',
 0x100feac6:'8b96b8000000',0x100fead9:'ff15502f2210',0x100feae5:'81881801000080000000',
 0x100fd59b:'be3ce81d10',0x100fd5d9:'d99bec000000',0x100fd5df:'c7470c01000000',
 0x100fd5ed:'b8a0521a10',0x100fd61e:'ff1554302210',0x100fd627:'8983f0000000',
 0x100fe7e0:'85c07506',0x100fe7f2:'6a0268f8992110',0x100fe80b:'85d27410',
 0x100fdec7:'8b4d086a0268f8992110566868e91d10',
 0x100fd670:'8b491485c974058b01ff504033c0c3',
 0x100ffefb:'ffb7f0000000',0x100fff09:'85c00f84dc000000',0x100fff15:'ff90d0000000',
 0x100fff1b:'85c00f84ca000000',0x100fff2c:'398eb82200000f84b5000000',
 0x100fff3e:'f30f108a68020000',0x100fff46:'0f2ec89ff6c4447b37',
 0x100fff4f:'83be00230000007410',0x100fff58:'f30f2c87ec000000898684220000eb73',
 0x100fff68:'898eb8220000',0x100fff74:'8986bc220000',0x100fff7a:'c786c022000000000000',
 0x100fff84:'eb2a',0x100fff86:'898eb8220000',0x100fff92:'8986bc220000',
 0x100fff98:'c786c022000000000000',0x100fffa2:'f30f2c87ec000000898684220000',
 0x100fffb0:'ffb20c0200006a006a256a01',0x100fffbc:'ff1500302210',
 0x100fffc2:'f30f2c87ec0000009850',0x100fffcc:'ff1510302210',0x100fffd5:'ff1504302210',
 0x100fffdc:'c70424000000008bcf6a0356',0x100ffff0:'c20400',
 0x1016f5ec:'8bff558bec6a00ff7508'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fd5d1:0x1016f5ec,0x100fd63e:0x1000dba0,0x100fe7db:0x10102ac0,
 0x100fe814:0x1011adc0,0x100fe824:0x1011adc0,0x100fdeb9:0x10102850,
 0x100fded7:0x10117010,0x100fff01:0x10119060,0x100fffe8:0x10102930}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
assert raw(0x1016f5f6,1)==b'\xe8' and 0x1016f5fb+struct.unpack('<i',raw(0x1016f5f7,4))[0]==0x1016da44
assert raw(0x101004e0,1)==b'\xe9' and 0x101004e5+struct.unpack('<i',raw(0x101004e1,4))[0]==0x100fc890
observed={}
for q in e['ranges']:
 if q['entry'][2:]not in e['primary']:continue
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):.*\bcall\s+0x([0-9a-f]+)\s*$',line)
  if m:observed[int(m[1],16)]=int(m[2],16)
assert observed==calls
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnAllocString','pfnMessageBegin','pfnWriteShort','pfnMessageEnd']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 13 C / 14 ASM / {rows} byte rows / 13 save fields / 9 primary direct calls / 8 cards; static only')

