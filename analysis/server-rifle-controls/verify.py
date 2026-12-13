"""Independent PE32 mapping and static evidence checks; never executes target."""
from pathlib import Path
import json,hashlib,struct,re,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda b:hashlib.sha256(b).hexdigest()
def verify():
 e=read(P/'evidence.json');j=read(P/'identity.json');b=Path(e['binary']).read_bytes()
 digest='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
 assert e['sha256']==j['binary_sha256']==sha(b)==digest and e['target_executed'] is j['target_executed'] is False
 nt=struct.unpack_from('<I',b,60)[0];assert b[:2]==b'MZ' and b[nt:nt+4]==b'PE\0\0'
 assert struct.unpack_from('<H',b,nt+4)[0]==0x14c
 opt=nt+24;assert struct.unpack_from('<H',b,opt)[0]==0x10b
 base=struct.unpack_from('<I',b,opt+28)[0];sh=opt+struct.unpack_from('<H',b,nt+20)[0]
 secs=[struct.unpack_from('<8sIIIIIIHHI',b,sh+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for s in secs:
   d=a-base-s[2]
   if 0<=d and d+n<=s[3]:return b[s[4]+d:s[4]+d+n]
  raise AssertionError((hex(a),n))
 u32=lambda a:struct.unpack('<I',raw(a,4))[0]
 for q in e['source_c']+e['support_documents']+e['ranges']:
  assert sha((R/q['path']).read_bytes())==q['sha256'],q['path']
 assert len(e['primary'])==len(set(e['primary']))==19 and e['primary']==j['primary']
 assert len(e['source_c'])==len(e['ranges'])==len(j['ranges'])==20
 assert [x['entry'][2:]for x in e['source_c']if x['primary']]==e['primary']
 assert [x['entry']for x in e['source_c']if not x['primary']]==['0x10065db0']
 allins={};totalbytes=rows=0
 for r,t in zip(e['ranges'],j['ranges']):
  lo=int(r['start'],16);hi=int(r['end_exclusive'],16);code=raw(lo,hi-lo)
  assert code.hex()==t['native_hex'] and sha(code)==r['binary_range_sha256']==t['native_sha256']
  pos=lo;ins={};totalbytes+=hi-lo
  for line in(R/r['path']).read_text().splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s*((?:[0-9a-f]{2}(?:\s+|$))+)',line)
   if m:
    a=int(m[1],16);bc=bytes.fromhex(m[2]);assert a==pos and raw(a,len(bc))==bc;pos+=len(bc);rows+=1
   fs=line.split('\t')
   if len(fs)>=3 and re.fullmatch('[0-9a-f]{8}:',fs[0]):ins[int(fs[0][:-1],16)]=' '.join(fs[2].split())
  assert pos==hi and ins=={int(x['address'],16):x['instruction']for x in t['instructions']}
  assert not set(allins)&set(ins);allins.update(ins)
 assert totalbytes==4861 and len(allins)==1155
 for q in e['raw']:
  code=bytes.fromhex(q['bytes_hex']);assert raw(int(q['address'],16),len(code))==code
 for at,text in allins.items():
  op=raw(at,1)[0];dest=None
  if op in [0xe8,0xe9]:dest=at+5+struct.unpack('<i',raw(at+1,4))[0]
  elif op==0xeb or 0x70<=op<=0x7f:dest=at+2+struct.unpack('<b',raw(at+1,1))[0]
  elif op==0x0f and 0x80<=raw(at+1,1)[0]<=0x8f:dest=at+6+struct.unpack('<i',raw(at+2,4))[0]
  if dest is not None:
   assert text.endswith(hex(dest)),(hex(at),text,hex(dest))
   for r in e['ranges']:
    if int(r['start'],16)<=dest<int(r['end_exclusive'],16):assert dest in allins
 # Compare individual fresh REA results and old captured C/ranges.
 rea=P/'rea';assert read(rea/'verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0)
 req=read(rea/'request.json');assert req['sha256']==digest and req['target_executed'] is False
 assert req['queries']==[dict(name='procedure_info',arguments=dict(procedure='0x'+a))for a in e['primary']]
 records=read(rea/'evidence.json')['records'];assert len(records)==19
 idx=read(R/'decompiled/server/partial-pass/index.json')
 for k,a in enumerate(e['primary']):
  x=read(rea/f'{k:03d}-procedure_info.json')['structuredContent'];assert x in records and x['subject']['digest']['sha256']==digest
  assert x['operation']=='procedure_info' and x['parameters']['procedure']=='0x'+a
  assert x['provider']['id']=='ghidra' and x['provider']['version']=='12.1.4'
  q=x['normalized_result'];rr=e['ranges'][k];info=next(z for z in idx['functions']if z['address']=='0x'+a)
  assert q['entrypoint']=='0x'+a and q['body']['available'] and q['body']['contains_entry'] and not q['body']['non_contiguous']
  assert q['body']['ranges']==info['body']['ranges']==[dict(start=rr['start'],end=hex(int(rr['end_exclusive'],16)-1))]
  assert q['body']['total_bytes']==q['body']['span_bytes']==int(rr['end_exclusive'],16)-int(rr['start'],16)
  assert info['sha256']==e['source_c'][k]['sha256']
  if a=='100685c0':assert q['classification']['thunk'] and q['classification']['thunk_target']=='0x10065db0'
 # Actual class, parent slots and native export, independently mapped.
 v=0x101b7470;par=0x101a7804;col=u32(v-4);td=u32(col+12);chd=u32(col+16)
 assert (hex(col),hex(td),hex(chd))==(j['col'],j['type_descriptor'],j['chd'])
 assert struct.unpack('<3I',raw(col,12))==(0,0,0) and raw(td+8,len(b'.?AVCRifle@@\0'))==b'.?AVCRifle@@\0'
 slots=[u32(v+4*i)for i in range(118)];assert [hex(x)for x in slots]==j['slots']
 assert j['changed_slots']==[dict(offset=hex(i*4),target=hex(t),parent=hex(u32(par+4*i)))for i,t in enumerate(slots)if t!=u32(par+4*i)]
 assert len(j['changed_slots'])==17 and raw(v+472,33)==b'weapons_new/rifle/rifle_fire.wav\0'
 ba=u32(chd+12);assert u32(chd+8)==len(j['bases'])==6
 for i,q in enumerate(j['bases']):
  d=u32(ba+4*i);t,c,m,p,vd,f=struct.unpack('<IIiiiI',raw(d,24))
  assert (hex(d),hex(t),c,m,p,vd,f)==(q['descriptor'],q['type'],q['contained'],q['mdisp'],q['pdisp'],q['vdisp'],q['flags'])
  assert raw(t+8,len(q['name'])+1)==q['name'].encode()+b'\0'
 ex=base+struct.unpack_from('<I',b,opt+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(ex,40));hits=[]
 expected_exports={'?DoReload@CRifle@@QAEXXZ':(90,0x10065fe0),'?InsertBullet@CRifle@@QAEXXZ':(151,0x100664b0),'?PostZoom@CRifle@@QAEXXZ':(226,0x10066f60),'?RifleEjectBrass@CRifle@@QAEXXZ':(252,0x10067b90),'?SuicideShot@CRifle@@QAEXXZ':(310,0x10068210),'?Zoom@CRifle@@QAEXXZ':(371,0x10068520),'weapon_rifle':(833,0x100685c0)}
 for i in range(ed[7]):
  nm=base+u32(base+ed[9]+4*i);ln=0
  while raw(nm+ln,1)!=b'\0':ln+=1
  name=raw(nm,ln).decode('ascii')
  if name in expected_exports:
   oi=struct.unpack('<H',raw(base+ed[10]+2*i,2))[0];ordinal=ed[5]+oi;target=base+u32(base+ed[8]+4*oi)
   assert(ordinal,target)==expected_exports[name];hits.append(dict(name=name,ordinal=ordinal,target=hex(target)))
 assert hits==j['exports'] and len(hits)==7
 assert allins[0x10065df8]=='mov DWORD PTR [eax],0x101b7470'
 assert allins[0x100685c0]=='jmp 0x10065db0'
 assert allins[0x100685a0]=='mov eax,0x1' and allins[0x100685a5]=='ret'
 assert raw(0x101b77fc,6)==b'rifle\0'
 assert allins[0x100662b0]=='mov DWORD PTR [ecx+0x168],0xb' and allins[0x100662ce]=='ret 0x4'
 assert raw(0x100e241f,13)==bytes.fromhex('ff90800100008bb48614250000')
 for at,ty,name,offset in [(0x1021b680,12,'m_bRaised',0x106),(0x1021b690,12,'m_bWaitingToReload',0x208),(0x1021b6a0,10,'m_iWantToEjectShell',0x200),(0x1021b6b0,15,'m_flNextShellEjectTime',0x204),(0x1021b218,10,'m_iSuicideState',0x140),(0x1021b228,10,'m_iSuicideButtonsNeeded',0x144),(0x1021b238,10,'m_iSuicideButtonsPressed',0x148),(0x1021b2c8,12,'m_bRaised',0x106)]:
  t,n,o,count,flags=struct.unpack('<IIIHH',raw(at,16));assert(t,o,count,flags)==(ty,offset,1,0) and raw(n,len(name)+1)==name.encode()+b'\0'
 # Independently authored bodies must cover exactly the other16 functions.
 audited=set();points=0
 cat=(R/'decompiled/FUNCTION_CATALOG.txt').read_text(encoding='utf8')
 for group,count,size in [('a',5,1396),('b',4,1251),('c',7,1998)]:
  a=read(P/f'audit-{group}.json');assert a['binary_sha256']==digest and a['target_executed'] is False
  assert len(a['ranges'])==count and sum(r['bytes']for r in a['ranges'])==size
  for r in a['ranges']:
   entry=r['entry'];assert entry not in audited;audited.add(entry)
   lo=int(entry,16);hi=int(r['end_exclusive'],16);assert raw(lo,hi-lo).hex()==r['native_hex'] and sha(raw(lo,hi-lo))==r['native_sha256']
   assert sha((R/r['source']).read_bytes())==r['source_sha256']
   ri={int(x['address'],16):x['instruction']for x in r['instructions']}
   assert ri=={pc:t for pc,t in allins.items()if lo<=pc<hi}
  for q in a['dependencies']:
   path=q.get('path',q.get('source'))
   if path:assert sha((R/path).read_bytes())==q.get('sha256',q.get('source_sha256'))
   else:assert 'review'in q and q['review'].startswith('[REVIEW server:'+q['address']+']')
   for field in ['review','catalog_review']:
    if field in q:assert q[field]in cat
  for q in a.get('points',[])+a.get('semantic_points',[]):
   assert allins[int(q['address'],16)]==q.get('instruction',q.get('exact_instruction'));points+=1
 assert audited==set('0x'+a for a in e['primary'])-{'0x10066260','0x100685a0','0x100685c0'}
 for q in read(P/'portability.json')['files']:
  assert sha((R/q['portable']).read_bytes())==q['portable_sha256']
  group=Path(q['source']).name[5]
  assert q['source_sha256'] in (P/f'review-{group}.md').read_text(encoding='utf8')
 for name in ['capture_identity.py','identity.json','fixtures_identity.py','audit-identity.md']:
  assert sha((P/name).read_bytes()) in (P/'review-identity.md').read_text(encoding='utf8')
 fixtures={}
 for name in ['identity','a','b','c']:
  proc=subprocess.run([sys.executable,'-X','utf8',str(P/f'fixtures_{name}.py')],capture_output=True,text=True,encoding='utf8');assert proc.returncode==0,(name,proc.stdout,proc.stderr)
  result=json.loads(proc.stdout);assert result.get('result','PASS')=='PASS' and result['target_executed'] is False;fixtures[name]=result
 for name,expected in [('identity',(112,2140,60,60)),('a',(1372,49885,335,335)),('b',(1925,48249,290,290)),('c',(967,33062,470,470))]:
  f=fixtures[name]
  if expected is not None:assert tuple(f[k]for k in ['cases','steps','covered_instructions','total_instructions'])==expected
  else:assert f['covered_instructions']==f['total_instructions']==290
 notes=read(P/'notes.json')['functions'];assert [r['address']for r in notes]==['0x'+a for a in e['primary']]
 for r in notes:assert all((R/path).is_file()for path in r['evidence_paths'])
 required={'review-a.md','review-b.md','review-c.md','review-identity.md','review-root.md','audit-identity.md','portability.json'}
 assert required<={Path(x['path']).name for x in e['support_documents']}
 return dict(result='PASS',target_executed=False,primary_bodies=19,new_reviewed=19,existing_source_c=19,support_source_c=1,new_c=0,primary_bytes=4769,support_bytes=92,decoded_instructions=1120,support_instructions=35,assembly_byte_rows=rows,raw_records=len(e['raw']),rea_queries=19,semantic_checkpoints=points,vtable_slots=236,native_subset_fixtures=fixtures,limits='All19 primary C/native bodies read; existing Factory/Frame/Primary/Reload/Save/Restore support-only. Frame prior review is partial and full native audit remains OPEN. External fixture calls mocked. No DLL/game execution, full source reconstruction or whole-game/runtime equivalence claim.')
if __name__=='__main__':print(json.dumps(verify(),ensure_ascii=False,indent=2))
