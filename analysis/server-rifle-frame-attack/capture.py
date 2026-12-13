"""Replay bounded static evidence; target binaries are data only."""
from pathlib import Path
import json, hashlib, subprocess, sys
P=Path(__file__).resolve().parent; R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
ref=lambda p:dict(path=p.relative_to(R).as_posix(),sha256=sha(p))
e=dict(binary='D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll',sha256='751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641',target_executed=False,primary=['10066540','10067260','100678b0'],source_c=[],ranges=[],raw=[],support_documents=[])
support=set(); ranges={}
for g in 'abc':
 q=subprocess.run([sys.executable,'-X','utf8',str(P/f'author_capture_{g}.py')],capture_output=True,text=True,encoding='utf8')
 assert q.returncode==0,(g,q.stdout,q.stderr)
 d=read(P/f'audit-{g}.json');assert d['binary_sha256']==e['sha256']
 for r in d['ranges']:
  a=r['entry'];ranges[a]=r
  (P/(a[2:]+'.asm')).write_text(r['assembly'],encoding='utf8',newline='\n')
 e['raw']+=d['raw']
 for x in d['dependencies']:support.add(x.get('source',x.get('path')))
for a in e['primary']:
 r=ranges['0x'+a];e['source_c'].append(dict(entry='0x'+a,primary=True,**ref(R/r['source'])))
 e['ranges'].append(dict(entry='0x'+a,start='0x'+a,end_exclusive=r['end_exclusive'],binary_range_sha256=r['native_sha256'],**ref(P/(a+'.asm'))))
e['raw']+=read(P/'correction.json')['raw']
support.update(['decompiled/server/partial-pass/functions/0x100f5da0.c','analysis/server-glock-frame/notes.json','analysis/weapons/catalog-notes.json','analysis/full-reverse-pass285-verification.json','analysis/server-customdecal-senders/native_vm.py'])
for pat in ['audit-*','review-*.md','fixtures_*.py','fixtures_*.md','author_capture_*.py','prior-reviews.txt','correction.json','portability.json','superseded-notes.json']:
 support.update(p.relative_to(R).as_posix()for p in P.glob(pat)if p.is_file())
support.update(p.relative_to(R).as_posix()for p in (P/'rea').glob('*.json'))
e['support_documents']=[ref(R/p)for p in sorted(support)]
(P/'evidence.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Captured three full CRifle bodies,4913 bytes; getter descriptor correction; zero new credit')
