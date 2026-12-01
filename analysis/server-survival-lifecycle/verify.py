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

# Independent native identities, ABI and semantically significant branches.
assert len(e['vtables'])==1
t=e['vtables'][0];assert t['class_name']=='CCoFSurvivalMode' and t['address']=='0x101c3458'
vt={v(x['offset']):v(x['target'])for x in t['slots']}
for off,a in [(0x2c,0x1009d520),(0x30,0x100991e0),(0xe8,0x100a58f0),(8,0x1000e1f0),(4,0x10017110),(0xd0,0x1000db80)]:assert vt[off]==a
assert [z['name']for z in t['bases']]==['.?AVCCoFSurvivalMode@@','.?AVCPointEntity@@','.?AVCBaseEntity@@']
col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]))
for d,z in zip(ds,t['bases']):
 f=struct.unpack('<6I',raw(d,24));assert(f[2],f[3],f[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(f[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
assert len(ds)==3 and all(z['mdisp']==0 for z in t['bases'])
fields={x['name']:x for t in e['save_tables']if t['name']=='ENTVARS'for x in t['fields']}
for name,off in [('origin',8),('v_angle',0x74),('angles',0x50),('solid',0x10c),('effects',0x118),('target',0x1cc),('message',0x1d8),('iuser1',0x248),('iuser2',0x24c),('iuser3',0x250),('fuser1',0x258)]:assert v(fields[name]['offset'])==off
assert sum(len(t['fields'])for t in e['save_tables'])==124
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes']
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
for x in e['float_constants']:assert struct.unpack('<f',raw(v(x['address']),4))[0]==x['value']
assert [x['value']for x in e['float_constants']]==[3,1]
api={r['address']:r['name']for r in e['api_binding']['slots']}
for a,name in [('0x10222f4c','pfnPrecacheSound'),('0x10222fb8','pfnSetOrigin'),('0x10223000','pfnMessageBegin'),('0x10223004','pfnMessageEnd'),('0x10223008','pfnWriteByte'),('0x10223010','pfnWriteShort')]:assert api[a]==name
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
assert len(e['messages'])==1
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert e['messages'][0]['name']=='Timer' and e['messages'][0]['registered_size']==6 and e['messages'][0]['id_global']=='0x102266a4'
anchors={0x100aa5a0:'e95b5efeff',0x100991e0:'68d4a21c10',0x100991eb:'c3',0x1009d525:'ff5030',0x1009d52e:'5056e8abca0700',0x1009d53b:'c7800c01000000000000',0x1009d548:'c7801801000080000000',0x1009d55e:'660fd64174',0x1009d568:'89417cc3',0x100a58f6:'83b94c02000001',0x100a591d:'66c787dc0000000101',0x100a5926:'8b81d8010000',0x100a5964:'c74778d0030a10',0x100a596b:'c70424cdcccc3d',0x100a59fc:'c21000',0x100a03fa:'0f2f80580200000f86b8000000',0x100a0498:'f30f5805a01e1a10',0x100a04dd:'0f2f86f00000000f869a010000',0x100a04ea:'f30f580590131a10',0x100a0500:'3b86e80000000f8c2d010000',0x100a0541:'c686dd00000000',0x100a0558:'e833800700',0x100a0571:'c7805002000001000000',0x100a060c:'0386e0000000',0x100a061a:'6a03565650',0x100a061f:'e8cc190600',0x100a062d:'c7042400000000ff5008',0x100a0642:'ff86f400000040',0x100a0650:'8986ec000000',0x100a0689:'c7042400000000ff5008',0x100a0694:'c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
u=asm('100a58f0');th=asm('100a03d0')
assert '[ebp+'not in u and '[esp+'not in u and u.count('ret    0x10')==1
assert all('[edi+'+x+']'not in u for x in ['0xf0','0xf4','0xf8','0xfc']) and '0x250'not in u and '0x258'not in u
assert u.count('call   DWORD PTR ds:0x10223008')==4 and u.count('call   DWORD PTR ds:0x10223010')==1
assert th.count('call   DWORD PTR ds:0x10223008')==8 and th.count('call   DWORD PTR ds:0x10223010')==2
assert th.count('inc    DWORD PTR [esi+0xf4]')==1 and th.count('cmp    DWORD PTR [esi+0xf4],0x3c')==2
assert th.index('mov    BYTE PTR [esi+0xdd],0x0')<th.index('call   0x10118590')<th.index('mov    DWORD PTR [eax+0x250],0x1')
assert th.index('call   DWORD PTR ds:0x10223004')<th.index('inc    DWORD PTR [esi+0xf4]')
assert th.count('call   DWORD PTR [eax+0x8]')==2 and '[esi+0xe4]'not in th
# Independently enumerate named EAT entries, including exact names and ordinals.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if target in [int(a,16)for a in e['primary']]:
  np=base+struct.unpack('<I',raw(base+ens+i*4,4))[0];name=bytearray();j=0
  while raw(np+j,1)!=b'\0':name.extend(raw(np+j,1));j+=1
  actual.append(dict(name=name.decode(),entry=hex(target),ordinal=ob+oi,name_index=i))
assert actual==e['exports'] and {(x['name'],x['entry'],x['ordinal'])for x in actual}=={('cof_survivalmode','0x100aa5a0',505),('?SurvivalThink@CCoFSurvivalMode@@QAEXXZ','0x100a03d0',314)}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==5 and {z['address'][2:]for z in notes}==set(e['primary'])=={'100aa5a0','1009d520','100991e0','100a58f0','100a03d0'}
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2169
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' \u2014 [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')

