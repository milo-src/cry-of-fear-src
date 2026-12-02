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
def rel(a,d,op=0xe8):assert raw(a,5)==bytes([op])+struct.pack('<i',d-a-5),hex(a)
# Factory allocation, constructor stores, unchecked reuse and native failure stores.
at(0x1011b491,'8b8e0c02000085c974078b417c85c0752768fc01000051ff154430221083c40889450885c0740cc7004c611e108970045e5dc333c08970045e5dc3')
rel(0x10120390,0x1011b470,0xe9)
# Slot search starts at 1, stops at first empty, permits 31 slots only.
at(0x1011d26d,'8db9fc000000be01000000')
at(0x1011d280,'8b1785d20f8489000000');rel(0x1011d299,0x1017bcbb)
at(0x1011d2a1,'85c074244683c70483fe207cd2')
at(0x1011d2be,'8bc65f5e5b8be55dc21000')
at(0x1011d2c9,'8b451485c074028930')
at(0x1011d2e5,'2bcf3bc10f4cc885c0741085c97f0c5f5e83c8ff5b8be55dc21000')
at(0x1011d300,'03cf8bc65f5e898a780100005b8be55dc21000')
at(0x1011d325,'2b98980000008b45088984b1780100008bc6899cb1f80000005e5b8be55dc21000')
# KeyValue: staged count is not an extra AllocString parameter; failure still consumes budget.
at(0x1011df76,'83bff8010000207d37')
rel(0x1011df86,0x1016b55e)
at(0x1011df8b,'83c40450ff7604ff155430221083c4048bcf50')
rel(0x1011df9e,0x1011e330)
at(0x1011dfa3,'ff87f8010000c7460c010000005e5f5dc20400')
rel(0x1011e357,0x1011e250)
at(0x1011e35f,'83f8ff74ea8b4d0c85c97ee36a0050')
rel(0x1011e37f,0x1011d260)
at(0x1011e384,'5fb8010000005e5dc20800')
# Emptiness checks heads and names, not amounts.
at(0x1011d4f0,'83380075264283c00483fa067cf233c98d86f800000083380075104183c00483f9207cf2b8010000005ec333c05ec3')
# Kill reads next only after the scheduler callback.
at(0x1011e110,'8b06518bcec74678e0281010c70424cdcccc3dff50088bb66401000085f675e0')
rel(0x1011e13b,0x10119900)
at(0x1011e500,'68c4661e10');rel(0x1011e505,0x10116990);at(0x1011e50a,'59c3')
at(0x1011f8a0,'568bf18b06ff50308b460468342f221068342f2210c78008010000060000008b4604c7800c010000010000008b4604c7806001000063000000')
rel(0x1011f8dc,0x1011a030)
at(0x1011f8e4,'68c4661e10ffb00c020000ff15502f221083c4145ec3')
# Touch gates, virtual receiver identity, Use union and lantern ownership rejection.
at(0x1011f95d,'f780a8010000000200000f84e6010000')
at(0x1011f975,'ff90d000000085c00f84cf0100008b078bcfff90bc00000085c00f84bd010000')
at(0x1011f998,'83b95402000001741d8b47048b80840100000b87b42200000b87b0220000a8200f8494010000')
rel(0x1011fa04,0x100e2380)
at(0x1011fa09,'85c00f8541010000b920000000538d9ef8000000')
# Cached vptr precedes lookup; GiveAmmo consumes four arguments and its result is discarded.
at(0x1011fa26,'8b376a0050');rel(0x1011fa2b,0x1011e250)
at(0x1011fa30,'83c4048bcf50a1883122108b8098000000030350ffb380000000ff96940000008b4d08c70300000000c7838000000000000000')
# Destructive unlink, model/message/flags propagation and preflight early exit.
at(0x1011fa90,'8b866401000089038b46048b8adc000000898e0c010000568988b8000000')
at(0x1011faba,'8981d80100008b42048b4e048b80a80100000981a80100008bcf')
rel(0x1011fad4,0x100e2f80)
at(0x1011fad9,'85c074748b078bcf56ff908c00000085c0740b8b068bce57ff90640100008b338b55fc85f67590')
rel(0x1011fb39,0x100fc9f0)
at(0x1011fb3e,'8b75fc56c7467c00000000');rel(0x1011fb49,0x10119900)
at(0x1011fb4e,'83c4205b5f5e8be55dc20400')
at(0x10013560,'8b410483b874010000007517f30f1080640100000f2f0570131a107606b801000000c333c0c3')
at(0x100135b0,'b801000000c3')

fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==19
assert {(f['name'],f['offset'],f['type_id'],f['count'])for f in e['save_tables'][0]['fields']}=={('m_rgAmmo','0x178',10,32),('m_rgiszAmmo','0xf8',1,32),('m_rgpPlayerItems','0xe0',3,6),('m_cAmmoTypes','0x1f8',10,1),('weaponmodel','0xdc',1,1)}
assert {int(q['address'],16):q['value']for q in e['constants']}=={0x101a1370:0.0}
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
vts={q['rtti']:q for q in e['vtables']};assert len(vts)==2
for v in vts.values():
 vt=int(v['address'],16);col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
 for i,q in enumerate(v['bases']):
  desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
  assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
  assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
for name,mapping in [('.?AVCWeaponBox@@',{0x2c:0x1011f8a0,0x30:0x1011e500,0x34:0x1011df70,0x38:0x1011f560,0x3c:0x1011eca0,0xe4:0x1011f950}),('.?AVCBasePlayer@@',{0x8c:0x100daf10,0x94:0x100e04d0,0xbc:0x10013560,0xd0:0x100135b0})]:
 for off,dst in mapping.items():assert int(vts[name]['slots'][off//4]['target'],16)==dst
mapping={'?Kill@CWeaponBox@@QAEXXZ':(158,0x1011e0f0),'weaponbox':(841,0x10120390)}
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
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnAlertMessage','pfnAllocString','pfnSetModel','pfnSetSize']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==10 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 21 C / 24 ASM / {rows} byte rows / 19 save fields / 2 RTTI owners / 2 PE exports / 10 cards; static only')

