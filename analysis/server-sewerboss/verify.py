"""Verify PASS289 static evidence. No game execution. Replays are stdout-only.
Requires this packet in the repository and the pinned original server DLL.
"""
from pathlib import Path
import argparse,hashlib,json,os,re,struct,subprocess,sys
sys.dont_write_bytecode=True
P=Path(__file__).resolve().parent;R=P.parents[1]
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
J=lambda p:json.loads(p.read_text('utf8'))
SHA='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'

def require(ok,msg):
 if not ok:raise ValueError(msg)

def snapshot():return {p.relative_to(P).as_posix():(H(p),p.stat().st_mtime_ns,p.stat().st_size)for p in P.rglob('*')if p.is_file()and '__pycache__'not in p.parts}

def main(replay):
 before=snapshot();manifest=J(P/'manifest.json')
 require(set(before)-{'manifest.json'}==set(manifest['files']),'Exact manifest inventory')
 for name,digest in manifest['files'].items():require(before[name][0]==digest,'Manifest hash '+name)
 captures={'a':'a_support_capture.py','b':'b_support_capture.py','c':'c_capture.py'}
 required=['contract.md','notes.json','native.json','identity.json','scope.json','rea-summary.json','capture.py','identity_capture.py','verify.py']+list(captures.values())+[g+s for g in 'abc'for s in ['_contract.md','_notes.json','_support.json','_fixtures.py','_fixtures.json','_peer.md']]
 require(set(required)<=set(before),'Missing required artifact')
 native=J(P/'native.json');b=Path(native['binary']).read_bytes();require(hashlib.sha256(b).hexdigest()==SHA,'Original DLL identity')
 nt=struct.unpack_from('<I',b,60)[0];op=nt+24;sz=struct.unpack_from('<H',b,nt+20)[0];base=struct.unpack_from('<I',b,op+28)[0]
 require(b[:2]==b'MZ'and b[nt:nt+4]==b'PE\0\0'and struct.unpack_from('<H',b,op)[0]==0x10b,'PE32 identity')
 sections=[struct.unpack_from('<8sIIII',b,op+sz+40*i)for i in range(struct.unpack_from('<H',b,nt+6)[0])]
 def raw(a,n):
  for _,vs,rva,rs,rp in sections:
   d=a-base-rva
   if 0<=d and d+n<=rs:return b[rp+d:rp+d+n]
  raise ValueError('Unmapped '+hex(a))
 rows=J(P/'scope.json')['functions'];require(len(rows)==len(native['ranges'])==18,'Raw list cardinality')
 scope={r['entry']:r for r in rows};prim={r['entry']:r for r in native['ranges']}
 require(len(scope)==len(prim)==18 and set(scope)==set(prim),'Scope cardinality')
 instructions=0
 for a,r in prim.items():
  start=int(a,16);n=r['bytes'];q=raw(start,n);require(scope[a]['bytes']==n and start+n==int(r['end_exclusive'],16)and q.hex()==r['native_hex']and hashlib.sha256(q).hexdigest()==r['native_sha256'],'Native body '+a)
  require(r['source']==scope[a]['source']and H(R/r['source'])==r['source_sha256']==scope[a]['source_sha256'],'Canonical source '+a)
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',(R/r['source']).read_text('utf8'));require(m and int(m[1],16)==start and int(m[2],16)+1==start+n,'Saved Ghidra body '+a)
  asm=subprocess.check_output(['objdump','-d','-Mintel','--insn-width=16',f'--start-address={start}',f'--stop-address={start+n}',native['binary']],text=True);pc=start;ins=[]
  for line in asm.splitlines():
   m=re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$',line)
   if m:
    at=int(m[1],16);bb=bytes.fromhex(m[2]);require(at==pc and raw(at,len(bb))==bb,'Instruction bytes');pc+=len(bb);ins.append(dict(address=hex(at),instruction=' '.join(m[3].split())))
  require(pc==start+n and ins==r['instructions'],'Full instruction array '+a);instructions+=len(ins)
 require(sum(r['bytes']for r in prim.values())==2273 and instructions==667,'Total primary bytes/instructions')
 require(native['primary_count']==18 and native['primary_bytes']==2273 and native['instructions']==instructions and native['binary_sha256']==SHA and native['target_executed']is False,'Native metadata')
 identity=J(P/'identity.json');require(len(identity['classes'])==1,'One target class');c=identity['classes'][0]
 require(c['name']=='CSewerboss'and c['vptr']=='0x101b8c28'and c['allocation_bytes']==0x370 and c['factory']=='0x1006c060','Class identity')
 require(len(c['slots'])==145 and c['vtable_slots']==145 and c['parent_vptr']=='0x101a4a3c','Vtable extent')
 overrides=[s['entry']for s in c['slots']if s['is_override']];require(len(overrides)==15 and len(set(overrides))==15 and set(overrides)|{'0x1006c060','0x1006c120','0x1006c9f0'}==set(prim),'Own-method scope closure')
 require(identity['exports']==[dict(name='monster_sewerboss',entry='0x1006c9f0',ordinal=700)],'Entity export')
 require(len(identity['skill_bindings'])==2 and {d['global_address']:d['cvar']for d in identity['skill_bindings']}=={'0x1022678c':'sk_sewerboss_health','0x10226790':'sk_sewerboss_melee'},'Skill identities')
 require(len(identity['interfunction_gaps'])==17 and all(g['only_padding']and all(b in (0x90,0xcc)for b in bytes.fromhex(g['bytes_hex']))for g in identity['interfunction_gaps']),'Bounded padding closure')
 require(len(identity['monster_descriptors'])==49 and not any(int(d['offset'],16)in (0x368,0x36c)for d in identity['monster_descriptors']),'Inherited descriptor scope')
 pins=0;deps=0
 for filename in ['identity.json']+[g+'_support.json'for g in 'abc']:
  d=J(P/filename)
  require(d.get('binary_sha256')==SHA and d.get('target_executed')is False,'Support target boundary '+filename)
  for pin in d.get('raw',[]):
   q=raw(int(pin['address'],16),pin.get('size',pin.get('bytes')));require(q.hex()==pin['bytes_hex']and hashlib.sha256(q).hexdigest()==pin['sha256'],'Raw pin '+filename+pin['address']);pins+=1
  for dep in d.get('dependencies',[]):
   name=dep.get('source',dep.get('path'));require(H(R/name)==dep.get('source_sha256',dep.get('sha256')),'Dependency '+name);deps+=1
  for r in d.get('ranges',[]):
   q=raw(int(r['entry'],16),r['bytes']);require(q.hex()==r['native_hex']and hashlib.sha256(q).hexdigest()==r['native_sha256'],'Support native range '+filename+r['entry'])
   require(H(R/r['source'])==r['source_sha256'],'Support source '+r['source'])
 summary=J(P/'rea-summary.json');require(summary['result']=='PASS'and len(summary['indexed_queries'])==18,'REA summary');seen=set()
 for row in summary['indexed_queries']:
  f=P/'rea'/row['file'];require(H(f)==row['sha256'],'REA artifact hash');j=J(f)['structuredContent'];d=j['normalized_result'];a=d['entrypoint'];require(a==row['entry']and a in prim and a not in seen,'REA unique entry');seen.add(a)
  require(j['operation']=='procedure_info'and j['subject']['digest']['sha256']==SHA and j['evidence_id']==row['evidence_id'],'REA provenance')
  require(d['length']==d['body']['total_bytes']==row['bytes']==prim[a]['bytes']and d['body']['available']and not d['body']['non_contiguous'],'REA extent')
  require(d['body']['ranges']==[dict(start=a,end=hex(int(a,16)+prim[a]['bytes']-1))],'REA ranges')
 require(J(P/'rea/verification.json')==dict(input_unchanged=True,queries_succeeded=True,target_executed=False,rea_exit_code=0),'REA completion')
 notes=J(P/'notes.json')['functions'];authors=[]
 for g in 'abc':
  authors+=J(P/(g+'_notes.json'))['functions'];peer=(P/(g+'_peer.md')).read_text('utf8');require('Result: **PASS**'in peer,'Peer result '+g)
  require(len(J(P/(g+'_notes.json'))['functions'])=={'a':8,'b':8,'c':2}[g],'Group scope count '+g)
  report=J(P/(g+'_fixtures.json'));require(report.get('result')=='PASS'and report.get('target_executed')is False,'Fixture success/target boundary '+g)
  require(report['total_instructions']=={'a':265,'b':342,'c':60}[g]and report['covered_instructions']=={'a':265,'b':337,'c':60}[g]and report['cases']>0 and report['decoded_steps']>0,'Primary fixture extent '+g)
  require(report['missing']==(['0x1006c40f','0x1006c411','0x1006c416','0x1006c417','0x1006c418']if g=='b'else []),'Explicit static-only instructions '+g)
  require([report['cases'],report['decoded_steps'],report['covered_instructions'],report['total_instructions']]==manifest['fixture_metrics'][g],'Frozen fixture metrics '+g)
  for name in [g+suffix for suffix in ['_contract.md','_notes.json','_support.json','_fixtures.py','_fixtures.json']]+[captures[g]]:require(H(P/name)in peer,'Peer hash binding '+name)
 require(notes==authors and len(notes)==18 and {n['address']for n in notes}==set(prim),'Merged note coverage')
 for n in notes:
  require(n['module']=='server'and n['subsystem']=='monsters'and prim[n['address']]['source']in n['evidence_paths'],'Note identity')
  for ref in n['evidence_paths']:require((R/ref).is_file(),'Missing note evidence '+ref)
 # Regenerate captures for identity/semantic linkage; full fixture replay is optional.
 pairs=[('capture.py','native.json'),('identity_capture.py','identity.json')]+[(captures[g],g+'_support.json')for g in 'abc']
 if replay:pairs +=[(g+'_fixtures.py',g+'_fixtures.json')for g in 'abc']
 outputs={}
 for script,expected in pairs:
  out=subprocess.check_output([sys.executable,'-B','-X','utf8',str(P/script)],cwd=R,text=True,encoding='utf8',env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'))
  actual=json.loads(out);require(actual==J(P/expected),'Replay output changed '+script);outputs[script]='PASS'
 require(snapshot()==before,'Verification altered packet content or file metadata')
 require(H(Path(native['binary']))==SHA,'Original DLL changed during verification')
 return dict(result='PASS',target_executed=False,primary_bodies=18,primary_bytes=2273,primary_instructions=instructions,raw_pins=pins,dependencies=deps,fresh_rea_bodies=18,notes=18,replays=outputs,limitations='Static saved-corpus analysis and decoded-instruction mocks only; no DLL execution or source/runtime equivalence.')

if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--replay',action='store_true');print(json.dumps(main(parser.parse_args().replay),ensure_ascii=False,indent=2))
