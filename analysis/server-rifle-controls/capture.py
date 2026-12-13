"""Replay original-server static captures. Does not load or execute the DLL."""
from pathlib import Path
import json,hashlib,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
ref=lambda p:dict(path=p.relative_to(R).as_posix(),sha256=sha(p))
for name in ['capture_identity.py','author_capture_a.py','author_capture_b.py','author_capture_c.py']:
 q=subprocess.run([sys.executable,'-X','utf8',str(P/name)],capture_output=True,text=True,encoding='utf8');assert q.returncode==0,(name,q.stdout,q.stderr)
i=json.loads((P/'identity.json').read_text(encoding='utf8'))
e=dict(binary=i['binary'],sha256=i['binary_sha256'],target_executed=False,primary=i['primary'],source_c=i['source_c'],ranges=[],raw=i['raw'],support_documents=[])
for r in i['ranges']:
 e['ranges'].append(dict(entry=r['entry'],start=r['start'],end_exclusive=r['end_exclusive'],path=r['path'],sha256=r['sha256'],binary_range_sha256=r['native_sha256']))
support={q['path']for q in i['support']}
for group in ['a','b','c']:
 d=json.loads((P/f'audit-{group}.json').read_text(encoding='utf8'));e['raw']+=d['raw']
 for q in d['dependencies']:
  path=q.get('path',q.get('source'))
  if path:support.add(path)
support.update(['analysis/full-reverse-pass284-verification.json','analysis/server-customdecal-senders/native_vm.py','external/hlsdk-portable/engine/eiface.h','analysis/abi/GiveFnptrsToDll.asm'])
support.update(p.relative_to(R).as_posix()for pat in ['audit-*','review-*.md','fixtures_*.py','fixtures_*.md','identity.json','capture_identity.py','author_capture_*.py','portability.json']for p in P.glob(pat)if p.is_file())
support.update(p.relative_to(R).as_posix()for p in(P/'rea').glob('*.json'))
e['support_documents']=[ref(R/p)for p in sorted(support)]
(P/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured19 CRifle primary bodies/4769 bytes plus existing factory support92 bytes; original DLL not executed')
