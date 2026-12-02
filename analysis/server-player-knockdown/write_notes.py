from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path']for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix()for n in ['contract.md','evidence.json']]
prior=(P/'prior-reviews.txt').read_text(encoding='utf8')
old=re.findall(r'^  Разбор: (.+)$',prior,re.M)
assert sum(x.count('fuser1') for x in old)==5
assert sum(x.count('punchangle74') for x in old)==1
corrected=[x.replace('fuser1','fuser3').replace('punchangle74','v_angle74')for x in old]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name='CBasePlayer_PostThink'if a=='100ead70'else name,subsystem='player-knockdown',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=(corrected if a=='100ead70'else[])+parts[1:]))
assert len(rows)==2
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 1 new pain card and 1 scoped PostThink refinement; six documented field-name replacements')
