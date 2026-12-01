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


# Independent identities and byte-level critical branch/ABI anchors.
assert e['primary']==['100c76d0','10119200'] and len(e['vtables'])==3
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
vt={t['class_name']:t for t in e['vtables']}
for cls,ad,col in [('CHalfLifeMultiplay','0x101d608c','0x102005f8'),('CHalfLifeTeamplay','0x101dfa40','0x102012d4')]:
 t=vt[cls];assert(t['address'],t['col'])==(ad,col) and t['rtti_name']=='.?AV'+cls+'@@'
 assert next(x['target']for x in t['slots']if x['offset']=='0x3c')=='0x100c76d0'
pvt={v(x['offset']):v(x['target'])for x in vt['CBasePlayer']['slots']};assert pvt[0xbc]==0x10013560 and pvt[0xd4]==0x100135a0
assert e['dll_client_disconnect']==dict(address='0x10211a38',target='0x1001cc90') and raw(0x10211a38,4)==struct.pack('<I',0x1001cc90)
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('fuser4',0x264),('health',0x164),('deadflag',0x174),('iuser3',0x250),('target',0x1cc),('netname',0x1d4),('flags',0x1a8),('solid',0x10c),('takedamage',0x170)]:assert v(fields['ENTVARS'][name]['offset'])==off
assert all(v(x['offset'])not in [0x26a0,0x2698,0x26ac,0x1f28,0x1f24,0x4e8,0x4ec,0x4f0]for x in fields['PLAYER'].values())
assert sum(len(t['fields'])for t in e['save_tables'])==331
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes']
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
assert e['float_constants']==[dict(address='0x101a9724',size=4,value=5.0),dict(address='0x101a1370',size=4,value=0.0)]
for x in e['float_constants']:assert struct.unpack('<f',raw(v(x['address']),4))[0]==x['value']
c=e['chapter_literal'];assert raw(0x101ca428,11)==bytes.fromhex(c['bytes_hex'])==bytes.fromhex('c2fb20efeee3e8e1ebe800') and raw(0x101ca428,10).decode('cp1251')==c['decoded_cp1251']
api={r['address']:r['name']for r in e['api_binding']['slots']};assert names[143]=='pfnGetPlayerAuthId'
for a,name in [('0x102230f0','pfnGetInfoKeyBuffer'),('0x102230f4','pfnInfoKeyValue'),('0x1022310c','pfnGetPlayerUserId'),('0x10223184','pfnGetPlayerAuthId'),('0x1022303c','pfnAlertMessage'),('0x10223000','pfnMessageBegin'),('0x10223004','pfnMessageEnd'),('0x10223008','pfnWriteByte'),('0x10223020','pfnWriteString')]:assert api[a]==name
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert {x['name']:x['registered_size']for x in e['messages']}=={'ProFont':-1}
anchors={0x100c76d5:'8b7d0885ff',0x100c76e0:'8b7f7c',0x100c7708:'8b400450',0x100c7774:'0f2ec19ff6c4447a12',0x100c7781:'ff90bc000000',0x100c7789:'0fb6db0f45df',0x100c77a0:'c6450b00',0x100c77c1:'c6450b01',0x100c77d0:'8bf083c40885f675ec',0x100c780c:'c704240000803f',0x100c7818:'85f6745a',0x100c781f:'83b85002000000',0x100c7858:'c7805002000001000000',0x100c786d:'c680dd00000000',0x100c7888:'f30f580524971a10',0x100c7890:'c687281f000000c687e804000001',0x100c78ae:'8987ec040000c787f004000005000000',0x100c7920:'68cc841a1056ff15f030221083c40450ff15f4302210',0x100c79b5:'8bcf6a01e8e2910200',0x100c79c4:'c20400',0x10013574:'0f2f0570131a107606',0x10001790:'b8a80a2210c3',0x10119203:'8d450c506a00ff75086aff6888142310',0x10119218:'8b08ff700483c90151',0x10119226:'6888142310684c121a106a05ff153c30221083c4285dc3',0x10119840:'6a08',0x1011985f:'ff2504302210'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100c76d0')
assert a.count('call   0x10119680')==2 and a.count('call   0x10118460')==2 and a.count('call   0x10017740')==4
assert a.count('call   DWORD PTR ds:0x1022310c')==3 and a.count('call   DWORD PTR ds:0x10223184')==2
assert a.index('call   0x10119810')<a.rindex('call   0x10017740')<a.rindex('call   0x10101ff0')<a.index('call   0x10119200')<a.index('call   0x100f0ba0')
assert a.count('call   0x10101ff0')==2 and 'call   0x100deff0'not in a
assert 'esi'not in asm('100ea600') and 'mov    DWORD PTR [ecx+0x2314],0x1'in asm('100ea600')
assert 'call   DWORD PTR [eax+0xd4]'in asm('10119810') and 'mov    eax,0x1'in asm('100135a0')
assert asm('1015cf61').count('push   DWORD PTR [ebp+')==7 and 'call   0x1014c9a9'in asm('1015cf61')
outer=asm('1001cc90');assert outer.index('[edi+0x2e4],0x3f800000')<outer.index('call   DWORD PTR [eax+0x3c]')
# Full independent EAT enumeration: neither primary is an exported function.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
assert e['exports']==[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0];assert target not in [int(a,16)for a in e['primary']]
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])
assert not any(x['target']=='0x100c76d0'for x in e['direct_edges']['matches'])
assert any(x['address']=='0x100c79ad'and x['target']=='0x10119200'for x in e['direct_edges']['matches'])
for x in e['data_refs']:assert struct.unpack('<I',raw(v(x['address']),4))[0]==v(x['target'])
assert {tuple(x[k]for k in ['target','address'])for x in e['data_refs']}=={('0x100c76d0','0x101d60c8'),('0x100c76d0','0x101dfa7c')}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==2 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2202
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' \u2014 [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
