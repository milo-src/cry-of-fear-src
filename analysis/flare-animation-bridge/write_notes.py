from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']]+[q['path'] for q in e['ranges']]+[q['path'] for q in e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['prior-client-review.txt','prior-spawn-review.txt']]
refs +=[q['path'] for q in e['client_support']['sources']]+[q['path'] for q in e['client_support']['ranges']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 paragraphs=body.strip().split('\n\n')
 rows.append(dict(module='client' if a=='1004c6c0' else 'server',address='0x'+a,proposed_name=name,subsystem='studio-events' if a=='1004c6c0' else 'weapons',summary_ru=paragraphs[0],confidence='high',evidence_paths=refs,details_ru=paragraphs[1:]))
old=(P/'prior-client-review.txt').read_text(encoding='utf8')
client=next(q for q in rows if q['module']=='client')
client['details_ru'] += re.findall(r'^  Разбор: (.+)$',old,re.M)
assert len(rows)==4
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 4 candidate cards; catalog unchanged')
