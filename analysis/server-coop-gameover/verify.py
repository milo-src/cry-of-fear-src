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

# Independent identities, fields and ABI checks against original PE.
assert len(e['vtables'])==1
t=e['vtables'][0];assert(t['class_name'],t['address'],t['col'])==('CCoFCoopGameOver','0x101ca2f8','0x101fecfc')
vt={v(x['offset']):v(x['target'])for x in t['slots']}
assert vt[0x2c]==0x1009ca30 and vt[0xe8]==0x100a2320 and vt[0xd0]==0x1000db80
assert [z['name']for z in t['bases']]==['.?AVCCoFCoopGameOver@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]))
assert len(ds)==len(t['bases'])==3
for d,z in zip(ds,t['bases']):
 f=struct.unpack('<6I',raw(d,24));assert(f[2],f[3],f[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(f[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0';assert z['mdisp']==0
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('origin',8),('v_angle',0x74),('angles',0x50),('solid',0x10c),('effects',0x118),('velocity',0x20),('flags',0x1a8),('fuser4',0x264)]:assert v(fields['ENTVARS'][name]['offset'])==off
for name,off in [('m_fFallingTime',0x1ecc),('m_bShouldFallFreeze',0x1ed0)]:assert v(fields['PLAYER'][name]['offset'])==off
assert v(fields['BASE']['m_pfnThink']['offset'])==0x78
assert all(v(x['offset'])not in [0x1f28,0x1f24,0x4e8,0x4ec,0x4f0]for x in fields['PLAYER'].values())
assert sum(len(t['fields'])for t in e['save_tables'])==331
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes']
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
assert e['float_constants']==[dict(address='0x101a1ee0',size=4,value=10.0)] and struct.unpack('<f',raw(0x101a1ee0,4))[0]==10
chapter=e['chapter_literal'];assert raw(0x101ca428,11)==bytes.fromhex(chapter['bytes_hex'])==bytes.fromhex('c2fb20efeee3e8e1ebe800') and raw(0x101ca428,10).decode('cp1251')==chapter['decoded_cp1251']
api={r['address']:r['name']for r in e['api_binding']['slots']}
for a,name in [('0x10222f9c','pfnCreateEntity'),('0x10223044','pfnPvAllocEntPrivateData'),('0x10222fb8','pfnSetOrigin'),('0x10223000','pfnMessageBegin'),('0x10223004','pfnMessageEnd'),('0x10223008','pfnWriteByte'),('0x1022301c','pfnWriteCoord'),('0x10223020','pfnWriteString')]:assert api[a]==name
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert {x['name']:x['registered_size']for x in e['messages']}=={'GreyFade':2,'Chapter':-1,'PlayMP3':-1}
anchors={0x100aa220:'e99b56feff',0x1008f8e1:'8b8e0c020000',0x1008f8f0:'7527',0x1008f8f2:'68dc000000',0x1008f908:'c700f8a21c10897004',0x1008f914:'33c0897004',0x1008f91b:'c3',0x1009ca39:'5056e8a0d50700',0x1009ca46:'c7800c01000000000000',0x1009ca53:'c7801801000080000000',0x1009ca69:'660fd64174',0x1009ca73:'89417cc3',0x100a2339:'c7407800000000',0x100a2385:'0f2ec19ff6c4440f8a05010000',0x100a2397:'8bce6a00',0x100a239f:'f30f5805e01e1a10',0x100a23a7:'c686281f000000',0x100a23ae:'c686e804000001',0x100a23bd:'a1883122108b008986ec040000',0x100a23ca:'c786f00400000a000000',0x100a23d4:'e817cc0300',0x100a23dc:'8188a801000080000000',0x100a2439:'6a00ff1520302210',0x100a2476:'c7042400000000ff151c302210',0x100a2497:'a188312210473bb890000000',0x100a24ab:'c21000',0x100deffe:'8188a801000000100000',0x100df013:'660fd64120',0x100df02c:'80bad01e000000',0x100df047:'c20400'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100a2320');assert '[ebp+'not in a and '[esp+'not in a
assert a.count('call   DWORD PTR ds:0x10223000')==a.count('call   DWORD PTR ds:0x10223004')==3
assert a.count('call   DWORD PTR ds:0x10223008')==4 and a.count('call   DWORD PTR ds:0x10223020')==3 and a.count('call   DWORD PTR ds:0x1022301c')==1
assert a.index('mov    DWORD PTR [eax+0x78],0x0')<a.index('call   0x10119680')<a.index('call   0x100deff0')<a.index('call   DWORD PTR ds:0x10223000')
assert '0x104'not in a and '0x10222f14'not in a and '0x10222f20'not in a
assert asm('1009ca30').count('call ')==1 and 'call   0x10119fe0'in asm('1009ca30')
# EAT enumeration verifies wrapper export identity independently.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:];actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if target in [int(a,16)for a in e['primary']]:
  np=base+struct.unpack('<I',raw(base+ens+i*4,4))[0];name=bytearray();j=0
  while raw(np+j,1)!=b'\0':name.extend(raw(np+j,1));j+=1
  actual.append(dict(name=name.decode(),entry=hex(target),ordinal=ob+oi,name_index=i))
assert actual==e['exports']==[dict(name='cof_coopgameover',entry='0x100aa220',ordinal=428,name_index=427)]
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])
assert e['direct_edges']['matches']==[dict(address='0x100aa220',target='0x1008f8c0',mnemonic='jmp',bytes_hex='e99b56feff')]
for x in e['data_refs']:assert struct.unpack('<I',raw(v(x['address']),4))[0]==v(x['target'])
assert {tuple(x[k]for k in ['target','address'])for x in e['data_refs']}=={('0x1009ca30','0x101ca324'),('0x100a2320','0x101ca3e0')}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==4 and {z['address'][2:]for z in notes}==set(e['primary'])=={'1008f8c0','100aa220','1009ca30','100a2320'}
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2189
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' \u2014 [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')

