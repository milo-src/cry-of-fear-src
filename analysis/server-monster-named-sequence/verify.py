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

# Native constraints independent from the capture parser and textual contract.
assert e['primary']==['100c20c0','100b0a40','10014b30']
expected=[('CGenericMonster',0x101ce36c,0x101fef88,'.?AVCGenericMonster@@',0x100b0a40),('CBasePlayer',0x101a4da8,0x101f8a7c,'.?AVCBasePlayer@@',0x10014b30),('CFlier',0x101afb7c,0x101fa5b8,'.?AVCFlier@@',0x10041cb0)]
assert len(e['vtables'])==3
for t,(cls,a,col,name,target)in zip(e['vtables'],expected):
 assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==(cls,a,col,name)
 assert struct.unpack('<I',raw(a+0x1c0,4))[0]==target
 f=struct.unpack('<5I',raw(col,20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off,ty in [('classname',0,1),('yaw_speed',0xb0,0),('sequence',0x12c,10),('frame',0x134,0),('animtime',0x138,15),('framerate',0x13c,0)]:
 f=fields['ENTVARS'][name];assert(v(f['offset']),f['type_id'],f['count'])==(off,ty,1)
for name,off in [('m_flFrameRate',0xec),('m_flGroundSpeed',0xf0),('m_flLastEventCheck',0xf4),('m_fSequenceFinished',0xf8),('m_fSequenceLoops',0xfc)]:assert v(fields['ANIMATING'][name]['offset'])==off
assert sum(len(t['fields'])for t in e['save_tables'])==129
assert not any(v(x['offset'])==0x20c for x in fields['ENTVARS'].values())
assert 'pContainingEntity' in (ROOT/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
literal=b'%s has no sequence named:%f\n\0';assert raw(0x101a988c,len(literal))==literal
api={r['address']:r['name']for r in e['api_binding']['slots']}
assert names[143]=='pfnGetPlayerAuthId' and api['0x10223070']=='pfnGetModelPtr' and api['0x1022303c']=='pfnAlertMessage'
assert names[61]=='pfnAlertMessage' and names[74]=='pfnGetModelPtr'
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes'] and not e['messages']
anchors={0x100c20c4:'ff75088bf1e8e2c8f4ff',0x100c20ce:'8b4e0483f8ff7e3a',0x100c20d6:'39812c010000750983befc00000000750d',0x100c20e7:'c78134010000000000008b4e04',0x100c20f4:'89812c0100008bcee8dfc8f4ff8b068bceff90c0010000',0x100c210d:'c20400',0x100c2110:'a188312210ff75088b8098000000030150688c981a106a02ff153c302210',0x100c212e:'8b460483c410c7802c010000000000005e5dc20400',0x100b0a40:'8b4104c780b00000000000b442c3',0x10014b30:'c20000',0x1000f537:'85db750533c05b5dc3',0x1000f54c:'39b3a40000007e1f',0x1000f558:'e85ec71600',0x1000f575:'83c8ff',0x10041cbb:'f7d81bc083e08805b4000000660f6ec0'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
assert struct.unpack('<f',raw(0x100b0a49,4))[0]==90.0
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100c20c0')
assert a.count('ret    0x4')==2 and a.count('call   0x1000e9b0')==1 and a.count('call   0x1000e9e0')==1 and a.count('call   DWORD PTR [eax+0x1c0]')==1
assert a.index('call   0x1000e9b0')<a.index('jle')<a.index('[esi+0xfc]')<a.index('call   0x1000e9e0')<a.index('call   DWORD PTR [eax+0x1c0]')
assert '[esi+0x4f4]'not in a and '[esi+0x504]'not in a and '0x1000f390'not in a
assert raw(0x10014b30,3)==b'\xc2\x00\x00' and len([r for r in e['ranges']if r['entry']=='0x10014b30'])==1
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
assert e['exports']==[]
targets={int(x,16)for x in e['primary']}
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];assert base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]not in targets
assert len(e['direct_edges']['matches'])==53
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])==0x100c20c0
# Enumerate all exact LE32 data occurrences independently, including shared stub.
actual=[]
for a in e['primary']:
 for i in range(n):
  at=nt+24+os+i*40;name=b[at:at+8].rstrip(b'\0').decode();vs,rva,sz,off=sections[i]
  if name not in('.rdata','.data'):continue
  data=b[off:off+sz];pos=0
  while True:
   pos=data.find(struct.pack('<I',int(a,16)),pos)
   if pos<0:break
   actual.append(dict(target='0x'+a,address=hex(base+rva+pos),section=name));pos+=1
assert actual==e['data_refs']
assert {a:sum(x['target']=='0x'+a for x in actual)for a in e['primary']}=={'100c20c0':0,'100b0a40':1,'10014b30':48}
assert any(x['address']=='0x101ce52c'and x['target']=='0x100b0a40'for x in actual)
assert any(x['address']=='0x101a4f68'and x['target']=='0x10014b30'for x in actual)
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==3 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2261
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')



