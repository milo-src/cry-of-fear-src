from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-commentary-doorview',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['1002c240', '1002c2a0', '1002c4b0', '1002c780', '1002c7a0', '1002c850', '1002c940', '1002f020', '1002f080', '1002f0b0', '1002f0c0', '1002f0d0', '1002f170']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
prior=json.loads((P/'prior-reviews.json').read_text(encoding='utf8'))
for row in rows:
 old=prior.get(row['module']+':'+row['address'],'')
 row['evidence_paths']=list(dict.fromkeys(row['evidence_paths']+re.findall(r'^  Основание: (.+)$',old,re.M)))
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 13 server-commentary-doorview cards; inherited dependencies not recounted')
