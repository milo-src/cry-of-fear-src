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
assert e['primary']==['1009e610','10099520','100a8d90']
assert len(e['source_c'])==len(e['ranges'])==8
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[36,68,239]
v,=e['vtables'];assert v['address']=='0x101c1c3c' and v['rtti']=='.?AVCEnvFunnel@@'
assert [q['name']for q in v['bases']]==['.?AVCEnvFunnel@@','.?AVCBaseDelay@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101c1c3c+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0x2c:0x1009e610,0x30:0x10099520,0x34:0x101023c0,0x38:0x10102ac0,0x3c:0x10102850,0xe8:0x100a8d90}.items():assert struct.unpack('<I',raw(0x101c1c3c+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101c1c38,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
t,=e['save_tables'];assert t['name']=='ENTVARS_SELECTED'
expected={'origin':(8,8),'solid':(10,0x10c),'effects':(10,0x118),'spawnflags':(10,0x1a4),'netname':(1,0x1d4),'message':(1,0x1d8)}
assert {f['name']for f in t['fields']}==set(expected)
for f in t['fields']:
 ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
 assert(ty,off)==expected[f['name']] and n==f['count']==1 and flags==f['flags']==0
 assert (ty,off)==(f['type_id'],int(f['offset'],16))
 assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
literal,=e['literals'];assert literal==dict(address='0x101c1d58',value='sprites/flare6.spr')
assert raw(0x101c1d58,len(literal['value'])+1)==literal['value'].encode()+b'\0'
# Verify current-string selection, full effect assignment, native ABI and payload order.
anchors={0x1009e615:'ff5030',0x1009e61b:'c7800c01000000000000',0x1009e629:'c7801801000080000000',
 0x10099526:'8b88d401000085c9741e',0x10099546:'8986ec000000',0x1009954e:'b8581d1c10',0x1009955c:'8986ec000000',
 0x100a8d9c:'8b88d801000085c97427',0x100a8db3:'50ff75088d45e85650',0x100a8dc1:'83c410',
 0x100a8dcd:'f30f7e40088b4010',0x100a8dd5:'6a006a006a176a00',0x100a8de5:'ff1500302210',
 0x100a8deb:'6a64ff1508302210',0x100a8e00:'ff151c302210',0x100a8e10:'ff151c302210',0x100a8e20:'ff151c302210',
 0x100a8e26:'ffb6ec000000ff1510302210',0x100a8e38:'f680a40100000174046a01eb026a00',
 0x100a8e47:'ff1510302210',0x100a8e50:'ff1504302210',0x100a8e59:'f680a4010000027516',
 0x100a8e67:'c74678e0281010c7042400000000ff5008',0x100a8e7c:'c21000',
 0x1000e1fa:'6a0051f30f110424ff5004',0x1010291e:'ff15a02f2210'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
for a,target in {0x1009953e:0x10116990,0x10099554:0x10116990,0x100a8dbc:0x100b8110,0x101028e3:0x10102c50}.items():
 assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==3 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 8 C / 8 ASM / {rows} byte rows / 6 ENTVARS fields / 3 cards; static only')

