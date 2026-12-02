from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']]+[q['path'] for q in e['ranges']]+[q['path'] for q in e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 paragraphs=body.strip().split('\n\n')
 subsystem={'100cf190':'ai','10119620':'graphics','10119330':'entity-core','1011934f':'entity-core','10119420':'movement','10119480':'entity-core'}[a]
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem=subsystem,summary_ru=paragraphs[0],confidence='high',evidence_paths=refs,details_ru=paragraphs[1:]))
assert len(rows)==6
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 6 candidate cards; catalog unchanged')
