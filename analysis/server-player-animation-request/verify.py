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



# Independent primary ABI/field/model binding checks.
assert e['primary']==['100ea240'] and len(e['vtables'])==1
vt=e['vtables'][0];assert(vt['class_name'],vt['address'],vt['col'],vt['rtti_name'])==('CBasePlayer','0x101a4da8','0x101f8a7c','.?AVCBasePlayer@@')
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
for name,off in [('sequence',0x12c),('frame',0x134),('animtime',0x138),('framerate',0x13c)]:assert v(fields['ENTVARS'][name]['offset'])==off
assert v(fields['ITEM']['m_pPlayer']['offset'])==0x160
for name,off in [('m_flFrameRate',0xec),('m_flGroundSpeed',0xf0),('m_flLastEventCheck',0xf4),('m_fSequenceFinished',0xf8),('m_fSequenceLoops',0xfc)]:assert v(fields['ANIMATING'][name]['offset'])==off
assert sum(len(t['fields'])for t in e['save_tables'])==362
assert not any(v(x['offset'])in [0x130,0x20c]for x in fields['ENTVARS'].values())
progdefs=(ROOT/'external/hlsdk-portable/engine/progdefs.h').read_text(encoding='utf8')
assert re.search(r'int\s+sequence;.*?int\s+gaitsequence;.*?float\s+frame;',progdefs,re.S) and 'pContainingEntity' in progdefs
assert v(fields['ENTVARS']['frame']['offset'])-v(fields['ENTVARS']['sequence']['offset'])==8
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
assert [(v(x['address']),x['value'])for x in e['float_constants']]==[(0x101a1384,256.0),(0x101a1390,1.0)]
for x in e['float_constants']:assert struct.unpack('<f',raw(v(x['address']),4))[0]==x['value']
api={r['address']:r['name']for r in e['api_binding']['slots']};assert names[143]=='pfnGetPlayerAuthId' and api['0x10223070']=='pfnGetModelPtr'
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes'] and not e['messages']
anchors={0x100ea245:'ff7508',0x100ea251:'83ffff0f84a4000000',0x100ea25a:'8b460439b82c0100007509',0x100ea265:'83befc00000000750a',0x100ea26e:'c7803401000000000000',0x100ea278:'807d0c007432',0x100ea281:'5789b830010000',0x100ea291:'ff157030221083c40450e8f050f2ff',0x100ea2a0:'a18831221083c408d800d99e04050000',0x100ea2b0:'8b460457ffb00c020000',0x100ea2ba:'ff157030221083c40450e8c750f2ff',0x100ea2c9:'a18831221083c408d8008b4604d99ef4040000',0x100ea2dc:'39b82c010000741a',0x100ea2e4:'89b82c0100008bce8b4604c7803401000000000000',0x100ea301:'c20800',0x1000f39a:'8b450c3b81a40000007d2f',0x1000f3b7:'83f8017e18',0x1000f3bc:'48660f6ec00f5bc0f30f5e440a20',0x1000f3ca:'f30f114508d94508',0x1000f3d4:'d9ee5dc3',0x100470c1:'8b8f6001000083c4306a006854081b10e86a310a00',0x100470d6:'8b8f600100006a05e86db90a00'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=lambda a:(O/(a+'-0.asm')).read_text(encoding='utf8')
a=asm('100ea240');assert a.count('call   DWORD PTR ds:0x10223070')==2 and a.count('call   0x1000f390')==2 and a.count('call   0x1000e9b0')==1 and a.count('call   0x1000e9e0')==1
assert a.count('fadd   DWORD PTR [eax]')==2 and a.count('fstp   DWORD PTR [esi+0x504]')==1 and a.count('fstp   DWORD PTR [esi+0x4f4]')==1
assert a.index('call   0x1000e9b0')<a.index('[esi+0xfc]')<a.index('[ebp+0xc]')<a.index('[eax+0x130]')<a.index('[esi+0x504]')<a.index('[esi+0x4f4]')<a.index('call   0x1000e9e0')
assert 'DWORD PTR [ebp+0xc]'not in a and '[ebp+0x10]'not in a
assert 'call   0x10017780'not in a and '[esi+0x398]'not in a
assert e['caller_binding']['label']=='pistol_shoot' and raw(0x101b0854,13)==b'pistol_shoot\0'
assert e['caller_binding']['arguments']==['pistol_shoot',0] and e['caller_binding']['then_selector_request']==5
assert len([r for r in e['ranges']if r.get('scope')])==1
# Export absence and every direct edge independently mapped to original bytes.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
assert e['exports']==[] and e['data_refs']==[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0];assert target!=0x100ea240
assert len(e['direct_edges']['matches'])==63
for x in e['direct_edges']['matches']:
 q=raw(v(x['address']),5);assert q==bytes.fromhex(x['bytes_hex']) and(v(x['address'])+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(x['target'])==0x100ea240
assert any(x['address']=='0x100470d1'for x in e['direct_edges']['matches'])
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==1 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==e['primary'] and not e['accounting']['updated_existing']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2245
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
