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

assert e['primary']==['10016770','100aa690','100aa6a0','100aa720','101004b0','1008f680','1008f6e0','10091900','100fc770']
assert len(e['source_c'])==10 and len(e['ranges'])==10
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[5,5,5,5,5,92,92,92,92]
factories=[(0x10012700,0xe4,0x101a5bc8,'CEnvSpark',['CBaseEntity']),
 (0x1008f680,0xdc,0x101c174c,'CBlood',['CPointEntity','CBaseEntity']),
 (0x1008f6e0,0xec,0x101c0be4,'CBubbling',['CBaseEntity']),
 (0x10091900,0xf0,0x101c1c3c,'CEnvFunnel',['CBaseDelay','CBaseEntity']),
 (0x100fc770,0xe4,0x101de714,'CEnvSound',['CPointEntity','CBaseEntity'])]
for (a,size,vt,cls,bases),v in zip(factories,e['vtables']):
 assert int(v['address'],16)==vt and v['rtti']=='.?AV'+cls+'@@'
 assert [q['name']for q in v['bases']]==['.?AV'+n+'@@'for n in [cls]+bases]
 assert all(q['mdisp']==0 for q in v['bases']) and len(v['slots'])==71
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
 col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 # Exact control-flow/ABI anchors for all five concrete factories.
 assert raw(a,7)==bytes.fromhex('558bec568b7508')
 assert raw(a+0xe,6)==bytes.fromhex('ff159c2f2210')
 assert raw(a+0x14,13)==bytes.fromhex('85c074068db080000000897508')
 assert raw(a+0x21,17)==bytes.fromhex('8b8e0c02000085c974078b417c85c07527')
 assert raw(a+0x32,12)==b'\x68'+struct.pack('<I',size)+bytes.fromhex('51ff1544302210')
 assert raw(a+0x44,4)==bytes.fromhex('85c0740c')
 assert raw(a+0x48,12)==bytes.fromhex('c700')+struct.pack('<I',vt)+bytes.fromhex('8970045e5dc3')
 assert raw(a+0x54,8)==bytes.fromhex('33c08970045e5dc3')
bindings=[(0x101c174c,{0x2c:0x1009c690,0x34:0x100951c0,0xe8:0x100a1d80}),
 (0x101c0be4,{0x2c:0x1009c6f0,0x30:0x10099060,0x34:0x100952b0,0x38:0x1009abc0,0x3c:0x1009a3d0,0x40:0x10098890,0xe8:0x100a1f00}),
 (0x101c1c3c,{0x2c:0x1009e610,0x30:0x10099520,0xe8:0x100a8d90}),
 (0x101de714,{0x2c:0x100fe960,0x34:0x100fd470,0x38:0x100fe710,0x3c:0x100fde30,0xe0:0x100ff800})]
for vt,slots in bindings:
 for off,target in slots.items():assert struct.unpack('<I',raw(vt+off,4))[0]==target

exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
expected={'env_spark':(0x10016770,0x10012700),'env_blood':(0x100aa690,0x1008f680),'env_bubbles':(0x100aa6a0,0x1008f6e0),'env_funnel':(0x100aa720,0x10091900),'env_sound':(0x101004b0,0x100fc770)}
assert len(e['exports'])==5 and {q['name']for q in e['exports']}==set(expected)
for q in e['exports']:
 i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];at,target=expected[q['name']]
 assert not exrva<=rva<exrva+exsize and base+rva==at==int(q['target'],16)
 bs=raw(at,5);assert bs[0]==0xe9 and at+5+struct.unpack('<i',bs[1:])[0]==target
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==9 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 10 C / 10 ASM / {rows} byte rows / 5 PE exports / 5 RTTI chains / 9 cards; static only')

