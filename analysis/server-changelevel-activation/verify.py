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
# ChangeLevel order: rules -> ordered time equality -> write time -> player/volume.
at(0x10109d4f,'8b0de42e221085c9740d8b01ff502485c00f85b5010000')
at(0x10109d72,'0f2e81e80100009ff6c4440f8b98010000576a01f30f1181e8010000ff1568302210')
at(0x10109d97,'85c0751250ff155c30221083c40485c0750433ffeb038b787c')
rel(0x10109db9,0x1010b9c0)
at(0x10109dc1,'85c0751a566880281e106a02ff153c302210')
at(0x10109ddf,'85ff74188b078bcfff90d000000085c0740ac787c804000039050000')
at(0x10109dfb,'83bbc00100000074566a00');rel(0x10109e06,0x10107890)
at(0x10109e18,'8b8bc0010000898acc0100008b8bc40100008b55fc8988dc000000')
at(0x10109e33,'8b47048b4a04f30f7e4008660fd641088b40108941108b4204ffb00c020000')
rel(0x10109e52,0x100167d0)
at(0x10109e5a,'8d8b80010000ba141023102bd18a018d490188440aff84c075f3')
at(0x10109e74,'8b7df88d8be400000057');rel(0x10109e7e,0x10017740)
at(0x10109e83,'51c70424000000008bcb6a0357');rel(0x10109e90,0x10102930)
at(0x10109e95,'56c6053410231000');rel(0x10109e9d,0x1010ada0)
at(0x10109ea7,'85ff744457ff156030221083c40485c07436')
at(0x10109eb9,'b9341023102bce8a068d7601884431ff84c075f3')
at(0x10109ecd,'8b0d88312210f30f7e8788000000660fd681a00000008b87900000008981a8000000')
at(0x10109eef,'6834102310681410231068b4281e106a01ff153c30221068341023106814102310ff15602f221083c4185e5f5b8be55dc20400')
# Factory allocation size, unchanged existing private and unsafe allocation failure.
at(0x1010789a,'85f67513ff159c2f221085c074068db0800000008975088b8e0c020000')
at(0x101078b7,'85c974078b417c85c0752768ec00000051ff154430221083c408')
at(0x101078d4,'85c0740cc70038251e108970045e5dc333c08970045e5dc3')
# Complete small primary bodies, not signatures alone.
at(0x101106f0,'a188312210ba54261e102b90980000008b41048910c3')
at(0x1010eeb0,'8b01f30f1081dc00000051f30f110424ff5008c3')
at(0x1010e960,'8b491485c9740e8b01ff504083e0020d80000000c3b8020000000d80000000c3')
at(0x10111c00,'5651c70424000000008bf16a0356');rel(0x10111c0e,0x10102930)
at(0x10111c13,'56');rel(0x10111c14,0x10119900);at(0x10111c19,'83c4045ec3')
at(0x100fc420,'33c0c3');at(0x100c90a0,'b801000000c3')
# Restore slot selection, native Think dispatch and two-stage delay dependencies.
at(0x10016ea1,'8b068bceff50408b1683e0048d8534fdffff8bce50740cff523c8b068bceff502ceb0aff523c8b068bceff5030')
at(0x10016a6c,'8b068bce5e5dffa0e0000000')
at(0x1000e1f0,'558bec8b01f30f1045086a0051f30f110424ff50045dc20400')
at(0x10017133,'83b808010000078d880001000074068b0d88312210f30f1001f30f58c1f30f118004010000')
at(0x10102939,'83b9cc01000000750d83bfe0000000000f841f010000')
at(0x1010294f,'f30f108fdc0000000f57c00f2ec8569ff6c4440f8b820000006a00')
rel(0x1010296a,0x10101a30)
at(0x10102977,'bac4f41d102b91980000008b4e048911')
at(0x1010298b,'f30f1087dc000000f30f110424ff5208')
at(0x101029a1,'ff7508c74678e01e1010898184010000')
at(0x101029ba,'8986e0000000c786dc00000000000000')
at(0x101029d3,'8981cc0100008d8ee4000000');rel(0x101029df,0x10017740)
rel(0x10101efa,0x10017790);rel(0x10101f02,0x10102930)
rel(0x10017790,0x10017ba0);at(0x10017795,'85c074048b407cc333c0c3')
at(0x10017ba0,'8b0185c074088b50043b5104740233c0c3')
at(0x10101f07,'8b4604ffb00c020000ff15a02f2210')
at(0x10119aa4,'8b43048188a8010000000000408b4304c780d001000000000000')

fields=[]
for t in e['save_tables']:
 for f in t['fields']:
  ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(f['record_va'],16),16))
  assert(ty,off,n,flags)==(f['type_id'],int(f['offset'],16),f['count'],f['flags'])
  assert raw(nm,len(f['name'])+1)==f['name'].encode()+b'\0';fields.append(f)
assert len(fields)==13
expected_fields={
 'ENTVARS':[('classname',0,1,1,0),('origin',8,8,1,0),('target',0x1cc,1,1,1),('dmgtime',0x1e8,15,1,0)],
 'CHANGELEVEL':[('m_szMapName',0x180,14,32,0),('m_szLandmarkName',0x1a0,14,32,0),('m_changeTarget',0x1c0,1,1,0),('m_changeTargetDelay',0x1c4,0,1,0)],
 'DELAY':[('m_flDelay',0xdc,0,1,0),('m_iszKillTarget',0xe0,1,1,0),('m_hActivator',0xe4,4,1,0)],
 'PLAYER':[('m_iPlayerSaveLock',0x4c8,10,1,0)],'BASE':[('m_pMoveWith',0x14,3,1,0)]}
assert {t['name']:[(f['name'],int(f['offset'],16),f['type_id'],f['count'],f['flags'])for f in t['fields']]for t in e['save_tables']}==expected_fields
assert {int(q['address'],16):q['text']for q in e['literals']}=={0x101e2880:"Player isn't in the transition volume %s, aborting\n",0x101e28b4:'CHANGE LEVEL: %s %s\n',0x101e2654:'fireanddie',0x101df4c4:'DelayedUse'}
for q in e['literals']:assert raw(int(q['address'],16),len(q['text'])+1)==q['text'].encode()+b'\0'
owners={0x101e2538:('.?AVCFireAndDie@@',{4:0x10017110,8:0x1000e1f0,0x2c:0x101106f0,0x30:0x1010eeb0,0x38:0x10102ac0,0x3c:0x10102850,0x40:0x1010e960,0xe0:0x10111c00}),0x101de3b0:('.?AVCHalfLifeRules@@',{0x24:0x100fc420}),0x101d608c:('.?AVCHalfLifeMultiplay@@',{0x24:0x100c90a0}),0x101a4da8:('.?AVCBasePlayer@@',{0xd0:0x100135b0})}
assert len(e['vtables'])==len(owners)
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
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnPEntityOfEntIndex','pfnPEntityOfEntOffset','pfnEntOffsetOfPEntity','pfnChangeLevel','pfnAlertMessage','pfnCreateEntity','pfnPvAllocEntPrivateData']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==8 and {q['address'][2:]for q in cards}==set(e['primary']) and not e['target_executed']
assert len(e['source_c'])==len(e['ranges'])==24
print(f'PASS 24 C / 24 ASM / {rows} byte rows / 13 save fields / 4 RTTI owners / 8 cards; static only')

