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

assert len(e['source_c'])==len(e['ranges'])==25
assert e['primary']=='1011c5e0 1011e150 1011e5a0 1011e720 1011ed20 1011f7d0'.split()
ranges={int(q['entry'],16):q for q in e['ranges']}
def at(a,h):
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
def rel(a,d,op=0xe8):assert raw(a,5)==bytes([op])+struct.pack('<i',d-a-5),hex(a)
# Pickup entry, button union, success/failure dispatch, cleanup and precise early-return branches.
at(0x1011c5e5,'8b7d088bf18bcf8b07ff90d000000085c00f84bf010000')
rel(0x1011c5ff,0x100125e0)
at(0x1011c609,'85d20f84aa0100008b4e0483b95402000001741d8b4a048b81840100000b82b42200000b82b0220000a8200f84810100008b068bce57ff901c010000')
at(0x1011c645,'85c074718b0de42e221085c9741e8b0156ff90b000000083f80375108b068bceff90f00000005f5e5dc20400')
at(0x1011c671,'8b4e14c7467c00000000c786800000000000000085c9740a8b01ff504083e002eb05b8020000008986dc000000')
at(0x1011c69e,'8b06518bcec74678e0281010c70424cdcccc3dff50085f5e5dc20400')
at(0x1011c6ba,'833d7c64221000750d833d80642210000f84eb000000')
at(0x1011c6d0,'8b4e14c7467c00000000c786800000000000000085c9740a8b01ff504083e002eb05b802000000')
at(0x1011c6f7,'538b5e04bab88a1a108986dc0000008bbb0c0200008bcff7d91bc98d878000000023c8a1883122108b09038898000000')
at(0x1011c74c,'85c0755483bb4802000001754b68c88a1a106a0157');rel(0x1011c761,0x1001e990)
at(0x1011c766,'8b460483c40c')
at(0x1011c76c,'c7806001000000000000')
at(0x1011c77b,'c7804c01000005000000')
at(0x1011c788,'c7805001000000000000')
at(0x1011c796,'c78014010000000000005dc20400')
at(0x1011c7a4,'8b06518bcec74678e0281010c70424cdcccc3dff50085b5f5e5dc20400')
# Materialize: bit7 of low byte controls effects clearing/flash, not signed DWORD.
at(0x1011e150,'568bf18b46048b881801000084c9791981e17fffffff8988180100008b4604838818010000028b4604')
at(0x1011e179,'83b854020000017507c7467ce0c511108b4e14c78680000000b07a011085c974138b01ff504083e00283c8088986dc0000005ec3b80200000083c8088986dc0000005ec3')
# Respawn: hidden output + ammo arguments; returned pointer; saved vptr before rules b4; explicit EAX=this.
at(0x1011e5ad,'818818010000800000008b4f14c7477c00000000c7878000000000000000')
at(0x1011e5cb,'85c9740a8b01ff504083e002eb05b8020000008987dc000000')
at(0x1011e5e4,'8d55f48b0de42e221057528b01ff90b80000005057');rel(0x1011e5f9,0x10119fe0)
at(0x1011e5fe,'8b3783c408c7477850e111108b0de42e2210578b018b80b4000000ffd0518bcfd91c24ff56108bc75f5e8be55dc3')
# Persistence forwards complete EAX; owner label is distinct from block name.
rel(0x1011e729,0x10017f30)
at(0x1011e72e,'85c075055e5dc204008b4d086a0168d8b42110566888661e10');rel(0x1011e747,0x10117010)
at(0x1011e74c,'5e5dc20400')
rel(0x1011ed2b,0x10018000)
at(0x1011ed30,'85c075065f5e5dc204008b4e04a1883122106a0168d8b421108b91d00100008b8098000000566888661e1085d2741003c28bcf50')
rel(0x1011ed64,0x1011adc0);at(0x1011ed69,'5f5e5dc2040003018bcf50');rel(0x1011ed74,0x1011adc0);at(0x1011ed79,'5f5e5dc20400')
# Spawn constants, engine bridges and callbacks. No clearing of Touch on the unequal branch.
at(0x1011f7d9,'c745f400008040c745f800008040c745fc00000041c745e8000080c08b4604c745ec000080c0c745f000000000c78008010000060000008b4604c7800c01000001000000')
rel(0x1011f828,0x1011a030);rel(0x1011f835,0x10119fe0)
at(0x1011f83a,'8b460483c41483b854020000017507c7467ce0c51110c78060010000630000008b4e14c78680000000b07a011085c97416')
at(0x1011f86b,'8b01ff504083e00283c8088986dc0000005e8be55dc3b80200000083c8088986dc0000005e8be55dc3')
rel(0x100478d2,0x1011f7d0,0xe9)
at(0x10045612,'68e000000051ff154430221083c40889450885c0740cc700d8081b10897004')
at(0x1003fc60,'8b81dc00000083c802c3');at(0x1000db80,'33c0c3')
for a in [0x100fc150,0x100c52f0]:at(a,'b804000000c20400')
at(0x100fc230,'d905d0131a10c20400');at(0x100c87b0,'a188312210d900d805ec1e1a10c20400')
for a in [0x100fc620,0x100ca4f0]:at(a,'558bec8b450c8b50048b45088b4a0889088b4a0c8948048b4a108948085dc20800')
at(0x1000d3b0,'558bec8b01f30f1045086a0051f30f110424ff500c5dc20400')
at(0x1000e1f0,'558bec8b01f30f1045086a0051f30f110424ff50045dc20400')
at(0x1001e993,'6a646a2083ec08c744240400000000c7042400000000ff7510ff750cff7508');rel(0x1001e9b2,0x100fc9f0)
fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==19
ammo=e['save_tables'][0]['fields'];assert len(ammo)==1 and (ammo[0]['name'],ammo[0]['offset'],ammo[0]['type_id'],ammo[0]['flags'])==('m_iCurrCaps','0xdc',10,0)
assert {(f['name'],f['offset'])for f in e['save_tables'][-1]['fields']}=={('m_afButtonPressed','0x22b0'),('m_afButtonReleased','0x22b4')}
assert {int(q['address'],16):q['value']for q in e['constants']}=={0x101a13d0:-1.0,0x101a1eec:20.0}
for q in e['constants']:assert struct.unpack('<f',raw(int(q['address'],16),4))[0]==q['value']
assert {q['text']for q in e['literals']}=={'weapon_flare','weapons/flare/flare_burn.wav','CBasePlayerAmmo','models/ammo/clip.mdl'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
vts={q['rtti']:q for q in e['vtables']};assert len(vts)==3
for v in vts.values():
 vt=int(v['address'],16);col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
 for i,q in enumerate(v['bases']):
  desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
  assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
  assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
for name,vt,mapping in [('.?AVCGlockAmmo@@',0x101b08d8,{4:0x10017110,8:0x1000e1f0,0xc:0x100171b0,0x10:0x1000d3b0,0x2c:0x100478b0,0x38:0x1011ed20,0x3c:0x1011e720,0x40:0x1003fc60,0xd0:0x1000db80,0xf0:0x1011e5a0,0x11c:0x10045640}),('.?AVCHalfLifeRules@@',0x101de3b0,{0xb0:0x100fc150,0xb4:0x100fc230,0xb8:0x100fc620}),('.?AVCHalfLifeMultiplay@@',0x101d608c,{0xb0:0x100c52f0,0xb4:0x100c87b0,0xb8:0x100ca4f0})]:
 v=vts[name];assert int(v['address'],16)==vt
 for off,dst in mapping.items():assert int(v['slots'][off//4]['target'],16)==dst
assert '.?AVCBasePlayerAmmo@@' in {q['name']for q in vts['.?AVCGlockAmmo@@']['bases']}
mapping={'?DefaultTouch@CBasePlayerAmmo@@QAEXPAVCBaseEntity@@@Z':(70,0x1011c5e0),'?Materialize@CBasePlayerAmmo@@QAEXXZ':(175,0x1011e150)}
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
assert [q['name']for q in e['api_slots']]==['pfnSetSize','pfnSetOrigin','pfnRemoveEntity']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==6 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 25 C / 25 ASM / {rows} byte rows / 19 save fields / 3 RTTI owners / 2 PE exports / 6 cards; static only')

