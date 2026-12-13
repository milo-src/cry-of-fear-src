"""Read-only PASS287 packet verifier. Never loads the original DLL or updates credit.
Usage: python verify.py [packet_dir_or_repo_root] [--repo-root REPO] [--binary DLL]
       [--run-fixtures] [--replay-captures]
Default packet is this script's directory; repo root is discovered by decompiled/.
All optional replays intercept artifact writes and demand exact existing content.
"""
from pathlib import Path
import argparse,hashlib,json,re,struct,subprocess,sys,os,ast
sys.dont_write_bytecode=True
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
GROUPS={'a':(7,2839,762),'b':(6,1867,464),'c':(8,1276,302),'root':(13,643,245)}
PRIOR='0x10068b50';GAP='0x1006a220'
FIXTURE_COUNTS={'a':(588,96646,757,762),'b':(977,138150,457,464),'c':(835,81243,302,302),'root':(244,4622,245,245)}
def require(ok,message):
 if not ok:raise ValueError(message)
def sha(q):return hashlib.sha256(q).hexdigest()
def readj(p):return json.loads(p.read_text(encoding='utf-8-sig'))
def address(v):return int(v,0)if isinstance(v,str)else v

def verify(args):
 here=Path(__file__).resolve().parent
 supplied=Path(args.path).resolve()if args.path else here
 if (supplied/'decompiled').is_dir():
  repo=supplied;packet=repo/'analysis/server-roofboss'
 else:
  packet=supplied;repo=Path(args.repo_root).resolve()if args.repo_root else next((p for p in [packet,*packet.parents]if(p/'decompiled').is_dir()),None)
 require(repo is not None,'Cannot locate repository root; pass --repo-root')
 if args.repo_root:repo=Path(args.repo_root).resolve()
 require(packet.is_dir(),'Packet directory missing: '+str(packet))
 def source(p):
  q=Path(p);q=q if q.is_absolute()else repo/q
  require(q.is_file(),'Missing source/evidence: '+str(q));return q
 def fixed(name):
  p=packet/name;require(p.is_file(),'Incomplete packet: missing '+name);return p
 authors={g:readj(fixed('p287_'+g+'.json'))for g in GROUPS}
 for g in GROUPS:
  for suffix in ['.md','_capture.py','_fixtures.py','_fixtures.md']:fixed('p287_'+g+suffix)
 for name in ['contract.md','notes.json','p287-scout.md','p287-candidates.json','p287-rea-summary.json','prior-reviews.txt']:fixed(name)
 # A peer report's prose is not proof by itself, but final packets must carry independent reviews.
 peers=sorted(packet.glob('p287_peer_*.md'))
 require(len(peers)>=4,'Incomplete packet: expected at least four p287_peer_*.md reports')
 prior=fixed('prior-reviews.txt').read_text(encoding='utf-8-sig')
 binary=Path(args.binary or authors['root']['binary']);b=binary.read_bytes();require(sha(b)==SHA,'Original PE SHA256 mismatch')
 require(b[:2]==b'MZ','Not MZ');nt=struct.unpack_from('<I',b,60)[0];require(b[nt:nt+4]==b'PE\0\0','Not PE')
 op=nt+24;require(struct.unpack_from('<H',b,op)[0]==0x10b,'Expected PE32')
 image=struct.unpack_from('<I',b,op+28)[0];n=struct.unpack_from('<H',b,nt+6)[0];sz=struct.unpack_from('<H',b,nt+20)[0]
 sections=[struct.unpack_from('<8sIIII',b,op+sz+40*i)for i in range(n)]
 def mapping(a,n):
  for _,vs,rva,rs,rp in sections:
   delta=a-image-rva
   if 0<=delta and delta+n<=rs:return rp+delta
  raise ValueError('Unmapped raw PE range '+hex(a)+'/'+str(n))
 def raw(a,n):o=mapping(a,n);q=b[o:o+n];require(len(q)==n,'Truncated PE range');return q
 def u(a):return struct.unpack('<I',raw(a,4))[0]
 def z(a):
  out=b''
  while raw(a,1)!=b'\0':out+=raw(a,1);a+=1;require(len(out)<4096,'Unbounded string')
  return out.decode('ascii')
 counts={'raw_pins':0,'source_checks':0,'dependency_checks':0,'review_snapshots':0}
 primary={};groupof={};instructions={};required_reviews={}
 def pin(p):
  a=address(p['address']);n=p.get('size',p.get('bytes'));q=raw(a,n)
  require(q.hex()==p['bytes_hex']and sha(q)==p['sha256'],'Raw pin mismatch '+hex(a))
  if 'file_offset'in p:require(address(p['file_offset'])==mapping(a,n),'File-offset mismatch')
  if 'rva'in p:require(address(p['rva'])==a-image,'RVA mismatch')
  counts['raw_pins']+=1
 def src(p):
  name=p.get('source',p.get('path'));expected=p.get('source_sha256',p.get('sha256'))
  require(name and expected,'Dependency has no path/hash');require(sha(source(name).read_bytes())==expected,'Source hash mismatch '+name);counts['source_checks']+=1
 def span(r,decode=True):
  a=address(r['entry']);n=r['bytes'];q=raw(a,n)
  require(address(r['end_exclusive'])==a+n,'Range endpoint mismatch '+hex(a))
  require(sha(q)==r['native_sha256'],'Native hash mismatch '+hex(a))
  if 'native_hex'in r:require(q.hex()==r['native_hex'],'Native bytes mismatch '+hex(a))
  if r.get('source'):src(r)
  if 'file_offset'in r:require(address(r['file_offset'])==mapping(a,n),'Range file-offset mismatch')
  if not decode:return
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(binary)],text=True)
  pos=a;actual=[]
  for line in asm.splitlines():
   m=re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)',line)
   if m:
    at=int(m[1],16);piece=bytes.fromhex(m[2]);require(at==pos and raw(at,len(piece))==piece,'Objdump byte boundary mismatch');pos+=len(piece)
   parts=line.split('\t')
   if len(parts)>=3 and re.fullmatch('[0-9a-f]{8}:',parts[0]):actual.append(dict(address='0x'+parts[0][:-1],instruction=' '.join(parts[2].split())))
  require(pos==a+n,'Incomplete objdump range '+hex(a));require(actual==r['instructions'],'Instruction mismatch '+hex(a))
 for g,j in authors.items():
  require(j['binary_sha256']==SHA and j['target_executed']is False,'Author target identity/exec flag '+g)
  nr,nb,ni=GROUPS[g];rs=j['ranges'];actual=(len(rs),sum(r['bytes']for r in rs),sum(len(r['instructions'])for r in rs))
  require(actual==(nr,nb,ni),'Group count mismatch '+g+': '+str(actual));instructions[g]=ni
  for r in rs:
   a=r['entry'];require(a not in primary,'Duplicate primary '+a);primary[a]=r;groupof[a]=g;span(r)
  for p in j['raw']:pin(p)
  for d in j['dependencies']:
   src(d);counts['dependency_checks']+=1;review=d.get('review',d.get('catalog_review'))
   if review:
    require(review in prior,'Missing frozen prior REVIEW snapshot '+str(d.get('address',d.get('entry'))));counts['review_snapshots']+=1
    marker=re.match(r'^\[REVIEW server:(0x[0-9a-f]+)\]',review);require(marker is not None,'Malformed REVIEW snapshot');a=marker[1]
    require(a not in required_reviews or required_reviews[a]==review,'Conflicting prior snapshots '+a);required_reviews[a]=review
  for point in j.get('semantic_points',j.get('points',[])):
   at=point['address'];text=point.get('exact_instruction',point.get('instruction'))
   require(any(p['address']==at and p['instruction']==text for r in rs for p in r['instructions']),'Semantic point not backed by primary instruction '+at)
 for g in GROUPS:
  require('prior-reviews.txt' in fixed('p287_'+g+'_capture.py').read_text('utf8'),'Capture still depends on mutable catalog: '+g)
 require('prior-reviews.txt' in fixed('p287_c_fixtures.py').read_text('utf8'),'C fixture still depends on mutable catalog')
 prior_blocks=re.findall(r'^\[REVIEW server:0x[0-9a-f]+\].*?\[/REVIEW\]',prior,re.M|re.S)
 require(len(prior_blocks)==len(required_reviews)==42 and set(prior_blocks)==set(required_reviews.values()),'prior-reviews.txt must contain exactly42 unique frozen support blocks')
 require(not(set(required_reviews)&set(primary)),'Prior snapshot incorrectly includes new primaries')
 cmeta=authors['c'].get('fixtures');require(cmeta is not None,'C final fixture metadata missing')
 for key in ['script','report']:
  q=source(cmeta[key]);expected=packet/('p287_c_fixtures.py'if key=='script'else'p287_c_fixtures.md')
  require(q.resolve()==expected.resolve()and sha(q.read_bytes())==cmeta[key+'_sha256'],'C fixture metadata path/hash mismatch: '+key)
 require(cmeta['result']=='PASS'and cmeta['target_executed']is False and (cmeta['cases'],cmeta['decoded_steps'],cmeta['covered_instructions'],cmeta['total_instructions'])==FIXTURE_COUNTS['c'],'C fixture metadata metrics mismatch')
 require(len(primary)==34 and sum(x['bytes']for x in primary.values())==6625,'Expected34 unique primaries/6625B')
 require(PRIOR not in primary and GAP not in primary,'Prior/gap improperly counted as new primary')
 scout=readj(fixed('p287-candidates.json'));require(scout['binary_sha256']==SHA and scout['new_review_credit']==0,'Scout identity or credit mismatch')
 sf={r['entry']:r for r in scout['functions']};require(len(sf)==35 and len(scout['functions'])==35,'Scout must retain35 unique saved functions')
 pending={a for a,r in sf.items()if r['status']=='PENDING'};require(pending==set(primary),'Primary set differs from scout prior-OPEN set')
 require({a for a,r in sf.items()if r['status']=='PRIOR_REVIEW'}=={PRIOR},'Prior support classification mismatch')
 for a,r in sf.items():
  span(r,False)
  if a in primary:require(r['native_sha256']==primary[a]['native_sha256']and r['source_sha256']==primary[a]['source_sha256'],'Scout/author drift '+a)
 for p in scout['raw']:pin(p)
 def descriptors(items):
  for d in items:
   t,name,off,n,flags=struct.unpack('<IIIHH',raw(address(d['address']),16))
   require((t,z(name),hex(off),n,flags)==(d['type'],d['name'],d['offset'],d['count'],d['flags']),'Descriptor mismatch '+d['address'])
 descriptors(authors['root']['descriptors']);require(len(authors['root']['descriptors'])==14,'Expected14 own descriptors')
 classes=scout['classes'];require({c['name']for c in classes}=={'CRoofBoss','CRoofBossHead','CInfoRoofBossTarget'},'Class identity mismatch')
 slots=0
 for cl in classes:
  v=address(cl['vptr']);col=u(v-4);rt=cl['rtti'];sig,off,cd,td,chd=struct.unpack('<IIIII',raw(col,20))
  require((hex(col),sig,off,cd,hex(td),hex(chd))==(rt['col'],rt['signature'],rt['object_offset'],rt['constructor_displacement'],rt['type_descriptor'],rt['chd']),'COL mismatch')
  require(z(td+8)=='.?AV'+cl['name']+'@@','RTTI type name mismatch');sig,attr,n,arr=struct.unpack('<IIII',raw(chd,16))
  require(attr==rt['hierarchy_attributes']and n==len(cl['bases'])and hex(arr)==rt['base_array'],'CHD mismatch')
  for i,d in enumerate(cl['bases']):
   q=u(arr+4*i);td,contained,md,pd,vd,flags=struct.unpack('<IIiiiI',raw(q,24))
   require((hex(q),hex(td),z(td+8),contained,[md,pd,vd],flags)==(d['descriptor'],d['type_descriptor'],d['name'],d['contained_bases'],d['pmd'],d['attributes']),'RTTI base mismatch')
  require(len(cl['slots'])==cl['vtable_slots']and address(cl['vtable_end_exclusive'])==v+4*len(cl['slots']),'Slot extent mismatch')
  require(z(address(cl['vtable_end_exclusive']))==cl['following_literal'],'Vtable end literal mismatch')
  for slot in cl['slots']:
   off=address(slot['offset']);q=u(v+off);p=u(address(cl['parent_vptr'])+off)
   require((hex(q),hex(p),q!=p)==(slot['entry'],slot['parent_entry'],slot['is_override']),'Vslot mismatch')
  slots+=len(cl['slots']);descriptors(cl['descriptors'])
  body=bytes.fromhex(primary[cl['factory']]['native_hex']);require(struct.pack('<I',v)in body and struct.pack('<I',cl['allocation_bytes'])in body,'Factory immediates mismatch')
 # Read actual export name/ordinal/address table, independent from scout text.
 er=struct.unpack_from('<I',b,op+96)[0];ed=struct.unpack('<IIHHIIIIIII',raw(image+er,40));_,_,_,_,_,ordinal,nf,nn,af,an,ao=ed
 exports={z(image+u(image+an+4*i)):(image+u(image+af+4*struct.unpack('<H',raw(image+ao+2*i,2))[0]),ordinal+struct.unpack('<H',raw(image+ao+2*i,2))[0])for i in range(nn)}
 for ex in scout['exports']:require(exports.get(ex['name'])==(address(ex['entry']),ex['ordinal']),'Export mismatch '+ex['name'])
 require(len(scout['exports'])==9,'Expected9 roofboss exports')
 gaps=scout['unindexed_candidates'];require(len(gaps)==1 and gaps[0]['entry']==GAP and gaps[0]['bytes']==103,'Unindexed103B discovery missing/changed');span(gaps[0],False)
 require(gaps[0]['source']is None and gaps[0]['catalog_record_present']is False,'Unindexed gap incorrectly promoted')
 # Fresh REA inventory must explicitly preserve both expected failures.
 rea=packet/'rea'
 if not rea.is_dir():rea=packet/'p287-rea'
 require(rea.is_dir(),'Missing REA evidence directory');summary=readj(fixed('p287-rea-summary.json'))
 require(summary['target_executed']is False and summary['new_review_credit']==0 and len(summary['indexed_queries'])==35,'REA summary counts/credit mismatch')
 successful={};errors=[]
 for p in sorted(rea.glob('*-procedure*.json')):
  outer=readj(p);texts=[json.loads(c['text'])for c in outer['content']if c['type']=='text'];require(len(texts)==1,'Ambiguous REA text payload')
  j=texts[0]
  if 'error'in j:
   err=j['error'];require(err['code']=='invalid_request'and 'No procedure exists at the requested address: ram:'+GAP in err['message'],'Unexpected REA error '+p.name)
   require(err['details']['operation']in ['procedure_info','procedure_pseudo_code'],'Unexpected failed operation');errors.append((p.name,err['details']['operation']));continue
  require(j['operation']=='procedure_info'and j['subject']['digest']['sha256']==SHA,'Unexpected successful REA operation/target')
  result=j['normalized_result'];a=result['entrypoint'];require(a in sf and a not in successful,'Unexpected/duplicate REA primary '+a)
  r=sf[a];body=result['body'];require(result['length']==r['bytes']==body['total_bytes']and body['available']and not body['non_contiguous'],'REA body extent mismatch '+a)
  require(body['ranges']==[dict(start=a,end=hex(address(r['end_exclusive'])-1))],'REA inclusive bounds mismatch '+a);successful[a]=(p,j)
 require(set(successful)==set(sf)and len(errors)==2 and {op for _,op in errors}=={'procedure_info','procedure_pseudo_code'},'Expected35 successful boundaries and exactly2 gap errors')
 for q in summary['indexed_queries']:
  p,j=successful[q['entry']];require(q['file']==p.name and q['sha256']==sha(p.read_bytes())and q['bytes']==sf[q['entry']]['bytes']and q['evidence_id']==j['evidence_id'],'REA summary stale '+q['entry'])
 notes=readj(fixed('notes.json'));ns=notes['functions'];require(len(ns)==34 and {x['address']for x in ns}==set(primary),'Notes must cover exactly34 unique primaries')
 evidence_refs=0
 for note in ns:
  a=note['address'];require(note['module']=='server','Wrong notes module');refs=note['evidence_paths'];require(refs and primary[a]['source']in refs,'Missing primary C evidence '+a)
  resolved=[]
  for ref in refs:
   p=Path(ref)
   if not p.is_absolute():p=(repo/p)if(repo/p).is_file()else(packet/p)
   require(p.is_file(),'Missing notes evidence '+ref);resolved.append(p.resolve());evidence_refs+=1
  require((packet/('p287_'+groupof[a]+'.json')).resolve()in resolved,'Missing own author JSON in notes '+a)
 # Reports are retained; execute only requested replays, always suppressing all their writes.
 replays={}
 runner=r"""import runpy,sys,json,contextlib,io
from pathlib import Path
sys.dont_write_bytecode=True
p=Path(sys.argv[1]).resolve();directory=p.parent;writes={}
def no_write(q,text,*args,**kwargs):
 q=q.resolve();assert q.parent==directory and q.is_file(),('unexpected output',str(q));writes.setdefault(q,[]).append(text);return len(text)
Path.write_text=no_write
out=io.StringIO()
with contextlib.redirect_stdout(out):runpy.run_path(str(p),run_name='__main__')
for q,versions in writes.items():
 assert q.read_text(encoding='utf8')==versions[-1],('final replay differs',str(q))
 if len(versions)>1:
  assert p.name=='p287_c_capture.py'and q.name=='p287_c.json'and len(versions)==2,('unexpected multiple writes',str(q))
  first,last=map(json.loads,versions);assert 'fixtures'not in first and 'fixtures'in last
  assert first=={k:v for k,v in last.items()if k!='fixtures'},'C intermediate evidence differs from final'
print(json.dumps({'result':'PASS','unchanged_outputs':[q.name for q in writes],'suppressed_write_count':sum(len(v)for v in writes.values()),'stdout':out.getvalue()}))
"""
 def metrics(g,output):
  if g=='b':
   m=re.search(r'PASS: (\d+) cases; (\d+) decoded instruction steps; (\d+)/(\d+) primary instructions visited',output)
   require(m is not None,'B fixture report has no metrics')
   result=dict(result='PASS',cases=int(m[1]),decoded_steps=int(m[2]),covered_instructions=int(m[3]),total_instructions=int(m[4]),static_only_addresses=re.findall(r'^- `(0x[0-9a-f]+)`',output,re.M))
  else:result=json.loads(output)
  actual=(result['cases'],result.get('decoded_steps',result.get('decoded_instruction_steps')),result['covered_instructions'],result['total_instructions'])
  require(actual==FIXTURE_COUNTS[g],'Fixture metrics changed '+g+': '+str(actual))
  require(result.get('result','PASS')=='PASS','Fixture reported failure '+g)
  if g=='a':require(result['completed_cases']==584 and result['expected_fault_cases']==4 and len(result['uncovered'])==5,'A hazards/uncovered mismatch')
  elif g=='b':require(result['static_only_addresses']==['0x10069d28','0x10069dc7','0x10069e05','0x10069e0d','0x10069e15','0x10069e1d','0x10069ed9'],'B static-only list mismatch')
  return result
 for suffix,enabled in [('_fixtures.py',args.run_fixtures),('_capture.py',args.replay_captures)]:
  if enabled:
   for g in GROUPS:
    p=packet/('p287_'+g+suffix)
    immutable={q:sha(q.read_bytes())for q in packet.iterdir()if q.is_file()}
    env=os.environ.copy();env['PYTHONDONTWRITEBYTECODE']='1'
    run=subprocess.run([sys.executable,'-B','-c',runner,str(p)],cwd=repo,text=True,capture_output=True,env=env)
    require(run.returncode==0,'Read-only replay failed '+p.name+': '+run.stderr[-2000:])
    require(all(q.is_file()and sha(q.read_bytes())==digest for q,digest in immutable.items()),'Replay mutated packet files '+p.name)
    replay=json.loads(run.stdout);output=replay.pop('stdout');replay['stdout_sha256']=sha(output.encode())
    if suffix=='_fixtures.py':replay['fixture_result']=metrics(g,output)
    else:
     try:result=json.loads(output)
     except json.JSONDecodeError:result=ast.literal_eval(output.strip())
     _,nb,ni=GROUPS[g];require(result['bytes']==nb and result['instructions']==ni,'Capture metrics changed '+g)
     replay['capture_result']=result
    replays[p.name]=replay
 return dict(result='PASS',packet=str(packet),binary_sha256=SHA,target_executed=False,new_review_credit=0,source_recovery_percentage=None,prior_open_primaries=34,primary_bytes=6625,instructions_by_group=instructions,total_instructions=sum(instructions.values()),prior_support=dict(entry=PRIOR,bytes=354,counted_new=False),unindexed=dict(entry=GAP,bytes=103,counted_new=False,rea_errors=2,identity='unresolved'),rea_successful_bounds=35,classes=3,vtables_slots_checked=slots,own_descriptors=14,notes=34,evidence_refs=evidence_refs,checks=counts,replays=replays,fixture_execution_requested=args.run_fixtures,capture_replay_requested=args.replay_captures,limits=['Static evidence/instruction checks are not game runtime equivalence.','Unindexed103B candidate has no REVIEW credit or denominator change.','Optional fixture replays use explicit external-call mocks.'])

def main():
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('path',nargs='?');parser.add_argument('--repo-root');parser.add_argument('--binary');parser.add_argument('--run-fixtures',action='store_true');parser.add_argument('--replay-captures',action='store_true');args=parser.parse_args()
 try:proof=verify(args)
 except Exception as e:print(json.dumps(dict(result='FAIL',error=type(e).__name__+': '+str(e),target_executed=False,new_review_credit=0),ensure_ascii=False));return 1
 print(json.dumps(proof,ensure_ascii=False,separators=(',',':')));return 0
if __name__=='__main__':raise SystemExit(main())
