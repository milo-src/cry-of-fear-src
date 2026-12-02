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
# Full factory/type and native export thunk, not provider-expanded pseudocode.
at(0x10061262,'681c01000051ff154430221083c40889450885c0740cc700fc5f1b108970045e5dc333c08970045e5dc3')
at(0x10061bf0,'e93bf6ffff')
at(0x10061290,'8b491485c9740c8b01ff504083e00283c810c3b80200000083c810c3')
at(0x100612b0,'8b41048b88b800000085c97414a1883122108b809800000003c150');rel(0x100612cb,0x10116990);at(0x100612d0,'59c3')
# Spawn ordering and exact integer geometry calculations.
at(0x100612e5,'8b07ff50308b4f048b91b800000085d27420')
at(0x10061305,'ffb10c020000ff15502f2210')
at(0x10061317,'8d41085057');rel(0x1006131c,0x10119fe0)
at(0x10061327,'8bcfc7800c01000002000000');rel(0x10061333,0x100180e0)
at(0x10061338,'8b07518bcfc7878000000060180610c704240000803fff50088b5f04c74778f0130610')
at(0x1006135b,'f30f1083dc0000000f2f83e0000000764166c787000100000100')
at(0x10061375,'f30f2c83dc000000f30f2cb3e8000000998bc833ca2bca8bc69933c22bc203c8898f04010000f30f2c83ec000000898708010000')
at(0x100613ad,'66c787000100000001f30f2c83e0000000f30f2cb3ec00000099')
# Think: ordered fuser4-zero, free-edict and use-edge/current union.
at(0x1006140f,'8db21401000033ff')
at(0x10061444,'f30f1081640200000f2ec19ff6c4440f8a2c0300008b810c0200008338000f851d030000')
at(0x10061468,'8b82b42200000b82b02200000b8184010000a8200f8403030000')
at(0x100614cd,'a9002000000f84d30000004783ff027e05bf02000000')
at(0x100615ab,'83ef010f892fffffff8b4a0433ff')
at(0x100614f7,'c78108010000050000008b4204c7800c01000003000000')
at(0x1006150e,'a1883122108b4a04f30f105028f30f10482cf30f104030')
at(0x1006160d,'0f2fcc7673')
at(0x100616d0,'c74028000000008b0e');rel(0x100616d9,0x1000e9b0)
at(0x100616e2,'33c083faff0f44d0')
at(0x1006171c,'ffb00c020000ff157030221083c40450');rel(0x1006172c,0x1000f390)
at(0x10061731,'a18831221083c408d8008b06d95c2428f30f10442428f30f1180f4040000')
rel(0x1006177b,0x1000e9e0)
at(0x100617b2,'51c70424000000006a00');rel(0x100617bc,0x100f9140)
at(0x100617c8,'c78060020000000000008b0e');rel(0x100617d4,0x100f2a50);rel(0x100617db,0x100f67f0)
at(0x100617e0,'8b442428c7060000000089442414')
at(0x1006180a,'83c604836c2420010f85fffbffff85c0740485ff7520')
at(0x10061844,'8b02518bcac70424cdcc4c3dff50085f5e8be55dc3')
# Use arguments/gates/slot-order; height and distance are absent in this native range.
rel(0x10061880,0x100125e0)
at(0x10061892,'8b178bcfff92d000000085c00f84370300008b078bcfff90bc00000085c00f8425030000')
rel(0x10061904,0x10119320)
at(0x100619ef,'0f2fc37223833b00751e8b47048b80a801000025004200003d000200007509f687e4220000087416')
at(0x10061a17,'4683c30483fe020f8fb7010000')
at(0x10061a2d,'8b5c241089bcb310010000')
rel(0x10061af9,0x10119fe0)
at(0x10061b13,'c70424008026446a01c7405000000000')
rel(0x10061b9c,0x100f9140)
at(0x10061ba1,'8b4f04f30f7e05342f22106a016840611b10660fd64120a13c2f2210894128')
rel(0x10061bc2,0x100ea240)
at(0x10061bcc,'c7806002000000004842');rel(0x10061bd6,0x100f68a0)
at(0x10061bdb,'5f5e5b8be55dc21000')
at(0x10119320,'ff25942f2210')

fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==23
assert {(f['name'],f['offset'])for f in e['save_tables'][1]['fields']}=={('m_afButtonPressed','0x22b0'),('m_afButtonReleased','0x22b4'),('m_afPhysicsFlags','0x22e4')}
assert {(f['name'],f['offset'])for f in e['save_tables'][0]['fields'] if f['name'].startswith('fuser')}=={('fuser3','0x260'),('fuser4','0x264')}
assert {int(q['address'],16):q['text']for q in e['literals']}=={0x101b611c:'%s just released use\n',0x101b6134:'push_van',0x101b6140:'push_van_idle',0x101b6150:'Max nerds are grabbing\n',0x101b6168:'%s grabbed the van\n'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
floats={0x101a13c4:180.,0x101b617c:1.1,0x101a9724:5.,0x101a1390:1.,0x101a1ee0:10.,0x101b1630:36.,0x101a1ee4:16.,0x101a1eec:20.}
assert len(e['constants'])==8
for q in e['constants']:
 a=int(q['address'],16);assert raw(a,4)==struct.pack('<f',floats[a]) and struct.unpack('<f',raw(a,4))[0]==q['value']
owners={0x101b5ffc:('.?AVCPushableVan@@',{4:0x10017110,8:0x1000e1f0,0x2c:0x100612e0,0x30:0x100612b0,0x38:0x1000eaa0,0x3c:0x1000ea60,0x40:0x10061290,0xe0:0x1000e2a0,0xe8:0x1000e2e0}),0x101a4da8:('.?AVCBasePlayer@@',{0xbc:0x10013560,0xd0:0x100135b0})}
assert len(e['vtables'])==2
for v in e['vtables']:
 vt=int(v['address'],16);assert v['rtti']==owners[vt][0]
 col=struct.unpack('<I',raw(vt-4,4))[0];c=struct.unpack('<5I',raw(col,20));assert list(c)==v['col']
 assert raw(c[3]+8,len(v['rtti'])+1)==v['rtti'].encode()+b'\0'
 ch=struct.unpack('<4I',raw(c[4],16));assert ch[2]==len(v['bases'])
 for i,q in enumerate(v['bases']):
  desc=struct.unpack('<I',raw(ch[3]+4*i,4))[0];f=struct.unpack('<6I',raw(desc,24))
  assert(f[2],f[3],f[4])==(q['mdisp'],q['pdisp'],q['vdisp']) and q['mdisp']==0
  assert raw(f[0]+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 for q in v['slots']:assert struct.unpack('<I',raw(vt+int(q['offset'],16),4))[0]==int(q['target'],16)
 for off,dst in owners[vt][1].items():assert int(v['slots'][off//4]['target'],16)==dst
mapping={'?VanThink@CPushableVan@@AAEXXZ':(357,0x100613f0),'?VanUse@CPushableVan@@AAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z':(358,0x10061860),'cof_pushablevan':(485,0x10061bf0)}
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
assert [q['name']for q in e['api_slots']]==['pfnCreateEntity','pfnPvAllocEntPrivateData','pfnSetModel','pfnAlertMessage','pfnGetModelPtr','pfnMakeVectors','pfnSetOrigin']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==7 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==24
print(f'PASS 24 C / 24 ASM / {rows} byte rows / 23 save fields / 2 RTTI owners / 3 PE exports / 7 cards; static only')

