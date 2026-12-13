"""Read-only verification of the PASS288 saved-corpus analysis packet.
Optional replays interpret decoded instructions with mocks; never load the game DLL.
Replay requires the ordinary packet position inside this repository and the pinned
original binary path; --binary/--repo-root relocation is supported for static checks only.
"""
from pathlib import Path
import json,hashlib,struct,re,subprocess,sys,argparse,os
sys.dont_write_bytecode=True
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H=lambda q:hashlib.sha256(q).hexdigest()
def J(p):return json.loads(p.read_text('utf8'))
def check(ok,msg):
 if not ok:raise ValueError(msg)
def main(args):
 P=Path(args.packet).resolve()if args.packet else Path(__file__).resolve().parent
 R=Path(args.repo_root).resolve()if args.repo_root else next(p for p in P.parents if(p/'decompiled').is_dir())
 manifest=J(P/'manifest.json');authors={g:J(P/f'p288_{g}.json')for g in 'abc'};identity=J(P/'p288_identity.json')
 inventory={p.relative_to(P).as_posix()for p in P.rglob('*')if p.is_file()and '__pycache__'not in p.parts and p.name!='manifest.json'}
 metadata={name:((P/name).stat().st_mtime_ns,(P/name).stat().st_size)for name in inventory|{'manifest.json'}}
 check(inventory==set(manifest['files']),'Manifest must cover exact packet inventory')
 for name,digest in manifest['files'].items():check(H((P/name).read_bytes())==digest,'Packet hash mismatch '+name)
 for name in ['contract.md','notes.json','verify.py','p288_peer_a.md','p288_peer_b.md','p288_peer_c.md','p288_peer_identity.md','portability.json','prior-reviews.txt']:check(name in inventory,'Required packet file missing '+name)
 if args.replay:check(R==P.parents[1]and Path(args.binary or identity['binary']).resolve()==Path(identity['binary']).resolve(),'Replay cannot relocate repo/binary; use static verification for overrides')
 portability=J(P/'portability.json')
 for name,d in portability['files'].items():
  check(H((P/name).read_bytes())==d['portable_sha256']and H((P/d['original_path']).read_bytes())==d['author_sha256'],'Author/portable provenance '+name)
 check(portability['target_executed']is False and H((P/'prior-reviews.txt').read_bytes())==portability['prior_reviews_sha256'],'Snapshot provenance')
 b=Path(args.binary or identity['binary']).read_bytes();check(H(b)==SHA,'Original DLL mismatch');nt=struct.unpack_from('<I',b,60)[0];op=nt+24;sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,op+28)[0]
 check(b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0'and struct.unpack_from('<H',b,op)[0]==0x10b,'Not PE32')
 sections=[struct.unpack_from('<8sIIII',b,op+sz+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError('Unmapped '+hex(a))
 def u(a):return struct.unpack('<I',raw(a,4))[0]
 def z(a):
  q=b''
  while raw(a,1)!=b'\0':q+=raw(a,1);a+=1;check(len(q)<2048,'String length')
  return q.decode('ascii')
 counts=dict(primary_bodies=0,primary_bytes=0,primary_instructions=0,raw_pins=0,dependencies=0)
 prior=(P/'prior-reviews.txt').read_text('utf8');required={};prim={};groupof={}
 scope={r['entry']:r for r in J(P/'p288-scope.json')['functions']};check(len(scope)==44,'Scope cardinality')
 for g,d in list(authors.items())+[('identity',identity)]:
  check(d['binary_sha256']==SHA and d['target_executed']is False,'Author provenance '+g)
  for r in d.get('ranges',[]):
   a=int(r['entry'],16);n=r['bytes'];q=raw(a,n);check(a+n==int(r['end_exclusive'],16)and q.hex()==r['native_hex']and H(q)==r['native_sha256'],'Native range '+hex(a))
   check(r['entry']in scope and scope[r['entry']]['bytes']==n and scope[r['entry']]['group']==g,'Unexpected body '+hex(a));check(r['entry']not in prim,'Duplicate body')
   src=R/r['source'];check(H(src.read_bytes())==r['source_sha256'],'Source identity '+str(src))
   m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',src.read_text('utf8'));check(m and int(m[1],16)==a and int(m[2],16)+1==a+n,'Canonical C range')
   asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(Path(args.binary or d['binary']))],text=True);pc=a;ins=[]
   for line in asm.splitlines():
    m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
    if m:
     at=int(m[1],16);bb=bytes.fromhex(m[2]);check(at==pc and raw(at,len(bb))==bb,'Instruction byte boundary');pc+=len(bb);ins.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
   check(pc==a+n and ins==r['instructions'],'Instruction mismatch '+hex(a));prim[r['entry']]=r;groupof[r['entry']]=g
   counts['primary_bodies']+=1;counts['primary_bytes']+=n;counts['primary_instructions']+=len(ins)
  for point in d.get('semantic_points',[]):
   check(any(i['address']==point['address']and i['instruction']==point['exact_instruction']for r in d['ranges']for i in r['instructions']),'Semantic point mismatch')
  if 'branches'in d:
   expected=[dict(entry=r['entry'],address=i['address'],instruction=i['instruction'],destination=i['instruction'].split()[-1])for r in d['ranges']for i in r['instructions']if i['instruction'].startswith('j')]
   check(d['branches']==expected,'Branch inventory mismatch')
  for r in d['raw']:
   a=int(r['address'],16);n=r.get('size',r.get('bytes'));q=raw(a,n);check(q.hex()==r['bytes_hex']and H(q)==r['sha256'],'Raw pin '+hex(a));counts['raw_pins']+=1
  for dep in d['dependencies']:
   name=dep.get('source',dep.get('path'));check(H((R/name).read_bytes())==dep.get('source_sha256',dep.get('sha256')),'Dependency '+name);counts['dependencies']+=1
   review=dep.get('review',dep.get('catalog_review'))
   if review:
    key=re.match(r'\[REVIEW ([^\]]+)\]',review)[1];check(review in prior,'Missing frozen review '+key);check(key not in required or required[key]==review,'Conflicting review');required[key]=review
 check(set(prim)==set(scope)and counts['primary_bytes']==7179,'Primary scope mismatch')
 blocks=re.findall(r'^\[REVIEW ([^\]]+)\]\n.*?\[/REVIEW\]',prior,re.M|re.S);check(set(blocks)==set(required)and len(blocks)==len(required),'Frozen review count mismatch')
 check(portability['prior_review_count']==len(required),'Snapshot count mismatch')
 check(not {'server:'+a for a in prim}.intersection(required),'New primary counted as prerequisite')
 for c in identity['classes']:
  v=int(c['vptr'],16);rt=c['rtti'];col=u(v-4);sig,off,cd,td,chd=struct.unpack('<IIIII',raw(col,20))
  check((hex(col),sig,off,cd,hex(td),hex(chd))==(rt['col'],rt['signature'],rt['object_offset'],rt['constructor_displacement'],rt['type_descriptor'],rt['chd']),'COL mismatch')
  check(z(td+8)=='.?AV'+c['name']+'@@','RTTI name');hs,ha,nb,arr=struct.unpack('<IIII',raw(chd,16));check(hs==rt['hierarchy_signature']and ha==rt['hierarchy_attributes']and nb==len(c['bases'])and hex(arr)==rt['base_array'],'Hierarchy mismatch')
  for i,d in enumerate(c['bases']):
   a=u(arr+4*i);bt,co,md,pd,vd,flags=struct.unpack('<IIiiiI',raw(a,24));check((hex(a),hex(bt),z(bt+8),co,[md,pd,vd],flags)==(d['descriptor'],d['type_descriptor'],d['name'],d['contained_bases'],d['pmd'],d['attributes']),'RTTI base mismatch')
  check(len(c['slots'])==145 and int(c['vtable_end_exclusive'],16)==v+580 and z(v+580)==c['following_literal'],'Table extent')
  for slot in c['slots']:
   off=int(slot['offset'],16);a=u(v+off);p=u(int(c['parent_vptr'],16)+off);check((hex(a),hex(p),a!=p)==(slot['entry'],slot['parent_entry'],slot['is_override']),'Vtable binding')
   if a!=p:check(hex(a)in prim,'Own override outside scope')
  body=bytes.fromhex(prim[c['factory']]['native_hex']);check(struct.pack('<I',v)in body and struct.pack('<I',c['allocation_bytes'])in body,'Factory vptr/size')
 er=struct.unpack_from('<I',b,op+96)[0];_,_,_,_,_,ordinal,nf,nn,af,an,ao=struct.unpack('<IIHHIIIIIII',raw(base+er,40));ex={}
 for i in range(nn):
  name=z(base+u(base+an+4*i));oi=struct.unpack('<H',raw(base+ao+2*i,2))[0]
  if any(s in name.lower()for s in ['rcrazy','sawcrazy','sawrunner']):ex[name]=(hex(base+u(base+af+4*oi)),ordinal+oi)
 check(len(ex)==4 and ex=={e['name']:(e['entry'],e['ordinal'])for e in identity['exports']},'Export closure')
 for d in identity['monster_descriptors']:
  typ,name,off,n,flags=struct.unpack('<IIIHH',raw(int(d['address'],16),16));check((typ,z(name),hex(off),n,flags)==(d['type'],d['name'],d['offset'],d['count'],d['flags']),'Serializer field')
 check(len(identity['monster_descriptors'])==49,'Serializer count')
 producer=identity['skill_producer'];q=raw(int(producer['entry'],16),producer['bytes']);check(H(q)==producer['native_sha256']and q.hex()==producer['native_hex'],'Skill producer');check(H((R/producer['source']).read_bytes())==producer['source_sha256'],'Skill source')
 a=int(producer['entry'],16);n=producer['bytes'];asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={a}',f'--stop-address={a+n}',str(Path(args.binary or identity['binary']))],text=True)
 instruction_lines=lambda s:[l for l in s.splitlines()if re.match(r'^\s*[0-9a-f]{8}:',l)]
 check(instruction_lines(asm)==instruction_lines(producer['assembly']),'Skill producer disassembly mismatch')
 check(len(identity['skill_bindings'])==6 and len({d['global_address']for d in identity['skill_bindings']})==6,'Skill binding count')
 for d in identity['skill_bindings']:check(z(int(d['cvar_address'],16))==d['cvar']and all(s in producer['assembly']for s in d['producer_instructions']),'Skill binding')
 for gap in identity['interfunction_gaps']:
  a,e=int(gap['start'],16),int(gap['end_exclusive'],16);q=raw(a,e-a);check(q.hex()==gap['bytes_hex']and gap['only_padding']and all(x in(0xcc,0x90)for x in q),'Nonpadding gap')
 summary=J(P/'p288-rea-summary.json');check(summary['result']=='PASS'and len(summary['indexed_queries'])==44,'REA summary');rea={}
 for f in sorted((P/'rea').glob('*-procedure_info.json')):
  j=J(f)['structuredContent'];r=j['normalized_result'];a=r['entrypoint'];check(j['operation']=='procedure_info'and j['subject']['digest']['sha256']==SHA and a in prim,'REA target');check(r['length']==r['body']['total_bytes']==prim[a]['bytes']and not r['body']['non_contiguous']and r['body']['available'],'REA body');check(r['body']['ranges']==[dict(start=a,end=hex(int(prim[a]['end_exclusive'],16)-1))],'REA extent');check(a not in rea,'Duplicate REA');rea[a]=(f,j)
 check(set(rea)==set(prim),'REA coverage')
 for r in summary['indexed_queries']:
  f,j=rea[r['entry']];check(f.name==r['file']and H(f.read_bytes())==r['sha256']and j['evidence_id']==r['evidence_id'],'REA linkage')
 check(J(P/'rea/verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0),'REA completion')
 notes=J(P/'notes.json')['functions'];check(len(notes)==44 and {n['address']for n in notes}==set(prim),'Note coverage')
 originals=[]
 for g,d in portability['note_sources'].items():
  check(g in 'abc'and H((P/d['path']).read_bytes())==d['sha256'],'Author note identity');originals.extend(J(P/d['path'])['functions'])
 check(len(originals)==44 and notes==originals,'Catalog notes differ from frozen authors')
 for g in 'abc':
  peer=(P/f'p288_peer_{g}.md').read_text('utf8')
  for suffix in ['.md','.json','_capture.py','_fixtures.py','_fixtures.md']:
   name=f'p288_{g}'+suffix;check(portability['files'][name]['author_sha256']in peer,'Peer does not pin author '+name)
  check(portability['note_sources'][g]['sha256']in peer,'Peer does not pin author notes '+g)
 for n in notes:
  check(n['module']=='server'and n['subsystem']=='monsters','Note classification');check(prim[n['address']]['source']in n['evidence_paths'],'Missing canonical source')
  check('analysis/server-crazy-saw-monsters/p288_'+groupof[n['address']]+'.json'in n['evidence_paths'],'Missing group evidence')
  for ref in n['evidence_paths']:check((R/ref).is_file(),'Missing evidence '+ref)
 # Replays buffer writes and compare exact final output. No captured artifact is overwritten.
 runner=r'''import runpy,sys,json,contextlib,io,subprocess
from pathlib import Path
sys.dont_write_bytecode=True
p=Path(sys.argv[1]).resolve();directory=p.parent;writes={};children=[];replay_source=sys.argv[2]
def capture(q,text,*args,**kwargs):
 q=q.resolve();assert q.parent==directory and q.is_file(),('unexpected output',str(q));writes.setdefault(q,[]).append(text);return len(text)
Path.write_text=capture
original_check_output=subprocess.check_output
def child_output(command,*args,**kwargs):
 if isinstance(command,(list,tuple))and any(str(x).endswith('p288_c_fixtures.py')for x in command):
  child=next(str(x)for x in command if str(x).endswith('p288_c_fixtures.py'))
  text=original_check_output([sys.executable,'-B','-X','utf8','-c',replay_source,child,replay_source],text=True,encoding='utf8')
  result=json.loads(text);children.append(result);return result['stdout']if kwargs.get('text')or kwargs.get('encoding')or kwargs.get('universal_newlines')else result['stdout'].encode()
 return original_check_output(command,*args,**kwargs)
subprocess.check_output=child_output
out=io.StringIO()
with contextlib.redirect_stdout(out):runpy.run_path(str(p),run_name='__main__')
for q,versions in writes.items():
 assert q.read_text('utf8')==versions[-1],('replay differs',str(q))
 if len(versions)>1:
  assert p.name=='p288_c_capture.py'and q.name=='p288_c.json'and len(versions)==2
  first,last=map(json.loads,versions);assert first=={k:v for k,v in last.items()if k!='fixtures'}
print(json.dumps({'result':'PASS','unchanged_outputs':[q.name for q in writes],'suppressed_writes':sum(map(len,writes.values())),'child_replays':children,'stdout':out.getvalue()}))
'''
 replay={}
 if args.replay:
  for g in 'abc':
   for suffix in ['_capture.py','_fixtures.py']:
    name='p288_'+g+suffix;out=subprocess.check_output([sys.executable,'-B','-X','utf8','-c',runner,str(P/name),runner],text=True,encoding='utf8',env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'));result=json.loads(out)
    if suffix=='_fixtures.py':
     m=json.loads(result['stdout']);actual=[m['cases'],m.get('decoded_steps',m.get('decoded_instruction_steps')),m['covered_instructions'],m['total_instructions']];check(actual==manifest['fixture_metrics'][g],'Fixture metric mismatch '+g)
    replay[name]=result
  name='p288_identity_capture.py';out=subprocess.check_output([sys.executable,'-B','-X','utf8','-c',runner,str(P/name),runner],text=True,encoding='utf8',env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'));replay[name]=json.loads(out)
 check(all(H((P/name).read_bytes())==digest for name,digest in manifest['files'].items()),'Verification altered packet')
 check(all(((P/name).stat().st_mtime_ns,(P/name).stat().st_size)==value for name,value in metadata.items()),'Verification wrote to an evidence file even if content stayed equal')
 return dict(result='PASS',target_executed=False,counts=counts,prior_review_count=len(required),fresh_rea_bodies=len(rea),note_count=len(notes),replays=replay,limits='Static saved-corpus analysis and decoded-instruction mocks only; no original DLL execution or source/runtime equivalence.')
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--packet');p.add_argument('--repo-root');p.add_argument('--binary');p.add_argument('--replay',action='store_true');print(json.dumps(main(p.parse_args()),ensure_ascii=False,indent=2))
