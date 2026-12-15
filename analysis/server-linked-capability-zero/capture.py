"""Frozen pending group: exact saved 15-byte linked virtual call / return zero."""
from pathlib import Path
import sys,importlib.util,json,re
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
HELPER=ROOT/'analysis/server-stranger-player-effect/capture.py'
s=importlib.util.spec_from_file_location('pe_helper',HELPER);h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
ANCHOR=0x10077140
DEPENDENCIES=['analysis/server-pending-entity-followup/native.json','analysis/server-pending-entity-followup/contract.md','analysis/server-capability-wrappers/body_contract.md']

def initialize():
 p=h.PE();cat=ROOT/'decompiled/FUNCTION_CATALOG.txt';text=cat.read_text('utf8');done=set(re.findall(r'\[REVIEW server:(0x[0-9a-f]+)\]',text));raw=p.raw(ANCHOR,15);rows=[];allmatch=[];scanned=0
 for src in sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c')):
  scanned+=1;c=src.read_text('utf8');m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',c)
  if not m or int(m[2],16)-int(m[1],16)!=14:continue
  a=int(m[1],16)
  if p.raw(a,15)!=raw:continue
  allmatch.append(hex(a))
  if hex(a) in done:continue
  rows.append(dict(entry=hex(a),source=src.relative_to(ROOT).as_posix(),source_sha256=h.H(src.read_bytes())))
 assert scanned==8000 and len(allmatch)==72 and len(rows)==23
 scope=dict(selection_catalog_sha256=h.H(cat.read_bytes()),selection_catalog_review_count=len(re.findall(r'\[REVIEW ',text)),scanned_canonical_files=scanned,all_matching_entries=allmatch,anchor=hex(ANCHOR),bytes_hex=raw.hex(),functions=rows)
 (OUT/'scope.json').write_text(json.dumps(scope,indent=2)+'\n',encoding='utf8')

def capture():
 p=h.PE();scope=json.loads((OUT/'scope.json').read_text('utf8'));raw=p.raw(ANCHOR,15);assert raw.hex()==scope['bytes_hex'];rows=[]
 for s in scope['functions']:
  src=ROOT/s['source'];assert h.H(src.read_bytes())==s['source_sha256']
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',src.read_text('utf8'));a=int(s['entry'],16)
  assert m and int(m[1],16)==a and int(m[2],16)+1==a+15 and p.raw(a,15)==raw
  body=h.disassemble(p,a,15);assert len(body['instructions'])==7;body.update(source=s['source'],source_sha256=s['source_sha256']);rows.append(body)
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 pins=[p.pin(vt-4,4,'anchor vtable locator pointer'),p.pin(col,20,'anchor complete object locator'),p.pin(td,8,'anchor type descriptor prefix'),p.pin(td+8,len(p.z(td+8))+1,'anchor RTTI '+p.z(td+8)),p.pin(vt+0x40,4,'CSubtitleChange slot40 points to10077140')]
 assert p.u(vt+0x40)==ANCHOR
 return dict(binary=h.BINARY.as_posix(),binary_sha256=h.EXPECTED,target_executed=False,helper_sha256=h.H(HELPER.read_bytes()),scope_sha256=h.H((OUT/'scope.json').read_bytes()),dependency_hashes={s:h.H((ROOT/s).read_bytes())for s in DEPENDENCIES},ranges=rows,pins=pins,primary_count=len(rows),primary_bytes=sum(r['bytes']for r in rows),primary_instructions=sum(len(r['instructions'])for r in rows),new_callback_target_bodies=0,limitations=['Complete local wrappers, not indirect callback target implementations.','Only anchor owner identity proven here; matching bytes do not imply shared class ownership.','No original DLL execution or instruction interpreter fixtures.'])

if __name__=='__main__':
 if '--initialize' in sys.argv:
  assert not (OUT/'scope.json').exists();initialize()
 result=capture();dest=OUT/'native.json'
 if '--verify' in sys.argv:
  assert result==json.loads(dest.read_text('utf8'));print('23 linked-callback zero wrappers exact replay PASS')
 else:
  dest.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
  print(json.dumps({k:result[k]for k in ['primary_count','primary_bytes','primary_instructions']},indent=2))
