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

ids='100b0b50 100b08c0 100b0770 100b09e0 100b0940 100b0650 100b0eb0'.split()
assert e['primary']==ids and len(e['source_c'])==22 and len(e['ranges'])==22
assert len(e['vtables'])==2
for t,cls,a,col in zip(e['vtables'],['CGenericMonster','CBasePlayer'],[0x101ce36c,0x101a4da8],[0x101fef88,0x101f8a7c]):
 assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==(cls,a,col,'.?AV'+cls+'@@')
 f=struct.unpack('<5I',raw(col,20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
slots=[0x2c,0x30,0x34,0x38,0x3c,0x50,0xe8]
for off,a in zip(slots,ids):assert struct.unpack('<I',raw(0x101ce36c+off,4))[0]==int(a,16)
assert {v(x['slot']):v(x['target'])for x in e['generic_bindings']}==dict(zip(slots+[0x13c,0x1c0],[int(a,16)for a in ids]+[0x100c0200,0x100b0a40]))
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
assert sum(len(t['fields'])for t in e['save_tables'])==389
for table,items in {'GENERIC':[('m_iszGibModel',0x374,1),('m_ChestNumbers',0x368,10),('number1',0x36c,10),('number2',0x370,10)],'MONSTER':[('m_iClass',0x350,10),('m_bloodColor',0x31c,10),('m_flFieldOfView',0x208,0),('m_MonsterState',0x224,10)],'PLAYER':[('m_iKeypadNumber',0x2040,10)],'ENTVARS':[('model',0xb8,16),('size',0xf4,7),('origin',8,8),('targetname',0x1d0,1),('classname',0,1),('solid',0x10c,10),('movetype',0x108,10),('body',0x114,10),('health',0x164,0),('takedamage',0x170,0),('spawnflags',0x1a4,10)]}.items():
 for name,off,ty in items:
  f=fields[table][name];assert(v(f['offset']),f['type_id'],f['count'])==(off,ty,1)
assert all(x['flags']==0 for x in fields['GENERIC'].values())
assert not any(v(x['offset'])==0x20c for x in fields['ENTVARS'].values())
for x in e['literals']+e['support_literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
for a,s in [(0x101a8464,'models/player.mdl'),(0x101ce63c,'models/holo.mdl'),(0x101ce5b0,'CGenericMonster'),(0x101ce5c0,'m_bloodColor'),(0x101c1154,'chestnums'),(0x101cae58,'m_iszGibModel'),(0x101c118c,'%i7%i9'),(0x101a2130,'player')]:assert raw(a,len(s)+1)==s.encode()+b'\0'
assert e['float_constants']==[dict(address='0x101a1dd8',size=4,value=0.5)]
assert struct.unpack('<f',raw(0x101a1dd8,4))[0]==0.5
assert e['spawn_sign_mask']['bytes_hex']==raw(0x101a13e0,16).hex()=='00000080000000800000008000000080'
assert raw(0x100b0d68,8)==bytes.fromhex('f30f1005e0131a10') # MOVSS memory loads only the low DWORD.
z=e['initial_size_comparison_global'];assert z['address']=='0x10222f34' and z['size']==12 and z['file_backed']is False and z['loader_zero_fill']is True and z['runtime_stability_not_proven']is True
sec=[s for s in sections if s[1]==v(z['section_rva'])];assert len(sec)==1
vs,rva,sz,off=sec[0];delta=v(z['address'])-base-rva
assert(delta,sz,vs)==(z['delta'],z['raw_size'],z['virtual_size'])==(73524,64512,141588) and sz<=delta and delta+12<=vs
assert e['stdio_option_address']=='0x10220aa8' and raw(0x10001790,6)==bytes.fromhex('b8a80a2210c3')
api={r['address']:r['name']for r in e['api_binding']['slots']};assert names[143]=='pfnGetPlayerAuthId'
for a,name in {0x10222f48:'pfnPrecacheModel',0x10222f50:'pfnSetModel',0x10222f5c:'pfnSetSize',0x10222f80:'pfnFindEntityByString',0x10222f9c:'pfnCreateEntity',0x1022303c:'pfnAlertMessage',0x10223044:'pfnPvAllocEntPrivateData',0x10223054:'pfnAllocString',0x10223060:'pfnEntOffsetOfPEntity',0x10223070:'pfnGetModelPtr',0x102230b0:'pfnRandomLong',0x102230c4:'pfnLoadFileForMe',0x102230c8:'pfnFreeFile'}.items():assert api[hex(a)]==name
anchors={0x100b0b5c:'83b8b800000000',0x100b0c02:'8b46048988b8000000',0x100b0c10:'ff5030',0x100b0c2e:'ff15502f2210',0x100b0c3c:'0f2e1d342f2210',0x100b0c55:'9ff6c4440f8af7000000',0x100b0c66:'9ff6c4440f8ae6000000',0x100b0c77:'9ff6c4440f8ad5000000',0x100b0ce1:'e8ba9ef5ff',0x100b0d5c:'f30f59d8f30f59d0f30f59c8',0x100b0d75:'0f57d8',0x100b0da0:'c745e400000000f30f1165f0',0x100b0db5:'e876920600',0x100b0dd8:'83be1c03000000750a',0x100b0df9:'0f2ec19ff6c4447a0a',0x100b0e02:'c7816401000000000041',0x100b0e24:'ff903c010000',0x100b0e33:'f6c104740f',0x100b0e47:'f6c120740a',0x100b0e56:'6a086a00ff15b03022106a086a0089866c030000ff15b0302210',0x100b0e73:'89867003000083be6803000000741e',0x100b0e8c:'e8afdcf5ff',0x100b0e9b:'e8a0dcf5ff',0x100b08e7:'85c97414',0x100b07b9:'89831c030000c7470c01000000',0x100b0808:'898368030000c7470c01000000',0x100b0856:'898374030000c7470c01000000',0x100b086d:'e8fef00000',0x100b0650:'8b8950030000b80b00000085c90f45c1c3',0x100b0ec0:'8b81700300004056508b816c0300004050',0x100b0ed4:'688c111c1050e881e2f6ff',0x100b0ee3:'e876a60b006830211a106a008bf0e86a750600',0x100b0efd:'ff7004e8db16f6ff83c40485c07406',0x100b0f0c:'89b040200000',0x100b0f20:'c21000',0x10012634:'33c0897004',0x100b0634:'33c0897004',0x1001f16c:'6affff7508',0x1001f17b:'83c90151e8dddd1300',0x1000f7d3:'7f3c',0x1000f7eb:'3bd87d21'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100b0b50')
assert a.count('call   DWORD PTR ds:0x102230b0')==2 and a.count('call   0x1000eb40')==2
assert a.index('[eax+0xf4]')<a.index('call   DWORD PTR [eax+0x30]')<a.index('call   DWORD PTR ds:0x10222f50')<a.index('ucomiss')<a.index('call   0x1011a030')<a.index('call   DWORD PTR [eax+0x13c]')<a.index('call   DWORD PTR ds:0x102230b0')
assert a.count('cvtps2pd')==3
for entry,ret in [('100b0b50','ret'),('100b08c0','ret'),('100b0770','ret    0x4'),('100b09e0','ret    0x4'),('100b0940','ret    0x4'),('100b0650','ret'),('100b0eb0','ret    0x10')]:assert ret in asm(entry)
u=asm('100b0eb0');assert all('[ebp+'+off+']'not in u for off in ['0x8','0xc','0x10','0x14'])
assert u.index('[ecx+0x370]')<u.index('[ecx+0x36c]')<u.index('call   0x1001f160')<u.index('call   0x1016b55e')<u.index('call   0x10118460')<u.index('call   0x100125e0')<u.index('[eax+0x2040]')
assert '[ecx+0x368]'not in u
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
targets={int(x,16)for x in ids};assert e['exports']==[] and e['direct_edges']['matches']==[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];assert base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]not in targets
actual=[]
for a in ids:
 for i in range(n):
  at=nt+24+os+i*40;name=b[at:at+8].rstrip(b'\0').decode();vs,rva,sz,off=sections[i]
  if name not in('.rdata','.data'):continue
  data=b[off:off+sz];pos=0
  while True:
   pos=data.find(struct.pack('<I',int(a,16)),pos)
   if pos<0:break
   actual.append(dict(target='0x'+a,address=hex(base+rva+pos),section=name));pos+=1
assert actual==e['data_refs'] and len(actual)==7
assert {v(x['address']):v(x['target'])for x in actual}=={0x101ce36c+off:int(a,16)for off,a in zip(slots,ids)}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==7 and {z['address'][2:]for z in notes}==set(ids)
assert e['accounting']['new_primary']==ids and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2286
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')

