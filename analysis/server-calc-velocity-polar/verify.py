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
v=e['vtables'][0];assert v['rtti']=='.?AVCCalcVelocityPolar@@' and v['col'][1]==0
assert [q['name']for q in v['bases']]==['.?AVCCalcVelocityPolar@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
assert all(q['mdisp']==0 for q in v['bases'])
for q in v['slots']:assert struct.unpack('<I',raw(int(v['address'],16)+int(q['offset'],16),4))[0]==int(q['target'],16)
for q in e['save_tables'][0]['fields']:
 ty,nm,off,n,flags=struct.unpack('<IIIhH',raw(int(q['record_va'],16),16));assert(ty,off,n,flags)==(q['type_id'],int(q['offset'],16),q['count'],q['flags']);assert raw(nm,len(q['name'])+1)==q['name'].encode()+b'\0'
assert [(q['slot'],q['name'])for q in e['api_slots']]==[(10,'pfnVecToAngles'),(19,'pfnMakeVectors'),(21,'pfnCreateEntity'),(63,'pfnPvAllocEntPrivateData')]
assert e['exports']==[dict(name='calc_velocity_polar',entry='0x100ba000',ordinal=402)]
assert [(q['name'],q['offset'])for q in e['save_tables'][0]['fields']]==[('angles','0x50'),('spawnflags','0x1a4'),('netname','0x1d4'),('message','0x1d8'),('noise','0x1ec')]
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert {a:sizes[a]for a in ['0x100b7f30','0x100ba000','0x100b8e50','0x1011a8d0','0x1013dbb3']}=={'0x100b7f30':92,'0x100ba000':5,'0x100b8e50':385,'0x1011a8d0':83,'0x1013dbb3':17}
anchors=[
 (0x100b7f62,'68dc000000'),(0x100b7f78,'c7002c331d10'),(0x100b7f84,'33c0897004'),(0x100ba000,'e92bdfffff'),
 (0x100b8e53,'83e4f8'),(0x100b8e6f,'0382d4010000'),(0x100b8e7d,'e8bef3ffff'),
 (0x100b8e82,'8b7304'),(0x100b8e8f,'e83c1a0600'),(0x100b8e94,'f30f105654f30f104e58f30f104650'),
 (0x100b8ea3,'f30f585004f30f584808f30f5800'),(0x100b8ed1,'0381d8010000'),
 (0x100b8edf,'e85cf3ffff'),(0x100b8ef2,'0381ec010000'),(0x100b8efa,'e8e1f2ffff'),
 (0x100b8eff,'8b4304'),(0x100b8f05,'d95c240c'),(0x100b8f09,'f680a4010000017553'),
 (0x100b8f3e,'660f2ec87710f20f51c0'),(0x100b8f48,'f20f5ac0f30f5944240c'),
 (0x100b8f54,'e8372f0b00'),(0x100b8f65,'f30f1044240c'),(0x100b8f76,'e8a5030600'),
 (0x100b8f7b,'8b0d88312210'),(0x100b8f8a,'8b4508'),(0x100b8f9f,'f30f1100f30f10412c'),
 (0x100b8fb2,'f30f114004f30f104130'),(0x100b8fce,'c20800'),
 (0x1011a8d6,'a1f4ba211033c58945fc'),(0x1011a8ec,'ff15702f2210'),(0x1011a8fd,'8bc6'),
 (0x1011a903,'33cd'),(0x1011a914,'f30f1146085ee894320200'),
 (0x1013dbb3,'3b0df4ba2110f27502f2c3f2e98b000000'),(0x10119320,'ff25942f2210')]
for a,h in anchors:
 bs=bytes.fromhex(h);assert raw(a,len(bs))==bs,hex(a)
header=(R/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
prefix=header.split('typedef struct',1)[1].split('v_forward',1)[0]
assert len(re.findall(r'(?:float|string_t)\s+\w+;',prefix))==10
assert len(e['source_c'])==len(e['ranges'])==11
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==4 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 11 C / 11 ASM / {rows} byte rows / 5 descriptors / four cards; static only')
