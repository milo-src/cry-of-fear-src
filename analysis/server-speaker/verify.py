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
assert e['primary']==['101004d0','100fc830','100fe9d0','100fd830','100fd520','100fe770','100fde70','100fd660','100feb00','100ffea0']
assert len(e['source_c'])==len(e['ranges'])==20
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,205,56,103,95,49,15,452,75]
v,=e['vtables'];assert v['address']=='0x101dea6c' and v['rtti']=='.?AVCSpeaker@@'
assert [q['name']for q in v['bases']]==['.?AVCSpeaker@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101dea6c+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0xc:0x100171b0,0x10:0x1000d3b0,0x2c:0x100fe9d0,0x30:0x100fd830,0x34:0x100fd520,0x38:0x100fe770,0x3c:0x100fde70,0x40:0x100fd660,0xe0:0x1000e2a0,0xe8:0x1000e2e0}.items():assert struct.unpack('<I',raw(0x101dea6c+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101dea68,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
own,ent=e['save_tables'];assert own['name']=='CSpeaker' and own['address']=='0x10218ed8'
assert [(f['name'],f['type_id'],int(f['offset'],16),f['count'],f['flags'])for f in own['fields']]==[('m_preset',10,0xdc,1,0)]
expected={'classname':(1,0,0),'origin':(8,8,0),'solid':(10,0x10c,0),'movetype':(10,0x108,0),'health':(0,0x164,0),'spawnflags':(10,0x1a4,0),'targetname':(1,0x1d0,1),'message':(1,0x1d8,0)}
assert ent['name']=='ENTVARS_SELECTED' and {f['name']for f in ent['fields']}==set(expected)
for f in ent['fields']:assert(f['type_id'],int(f['offset'],16),f['flags'])==expected[f['name']] and f['count']==1
for t in e['save_tables']:
 for f in t['fields']:
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
expected_groups='C1A0_ C1A1_ C1A2_ C1A3_ C1A4_ C2A1_ C2A2_ C2A3_ C2A4_ C2A5_ C3A1_ C3A2_'.split()
assert len(e['preset_switch'])==12
for i,(q,name)in enumerate(zip(e['preset_switch'],expected_groups),1):
 at=struct.unpack('<I',raw(0x100fecc4+4*(i-1),4))[0]
 assert q['preset']==i and int(q['case_va'],16)==at and raw(at,1)==b'\xbe'
 np=struct.unpack('<I',raw(at+1,4))[0];assert int(q['literal_va'],16)==np and q['group']==name
 assert raw(np,len(name)+1)==name.encode()+b'\0'
 if i>1:assert raw(at+5,1)==b'\xe9' and at+10+struct.unpack('<i',raw(at+6,4))[0]==0x100feb8a
assert len(e['literals'])==4 and e['literals'][0]['value']=='preset' and e['literals'][1]['value']=='CSpeaker'
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
for q,(a,fmt,x)in zip(e['constants'],[(0x101a1df8,'<d',.1),(0x101a9724,'<f',5),(0x101a1370,'<f',0)]):
 assert int(q['address'],16)==a and q['kind']==fmt and q['value']==x and raw(a,struct.calcsize(fmt))==struct.pack(fmt,x)
anchors={
 0x100fc830:'558bec568b7508',0x100fc83e:'ff159c2f2210',0x100fc844:'85c074068db080000000897508',
 0x100fc851:'8b8e0c02000085c974078b417c85c07527',0x100fc862:'68e000000051ff1544302210',
 0x100fc874:'85c0740cc7006cea1d108970045e5dc333c08970045e5dc3',
 0x100fe9d4:'83bedc000000000f8581000000',0x100fea09:'83f9017354',
 0x100fea3a:'6894eb1d106a04ff153c302210',0x100fea4e:'c70424cdcccc3dff5008',0x100fea59:'c74678e0281010',
 0x100fea67:'c7800c01000000000000',0x100fea74:'c7800801000000000000',0x100fea7e:'c7467800eb0f10',
 0x100fea8f:'c78680000000a0fe0f10',0x100fea9a:'ff6030',0x100fd836:'f680a4010000017527',
 0x100fd845:'c744240400007041c704240000a040',0x100fd854:'ff15b4302210',0x100fd85f:'d91c24ff5608',
 0x100fd527:'baace61d10',0x100fd532:'8a083a0a751a',0x100fd566:'8987dc000000c7460c01000000',
 0x100fe792:'6a0168d88e2110',0x100fe7ab:'85d27410',0x100fe7bf:'0301',
 0x100fde87:'8b4d086a0168d88e2110566888eb1d10',0x100fd660:'8b491485c974058b01ff504033c0c3',
 0x100feb00:'558bec51',0x100feb11:'f30f1081640100000f5ac0f20f5905f81d1a10660f5ac8',
 0x100feb28:'f30f1005780d23100f2f027231',0x100feb3a:'c744240400002041c704240000a040',
 0x100feb49:'ff15b4302210d805780d2310',0x100feb5a:'d91c24ff5610',
 0x100feb74:'4883f80b0f87f8000000ff2485c4ec0f10',0x100feb8a:'6aff6a646a00',
 0x100feb93:'c74424049a99993e',0x100febaf:'85c07911',0x100febb4:'6824ec1d106a01ff153c302210',
 0x100febc9:'c744240400000743c7042400007041',0x100febe3:'d91c24ff5608',
 0x100febf0:'f30f1000f30f580524971a10f30f1105780d2310',0x100fec76:'8b75fceb0c',
 0x100fec7b:'8bb1d801000003b298000000',0x100fec87:'803e210f85fafeffff',
 0x100fec90:'6a646a00',0x100fec9a:'c74424049a99993e',
 0x100ffea3:'f30f10415833d20f2f0570131a10',0x100ffeb4:'0f97c283f803740d',
 0x100ffebc:'85d2741683f801742285c07404',0x100ffec9:'85d2740d',0x100ffed6:'85c0740d',
 0x100ffedd:'c70424cdcccc3dff5008',0x1000d3ba:'6a0051f30f110424ff500c'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fea85:0x10017ad0,0x100fd55e:0x1016b55e,0x100fd57c:0x1000dba0,0x100fe77b:0x10018000,
 0x100fe7b4:0x1011adc0,0x100fe7c4:0x1011adc0,0x100fde79:0x10017f30,0x100fde97:0x10117010,
 0x100feba7:0x100fe450,0x100fecaf:0x101182b0,0x100fecb9:0x10017ad0,0x100ffecd:0x10017ad0}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
assert raw(0x101004d0,1)==b'\xe9' and 0x101004d5+struct.unpack('<i',raw(0x101004d1,4))[0]==0x100fc830
observed={}
for q in e['ranges']:
 if q['entry'][2:]not in e['primary']:continue
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):.*\bcall\s+0x([0-9a-f]+)\s*$',line)
  if m:observed[int(m[1],16)]=int(m[2],16)
assert observed==calls
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
expected_ex={'speaker':(745,0x101004d0),'?SpeakerThink@CSpeaker@@QAEXXZ':(283,0x100feb00),'?ToggleUse@CSpeaker@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(335,0x100ffea0)}
assert {q['name']for q in e['exports']}==set(expected_ex)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==expected_ex[q['name']][0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==expected_ex[q['name']][1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnAlertMessage','pfnRandomFloat']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==10 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 20 C / 20 ASM / {rows} byte rows / 9 save fields / 12 groups / 3 PE exports / 10 cards; static only')

