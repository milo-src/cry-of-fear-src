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
assert e['primary']==['1009c6f0','10099060','100952b0','1009abc0','1009a3d0','10098890','100a1f00','10094a00']
assert len(e['source_c'])==len(e['ranges'])==18
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[245,24,276,95,49,15,97,178]
v,=e['vtables'];assert v['address']=='0x101c0be4' and v['rtti']=='.?AVCBubbling@@'
assert [q['name']for q in v['bases']]==['.?AVCBubbling@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
for q in v['slots']:assert struct.unpack('<I',raw(0x101c0be4+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,fn in {4:0x10017110,8:0x1000e1f0,0x2c:0x1009c6f0,0x30:0x10099060,0x34:0x100952b0,0x38:0x1009abc0,0x3c:0x1009a3d0,0x40:0x10098890,0xe8:0x100a1f00}.items():assert struct.unpack('<I',raw(0x101c0be4+off,4))[0]==fn
col=struct.unpack('<I',raw(0x101c0be0,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
own,ent=e['save_tables'];assert own['name']=='CBubbling' and ent['name']=='ENTVARS_SELECTED'
assert [(q['name'],int(q['offset'],16),q['type_id'],q['count'],q['flags'])for q in own['fields']]==[('m_density',0xdc,10,1,0),('m_frequency',0xe0,10,1,0),('m_state',0xe8,10,1,0)]
expected={'classname':(1,0,0),'model':(16,0xb8,1),'absmin':(8,0xc4,0),'absmax':(8,0xd0,0),
 'nextthink':(15,0x104,0),'solid':(10,0x10c,0),'rendermode':(10,0x14c,0),'renderamt':(0,0x150,0),
 'rendercolor':(7,0x154,0),'spawnflags':(10,0x1a4,0),'targetname':(1,0x1d0,1),'speed':(0,0x1fc,0)}
assert {f['name']for f in ent['fields']}==set(expected)
for t in e['save_tables']:
 for f in t['fields']:
  ty,np,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags']) and n==1
  if t is ent:assert (ty,off,flags)==expected[f['name']]
  assert raw(np,len(f['name'])+1)==f['name'].encode()+b'\0'
assert {q['value']for q in e['literals']}=={'CBubbling','sprites/bubble.spr','density','frequency','current'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['value'])+1)==q['value'].encode()+b'\0'
assert raw(0x101a13e0,16)==struct.pack('<4I',*[0x80000000]*4)
assert raw(0x101b8e90,8)==struct.pack('<d',2.5) and raw(0x101a1df8,8)==struct.pack('<d',.1)
assert raw(0x101a1dd8,4)==struct.pack('<f',.5)
# Native anchors cover current conversion, callback ordering, USE gating, serialization ABI and TE_FIZZ.
anchors={
 0x100952bb:'ba200d1c10',0x100952f9:'8983dc000000',0x1009530d:'b9280d1c10',
 0x10095348:'8983e0000000',0x1009535c:'b8340d1c10',0x10095395:'660f6ec0',
 0x1009539c:'0f5bc0f30f1180fc010000',0x100953a7:'c7470c01000000',0x100953c1:'c20400',
 0x10099061:'680c0d1c10',0x10099070:'8986e4000000',
 0x1009c6f6:'ff5030',0x1009c714:'ff15502f2210',0x1009c723:'c7800c01000000000000',
 0x1009c730:'c7805001000000000000',0x1009c73d:'c7804c01000002000000',
 0x1009c752:'0f2fc177070f5705e0131a10',0x1009c75e:'f30f2cc88bc1c1f808',
 0x1009c76e:'0fb6c1',0x1009c790:'0f2f89fc0100000f97c0',0x1009c7ac:'f680a401000001',
 0x1009c7ba:'c74778004a0910',0x1009c7c1:'c7042400000040',0x1009c7c8:'ff5008',
 0x1009c7cb:'c787e800000001000000',0x1009c7d8:'c787e800000000000000',
 0x100a1f06:'ffb6e8000000ff7510',0x100a1f1a:'85c0740f',0x100a1f20:'85c90f94c0',
 0x100a1f2d:'8bc185c0741b',0x100a1f38:'c74678004a0910',0x100a1f3f:'c70424cdcccc3d',
 0x100a1f4b:'c21000',0x100a1f50:'c7467800000000',0x100a1f5e:'c21000',
 0x10094a15:'6a00506a176a05',0x10094a1c:'ff1500302210',0x10094a22:'6a69',
 0x10094a33:'ff15643022109850ff1510302210',0x10094a41:'0fbf86e4000000',
 0x10094a4f:'ffb6dc000000ff1508302210',0x10094a5e:'ff1504302210',
 0x10094a64:'8b8ee0000000',0x10094a6d:'83f9137e11',0x10094a74:'c704240000003f',
 0x10094a83:'f20f1005908e1b10',0x10094a91:'f30fe6c9f20f590df81d1a10',
 0x10094a9d:'f20f5cc1660f5ac0',0x10094aaa:'ff5008',
 0x10098890:'8b491485c974058b01ff504033c0c3',
 0x1009abd0:'85c07506',0x1009abe2:'6a03682c422110',0x1009abe9:'8b91d0010000',
 0x1009abf5:'5668000d1c1085d27410',0x1009ac0f:'03018bcf50',
 0x1009a3de:'85c07505',0x1009a3e7:'8b4d086a03682c4221105668000d1c10',
 0x1000e1fa:'6a0051f30f110424ff5004',0x10012439:'f30f5881c4000000f30f59c1',
 0x10017ad0:'83791400c7415800000000',0x10017add:'83791c007514',
 0x10017ae6:'c7800401000000000000c7415c00000000'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100952f1:0x1016b55e,0x10095340:0x1016b55e,0x1009538d:0x1016b55e,0x100953b8:0x1000dba0,
 0x10099068:0x10116990,0x100a1f0f:0x100183a0,0x100a1f57:0x10017ad0,0x10094a10:0x10012420,
 0x1009abcb:0x10018000,0x1009ac04:0x1011adc0,0x1009ac14:0x1011adc0,0x1009a3d9:0x10017f30,0x1009a3f7:0x10117010}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
q,=e['exports'];assert q['name']=='?FizzThink@CBubbling@@QAEXXZ' and q['ordinal']==127 and q['target']=='0x10094a00'
i=q['name_index'];assert 0<=i<nn
oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']
assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==0x10094a00
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 18 C / 18 ASM / {rows} byte rows / 15 save fields / 1 named PE export / 8 cards; static only')

