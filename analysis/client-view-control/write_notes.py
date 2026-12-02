from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path']for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix()for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='client',address='0x'+a,proposed_name=name,subsystem='client-view-control',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
assert len(rows)==5
old=json.loads((P/'previous-reviews.json').read_text(encoding='utf8'))['client:0x10065ef0']
row=next(r for r in rows if r['address']=='0x10065ef0')
for field,label in [('proposed_name','Предлагаемое имя'),('subsystem','Подсистема'),('summary_ru','Назначение'),('confidence','Уверенность')]:
 value=re.search(r'^  '+label+': (.+)$',old,re.M)[1]
 if field=='proposed_name':assert row[field]==value
 row[field]=value
row['details_ru']=re.findall(r'^  Разбор: (.+)$',old,re.M)+['Pass212 bounded refinement: '+p for p in [next(body for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S)if a=='10065ef0').strip()][0].split('\n\n')]
row['evidence_paths']=list(dict.fromkeys(re.findall(r'^  Основание: (.+)$',old,re.M)+row['evidence_paths']))
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 4 new cards and 1 bounded refinement preserving prior text')
