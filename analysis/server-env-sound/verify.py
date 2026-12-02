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
assert e['primary']==['100fe960','100fd470','100fe710','100fde30','100ff800','100fcb70']
assert len(e['source_c'])==13 and len(e['ranges'])==14
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[44,168,95,49,418,329]
assert sizes['0x1016f5ec']==19 and not any(q['entry']=='0x1016f5ec'for q in e['source_c'])
v,=e['vtables'];assert v['address']=='0x101de714' and v['rtti']=='.?AVCEnvSound@@'
assert [q['name']for q in v['bases']]==['.?AVCEnvSound@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101de714+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0x2c:0x100fe960,0x34:0x100fd470,0x38:0x100fe710,0x3c:0x100fde30,0xe0:0x100ff800}.items():assert struct.unpack('<I',raw(0x101de714+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101de710,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
own,ent=e['save_tables'];assert own['name']=='CEnvSound' and ent['name']=='ENTVARS_SELECTED'
assert [(q['name'],int(q['offset'],16),q['type_id'],q['count'],q['flags'])for q in own['fields']]==[('m_flRadius',0xdc,0,1,0),('m_flRoomtype',0xe0,0,1,0)]
expected={'classname':(1,0,0),'origin':(8,8,0),'view_ofs':(7,0x178,0),'targetname':(1,0x1d0,1)}
assert {f['name']for f in ent['fields']}==set(expected)
for t in e['save_tables']:
 for f in t['fields']:
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1
  if t is ent:assert (ty,off,flags)==expected[f['name']]
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {q['value']for q in e['literals']}=={'radius','roomtype','CEnvSound'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert raw(0x101a1370,4)==struct.pack('<f',0) and raw(0x101a1390,4)==struct.pack('<f',1)
# Native branches distinguish ordered-zero, unordered acceptance, cache retention, and wire truncation.
anchors={
 0x100fd47b:'beb0191c10',0x100fd4b6:'d99bdc000000',0x100fd4bc:'8b5704',
 0x100fd4c2:'c7470c01000000b83ce81d10',0x100fd501:'d99be0000000',0x100fd515:'c20400',
 0x100fe967:'8b37',0x100fe969:'c74424040000003fc7042400000000',
 0x100fe978:'ff15b4302210',0x100fe983:'d91c24ff5608',
 0x100fcb84:'f30f108678010000',0x100fcb8e:'f30f584608',
 0x100fcbfa:'ffb60c020000',0x100fcc04:'6a0150',
 0x100fcc1a:'837c242800740b837c242c000f8585000000',
 0x100fcc32:'0f2e0590131a109ff6c4447a72',
 0x100fcc4b:'f30f5c54240cf30f5c4c2408',0x100fcc5d:'f30f5c442410',
 0x100fcc63:'f30f59d2f30f59c9f30f59c0f30f58d1',0x100fcc76:'f30f58d00f5ac2',
 0x100fcc7d:'660f2ec87706f20f51c0',0x100fcc8e:'f20f5ac00f2f87dc0000007716',
 0x100fcc9b:'8b451085c07404f30f1100b801000000',
 0x100ff814:'ff158c2f2210',0x100ff828:'ff1560302210',0x100ff839:'8d8380000000',
 0x100ff84d:'8b86b8220000',0x100ff85c:'ff1560302210',0x100ff876:'3b810c020000',
 0x100ff88d:'0f2ec19ff6c4447b5d',0x100ff89e:'0f2ec19ff6c4447b4c',
 0x100ff8c1:'f30f1186c0220000',0x100ff8ce:'c704240000803e',
 0x100ff8df:'c786c022000000000000c786bc22000000000000',0x100ff8f8:'c704240000403f',
 0x100ff931:'0f2fc1770d0f2e0570131a109ff6c4447a49',
 0x100ff946:'536a006a25',0x100ff951:'8986b8220000',0x100ff957:'8b87e00000006a01',
 0x100ff95f:'8986bc220000f30f118ec0220000',0x100ff96d:'ff1500302210',
 0x100ff973:'f30f2c87e00000009850ff1510302210',0x100ff986:'ff1504302210',0x100ff991:'c704240000803e',
 0x100fe720:'85c07506',0x100fe732:'6a0268d8992110',0x100fe739:'8b91d0010000',
 0x100fe746:'6830e81d1085d27410',0x100fe75f:'03018bcf50',
 0x100fde3e:'85c07505',0x100fde47:'8b4d086a0268d8992110566830e81d10',
 0x1011a805:'837d10010f94c08945105dff25c42f2210',0x1000e1fa:'6a0051f30f110424ff5004'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fd4b1:0x1016f5ec,0x100fd4fc:0x1016f5ec,0x1016f5f6:0x1016da44,
 0x100fcb7f:0x100fc770,0x100fcc12:0x1011a800,0x100fcc89:0x1016be90,0x100ff843:0x100125e0,
 0x100ff8b0:0x100fcb70,0x100ff918:0x100fcb70,0x100fe71b:0x10018000,
 0x100fe754:0x1011adc0,0x100fe764:0x1011adc0,0x100fde39:0x10017f30,0x100fde57:0x10117010}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
assert {q['address']:q['name']for q in e['api_slots']}['0x10223060']=='pfnEntOffsetOfPEntity'
assert re.search(r'#define\s+SVC_ROOMTYPE\s+37\b',(R/'external/hlsdk-portable/dlls/util.h').read_text(encoding='utf8'))
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==6 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 13 C / 14 ASM / {rows} byte rows / 6 save fields / 6 cards; static only')

