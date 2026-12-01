"""Read-only verification with independent PE mapping and all native branch checks."""
from pathlib import Path
import hashlib,json,re,struct
ROOT=Path(__file__).resolve().parents[2];O=Path(__file__).resolve().parent
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));b=Path(e['binary']).read_bytes();h=lambda x:hashlib.sha256(x).hexdigest();v=lambda x:int(x,16)
assert h(b)==e['sha256'] and not e['target_executed']
nt=struct.unpack_from('<I',b,60)[0];n=struct.unpack_from('<H',b,nt+6)[0];os=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,nt+52)[0]
sections=[struct.unpack_from('<4I',b,nt+24+os+i*40+8)for i in range(n)]
def raw(a,n):
 for vs,rva,sz,off in sections:
  d=a-base-rva
  if 0<=d and d+n<=sz:return b[off+d:off+d+n]
 raise ValueError(hex(a))
refs=e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['baseline_report']]
for r in refs:assert h((ROOT/r['path']).read_bytes())==r['sha256'],r['path']
rows=0
for r in e['ranges']:
 a=v(r['start']);end=v(r['end_exclusive']);pos=a;assert h(raw(a,end-a))==r['binary_range_sha256']
 for line in (ROOT/r['path']).read_text().splitlines():
  m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
  if m:
   at=int(m[1],16);x=bytes.fromhex(m[2]);assert at==pos and raw(at,len(x))==x;pos+=len(x);rows+=1
 assert pos==end
for r in e['raw']:
 x=bytes.fromhex(r['bytes_hex']);off=v(r['file_offset']);assert raw(v(r['address']),len(x))==x and h(x)==r['sha256'] and b[off:off+len(x)]==x
for table in e['save_tables']:
 for i,r in enumerate(table['fields']):
  ty,nm,off,c,fl=struct.unpack('<IIIhh',raw(v(table['address'])+16*i,16))
  assert(ty,off,c,fl)==(r['type_id'],v(r['offset']),r['count'],r['flags'])
  assert raw(nm,len(r['name'])+1)==r['name'].encode()+b'\0'

for t in e['vtables']:
 col=struct.unpack('<I',raw(v(t['address'])-4,4))[0];f=struct.unpack('<5I',raw(col,20))
 assert col==v(t['col']) and raw(f[3]+8,len(t['rtti_name'])+1)==t['rtti_name'].encode()+b'\0'
 for r in t['slots']:assert struct.unpack('<I',raw(v(t['address'])+v(r['offset']),4))[0]==v(r['target'])
names=re.findall(r'\(\*(pfn\w+)\s*\)',(ROOT/e['api_binding']['header']['path']).read_text().split('typedef struct enginefuncs_s',1)[1])
for r in e['api_binding']['slots']:assert names[r['slot']]==r['name'] and v(r['address'])==v(e['api_binding']['base'])+4*r['slot']

# Independently decoded identity/ABI/branch and message contracts.
vt={t['class_name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for off,a in [(0x254,0x100e9230),(0xbc,0x10013560),(0x22c,0x100ddc60),(8,0x1000e1f0),(4,0x10017110)]:assert vt['CBasePlayer'][off]==a
survival=next(t for t in e['vtables']if t['class_name']=='CCoFSurvivalMode');assert survival['address']=='0x101c3458' and survival['rtti_name']=='.?AVCCoFSurvivalMode@@'
assert [z['name']for z in survival['bases']]==['.?AVCCoFSurvivalMode@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
for cls,a,z in [('CHalfLifeRules',0x100fc430,0x100fc4b0),('CHalfLifeMultiplay',0x100c90b0,0x100c9160)]:assert vt[cls][0x20]==a and vt[cls][0x74]==z
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  f=struct.unpack('<6I',raw(d,24));assert(f[2],f[3],f[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(f[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('m_pActiveItem',0x252c),('m_pTank',0x24dc),('m_pSpecTank',0x230c),('m_iDeathBits',0x5b4),('m_iFlashlightFlags',0x5d0),('m_iViewValue',0x2814),('m_bWaitingToFall',0x50c),('m_iDualWeaponLeftAmmo',0x5dc),('m_iDualWeaponRightAmmo',0x5e0)]:assert v(fields['PLAYER'][name]['offset'])==off
for name,off in [('vuser2',0x274),('fuser4',0x264),('iuser3',0x250),('target',0x1cc),('sequence',0x12c),('frame',0x134)]:assert v(fields['ENTVARS'][name]['offset'])==off
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes']
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
x=e['chapter_literal'];assert raw(v(x['address']),11)==bytes.fromhex(x['bytes_hex'])==bytes.fromhex('c2fb20efeee3e8e1ebe800');assert raw(v(x['address']),10).decode('cp1251')==x['decoded_cp1251']
for x in e['float_constants']:assert struct.unpack('<d'if x['size']==8 else '<f',raw(v(x['address']),x['size']))[0]==x['value']
assert [x['value']for x in e['float_constants']]==[90,10,60]
api={r['address']:r['name']for r in e['api_binding']['slots']}
assert api['0x10222f9c']=='pfnCreateEntity' and api['0x10223044']=='pfnPvAllocEntPrivateData' and api['0x10223070']=='pfnGetModelPtr'
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert {x['name']:x['registered_size']for x in e['messages']}=={'CurWeapon':3,'Health':3,'SetFOV':1,'CameraZoom':-1,'HeadShield':-1,'FallOver':-1,'DualWield':-1,'ViewLock':-1,'ThirdPerson':-1,'Timer':6,'GreyFade':2,'Chapter':-1,'PlayMP3':-1}
anchors={0x100e924b:'f30f2c4054',0x100e925a:'c787a403000001000000',0x100e9269:'c74778b09a0e10',0x100e9288:'f30f5805001f1a10',0x100e92bf:'d800',0x100e93a9:'8bcf',0x100e93c8:'8bcf',0x100e93ee:'0f2ec19ff6c4447a1a',0x100e93fc:'ff90bc000000',0x100e940a:'b301885dff',0x100e951d:'c680dd00000000',0x100e9528:'c7805002000001000000',0x100e960a:'6a00ff1520302210',0x100e96b2:'c704240000a040',0x100e9784:'ff5074',0x100e9847:'83feff0f44f0',0x100e9856:'56',0x100e9866:'ff157030221083c40450e81b5bf2ff',0x100e987a:'83c408',0x100e987f:'d800',0x100e9a9f:'c20800',0x100f68db:'8d8e98260000',0x100f68ea:'8d8e98260000',0x100f6915:'c7861428000001000000',0x100f6921:'68ff000000',0x100f6941:'c3',0x10090416:'7406',0x10090421:'8b8e0c020000',0x10090430:'7527',0x10090432:'6800010000',0x10090448:'c70058341c10897004',0x10090454:'33c0897004',0x1009045b:'c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
a=(O/'100e9230-0.asm').read_text();assert '[ebp+0xc]'not in a
scan=a.split('100e9390:',1)[1].split('100e942d:',1)[0];assert scan.count('call   0x1000e9b0')==2 and scan.count('mov    ecx,edi')==2
surv=a.split('100e9498:',1)[1].split('100e94c6:',1)[0];assert surv.count('call   DWORD PTR ds:0x10223008')==4 and surv.count('call   DWORD PTR ds:0x10223010')==1
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if target in [int(a,16)for a in e['primary']]:actual.append((hex(target),ob+oi))
assert set(actual)=={(x['entry'],x['ordinal'])for x in e['exports']}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==3 and {z['address'][2:]for z in notes}==set(e['primary'])=={'100e9230','100f68a0','10090400'}
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2150
assert all('[REVIEW' not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' \u2014 [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
