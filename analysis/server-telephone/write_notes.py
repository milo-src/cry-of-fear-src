from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']]+[q['path'] for q in e['ranges']]+[q['path'] for q in e['support_documents']]+[e['caller_source']['path']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 paragraphs=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='puzzle',summary_ru=paragraphs[0],confidence='high',evidence_paths=refs,details_ru=paragraphs[1:]))
assert len(rows)==12
original=json.loads((R/'analysis/server-telescope-checkbrush/notes.json').read_text(encoding='utf8'))['functions']
updates=[]
def correct(t):
 return re.sub(r'armorvalue|armortype',lambda m:('health'if m[0].lower()=='armorvalue'else'frags').capitalize()if m[0][0].isupper()else('health'if m[0].lower()=='armorvalue'else'frags'),t,flags=re.I)
for row in original:
 if row['address']not in ['0x1007d240','0x1007d380','0x1007d430','0x1007d2a0','0x1007d3c0']:continue
 copy=dict(row);copy['summary_ru']=correct(row['summary_ru']);copy['details_ru']=['PASS111 исправляет только прежние имена entvars: +164=health, +168=frags; armortype/armorvalue находятся+1bc/+1c0. Native ENTVARS descriptors закреплены в analysis/server-telephone/evidence.json. Старые contract/notes108..110 с иной подписью здесь superseded; адреса/ветви прежних доказательств не изменены.']+[correct(t)for t in row['details_ru']]
 copy['evidence_paths']=list(dict.fromkeys(row['evidence_paths']+['analysis/server-telephone/contract.md','analysis/server-telephone/evidence.json','analysis/server-telephone/prior-reviews.json']))
 updates.append(copy)
assert len(updates)==5
rows+=updates
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 12 new cards and 5 explicit field-name corrections; catalog unchanged')
