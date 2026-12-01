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


P='10010990 10010f00 10011d00 10011d80 10010290 1000ff10 10012070'.split()
assert e['primary']==P and len(e['source_c'])==len(e['ranges'])==26
assert e['accounting']==dict(new_primary=P,updated_existing=[],support_review_count=0,baseline_reviewed=2368,baseline_pending=6287)
assert names[61]=='pfnAlertMessage' and names[57]=='pfnCVarGetFloat' and names[143]=='pfnGetPlayerAuthId'
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000')
for t,cls,a,col in zip(e['vtables'],['CPendulum','CBasePlayer'],[0x101a407c,0x101a4da8],[0x101f88dc,0x101f8a7c]):
 assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==(cls,a,col,'.?AV'+cls+'@@')
 f=struct.unpack('<5I',raw(col,20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
for slot,addr in [(4,0x10017110),(8,0x1000e1f0),(0x2c,0x100118a0),(0x5c,0x10010290),(0xd0,0x1000db80),(0xe0,0x1000e2a0),(0xe4,0x10012070),(0xe8,0x1000e2e0),(0xec,0x1000ff10)]:
 assert struct.unpack('<I',raw(0x101a407c+slot,4))[0]==addr
assert raw(0x101a407c+0x11c,10)==b'CPendulum\0'
assert struct.unpack('<I',raw(0x101a4da8+0xd0,4))[0]==0x100135b0
assert raw(0x100135b0,6)==bytes.fromhex('b801000000c3')
assert raw(0x1000db80,3)==bytes.fromhex('33c0c3')
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
assert sum(len(t['fields'])for t in e['save_tables'])==132
for name,off,ty in [('m_accel',0xdc,0),('m_distance',0xe0,0),('m_time',0xe4,15),('m_damp',0xe8,0),('m_maxSpeed',0xec,0),('m_dampSpeed',0xf0,0),('m_center',0xf4,7),('m_start',0x100,7)]:
 f=fields['PENDULUM'][name];assert(v(f['offset']),f['type_id'],f['count'],f['flags'])==(off,ty,1,0)
for name,off,ty in [('speed',0x1fc,0),('dmg',0x1e4,0),('takedamage',0x170,0),('enemy',0x194,6),('velocity',0x20,7),('avelocity',0x5c,7),('angles',0x50,7),('movedir',0x44,7),('ltime',0x100,15),('nextthink',0x104,15),('movetype',0x108,10)]:
 f=fields['ENTVARS'][name];assert(v(f['offset']),f['type_id'],f['count'])==(off,ty,1)
for name,off in [('m_pfnThink',0x78),('m_pfnTouch',0x7c),('m_pfnUse',0x80)]:assert(v(fields['BASE'][name]['offset']),fields['BASE'][name]['type_id'])==(off,11)
for x in e['float_constants']:assert struct.unpack('<d'if x['size']==8 else '<f',raw(v(x['address']),x['size']))[0]==x['value']
assert raw(0x101a1dcc,4)==struct.pack('<I',0x3dcccccd)
assert struct.unpack('<d',raw(0x101a46f0,8))[0]==.01 and struct.unpack('<d',raw(0x101a4708,8))[0]==30
assert raw(0x101a13e0,16)==struct.pack('<4I',*[0x80000000]*4)
assert raw(0x101a1f80,16)==struct.pack('<4I',*[0x7fffffff]*4)
assert [hex(x)for x in struct.unpack('<4I',raw(0x1001838c,16))]==e['should_toggle_switch']['targets']==['0x10018376','0x10018371','0x10018371','0x10018376']
z=e['mutable_vector_storage'];assert z['virtual_offset']==73524 and z['raw_size']==64512 and z['virtual_offset']>z['raw_size']
assert any(rva<=0x10222f34-base<rva+vs and 0x10222f34-base-rva==z['virtual_offset'] and sz==z['raw_size']for vs,rva,sz,off in sections)
for r in e['support_literals']+e['literals']:assert raw(v(r['address']),len(r['text'])+1)==r['text'].encode('latin1')+b'\0'
# Direct and indirect ABI/FP/order anchors, independently compared against original file bytes.
anchors={
0x10010994:'ff75108bf1e8b2790000',0x100109b4:'0f2ec89ff6c4440f8bcd000000',0x100109eb:'d95d10',0x10010a24:'f30f5e86ec000000',0x10010a35:'ff5008c74678001d0110',0x10010a9a:'ff5008c74678801d0110',
0x10010f0f:'8b7704ff90d0000000',0x10010f36:'8b860c0200003b8194010000',0x10010f44:'8b47048b800c020000898194010000',0x10010f53:'f30f7e05342f2210660fd64620',0x10010f68:'c7860801000000000000',
0x10011d23:'e8b82b0b008b4604',0x10011d30:'c780fc01000000000000',0x10011d6b:'e8202e0b0083c4105ec3',
0x10011da1:'d95dfc',0x10011daf:'0f2fc27626',0x10011dbc:'0f2fca7619',0x10011e10:'0f2fc8770c0f5705e0131a100f2fc17608',0x10011e76:'ff5008',0x10011e84:'0f2ec8c74678801d01109ff6c4440f8bd1000000',0x10011ec6:'660f2fc17679',0x10011f50:'0f2fc2770c0f5715e0131a100f2fd07608',
0x100102a0:'0f2e0570131a109f33c9f6c4440f4aca8bc1c3',0x1000ff10:'a1883122108b008981e4000000c20400',
0x10012090:'0f2fca0f8335010000',0x100120a7:'0f2ec19ff6c4440f8b1a010000',0x100120bc:'f30f59c20f5ac0f20f5905f0461a10660f5ac0',0x100120cf:'0f2fc8f30f11442414760d',0x100120f1:'5252ff5064ff7704',0x10012143:'f30f58c80f28c3f30f59c3f30f58c80f5ac1',0x10012178:'0f284424300f2ed09ff6c4447a050f28d8eb1c',0x100121a7:'f30f10542414f30f59c2f30f59daf30f59ca',
0x10011a0f:'c7868000000090090110',0x10011a22:'c7467c000f0110',0x100014b0:'8b0151c70424000000006a035151ff90e8000000c3',0x1000e2a0:'8b417885c07402ffe0c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm={a:(O/(a+'-0.asm')).read_text(encoding='utf8')for a in P}
for a in ['10010990']:assert asm[a].count('ret    0x10')==3
for a in ['10010f00','1000ff10','10012070']:assert 'ret    0x4' in asm[a]
for a in ['10011d00','10011d80','10010290']:assert 'ret\n' in asm[a] and 'ret    0x'not in asm[a]
assert '[esi+0xe4]'not in asm['10011d80'] and '[esi+0x7c]'not in asm['10012070']
assert asm['10012070'].count('call   DWORD PTR [eax+0x64]')==1
assert asm['10012070'].count('mov    esi,DWORD PTR [ecx+0x4]')==1
# Recalculate named exports and literal address occurrences, not only count saved records.
actual=[]
for a in P:
 for i in range(n):
  at=nt+24+os+i*40;name=b[at:at+8].rstrip(b'\0').decode();vs,rva,sz,off=sections[i]
  if name not in('.rdata','.data'):continue
  data=b[off:off+sz];pos=0
  while True:
   pos=data.find(struct.pack('<I',int(a,16)),pos)
   if pos<0:break
   actual.append(dict(target='0x'+a,address=hex(base+rva+pos),section=name));pos+=1
assert actual==e['data_refs'] and len(actual)==3
assert e['direct_edges']['matches']==[]
import subprocess,shutil
listing=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel','-j','.text',str(Path(e['binary']))],text=True)
assert hashlib.sha256(listing.encode()).hexdigest()==e['direct_edges']['listing_sha256']
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in P:raise AssertionError(('Unexpected direct incoming',line))
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:];actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if f'{target:08x}' not in P:continue
 nr=base+struct.unpack('<I',raw(base+ens+i*4,4))[0];name=bytearray();j=0
 while raw(nr+j,1)!=b'\0':name+=raw(nr+j,1);j+=1
 actual.append(dict(name=name.decode(),entry=hex(target),ordinal=ob+oi,name_index=i))
assert actual==e['exports'] and [(x['entry'],x['ordinal'],x['name_index'])for x in actual]==[('0x10010990',219,217),('0x10010f00',254,252),('0x10011d00',298,296),('0x10011d80',315,313)]
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert [x['address'][2:]for x in notes]==P
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2368
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru'] and z['summary_ru']==body[0]
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
