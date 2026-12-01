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
refs=e['source_c']+e['ranges']+e['support_documents']+[e['index'],e['api_binding']['header'],e['baseline_report'],e['pending_baseline']]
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



# Independent semantic bindings: concrete player Use owner and rules camera gate.
assert e['primary']==['100ea630','100f88c0','100f2d40'] and len(e['vtables'])==3
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
vt={t['class_name']:t for t in e['vtables']};pvt={v(x['offset']):v(x['target'])for x in vt['CBasePlayer']['slots']}
assert(vt['CBasePlayer']['address'],vt['CBasePlayer']['col'],vt['CBasePlayer']['rtti_name'])==('0x101a4da8','0x101f8a7c','.?AVCBasePlayer@@')
assert {k:pvt[k]for k in [0x40,0x78,0xbc,0xd0,0xe8]}=={0x40:0x10013f60,0x78:0x10013ef0,0xbc:0x10013560,0xd0:0x100135b0,0xe8:0x100f88c0}
for cls in ['CHalfLifeMultiplay','CHalfLifeTeamplay']:assert next(x['target']for x in vt[cls]['slots']if x['offset']=='0x20')=='0x100c90b0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('origin',8),('velocity',0x20),('angles',0x50),('v_angle',0x74),('fixangle',0xa0),('absmin',0xc4),('absmax',0xd0),('size',0xf4),('movetype',0x108),('sequence',0x12c),('frame',0x134),('view_ofs',0x178),('button',0x184),('impulse',0x188),('groundentity',0x1a0),('flags',0x1a8),('speed',0x1fc)]:assert v(fields['ENTVARS'][name]['offset'])==off
for name,off in [('m_bInPhoneCall',0x1ee8),('m_afButtonPressed',0x22b0),('m_afButtonReleased',0x22b4),('m_fUseTime',0x610),('m_pTank',0x24dc),('m_pSpecTank',0x230c),('m_afPhysicsFlags',0x22e4),('m_iTrain',0x24d4),('m_iViewValue',0x2814)]:assert v(fields['PLAYER'][name]['offset'])==off
assert all(v(x['offset'])not in [0x1ea0,0x501,0x4e8,0x2698,0x26a0,0x26ac]for x in fields['PLAYER'].values())
assert sum(len(t['fields'])for t in e['save_tables'])==331
progdefs=(ROOT/'external/hlsdk-portable/engine/progdefs.h').read_text()
assert re.search(r'int\s+sequence;.*?int\s+gaitsequence;.*?float\s+frame;',progdefs,re.S)
assert v(fields['ENTVARS']['frame']['offset'])-v(fields['ENTVARS']['sequence']['offset'])==8
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes']
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
expected=[(0x101bef3c,4,0.699999988079071),(0x101a1f14,4,80.0),(0x101a1dd8,4,0.5),(0x101afec4,4,128.0),(0x101a1e48,8,0.5),(0x101a13c0,4,90.0),(0x101a1370,4,0.0),(0x101a1390,4,1.0),(0x101a9900,8,0.33),(0x101a9b50,8,0.66)]
assert [(v(x['address']),x['size'],x['value'])for x in e['float_constants']]==expected
for a,n,value in expected:assert struct.unpack('<d'if n==8 else'<f',raw(a,n))[0]==value
assert raw(0x101a13e0,4)==struct.pack('<I',0x80000000)
api={r['address']:r['name']for r in e['api_binding']['slots']};assert names[143]=='pfnGetPlayerAuthId'
for a,name in [('0x1022305c','pfnPEntityOfEntOffset'),('0x10223064','pfnIndexOfEdict'),('0x10223070','pfnGetModelPtr'),('0x10222f94','pfnMakeVectors'),('0x10222fc4','pfnTraceLine'),('0x10222f88','pfnFindEntityInSphere'),('0x10223060','pfnEntOffsetOfPEntity'),('0x1022302c','pfnCVarGetFloat'),('0x10223000','pfnMessageBegin'),('0x10223004','pfnMessageEnd'),('0x10223008','pfnWriteByte'),('0x10223010','pfnWriteShort')]:assert api[a]==name
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert {x['name']:x['registered_size']for x in e['messages']}=={'ThirdPerson':-1}
anchors={0x100ea63c:'80bee81e000000',0x100ea649:'83bea01e000000',0x100ea68d:'0f2f000f87d0060000',0x100ea696:'8d8e98260000',0x100ea6db:'6a008b105656ff92e8000000',0x100ea732:'83e0fdc786d4240000c0000000',0x100ea770:'f6808401000002',0x100ea7a1:'838ee422000002',0x100ea7b1:'f30f2c80fc010000',0x100ea8dd:'a8380f85eb030000',0x100ea91f:'a900010000',0x100ea92e:'ff5078',0x100ea9c8:'f30f115db8',0x100ea9df:'508d45ec',0x100ea9e3:'f30f116dbc50',0x100eab6a:'0f2f4ddc7727',0x100eab70:'0f2e15342f22109ff6c4447a26',0x100eacc5:'a900020000',0x100ead2b:'c7042400000000',0x100ead36:'6a025656ff90e8000000',0x100ead4d:'0f5ac0f20f5805481e1a10660f5ac0',0x100ead6a:'c3',0x100f88d3:'8d8fa0260000',0x100f894a:'8d8b98260000',0x100f89f1:'8bcf50',0x100f8a06:'39b02c010000',0x100f8a17:'c7803401000000000000',0x100f8a24:'56c7803001000000000000',0x100f8a3e:'83c40450e84969f1ff',0x100f8a4f:'d800',0x100f8a54:'d99bf4040000',0x100f8b2c:'d95d08f30f2c7508',0x100f8b37:'8d8b98260000b8050000005785f60f4ef0',0x100f8b58:'660f6ec60f5bc053f30f5800',0x100f8b64:'f30f1183ac260000',0x100f8b7c:'c21000',0x100f2d43:'83be1428000000',0x100f2d5b:'6a01',0x100f2d65:'6a00',0x100f2d6d:'68ff000000',0x100f2d7c:'ff2504302210',0x100f2da6:'8d8e98260000',0x100f2dd0:'ff1510302210',0x100f2dea:'ff2504302210',0x10117ef1:'9ff6c4447a1f',0x10117f02:'f30f11118bc1f30f115904f30f114908'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100ea630');assert not re.search(r'\[ebp\+0x',a)
assert a.count('call   0x1011a800')==2 and a.count('call   0x101186b0')==2 and a.count('call   0x10117df0')==2
assert a.index('call   0x100e4ed0')<a.index('[esi+0x2698]')<a.index('[esi+0x24dc]')<a.index('[esi+0x230c]')<a.index('call   0x100f6a40')<a.index('call   0x10119320')
assert a.count('call   DWORD PTR [eax+0xe8]')+a.count('call   DWORD PTR [edx+0xe8]')==3
c=asm('100f88c0');assert not any(f'[ebp+0x{x}]'in c for x in ['c','10','14'])
assert c.count('call   0x1000e9b0')==2 and c.count('call   0x1000f390')==2 and c.count('call   0x1000e9e0')==2
assert c.index('call   DWORD PTR ds:0x1022302c')<c.index('call   0x10017740')<c.index('[ebx+0x26ac]')<c.rindex('call   0x10017740')<c.index('call   0x100f68a0')
t=asm('100f2d40');assert t.count('call   DWORD PTR ds:0x10223010')==3 and t.count('jmp    DWORD PTR ds:0x10223004')==2
assert 'mov    DWORD PTR [esi+0x2814]'not in t and 'call   0x10017740'not in t
assert 'mov    eax,0x8'in asm('10013f60') and 'mov    eax,ecx'in asm('10013ef0') and 'mov    eax,0x1'in asm('100135b0') and 'mov    eax,0x1'in asm('100c90b0')
# Complete independent EAT enumeration and direct/data reference consistency.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
assert e['exports']==[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0];assert target not in [int(a,16)for a in e['primary']]
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])
assert {(x['address'],x['target'])for x in e['direct_edges']['matches']}=={('0x100e2b5e','0x100ea630'),('0x100f4681','0x100f2d40')}
for x in e['data_refs']:assert struct.unpack('<I',raw(v(x['address']),4))[0]==v(x['target'])
assert {(x['address'],x['target'])for x in e['data_refs']}=={('0x101a4e90','0x100f88c0')}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==3 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2218
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' \u2014 [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
