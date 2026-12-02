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

def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,d):assert raw(a,5)==b'\xe8'+struct.pack('<i',d-a-5),hex(a)
# Parser warnings do not prevent unbounded copies; map chars are sign extended.
at(0x1010bddf,'83fa207214516894271e106a04ff153c3022108b4b0883c40c')
at(0x1010bdf8,'8dbe800100008bd72bd18a018d490188440aff84c075f3')
at(0x1010be20,'0fbec050');rel(0x1010be24,0x1016d8cb)
at(0x1010be29,'46880783c4048bfe8a0684c075e95f5ec7430c010000005b5dc20400')
at(0x1010be8a,'83fa2072145168c4271e106a04ff153c3022108b4b0883c40c')
at(0x1010beb0,'8a018d490188840e9f01000084c075f05f5ec7430c010000005b5dc20400')
at(0x1010befe,'ff7308ff155430221083c4048986c0010000c7430c01000000')
rel(0x1010bf24,0x1000aba0)
at(0x1010bf29,'83c40885c0741fff7308');rel(0x1010bf33,0x1016f5ec)
at(0x1010bf38,'83c404d99ec4010000c7430c010000005f5e5b5dc20400538bce');rel(0x1010bf52,0x10102480)
at(0x1016d8e9,'8b4d088d41bf83f819770383c1208bc15dc3')
at(0x1016f5f1,'6a00ff7508');rel(0x1016f5f6,0x1016da44)
# Missing-name warnings proceed; absent targetname/no-touch flag retain old callbacks.
at(0x10110608,'85c0751068f8271e106a01ff153c30221083c408')
at(0x1011064c,'85c07511576824281e106a01ff153c30221083c40c')
at(0x10110661,'8b460483b8d001000000740ac78680000000f05a11108bce')
rel(0x10110679,0x1010ba80)
at(0x1011067e,'8b4604f680a4010000027507c7467ce03511105f5ec3')
at(0x1010e940,'8b491485c974058b01ff504033c0c3')
# Three ordered equality comparisons; mismatches/unordered call SetMovedir.
at(0x1010ba8a,'f30f1042500f2e05342f22109ff6c4447a24f30f1042540f2e05382f22109ff6c4447a12f30f1042580f2e053c2f22109ff6c4447b0c52')
rel(0x1010bac1,0x10102b80)
at(0x1010bacc,'c7820c010000010000008b4604c7800801000000000000')
at(0x1010bafe,'ff15502f221068a83e1a10ff152c302210d95dfcf30f1045fc83c40c0f2e0570131a109ff6c4447a0d8b4604818818010000800000005e8be55dc3')
# Preserve full EAX and distinguish inherited Toggle layer from Entity layer.
rel(0x1010f9db,0x10102b20)
at(0x1010f9e0,'85c075065f5e5dc204008b4e04a1883122106a0468f0a121108b91d00100008b8098000000566884271e1085d2741003c28bcf50')
rel(0x1010fa14,0x1011adc0);at(0x1010fa19,'5f5e5dc2040003018bcf50')
rel(0x1010fa24,0x1011adc0);at(0x1010fa29,'5f5e5dc20400')
rel(0x1010f3b9,0x10102890)
at(0x1010f3be,'85c075055e5dc204008b4d086a0468f0a12110566884271e10')
rel(0x1010f3d7,0x10117010);at(0x1010f3dc,'5e5dc20400')
at(0x101135e8,'be30211a108b47048b10a188312210039098000000')
at(0x10113625,'85c0750657');rel(0x1011362a,0x10109d40);at(0x1011362f,'5f5e5dc20400')
at(0x10115af0,'558becff7508');rel(0x10115af6,0x10109d40);at(0x10115afb,'5dc21000')

fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==16
assert [(f['name'],f['offset'],f['type_id'],f['count'],f['flags'])for f in e['save_tables'][1]['fields']]==[('m_szMapName','0x180',14,32,0),('m_szLandmarkName','0x1a0',14,32,0),('m_changeTarget','0x1c0',1,1,0),('m_changeTargetDelay','0x1c4',0,1,0)]
assert {(f['name'],f['offset'])for f in e['save_tables'][-1]['fields']}=={('m_pMoveWith','0x14'),('m_pfnTouch','0x7c'),('m_pfnUse','0x80')}
assert len(e['literals'])==12
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
assert {int(q['address'],16):q['value']for q in e['constants']}=={0x101a1370:0.0}
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert len(e['vtables'])==1
v=e['vtables'][0];assert(v['rtti'],v['address'])==('.?AVCChangeLevel@@','0x101e2664')
vt=int(v['address'],16);col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
for i,q in enumerate(v['bases']):
 desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
 assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
 assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
for off,dst in {0x2c:0x101105d0,0x34:0x1010bd90,0x38:0x1010f9d0,0x3c:0x1010f3b0,0x40:0x1010e940}.items():assert int(v['slots'][off//4]['target'],16)==dst
mapping={'?TouchChangeLevel@CChangeLevel@@QAEXPAVCBaseEntity@@@Z':(337,0x101135e0),'?UseChangeLevel@CChangeLevel@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(354,0x10115af0)}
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
assert [q['name']for q in e['api_slots']]==['pfnAlertMessage','pfnAllocString','pfnSetModel','pfnCVarGetFloat']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 16 C / 18 ASM / {rows} byte rows / 16 save fields / 1 RTTI owner / 2 PE exports / 8 cards; static only')

