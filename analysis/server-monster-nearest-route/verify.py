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

assert e['primary']==['100bc940'] and len(e['source_c'])==len(e['ranges'])==11
assert e['accounting']==dict(new_primary=['100bc940'],updated_existing=[],support_review_count=0,baseline_reviewed=2305,baseline_pending=6350)
assert names[31]=='pfnTraceLine' and names[61]=='pfnAlertMessage' and names[143]=='pfnGetPlayerAuthId'
assert raw(0x100b4aa6,5)==bytes.fromhex('b990000000')
assert raw(0x1011a800,22)==bytes.fromhex('558bec33c0837d10010f94c08945105dff25c42f2210')
for t,cls,a,col in zip(e['vtables'],['CGenericMonster','CBasePlayer'],[0x101ce36c,0x101a4da8],[0x101fef88,0x101f8a7c]):
 assert(t['class_name'],v(t['address']),v(t['col']),t['rtti_name'])==(cls,a,col,'.?AV'+cls+'@@')
 assert struct.unpack('<I',raw(a+0x1c4,4))[0]==0x100bc940
 f=struct.unpack('<5I',raw(col,20));ch=struct.unpack('<4I',raw(f[4],16));ds=struct.unpack('<'+'I'*ch[2],raw(ch[3],ch[2]*4))
 assert len(ds)==len(t['bases'])
 for d,z in zip(ds,t['bases']):
  q=struct.unpack('<6I',raw(d,24));assert(q[2],q[3],q[4])==(z['mdisp'],z['pdisp'],z['vdisp']) and raw(q[0]+8,len(z['name'])+1)==z['name'].encode()+b'\0'
assert all(x['slot']=='0x1c4' and x['target']=='0x100bc940'for x in e['route_binding'])
fields={t['name']:{f['name']:f for f in t['fields']}for t in e['save_tables']}
assert sum(len(t['fields'])for t in e['save_tables'])==178
for tab,name,off,ty in [('MONSTER','m_vecMoveGoal',0x2c4,8),('MONSTER','m_afCapability',0x304,10),('ENTVARS','view_ofs',0x178,7),('ENTVARS','origin',8,8),('ENTVARS','classname',0,1)]:
 f=fields[tab][name];assert(v(f['offset']),f['type_id'],f['count'])==(off,ty,1)
assert not any(v(f['offset'])==0x20c for f in fields['ENTVARS'].values())
assert [(v(x['address']),x['size'],x['value'])for x in e['float_constants']]==[(0x101a1370,4,0.0),(0x101a1390,4,1.0),(0x101a5e20,4,784.0),(0x101a1e48,8,0.5)]
for x in e['float_constants']:assert struct.unpack('<d'if x['size']==8 else'<f',raw(v(x['address']),x['size']))[0]==x['value']
for a,s in [(0x101d4fcc,'Graph not ready for BuildNearestRoute!\n'),(0x101d4ff4,'BuildNearestRoute() - %s has no nearest node!\n')]:assert raw(a,len(s)+1)==s.encode()+b'\0'
assert len(e['graph_globals'])==5
for z in e['graph_globals']:
 assert z['file_backed']is False and z['loader_zero_fill']is True and z['runtime_stability_not_proven']is True
 sec=[s for s in sections if s[1]==v(z['section_rva'])];assert len(sec)==1
 vs,rva,sz,off=sec[0];delta=v(z['address'])-base-rva
 assert(delta,sz,vs)==(z['delta'],z['raw_size'],z['virtual_size']) and sz<=delta and delta+z['size']<=vs
anchors={0x100bc95a:'9ff6c4447a0d',0x100bc96d:'0f5ac8',0x100bc975:'f20f590d481e1a10',0x100bc980:'660f2fc17609',0x100bc986:'660f5ac1',0x100bc98f:'833db038221000',0x100bc99c:'833db438221000',0x100bc9d0:'83feff752c',0x100bca41:'a17859221003c799f7f9',0x100bca51:'6bf258',0x100bca5e:'8d4201a3785922100335bc382210',0x100bcaa4:'f30f58caf30f58c80f5ac1',0x100bcab2:'660f2ec87706f20f51c0',0x100bcaca:'0f2f4d200f8688000000',0x100bcad9:'0f2fc1767e',0x100bcb46:'9ff6c4447a10',0x100bcb4c:'6a006a40568bcbe868000000',0x100bcb58:'85c0751a',0x100bcb5c:'8b0dc8382210473bf90f8cd6feffff',0x100bcb76:'f30f7e06660fd683c40200008b46088983cc020000',0x100bc9fe:'c22000',0x100bcb73:'c22000',0x100bcb96:'c22000',0x100bcbb1:'c22000',0x100ce867:'f6d98bd70fbef1',0x100c1ab0:'c7814402000000000000c781bc02000000000000c3'}
for a,q in anchors.items():assert raw(a,len(bytes.fromhex(q)))==bytes.fromhex(q),hex(a)
asm=(O/'100bc940-0.asm').read_text(encoding='utf8')
assert asm.count('ret    0x20')==4
assert asm.index('call   0x100cd530')<asm.index('call   0x100cde50')<asm.index('cmp    esi,0xffffffff')<asm.index('call   0x100ce830')<asm.index('call   0x1011a800')<asm.index('call   0x100bcbc0')<asm.index('QWORD PTR [ebx+0x2c4]')
assert 'DWORD PTR [ebx+0x304]'not in asm and 'call   DWORD PTR ['not in asm
# Recompute every LE32 reference, including unaligned byte occurrences.
actual=[]
for i in range(n):
 at=nt+24+os+i*40;name=b[at:at+8].rstrip(b'\0').decode();vs,rva,sz,off=sections[i]
 if name not in('.rdata','.data'):continue
 data=b[off:off+sz];pos=0
 while True:
  pos=data.find(struct.pack('<I',0x100bc940),pos)
  if pos<0:break
  actual.append(dict(target='0x100bc940',address=hex(base+rva+pos),section=name));pos+=1
assert actual==e['data_refs'] and len(actual)==82 and e['direct_edges']['matches']==[] and e['exports']==[]
erv=struct.unpack_from('<I',b,nt+24+96)[0];ex=struct.unpack('<IIHHIIIIIII',raw(base+erv,40));ob,nf,nn,funcs,ens,ords=ex[5:]
for i in range(nn):
 oi=struct.unpack('<H',raw(base+ords+i*2,2))[0];assert base+struct.unpack('<I',raw(base+funcs+oi*4,4))[0]!=0x100bc940
notes=json.loads((O/'notes.json').read_text(encoding='utf8'))['functions'];contract=(O/'contract.md').read_text(encoding='utf8')
assert len(notes)==1 and notes[0]['address']=='0x100bc940'
assert json.loads((ROOT/e['baseline_report']['path']).read_text(encoding='utf8'))['after_reviewed']==2305
frozen=json.loads((ROOT/e['pending_baseline']['path']).read_text(encoding='utf8'));assert frozen['pending_checks']==e['pending_checks'] and frozen['accounting']==e['accounting']
assert all('[REVIEW'not in x['block']for x in e['pending_checks'])
for z in notes:
 body=re.search(r'^## '+re.escape(z['address'])+r' — [^\n]+\n\n(.*?)(?=^## |\Z)',contract,re.M|re.S)[1].strip().split('\n\n');assert body==z['details_ru']
 for f in z['evidence_paths']:assert(ROOT/f).is_file(),f
assert h(Path(e['binary']).read_bytes())==e['sha256']
print('PASS',len(e['source_c']),'C',len(e['ranges']),'ASM',rows,'byte rows',len(e['raw']),'raw',sum(len(t['fields'])for t in e['save_tables']),'descriptors',len(notes),'cards')

