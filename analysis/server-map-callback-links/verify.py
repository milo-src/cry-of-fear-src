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

assert len(e['source_c'])==len(e['ranges'])==14
assert e['primary']=='10013f60 10014250 10014b40 100155f0 10016750 10016760 10016780 100167c0'.split()
ranges={int(q['entry'],16):q for q in e['ranges']}
for a,h in {0x10013f60:'8b491485c974058b01ff5040b808000000c3',0x10014250:'c20000',0x10014b40:'33c0c3',0x100155f0:'c20800'}.items():
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs and int(ranges[a]['end_exclusive'],16)==a+len(bs)
assert raw(0x10017276,30)==bytes.fromhex('837e740075168bcec7467401000000e8360900008b068bce5eff60485ec3')
mapping={
 'env_debris':(537,0x10016750,0x10012700,0xe4,0x101a5bc8,'CEnvSpark'),
 'env_global':(547,0x10016760,0x100126a0,0xe8,0x101a500c,'CEnvGlobal'),
 'env_spark':(563,0x10016770,0x10012700,0xe4,0x101a5bc8,'CEnvSpark'),
 'env_state':(565,0x10016780,0x10012760,0xec,0x101a5160,'CEnvState'),
 'multisource':(722,0x100167c0,0x10012820,0x264,0x101a491c,'CMultiSource')}
prefix=bytes.fromhex('558bec568b750889750885f67513ff159c2f221085c074068db0800000008975088b8e0c02000085c974078b417c85c0752768')
middle=bytes.fromhex('51ff154430221083c40889450885c0740cc700')
tail=bytes.fromhex('8970045e5dc333c08970045e5dc3')
vts={q['rtti']:q for q in e['vtables']};assert len(vts)==6
for ordinal,thunk,factory,size,vt,name in mapping.values():
 assert int(ranges[thunk]['end_exclusive'],16)==thunk+5
 assert raw(thunk,5)==b'\xe9'+struct.pack('<i',factory-thunk-5)
 expected=prefix+struct.pack('<I',size)+middle+struct.pack('<I',vt)+tail
 assert len(expected)==92 and raw(factory,92)==expected and int(ranges[factory]['end_exclusive'],16)==factory+92
 assert int(vts['.?AV'+name+'@@']['address'],16)==vt
for v in vts.values():
 vt=int(v['address'],16)
 col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
 for i,q in enumerate(v['bases']):
  desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
  assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
  assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
player=vts['.?AVCBasePlayer@@'];assert int(player['address'],16)==0x101a4da8 and len(player['slots'])==145
for off,dst in {0x40:0x10013f60,0x12c:0x10014b40,0x240:0x100155f0}.items():assert int(player['slots'][off//4]['target'],16)==dst
rot=vts['.?AVCRotButton@@'];assert int(rot['address'],16)==0x101a5948 and int(rot['slots'][0x48//4]['target'],16)==0x10014250
exrva,exsize=struct.unpack_from('<II',b,nt+120)
h=struct.unpack('<IIHHIIIIIII',raw(base+exrva,40));ob,nf,nn,ft,ntab,ot=h[5:]
assert {q['name']for q in e['exports']}==set(mapping)
for q in e['exports']:
 expected=mapping[q['name']];i=q['name_index'];assert 0<=i<nn
 oi=struct.unpack('<H',raw(base+ot+2*i,2))[0];assert oi==q['index'] and 0<=oi<nf and oi+ob==q['ordinal']==expected[0]
 assert int(q['name_slot'],16)==base+ntab+4*i and int(q['ordinal_slot'],16)==base+ot+2*i
 np=struct.unpack('<I',raw(base+ntab+4*i,4))[0]+base;assert np==int(q['name_va'],16)
 assert raw(np,len(q['name'])+1)==q['name'].encode()+b'\0'
 slot=base+ft+4*oi;assert slot==int(q['eat_slot'],16)
 rva=struct.unpack('<I',raw(slot,4))[0];assert not exrva<=rva<exrva+exsize and base+rva==int(q['target'],16)==expected[1]
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 14 C / 14 ASM / {rows} byte rows / 6 RTTI owners / 5 PE exports / 8 cards; static only')

