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

assert e['target_executed'] is False and e['primary']==['100fd870','100ff9b0']
assert len(e['source_c'])==len(e['ranges'])==6
sizes={q['entry']:int(q['end_exclusive'],16)-int(q['start'],16)for q in e['ranges']}
assert [sizes['0x'+a]for a in e['primary']]==[1397,1250]
assert e['literals']==[dict(address='0x101c8148',value='host_framerate')]
assert raw(0x101c8148,15)==b'host_framerate\0'
assert [(int(q['address'],16),q['kind'])for q in e['constants']]==[(0x101a1390,'<f'),(0x101ded84,'<f'),(0x101a22c0,'<f'),(0x101a46f0,'<d')]
for q,v in zip(e['constants'],[1,.01,255,.01]):
 at=int(q['address'],16);assert raw(at,struct.calcsize(q['kind']))==struct.pack(q['kind'],v)
 assert q['value']==struct.unpack(q['kind'],raw(at,struct.calcsize(q['kind'])))[0]
anchors={
 0x100fd8b4:'3987ec000000',0x100fd8c0:'3987f0000000',0x100fd8c8:'3987fc000000',
 0x100fd8d4:'398700010000',0x100fd8e0:'3987040100000f84f2040000',
 0x100fd900:'c1f808',0x100fd90c:'85c07e08',0x100fd910:'2bd8899f28010000',
 0x100fd921:'3bd87e0c',0x100fd927:'c787ec00000000000000',0x100fd931:'3b9fe80000000f8df0000000',
 0x100fd943:'c787f000000000000000',0x100fd951:'6a646a20',0x100fd968:'ffb750010000',
 0x100fd992:'85c00f8e6cffffff03d8',0x100fd9a1:'f681a401000040',0x100fd9fd:'6a006a20',
 0x100fda45:'899f1c010000',0x100fda4b:'395df8c745fc80000000',
 0x100fda82:'83bf00010000007e0c',0x100fda8b:'2bb700010000',0x100fda91:'89b738010000c1fe08',
 0x100fda9a:'3bb7f40000007e10',0x100fdaa8:'c787fc00000000000000',0x100fdab2:'3bb7f80000000f8d8c000000',
 0x100fdac4:'c7870001000000000000',0x100fdb0f:'83bffc000000000f8e66ffffff',
 0x100fdb1c:'03b7fc000000',0x100fdb4d:'83fe647e07',0x100fdb59:'83fe010f4cf1',
 0x100fdb68:'89b72c010000834dfc40',0x100fdb8b:'81f9ffffff6f0f4fca',
 0x100fdb94:'038f08010000',0x100fdba2:'c1fa0885c97919',0x100fdbb2:'c7873c01000000000000',
 0x100fdbc2:'81faff0000007e28',0x100fdbd3:'c7873c01000000ff0000',0x100fdbe4:'f7d8',
 0x100fdbf2:'83e801742383e8027408',0x100fdbfc:'899740010000',0x100fdc04:'81faff0000007524',
 0x100fdc0c:'526a00ff15b0302210',0x100fdc21:'81fa800000000f4cc1',
 0x100fdc40:'83c180',0x100fdc46:'0fafc8b81f85eb51f7e9c1fa05',0x100fdc53:'8bc2c1e81f03c2',
 0x100fdc7a:'0945f8814dfc80000000',0x100fdc99:'83c1800fafcaf7e9',
 0x100fdca4:'c1fa058bc2c1e81f03c2',0x100fdcb5:'3bc80f4fc8',0x100fdcbe:'85c00f49c8',
 0x100fdcee:'85c00f84d900000085f60f84d1000000',0x100fdcfe:'83fb64be650000000f44de',
 0x100fdd09:'8bb74c01000085f6743b',0x100fdd2e:'f20f5905f0461a10',0x100fddae:'f20f5905f0461a10',
 0x100fddd4:'c70424cdcc4c3eff5008',
 0x100ff9bd:'8a0d77642210',0x100ff9d2:'84c9742e',0x100ff9d6:'6848811c10ff152c302210',
 0x100ff9e1:'d95dfc',0x100ff9ef:'0f2ec19ff6c4440f8a99010000',0x100ff9fc:'8a0d77642210',
 0x100ffa07:'8b451083f8030f840b010000',0x100ffa13:'83bf4401000000740583f801eb0285c0',
 0x100ffa23:'0f846c01000083f8020f85ec000000',0x100ffa32:'83bf44010000000f8455020000',
 0x100ffa47:'f30f5d45140f2fc87608',0x100ffa51:'f30f100584ed1d10',0x100ffa59:'f30f5905c0221a10',
 0x100ffa67:'f30f2cc089871c010000',0x100ffa76:'6880000000',
 0x100ffb3c:'3bf37f54',0x100ffb46:'46',0x100ffb4d:'8987ec000000',0x100ffb60:'99f7fb',
 0x100ffb63:'c787f000000000000000',0x100ffb6d:'0fafc603c1',0x100ffb7c:'0f4fc1',
 0x100ffb8a:'c70424cdcccc3dff5008',0x100ffba0:'c7874401000000000000',0x100ffbaa:'8388a401000010',
 0x100ffc69:'8987f0000000',0x100ffc75:'c787ec00000000000000',0x100ffc7f:'898700010000',
 0x100ffc85:'c787fc00000000000000',0x100ffc94:'84c9743a',0x100ffc98:'a190312210',
 0x100ffcb0:'8078f000741c803800741780781000741180782000740b',0x100ffcc7:'83c10483c04083f9407ede',
 0x100ffcd2:'83bf4801000000740f',0x100ffcdb:'c7874401000001000000',
 0x100ffcf4:'6a646a20',0x100ffd5b:'6a006a20',0x100ffda3:'6a00',0x100ffdba:'f20f5905f0461a10',
 0x100ffe43:'6a00',0x100ffe5a:'f20f5905f0461a10',0x100ffe20:'c70424cdcccc3dff5008',0x100ffe80:'c70424cdcccc3dff5008'}
for a,h in anchors.items():assert raw(a,len(bytes.fromhex(h)))==bytes.fromhex(h),hex(a)
calls={0x100fd96f:0x100fc9f0,0x100fd9ee:0x100fc9f0,0x100fda1e:0x101182b0,0x100fdb3b:0x1001e990,
 0x100fdd47:0x100fc9f0,0x100fdd86:0x100fcaf0,0x100fddc7:0x101182b0,
 0x100ffa95:0x100fc9f0,0x100ffadb:0x100fcaf0,0x100ffb0e:0x101182b0,0x100ffbdd:0x1001e990,
 0x100ffc26:0x1001e990,0x100ffc58:0x101182b0,0x100ffd12:0x100fc9f0,0x100ffd51:0x1001e990,
 0x100ffd7c:0x101182b0,0x100ffd86:0x100fccc0,0x100ffdd3:0x100fc9f0,0x100ffe13:0x100fcaf0,0x100ffe73:0x101182b0}
for a,target in calls.items():assert raw(a,1)==b'\xe8' and a+5+struct.unpack('<i',raw(a+1,4))[0]==target,hex(a)
# Verify the complete direct-call inventory, not arbitrary 0xe8 bytes in constants.
observed={}
for q in e['ranges']:
 if q['entry'][2:]not in e['primary']:continue
 for line in (R/q['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]{8}):.*\bcall\s+0x([0-9a-f]+)\s*$',line)
  if m:observed[int(m[1],16)]=int(m[2],16)
assert observed==calls
for a in [0x100fd9ac,0x100fdae5,0x100fdd5c,0x100ffab3,0x100ffbfc,0x100ffd27,0x100ffdeb]:assert raw(a,6)==bytes.fromhex('ff1568302210')
for a in [0x100fd9ba,0x100fdaf3,0x100fdd6a,0x100ffac1,0x100ffc0a,0x100ffd35,0x100ffdf9]:assert raw(a,6)==bytes.fromhex('ff155c302210')
for a in [0x100fd9ca,0x100fdb30,0x100fdd7a,0x100ffad1,0x100ffc1a,0x100ffd45,0x100ffe09]:assert raw(a,3)==bytes.fromhex('8b4004')
names=re.findall(r'\(\*(pfn\w+)\s*\)',(R/'external/hlsdk-portable/engine/eiface.h').read_text(encoding='utf8').split('typedef struct enginefuncs_s',1)[1])
assert [q['name']for q in e['api_slots']]==['pfnCVarGetFloat','pfnPEntityOfEntIndex','pfnPEntityOfEntOffset','pfnRandomLong']
for q in e['api_slots']:assert names[q['slot']]==q['name'] and int(q['address'],16)==0x10222f48+4*q['slot']
ct=(P/'contract.md').read_text(encoding='utf8');cards=json.loads((P/'notes.json').read_text(encoding='utf8'))['functions']
assert len(cards)==2 and {q['address'][2:]for q in cards}==set(e['primary'])
for q in cards:
 assert q['summary_ru']in ct and all(x in ct for x in q['details_ru'])
 assert all((R/x).is_file()for x in q['evidence_paths'])
for link in re.findall(r'\]\(([^)]+)\)',ct):assert(P/link).is_file()
print(f'PASS 6 C / 6 ASM / {rows} byte rows / 20 direct calls / 2 cards; static only')

