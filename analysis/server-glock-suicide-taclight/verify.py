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

# Independent primary ABI, exact slots, export identities, scalar widths and jump destinations.
vt={t['class_name']:{v(x['offset']):v(x['target'])for x in t['slots']}for t in e['vtables']}
for off,a in [(8,0x1011f680),(0x17c,0x10047a70),(0x190,0x1011e4a0),(0x198,0x1011f5d0),(0x19c,0x1011f640)]:assert vt['CGlock'][off]==a
assert vt['CBasePlayer'][0x6c]==0x100e59f0 and vt['CBasePlayer'][0x104]==0x1000d5a0
for t in e['vtables']:
 col=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(col[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],4*ch[2]));assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  f=struct.unpack('<6I',raw(d,24));assert(f[2],f[3],f[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(f[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
fields={t['name']:{x['name']:x for x in t['fields']}for t in e['save_tables']}
assert fields['PLAYER']['m_strHintsShown']['offset']=='0x510' and fields['PLAYER']['m_strHintsShown']['count']==33
assert fields['PLAYER']['m_iFlashlightFlags']['offset']=='0x5d0'
for name,off in [('m_flNextPrimaryAttack','0x1cc'),('m_flNextSecondaryAttack','0x1d0'),('m_flNextTertiaryAttack','0x1d4'),('m_fEmptyClickTime','0x1b0')]:assert fields['WEAPON'][name]['offset']==off
for name,off in [('m_bTaclight','0x200'),('m_bWaitingToFix','0x1f8')]:assert fields['GLOCK'][name]['offset']==off and fields['GLOCK'][name]['type_id']==12
assert list(struct.unpack('<18I',raw(0x1021b140,72)))==e['type_sizes'] and e['type_sizes'][12]==4
for x in e['literals']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode('latin1')+b'\0'
assert list(struct.unpack('<8I',raw(0x100f4024,32)))==e['hint_jump_table']==[0x100f3fae,0x100f3fae,0x100f3ea7,0x100f3ed7,0x100f3efd,0x100f3f23,0x100f3f58,0x100f3f83]
expected=['txtfiles/hints.txt']+['txtfiles/languages/'+lang+'/hints.txt'for lang in ['dutch','french','german','norwegian','spanish','swedish']]
assert [x['text']for x in e['hint_paths']]==expected
for x in e['hint_paths']:assert raw(v(x['address']),len(x['text'])+1)==x['text'].encode()+b'\0'
for x in e['float_constants']:assert struct.unpack('<d'if x['size']==8 else '<f',raw(v(x['address']),x['size']))[0]==x['value']
assert [x['value']for x in e['float_constants']]==[0.25,1.0,5.0]
registry=json.loads((ROOT/e['message_registry']['path']).read_text(encoding='utf8'))
for x in e['messages']:
 m=next(m for m in registry['messages']if m['name']==x['name']);assert all(m[k]==value for k,value in x.items())
assert {(x['name'],x['id_global'],x['registered_size'])for x in e['messages']}=={('WeaponBody','0x102265f8',1),('ControlHint','0x10226674',-1),('PlaySFX','0x102266f4',-1)}
anchors={0x10047b73:'83bee401000000744b',0x10047b82:'6a01',0x10047b87:'c7806401000000000000',0x10047b99:'ff7104ff506c',0x10047ba5:'6a015183ec0c8b0154ff9004010000',0x10047bb4:'6a016a0068f4de1a10',0x10047bc2:'83c4205ec3',0x10047bc9:'ff9090010000',0x10047bf3:'5effa07c010000',0x100456fa:'c6860002000001',0x10045701:'f680d005000004',0x10045730:'c686f801000000',0x10045741:'6a00',0x10045755:'83bee401000000',0x1004576a:'74046a06eb026a07',0x100457ca:'5ec3',0x10046c65:'c704240000803fff5008',0x10046c6f:'c74678c0560410',0x10046cad:'5ec3',0x100f3dbc:'85c9',0x100f3dc7:'0f8545020000',0x100f3de7:'8db314050000',0x100f3e3d:'83ff20',0x100f3e50:'83f820',0x100f3e65:'c20800',0x100f3e79:'89bc8610050000',0x100f3e8c:'f30f2c8578ffffff',0x100f3e97:'83f807',0x100f3ea0:'ff248524400f10',0x100f4021:'c20800',0x1000d5df:'c20400',0x1011f632:'c20c00',0x1011f676:'c20800',0x1011f6a8:'c20400'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
# EAT and ordinal/name binding, decoded without relying on captured labels.
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,names,ords=ex[5:]
for x in e['exports']:
 i=x['name_index'];ordindex=struct.unpack('<H',raw(base+ords+i*2,2))[0];name=base+struct.unpack('<I',raw(base+names+i*4,4))[0]
 assert raw(name,len(x['name'])+1)==x['name'].encode()+b'\0'
 assert ob+ordindex==x['ordinal'] and base+struct.unpack('<I',raw(base+funcs+ordindex*4,4))[0]==v(x['entry'])
assert {(x['entry'],x['ordinal'])for x in e['exports']}=={('0x10047b70',305),('0x100456c0',12),('0x10046c30',198)}
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==4 and {z['address'][2:]for z in notes}==set(e['primary'])
assert e['accounting']['new_primary']==['100f3d90'] and e['accounting']['updated_existing']==['10047b70','100456c0','10046c30']
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2104
old={x['address']:x for x in e['prior_reviews']}
for x in e['pending_checks']:assert ('[REVIEW' in x['block'])==(x['entry']in old)
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n')
 assert body==z['details_ru']
 assert set(old.get(z['address'],{}).get('evidence_paths',[]))<=set(z['evidence_paths'])
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
