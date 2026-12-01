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


P='1000fe60 10012520 100118a0 100107f0 10010980 10011180 10010ec0'.split()
assert e['primary']==P and len(e['source_c'])==33 and len(e['ranges'])==34
assert e['accounting']==dict(new_primary=P,updated_existing=[],support_review_count=0,baseline_reviewed=2400,baseline_pending=6255)
assert names[21]=='pfnCreateEntity' and names[63]=='pfnPvAllocEntPrivateData' and names[143]=='pfnGetPlayerAuthId'
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000')
t=e['vtables'][0];assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==('CPendulum',0x101a407c,0x101f88dc,'.?AVCPendulum@@')
f=struct.unpack('<5I',raw(v(t['col']),20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
assert len(ds)==len(t['bases'])
for d,z in zip(ds,t['bases']):
 q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
for slot,addr in [(4,0x10017110),(8,0x1000e1f0),(0x14,0x10017210),(0x2c,0x100118a0),(0x34,0x100107f0),(0x38,0x10011180),(0x3c,0x10010ec0),(0x40,0x10010980),(0xd0,0x1000db80),(0xe4,0x10012070)]:assert struct.unpack('<I',raw(0x101a407c+slot,4))[0]==addr
assert raw(0x101a4198,10)==b'CPendulum\0'
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
assert sum(len(t['fields'])for t in e['save_tables'])==132
for name,off,ty in [('m_accel',0xdc,0),('m_distance',0xe0,0),('m_time',0xe4,15),('m_damp',0xe8,0),('m_maxSpeed',0xec,0),('m_dampSpeed',0xf0,0),('m_center',0xf4,7),('m_start',0x100,7)]:
 f=fields['PENDULUM'][name];assert(v(f['offset']),f['type_id'],f['count'],f['flags'])==(off,ty,1,0)
for name,off in [('targetname',0x1d0),('classname',0),('model',0xb8),('speed',0x1fc),('origin',8),('angles',0x50),('movedir',0x44),('mins',0xdc),('maxs',0xe8),('movetype',0x108),('solid',0x10c),('spawnflags',0x1a4)]:assert v(fields['ENTVARS'][name]['offset'])==off
for name,off in [('m_pfnThink',0x78),('m_pfnTouch',0x7c),('m_pfnUse',0x80)]:assert(v(fields['BASE'][name]['offset']),fields['BASE'][name]['type_id'])==(off,11)
for x in e['float_constants']:assert struct.unpack('<d'if x['size']==8 else '<f',raw(v(x['address']),x['size']))[0]==x['value']
assert struct.unpack('<d',raw(0x101a1e48,8))[0]==.5 and struct.unpack('<d',raw(0x101a1de0,8))[0]==.001
assert raw(0x101a1f80,16)==struct.pack('<4I',*[0x7fffffff]*4)
assert e['type_sizes']==list(struct.unpack('<18I',raw(0x1021b140,72)))==[4,4,4,4,4,4,4,12,12,4,4,4,4,2,1,4,4,4]
for t in e['serializer_switches']:assert t['targets']==[hex(x)for x in struct.unpack('<18I',raw(v(t['address']),72))]
assert [v(e['serializer_switches'][0]['targets'][i])for i in [0,7,15]]==[0x1011aec7,0x1011afeb,0x1011aede]
assert [v(e['serializer_switches'][1]['targets'][i])for i in [0,7,15]]==[0x10116d70,0x10116f05,0x10116d5e]
z=e['mutable_vector_storage'];assert z['virtual_offset']==73524 and z['raw_size']==64512 and z['virtual_offset']>z['raw_size']
assert any(rva<=0x10222f34-base<rva+vs and 0x10222f34-base-rva==z['virtual_offset'] and sz==z['raw_size']for vs,rva,sz,off in sections)
for r in e['support_literals']+e['literals']:assert raw(v(r['address']),len(r['text'])+1)==r['text'].encode('latin1')+b'\0'
anchors={
0x1000fe92:'680c01000051ff1544302210',0x1000fea8:'c7007c401a10897004',0x1000feb4:'33c0897004',0x10012520:'e93bd9ffff',
0x10010980:'8b491485c974058b01ff504033c0c3',
0x10010831:'e8b6ed150083c404d99be0000000',0x100108d3:'dc0de01d1a1083c404d99be8000000',0x100108f3:'e8a8d2ffff',
0x10011910:'0f2ed19ff6c4440f8b0c010000',0x10011928:'0f2ec19ff6c4447a15',0x10011951:'0f5405801f1a10f30f58c0f30f59c9f30f5ec8',
0x10011988:'0f5ac2',0x10011996:'f20f5905481e1a10',0x100119a3:'660f5ad0',
0x100119ee:'c74678b0140010c70424cdcccc3dff5008',0x10011a0f:'c7868000000090090110',0x10011a22:'c7467c000f0110',
0x1001118b:'e8706e000085c07506',0x100111a2:'6a086890142110',0x100111a9:'8b91d0010000',0x100111c4:'e8f79b1000',0x100111d4:'e8e79b1000',
0x10010ec9:'e86270000085c07505',0x10010eda:'6a086890142110566898411a10e824611000',
0x10017220:'0f2ec19ff6c4447b17',0x10017229:'f30f5cc1f30f584158f30f114158',
0x1011b097:'b801000000',0x1011b3f1:'f30f5c8050050000',0x10116d62:'f30f5845f8',
0x1016f5ec:'8bff558bec6a00ff7508e849e4ffff59595dc3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm={a:(O/(a+'-0.asm')).read_text(encoding='utf8')for a in P}
for a in ['100107f0','10011180','10010ec0']:assert 'ret    0x4' in asm[a]
for a in ['1000fe60','100118a0','10010980']:assert 'ret\n' in asm[a] and 'ret    0x'not in asm[a]
assert asm['10012520'].count('jmp    0x1000fe60')==1
assert '[esi+0xe4]'not in asm['100118a0'] and '[esi+0xf0]'not in asm['100118a0']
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
assert actual==e['data_refs'] and len(actual)==5

import subprocess,shutil
listing=subprocess.check_output([shutil.which('objdump'),'-d','-M','intel','-j','.text',str(Path(e['binary']))],text=True)
assert hashlib.sha256(listing.encode()).hexdigest()==e['direct_edges']['listing_sha256']
actual_edges=[]
for line in listing.splitlines():
 m=re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(call|jmp)\s+0x([0-9a-f]+)',line)
 if m and m[4]in P:
  at=int(m[1],16);q=bytes.fromhex(m[2]);assert len(q)==5 and q[0]in(0xe8,0xe9) and raw(at,5)==q and at+5+struct.unpack('<i',q[1:])[0]==int(m[4],16)
  actual_edges.append(dict(address=hex(at),target='0x'+m[4],mnemonic=m[3],bytes_hex=q.hex()))
assert actual_edges==e['direct_edges']['matches'] and len(actual_edges)==1
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:];actual=[]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];target=base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]
 if f'{target:08x}' not in P:continue
 nr=base+struct.unpack('<I',raw(base+ens+i*4,4))[0];name=bytearray();j=0
 while raw(nr+j,1)!=b'\0':name+=raw(nr+j,1);j+=1
 actual.append(dict(name=name.decode(),entry=hex(target),ordinal=ob+oi,name_index=i))
assert actual==e['exports'] and [(x['entry'],x['ordinal'],x['name_index'])for x in actual]==[('0x10012520',586,585)]
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert [x['address'][2:]for x in notes]==P
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2400
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru'] and z['summary_ru']==body[0]
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')
