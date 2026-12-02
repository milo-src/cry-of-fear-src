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
# Factory exact size/class, reuse gate and native null-allocation store.
at(0x10107791,'8b8e0c02000085c974078b417c85c0752768c801000051ff154430221083c40889450885c0740cc70064261e108970045e5dc333c08970045e5dc3')
at(0x10109a10,'558bec5d');rel(0x10109a14,0x10109f30,0xe9)
# AddTransition null guards, duplicate key, stride and unbounded NUL copies.
at(0x10108e1a,'85db0f84d40000008b751085f60f84c90000008b7d1485ff0f84be0000008b4d1885c90f84b3000000')
at(0x10108e4b,'85d27e5190394b40753d')
at(0x10108e85,'85c0746d8b45fc8b4d188b550c4083c3508945fc3bc27cb38b5d08')
at(0x10108ea0,'8d1492c1e20403d38bca2bce0f1f40008a068d7601884431ff84c075f38bca2bcf8a078d7f018844391f84c075f3')
at(0x10108ece,'8b45188942405f5ef30f7e8088000000660fd642448b809000000089424cb8010000005b8be55dc35f5e33c05b8be55dc3')
# Full list graph: finder/resolver/landmark/add; max check follows successful insertion.
rel(0x10109f7c,0x10118460);rel(0x10109f93,0x10107770)
rel(0x10109fa8,0x1010ada0);rel(0x10109fcb,0x10108e10)
at(0x10109fd0,'83c41485c0741a4789bde8efffff3b7d0c7d22')
rel(0x10109ff7,0x10118460)
at(0x1010a00a,'8b809c00000085c00f8492010000837828000f8488010000')
rel(0x1010a029,0x10116020)
at(0x1010a050,'ff3033ff89bde4efffffff15902f221083c4048bd885db0f84ad00000053ff156030221083c40485c00f849b000000')
at(0x1010a090,'8b01ff50408bf885ff786e8b8de0efffff83e702c1e71c8bf78b4104837804007415')
rel(0x1010a0b2,0x10017e10)
at(0x1010a0bd,'85c0750681ce000000108bbde4efffff85f6743e')
# Capacity check is AFTER both stores, and logging loops back rather than terminating.
at(0x1010a0d1,'898cbdf0f7ffff89b4bdf0efffff4789bde4efffff81ff000200007e2168f4281e106a04ff153c3022108b9b0c02000083c408')
rel(0x1010a104,0x1010a065,0xe9)
at(0x1010a10f,'8b9b0c020000');rel(0x1010a115,0x1010a065,0xe9)
rel(0x1010a13c,0x1010b9c0);rel(0x1010a155,0x10116550)
at(0x1010a15a,'8b8ddcefffff0fabcb53508d8dd8efffff');rel(0x1010a16b,0x10116450)
rel(0x1010a1a5,0x10116080)
at(0x1010a1aa,'8bc78b4df464890d00000000595f5e5b8b4df033cd')
rel(0x1010a1bf,0x1013dbb3);at(0x1010a1c4,'8be55dc3')
at(0x1013dbb3,'3b0df4ba2110f27502f2c3')
# Landmark resolver returns edict, not private pointer.
rel(0x1010adac,0x10118590);rel(0x1010ae01,0x10118590)
at(0x1010adc6,'ba58281e108b5e048b8998000000030b')
at(0x1010ae0f,'576868281e106a04ff153c30221083c40c33c05f5e5b5dc38b830c0200005f5e5b5dc3')
# Low-byte sign test means FORCE_TRANSITION, not full DWORD DONT_SAVE.
at(0x1010b9c6,'8b7d088bcf8b07ff504084c00f889e0000008b470483b8080100000c750d8b809801000085c074038b787c')
at(0x1010b9f1,'ff750cbb010000006a00');rel(0x1010b9fb,0x10118590)
at(0x1010ba4b,'85c0750e578bce');rel(0x1010ba52,0x10017d80)
at(0x1010ba57,'85c0751b33dbff750c56');rel(0x1010ba61,0x10118590)
at(0x1010ba6f,'5f5e8bc35b5dc35f5eb8010000005b5dc3')
# SetEntityFlags inclusive upper bound and fresh return read.
at(0x10116450,'558bec578bf98b0f85c974298b450885c078223b41207f1d8b51288b4d0c568d3440094cf2108b0f8b41288b44f0105e5f5dc2080033c05f5dc20800')

fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==13
assert [(f['name'],f['offset'],f['type_id'],f['count'])for f in e['save_tables'][1]['fields']]==[('m_szMapName','0x180',14,32),('m_szLandmarkName','0x1a0',14,32),('m_changeTarget','0x1c0',1,1),('m_changeTargetDelay','0x1c4',0,1)]
assert {(f['name'],f['offset'])for f in e['save_tables'][0]['fields']}=={('classname','0x0'),('globalname','0x4'),('origin','0x8'),('absmin','0xc4'),('absmax','0xd0'),('movetype','0x108'),('chain','0x18c'),('aiment','0x198'),('flags','0x1a8')}
assert {q['text']for q in e['literals']}=={'trigger_transition','trigger_changelevel','Too many entities across a transition!','info_landmark',"Can't find landmark %s\n"}
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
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
assert v['slots'][0x38//4]['target']=='0x1010f9d0' and v['slots'][0x3c//4]['target']=='0x1010f3b0'
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnEntitiesInPVS','pfnEntOffsetOfPEntity','pfnAlertMessage','pfnCreateEntity','pfnPvAllocEntPrivateData']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==7 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
print(f'PASS 18 C / 18 ASM / {rows} byte rows / 13 save fields / 1 RTTI owner / 7 cards; static only')

