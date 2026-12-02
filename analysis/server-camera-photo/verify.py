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
assert e['primary']=='100279b0 10026b90 10027280 100279a0'.split()
assert len(e['source_c'])==len(e['ranges'])==20
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,1239,5]
expected=[(0x101ab67c,128,['CCamera','CBasePlayerWeapon','CBasePlayerItem','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x198:0x1011f5d0,0x1a4:0x10027280}),
 (0x101a41ec,71,['CCameraSpot','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x2c:0x10011250}),
 (0x101a4da8,139,['CBasePlayer','CBaseMonster','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x228:0x100e01e0,0x154:0x100880a0,0x114:0x100882c0,0x78:0x10013ef0}),
 (0x101ce36c,139,['CGenericMonster','CBaseMonster','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x78:0x10013ef0,0x64:0x1008bc50})]
assert len(e['vtables'])==4
for v,(at,n,bases,slots)in zip(e['vtables'],expected):
 assert int(v['address'],16)==at and v['rtti']=='.?AV'+bases[0]+'@@'
 assert [q['name']for q in v['bases']]==['.?AV'+x+'@@'for x in bases]
 assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==n
 for q in v['slots']:assert struct.unpack('<I',raw(at+int(q['offset'],16),4))[0]==int(q['target'],16)
 for off,fn in slots.items():assert struct.unpack('<I',raw(at+off,4))[0]==fn
 col=struct.unpack('<I',raw(at-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
fs=[('ENTVARS_SELECTED',{'classname':(1,0),'origin':(8,8),'v_angle':(7,0x74),'view_ofs':(7,0x178),'spawnflags':(10,0x1a4),'target':(1,0x1cc)}),
 ('ITEM_SELECTED',{'m_pPlayer':(3,0x160),'m_iSprintState':(10,0x128)}),
 ('WEAPON_SELECTED',{'m_flNextPrimaryAttack':(15,0x1cc),'m_flNextSecondaryAttack':(15,0x1d0),'m_flTimeWeaponIdle':(15,0x1d8)})]
assert len(e['save_tables'])==3 and sum(len(t['fields'])for t in e['save_tables'])==11
for t,(name,fields)in zip(e['save_tables'],fs):
 assert t['name']==name and {f['name']for f in t['fields']}==set(fields)
 for f in t['fields']:
  assert(f['type_id'],int(f['offset'],16))==fields[f['name']] and f['count']==1
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),1,f['flags'])
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert [q['value']for q in e['literals']]==['weapons/camera/take_photo.wav','weapons/camera/flash_charge.wav','camera_spot_trigger','monster_','mydlight','TakePhoto']
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert e['constants']==[dict(address='0x101ab92c',value=512.0)] and raw(0x101ab92c,4)==struct.pack('<f',512)
factory=bytes.fromhex('558bec568b750889750885f67513ff159c2f221085c074068db0800000008975088b8e0c02000085c974078b417c85c0752768f801000051ff154430221083c40889450885c0740cc7007cb61a108970045e5dc333c08970045e5dc3')
assert len(factory)==92 and raw(0x10026b90,92)==factory
for at,target in [(0x100279b0,0x10026b90),(0x100279a0,0x1000faa0),(0x100124c0,0x1000faa0)]:assert raw(at,1)==b'\xe9' and at+5+struct.unpack('<i',raw(at+1,4))[0]==target
assert raw(0x1000fae8,6)==bytes.fromhex('c700ec411a10')
anchors={0x1002728e:'f30f1087cc0100000f2f000f87b3040000',0x1002729f:'83bf28010000000f85a6040000',
 0x100272b3:'6a646a00',0x100272bd:'c7442404cdcc4c3fc704240000803f68f8b81a106a01',
 0x100272f1:'c7442404cdcc4c3fc704240000803f68d8b81a106a00',
 0x10027318:'6a008b400483c00850ff355c6522106a05ff1500302210',
 0x10027345:'ff151c302210',0x1002735e:'ff151c302210',0x10027377:'ff151c302210',
 0x1002737d:'6a28ff15083022106a01ff15083022106a1eff1508302210ff1504302210',
 0x100273a4:'ffb00c0200006a00ff35946622106a01ff1500302210',0x100273bd:'ff1504302210',
 0x100273c7:'6a006a016a03ff9098010000',0x100273dc:'ffb01c0200008b4704ffb00c020000ff157030221083c40450',
 0x10027402:'d800',0x1002740a:'d95dfcf30f1045fcf30f1187d0010000f30f1187cc010000',
 0x10027425:'ffb01c0200008b4704ffb00c020000ff157030221083c40450',
 0x10027451:'d8008b4704d99fd8010000',0x1002745c:'f680a4010000010f84e3000000',
 0x1002746f:'c704240000804452ff9028020000506a00',
 0x10027496:'ff92d0000000',0x100274a9:'ff9054010000',0x100274bc:'ff9014010000',0x100274ca:'ff5078',
 0x100274d1:'8b40048b0885c9743e',0x100274df:'68d8601a10',
 0x100274f9:'8b87600100008b166800000010518b40048bcec70424000000005050ff5264',
 0x10027522:'c7042400008044528b01ff90280200005056',
 0x1002754f:'83c07450',0x10027563:'f30f10152cb91a10',
 0x100275b7:'f30f59c2f30f59faf30f58c8',0x100275c8:'f30f59c2f30f58eff30f58f0',
 0x1002760d:'8d45ac50566a008d45f0',0x10027633:'837ddc000f8414010000',
 0x10027641:'c7042400008042506a00',
 0x10027671:'b918b91a10',0x100276a5:'85c07526',
 0x100276a9:'8b876001000051c70424000000006a0350508b83cc0100000345fc50',
 0x100276d3:'ff90d0000000',0x100276e1:'ff50788bd885db7447',0x100276f8:'68d8601a10',
 0x10027712:'8b87600100008b136800000010518b40048bcbc70424000000005050ff5264',
 0x10027735:'c70424000080425056',
 0x100e6370:'6aff68e8ac1d10',0x100e637c:'ff1574302210',0x100e6389:'a35c652210',
 0x100e690a:'6a00681cb01d10',0x100e6916:'ff1574302210',0x100e6923:'a394662210',
 0x100e0228:'c20400',0x10013ef0:'8bc1c3'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100272d9:0x100fc9f0,0x1002730d:0x100fc9f0,0x100273f5:0x1000f390,0x1002743e:0x1000f390,
 0x10027480:0x101186b0,0x100274ed:0x1013f5f0,0x10027534:0x101186b0,0x10027553:0x10119320,
 0x1002762b:0x1011a800,0x1002764b:0x101186b0,0x100276c5:0x10101ff0,0x10027706:0x1013f5f0,0x1002773e:0x101186b0}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target
observed={}
for q in e['ranges']:
 if q['entry'][2:]not in e['primary']:continue
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):.*\bcall\s+0x([0-9a-f]+)\s*$',line)
  if m:observed[int(m[1],16)]=int(m[2],16)
assert observed==calls


exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
ex={'camera_spot':(405,0x100279a0),'weapon_camera':(815,0x100279b0)}
assert {q['name']for q in e['exports']}==set(ex)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==ex[q['name']][0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==ex[q['name']][1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnMessageBegin','pfnWriteCoord','pfnWriteByte','pfnMessageEnd','pfnGetModelPtr','pfnRegUserMsg','pfnMakeVectors','pfnTraceLine','pfnFindEntityInSphere','pfnEntOffsetOfPEntity']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 20 C / 20 ASM / {rows} byte rows / 11 save fields / 4 RTTI owners / 2 PE exports / 4 cards; static only')

