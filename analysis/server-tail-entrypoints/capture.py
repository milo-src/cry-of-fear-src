"""Read-only exact E9 entrypoint evidence; never loads or executes hl.dll.

Initial capture selects pending five-byte server bodies with reviewed targets.
Replay uses frozen scope and target REVIEW snapshots, not the mutable catalog.
"""
from pathlib import Path
import sys, importlib.util, json, re, struct
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
spec=importlib.util.spec_from_file_location('pinned_pe_helper',HELPER)
helper=importlib.util.module_from_spec(spec);spec.loader.exec_module(helper)
PE,H,disassemble=helper.PE,helper.H,helper.disassemble

def export_table(p):
 nt=struct.unpack_from('<I',p.data,60)[0]
 rva,size=struct.unpack_from('<II',p.data,nt+24+96)
 ex=p.base+rva; first=p.u(ex+16); nf=p.u(ex+20); nn=p.u(ex+24)
 funcs=p.base+p.u(ex+28);names=p.base+p.u(ex+32);ords=p.base+p.u(ex+36)
 by_ord={}
 for i in range(nn):
  oi=struct.unpack('<H',p.raw(ords+i*2,2))[0]
  by_ord.setdefault(oi,[]).append(p.z(p.base+p.u(names+i*4)))
 rows=[]
 for i in range(nf):
  frva=p.u(funcs+i*4)
  if frva:rows.append(dict(address=hex(p.base+frva),ordinal=first+i,names=by_ord.get(i,[]),forwarder=rva<=frva<rva+size))
 return dict(function_slots=nf,named_entries=nn,rows=rows)

def initialize(p):
 catalog=ROOT/'decompiled/FUNCTION_CATALOG.txt'; text=catalog.read_text('utf8')
 reviews={address:body for body,address in re.findall(r'(\[REVIEW server:(0x[0-9a-f]+)\][\s\S]*?\[/REVIEW\])',text)}
 rows=[]
 for source in sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c')):
  c=source.read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
  if not m:continue
  a,end=map(lambda s:int(s,16),m.groups())
  if end-a!=4 or hex(a) in reviews:continue
  raw=p.raw(a,5)
  if raw[0]!=0xe9:continue
  target=(a+5+struct.unpack('<i',raw[1:])[0])&0xffffffff
  if hex(target) not in reviews:continue
  rows.append(dict(entry=hex(a),target=hex(target),source=source.relative_to(ROOT).as_posix(),source_sha256=H(source.read_bytes())))
 assert len(rows)==28, len(rows)
 targets=sorted({r['target']for r in rows})
 frozen='\n\n'.join(reviews[a]for a in targets)+'\n'
 (OUT/'target_reviews.txt').write_text(frozen,encoding='utf8')
 scope=dict(selection_catalog_sha256=H(catalog.read_bytes()),selection_catalog_review_count=len(re.findall(r'\[REVIEW ',text)),scope='28 pending saved five-byte E9 bodies with previously reviewed targets; no target body re-credit',functions=rows)
 (OUT/'scope.json').write_text(json.dumps(scope,indent=2)+'\n',encoding='utf8')

def capture():
 p=PE();scope=json.loads((OUT/'scope.json').read_text('utf8'));exports=export_table(p)
 frozen=(OUT/'target_reviews.txt').read_text('utf8')
 reviews={a:body for body,a in re.findall(r'(\[REVIEW server:(0x[0-9a-f]+)\][\s\S]*?\[/REVIEW\])',frozen)}
 rows=[]
 for s in scope['functions']:
  source=ROOT/s['source'];assert H(source.read_bytes())==s['source_sha256']
  a=int(s['entry'],16);raw=p.raw(a,5);assert raw[0]==0xe9
  displacement=struct.unpack('<i',raw[1:])[0];target=(a+5+displacement)&0xffffffff
  assert hex(target)==s['target'] and s['target'] in reviews
  body=disassemble(p,a,5);assert len(body['instructions'])==1
  assert body['instructions'][0]['instruction']==f'jmp 0x{target:x}'
  ts=ROOT/f'decompiled/server/partial-pass/functions/{target:#x}.c'
  rows.append(dict(**s,body=body,signed_rel32=displacement,target_review_sha256=H(reviews[s['target']].encode('utf8')),target_source=ts.relative_to(ROOT).as_posix(),target_source_sha256=H(ts.read_bytes()),exports=[e for e in exports['rows']if e['address']==s['entry']]))
 return dict(binary=helper.BINARY.as_posix(),binary_sha256=helper.EXPECTED,target_executed=False,helper_sha256=H(HELPER.read_bytes()),scope_sha256=H((OUT/'scope.json').read_bytes()),target_reviews_sha256=H((OUT/'target_reviews.txt').read_bytes()),export_function_slots=exports['function_slots'],export_named_entries=exports['named_entries'],functions=rows,primary_count=len(rows),primary_bytes=sum(r['body']['bytes']for r in rows),primary_instructions=sum(len(r['body']['instructions'])for r in rows),new_full_target_bodies=0)

if __name__=='__main__':
 if '--initialize' in sys.argv:
  assert not (OUT/'scope.json').exists();initialize(PE())
 result=capture();dest=OUT/'native.json'
 if '--verify' in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('28 E9 entrypoints exact read-only capture replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
  print(json.dumps({k:result[k]for k in ['primary_count','primary_bytes','primary_instructions','new_full_target_bodies']},indent=2))
