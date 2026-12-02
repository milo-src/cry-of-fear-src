from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']]+[q['path'] for q in e['ranges']]+[q['path'] for q in e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 paragraphs=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='puzzle',summary_ru=paragraphs[0],confidence='high',evidence_paths=refs,details_ru=paragraphs[1:]))
assert len(rows)==12
old=json.loads((R/e['corrections']['superseded_notes_path']).read_text(encoding='utf8'))['functions']
for row in old:
 if row['module']+':'+row['address']not in e['corrections']['keys']:continue
 row=json.loads(json.dumps(row))
 for key in ['summary_ru','proposed_name']:
  row[key]=row[key].replace('FL_FROZEN','FL_NOTARGET')
 row['details_ru']=[s.replace('FL_FROZEN','FL_NOTARGET') for s in row['details_ru']]
 row['details_ru'].insert(0,'Уточнение pass103: OR flags,80h означает FL_NOTARGET, а не FL_FROZEN (1000h). Старый контракт сохранён как исторический снимок; использовать эту исправленную карточку. Значения native масок и получатели P/Q не изменились.')
 row['evidence_paths']=list(dict.fromkeys(row['evidence_paths']+[(P/'contract.md').relative_to(R).as_posix(),(P/'evidence.json').relative_to(R).as_posix()]))
 rows.append(row)
assert len(rows)==14
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 12 new candidate cards + 2 flag corrections; catalog unchanged')
