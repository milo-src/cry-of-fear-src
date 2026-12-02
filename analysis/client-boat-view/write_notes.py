from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'));old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))
refs=[q['path']for q in e['source_c']+e['ranges']+e['support_documents']]+[(P/n).relative_to(R).as_posix()for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 k='client:0x'+a;block=old[k]
 def field(label):return re.search(r'^  '+label+': (.+)$',block,re.M)[1]
 row=dict(module='client',address='0x'+a,proposed_name=field('Предлагаемое имя'),subsystem=field('Подсистема'),summary_ru=field('Назначение'),confidence=field('Уверенность'),details_ru=re.findall(r'^  Разбор: (.+)$',block,re.M),evidence_paths=list(dict.fromkeys(re.findall(r'^  Основание: (.+)$',block,re.M)+refs)))
 assert row['proposed_name']==name
 row['details_ru']+=['Pass211 bounded refinement: '+p for p in body.strip().split('\n\n')];rows.append(row)
assert len(rows)==3
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 3 scoped refinements retaining all prior paragraphs and references')
