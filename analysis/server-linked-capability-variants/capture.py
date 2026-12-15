"""Read-only exact pending matches of two linked callback numeric wrappers."""
from pathlib import Path
import sys,importlib.util,json,re
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
GROUPS=[('mask2_or8',0x1001e610,28,10,2),('return16',0x1001e660,18,5,1)]

def initialize():
 p=h.PE();cat=ROOT/'decompiled/FUNCTION_CATALOG.txt';text=cat.read_text('utf8');done=set(re.findall(r'\[REVIEW server:(0x[0-9a-f]+)\]',text));groups=[]
 sources=list(sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c')));assert len(sources)==8000
 for key,anchor,size,expected_total,expected_pending in GROUPS:
  raw=p.raw(anchor,size);allmatch=[];rows=[]
  for src in sources:
   c=src.read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
   if not m or int(m[2],16)-int(m[1],16)!=size-1:continue
   a=int(m[1],16)
   if p.raw(a,size)!=raw:continue
   allmatch.append(hex(a))
   if hex(a)not in done:rows.append(dict(entry=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=h.H(src.read_bytes())))
  assert len(allmatch)==expected_total and len(rows)==expected_pending
  groups.append(dict(kind=key,anchor=hex(anchor),size=size,bytes_hex=raw.hex(),all_matching_entries=allmatch,functions=rows))
 scope=dict(selection_catalog_sha256=h.H(cat.read_bytes()),selection_catalog_review_count=len(re.findall(r'\[REVIEW ',text)),scanned_canonical_files=8000,groups=groups)
 (OUT/'scope.json').write_text(json.dumps(scope,indent=2)+'\n',encoding='utf8')

def capture():
 p=h.PE();scope=json.loads((OUT/'scope.json').read_text('utf8'));rows=[];anchors=[]
 for g in scope['groups']:
  raw=p.raw(int(g['anchor'],16),g['size']);assert raw.hex()==g['bytes_hex']
  anchor=h.disassemble(p,int(g['anchor'],16),g['size']);anchor['kind']=g['kind'];anchors.append(anchor)
  for s in g['functions']:
   src=ROOT/s['source'];assert h.H(src.read_bytes())==s['source_sha256']
   m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',src.read_text('utf8'));a=int(s['entry'],16)
   assert m and int(m[1],16)==a and int(m[2],16)+1==a+g['size'] and p.raw(a,g['size'])==raw
   body=h.disassemble(p,a,g['size']);assert len(body['instructions'])==(11 if g['kind']=='mask2_or8' else 7)
   body.update(source=s['source'],source_sha256=s['source_sha256'],kind=g['kind']);rows.append(body)
 dep=ROOT/'analysis/server-capability-wrappers/body_contract.md'
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),scope_sha256=h.H((OUT/'scope.json').read_bytes()),dependency_hashes={dep.relative_to(ROOT).as_posix():h.H(dep.read_bytes())},ranges=rows,already_reviewed_anchors=anchors,primary_count=len(rows),primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),new_callback_target_bodies=0,limitations=['Owner identities and original symbolic flag meanings not inferred from byte equality.','Previously reviewed anchors are context, not new review credit.','No original DLL execution or interpreted execution cases.'])

if __name__=='__main__':
 if '--initialize'in sys.argv:
  assert not (OUT/'scope.json').exists();initialize()
 result=capture();dest=OUT/'native.json'
 if '--verify'in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('3 linked callback variants exact replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps({k:result[k]for k in ['primary_count','primary_bytes','primary_instructions']},indent=2))
