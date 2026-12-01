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

assert e['primary']==['100bc3f0'] and len(e['source_c'])==len(e['ranges'])==5
assert e['accounting']==dict(new_primary=['100bc3f0'],updated_existing=[],support_review_count=0,baseline_reviewed=2341,baseline_pending=6314)
assert names[5]=='pfnSetSize' and names[31]=='pfnTraceLine' and names[143]=='pfnGetPlayerAuthId'
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000')
assert raw(0x1011a800,22)==bytes.fromhex('558bec33c0837d10010f94c08945105dff25c42f2210')
assert raw(0x1011a030,29)==bytes.fromhex('558becff75108b4508ff750cffb00c020000ff155c2f221083c40c5dc3')
for t,cls,a,col in zip(e['vtables'],['CGenericMonster','CBasePlayer'],[0x101ce36c,0x101a4da8],[0x101fef88,0x101f8a7c]):
 assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==(cls,a,col,'.?AV'+cls+'@@')
 assert struct.unpack('<I',raw(a+0x188,4))[0]==0x1000b2f0
 f=struct.unpack('<5I',raw(col,20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
assert all(x['slot']=='0x188' and x['target']=='0x1000b2f0'for x in e['caller_binding'])
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
assert sum(len(t['fields'])for t in e['save_tables'])==178
for tab,name,off,ty in [('ENTVARS','size',0xf4,7),('ENTVARS','origin',8,8),('ENTVARS','mins',0xdc,7),('ENTVARS','maxs',0xe8,7),('ENTVARS','frame',0x134,0),('ENTVARS','framerate',0x13c,0),('ENTVARS','deadflag',0x174,0),('BASE','m_pfnThink',0x78,11),('ANIMATING','m_fSequenceFinished',0xf8,12)]:
 f=fields[tab][name];assert(v(f['offset']),f['type_id'],f['count'])==(off,ty,1)
assert not any(v(f['offset'])==0x20c for f in fields['ENTVARS'].values())
assert [(v(x['address']),x['size'],x['value'])for x in e['float_constants']]==[(0x101a1dd8,4,0.5),(0x101a1f1c,4,100.0),(0x101a1390,4,1.0),(0x101a22c0,4,255.0)]
for x in e['float_constants']:assert struct.unpack('<f',raw(v(x['address']),4))[0]==x['value']
dispatch=e['caller_dispatch'];assert list(raw(0x1000bb88,92))==dispatch['remap'];assert [hex(x)for x in struct.unpack('<16I',raw(0x1000bb48,64))]==dispatch['targets']
assert dispatch['remap'][0x4e-1]==dispatch['remap_index']==11 and dispatch['targets'][11]==dispatch['target']=='0x1000b928'
anchors={0x100bc3f0:'558bec83e4f883ec6c568bf1',0x100bc40c:'f30f590dd81d1a10',0x100bc421:'f30f591dd81d1a10',0x100bc464:'f30f5c051c1f1a10',0x100bc567:'f30f58d10f57c9f30f58d00f5ac2',0x100bc590:'f30f59c9',0x100bc5a4:'f30f58c8',0x100bc5b2:'f30f58c80f5ac1',0x100bc5d7:'0f2fc80f87a6010000',0x100bc6a2:'0f2f442410f30f1144241c0f87d3000000',0x100bc775:'0f2f44241c770a',0x100bc77c:'b8010000005e8be55dc333c05e8be55dc3',0x1000b940:'0f2f05c0221a100f8205faffff',0x1000b957:'8b0651c74678a07a0110c704240000a041ff5008',0x1000b96b:'8b46048bcec7803c01000000000000e8710a0b00',0x1000b982:'85c07537',0x1000b9bd:'f30f1089e4000000',0x1000ba22:'5051e807e61000',0x1000ba30:'ff902c01000085c07410'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=(O/'100bc3f0-0.asm').read_text(encoding='utf8')
assert asm.count('call   0x1011a800')==4 and asm.count('call   0x1016be90')==4 and asm.count('sqrtsd')==4 and asm.count('cvtsd2ss')==4
assert asm.count('ret\n')==2 and 'ret    0x'not in asm and 'call   DWORD PTR ['not in asm
assert asm.count('mov    eax,DWORD PTR [esi+0x4]')==4 and asm.count('push   DWORD PTR [eax+0x20c]')==4
assert asm.count('movss  xmm0,DWORD PTR [eax+0x10]')==1
assert not re.search(r'\bmov\s+DWORD PTR \[esi',asm)
assert len(raw(0x100bc3f0,0x100bc78d-0x100bc3f0))==925
# Independent LE32/data and named-export absence check.
actual=[]
for i in range(n):
 at=nt+24+os+i*40;name=b[at:at+8].rstrip(b'\0').decode();vs,rva,sz,off=sections[i]
 if name not in('.rdata','.data'):continue
 data=b[off:off+sz];pos=0
 while True:
  pos=data.find(struct.pack('<I',0x100bc3f0),pos)
  if pos<0:break
  actual.append(dict(target='0x100bc3f0',address=hex(base+rva+pos),section=name));pos+=1
assert actual==e['data_refs']==[] and e['exports']==[]
assert e['direct_edges']['matches']==[dict(address='0x1000b97a',target='0x100bc3f0',mnemonic='call',bytes_hex='e8710a0b00')]
for edge in e['direct_edges']['matches']:
 a=v(edge['address']);q=raw(a,5);assert q.hex()==edge['bytes_hex'] and (a+5+struct.unpack('<i',q[1:])[0])&0xffffffff==v(edge['target'])
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];assert base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]!=0x100bc3f0
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==1 and notes[0]['address']=='0x100bc3f0'
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2341
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru'] and z['summary_ru']in contract
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')

