from pathlib import Path
import json,re
P=Path(__file__).resolve().parent; R=P.parents[1]
read=lambda p:json.loads(p.read_text(encoding='utf8'))
e=read(P/'evidence.json');s=(P/'contract.md').read_text(encoding='utf8')
prior=dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',(P/'prior-reviews.txt').read_text(encoding='utf8'),re.M|re.S))
refs=[q['path']for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix()for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=[' '.join(p.splitlines())for p in body.strip().split('\n\n')]
 oldrefs=re.findall(r'^  Основание: (.+)$',prior['server:0x'+a],re.M)
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='weapons'if a!='100f5da0'else'player-movement',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(oldrefs+refs)),details_ru=parts[1:]))
assert [r['address']for r in rows]==['0x10066540','0x10067260','0x100678b0','0x100f5da0']
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Four existing REVIEW refinements; zero new address credit')
