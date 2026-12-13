from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-state-watchers',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['10107dd0', '10108af0', '1010a930', '1010b5b0', '1010b5d0', '1010b630', '1010c9c0', '1010e9d0', '1010ea90', '1010f6b0', '1010fe50', '10110ab0', '10111240', '10112750', '10112dd0', '10115d70', '10116000', '10116010']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 18 server-state-watchers cards; inherited dependencies not recounted')
