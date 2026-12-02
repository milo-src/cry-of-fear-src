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
assert e['primary']=='100124d0 1000fa40 100111e0 10010200 10010900 10012310 100124c0 1000faa0 10011250 10010910'.split()
assert len(e['source_c'])==len(e['ranges'])==16
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,92,110,35,15,16,5,92,87,15]
expect=[(0x101a45d4,['CAsylumLookAt','CBaseEntity'],{0x2c:0x100111e0,0x30:0x1000df90,0x34:0x1000dba0,0x38:0x10018000,0x3c:0x10017f30,0x40:0x10010900,0x5c:0x10010200,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x10012310}),
 (0x101a41ec,['CCameraSpot','CBaseToggle','CBaseAnimating','CBaseDelay','CBaseEntity'],{0x2c:0x10011250,0x30:0x1000df90,0x34:0x10102480,0x38:0x10102b20,0x3c:0x10102890,0x40:0x10010910,0xe0:0x1000e2a0,0xe4:0x1000e2b0,0xe8:0x1000e2e0})]
assert len(e['vtables'])==2
for v,(at,bases,slots)in zip(e['vtables'],expect):
 assert int(v['address'],16)==at and v['rtti']=='.?AV'+bases[0]+'@@'
 assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in bases]
 assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
 for q in v['slots']:assert struct.unpack('<I',raw(at+int(q['offset'],16),4))[0]==int(q['target'],16)
 for off,fn in slots.items():assert struct.unpack('<I',raw(at+off,4))[0]==fn
 col=struct.unpack('<I',raw(at-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
ent,=e['save_tables'];assert ent['name']=='ENTVARS_SELECTED'
ef={'classname':(1,0,0),'angles':(7,0x50,0),'model':(16,0xb8,1),'solid':(10,0x10c,0),'movetype':(10,0x108,0),'frame':(0,0x134,0),'renderfx':(10,0x160,0),'flags':(0,0x1a8,0),'target':(1,0x1cc,1)}
assert {f['name']for f in ent['fields']}==set(ef)
for f in ent['fields']:
 assert(f['type_id'],int(f['offset'],16),f['flags'])==ef[f['name']] and f['count']==1
 ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),1,f['flags'])
 assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert e['constants']==[dict(address='0x101a1370',values=[0.0])] and raw(0x101a1370,4)==b'\0'*4
# This pointer is not a raw-backed constant; retain its actual virtual-section bounds.
a=0x10222f34;sec=[s for s in ss if s[2]<=a-base and a-base+12<=s[2]+s[1]]
assert len(sec)==1 and a-base-sec[0][2]>=sec[0][3]
assert e['shared_vector']['address']==hex(a) and e['shared_vector']['size']==12
assert e['literals']==[dict(address='0x101ab918',value='camera_spot_trigger')]
assert raw(0x101ab918,20)==b'camera_spot_trigger\0'
for at,size,vt in [(0x1000fa40,0xdc,0x101a45d4),(0x1000faa0,0x180,0x101a41ec)]:
 # Entire bodies differ only in allocation size/vptr immediate.
 expected_body=bytes.fromhex('558bec568b750889750885f67513ff159c2f221085c074068db0800000008975088b8e0c02000085c974078b417c85c0752768')+struct.pack('<I',size)+bytes.fromhex('51ff154430221083c40889450885c0740cc700')+struct.pack('<I',vt)+bytes.fromhex('8970045e5dc333c08970045e5dc3')
 assert len(expected_body)==92 and raw(at,92)==expected_body
for at,target in [(0x100124d0,0x1000fa40),(0x100124c0,0x1000faa0)]:assert raw(at,1)==b'\xe9' and at+5+struct.unpack('<i',raw(at+1,4))[0]==target
for at in [0x10010900,0x10010910]:assert raw(at,15)==bytes.fromhex('8b491485c974058b01ff504033c0c3')
assert raw(0x10012310,16)==bytes.fromhex('8b4104c78060010000a2000000c21000')
assert raw(0x10010200,35)==bytes.fromhex('8b4104ba02000000f30f1080340100000f2e0570131a109f33c9f6c4440f4aca8bc1c3')
anchors={0x100111e0:'f30f7e05342f2210',0x100111ee:'660fd64250a13c2f2210894258',
 0x100111fe:'c7800801000007000000',0x1001120b:'c7800c01000004000000',0x10011230:'ff15502f2210',
 0x10011239:'837e1400750d',0x10011242:'8188a801000000000002',
 0x10011253:'f30f7e05342f2210660fd64250a13c2f2210894258',
 0x1001126b:'c7800801000007000000',0x10011278:'c7800c01000004000000',0x1001129d:'ff15502f221083c408c3',
 0x10027633:'837ddc000f8414010000',0x10027641:'c7042400008042',0x10027671:'b918b91a10',
 0x100276a5:'85c07526',0x100276a9:'8b876001000051c70424000000006a0350508b83cc0100000345fc50',
 0x100276ca:'83c414eb62',0x10027735:'c7042400008042'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
for a,target in {0x1002764b:0x101186b0,0x100276c5:0x10101ff0,0x1002773e:0x101186b0}.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
ex={'camera_spot_trigger':(406,0x100124c0),'func_asylumlookat':(571,0x100124d0)}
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
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==10 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 16 C / 16 ASM / {rows} byte rows / 9 save fields / 2 RTTI owners / 2 PE exports / 10 cards; static only')

