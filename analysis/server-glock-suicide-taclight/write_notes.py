"""Rebuild local cards with all prior evidence; no global catalog writes."""
from pathlib import Path
import json,re
O=Path(__file__).resolve().parent;R=O.parents[1]
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));s=(O/'contract.md').read_text(encoding='utf8')
summaries={
'10047b70':'Разрешает точный сценарный death callback и восьмиаргументный PlaySFX; пустой clip ведёт к EndSuicide tail-call.',
'100456c0':'Завершает attachment BYTE, body/hint/animation и три attack deadlines; сохраняет native порядок callbacks и чтений.',
'10046c30':'Планирует AttachTaclight через weapon scheduler+1, отдельно блокируя три attack deadlines до свежего time+5.',
'100f3d90':'Проверяет31 hint slot, заранее отмечает новый hint и посылает локализованный ControlHint; второй ABI аргумент не используется.'}
paths=[x['path']for x in e['source_c']+e['ranges']+e['support_documents']]+[(O/'contract.md').relative_to(R).as_posix(),(O/'evidence.json').relative_to(R).as_posix()]
old={x['address']:x['evidence_paths']for x in e['prior_reviews']};out=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]{8}) — ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 out.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='weapons',summary_ru=summaries[a],confidence='high',evidence_paths=list(dict.fromkeys(old.get('0x'+a,[])+paths)),details_ru=body.strip().split('\n\n')))
assert len(out)==4
(O/'notes.json').write_text(json.dumps(dict(functions=out),ensure_ascii=False,indent=2)+'\n',encoding='utf8');print('PASS',len(out),'cards')
