"""Rebuild local cards with all prior evidence; no global catalog writes."""
from pathlib import Path
import json,re
O=Path(__file__).resolve().parent;R=O.parents[1]
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));s=(O/'contract.md').read_text(encoding='utf8')
summaries={
'1008f8c0':'Фабрика CCoFCoopGameOver220bytes: reuse private data либо allocation с исходными unchecked null paths.',
'100aa220':'Экспорт cof_coopgameover: пятибайтовый tail jump к фабрике.',
'1009ca30':'Spawn map-trigger: SetOrigin, solid/effects и общий vector в v_angle, без Precache.',
'100a2320':'Coop game-over Use: снимает survival think, фильтрует fuser4==±0, пишет timers/control flags и три адресных сообщения.'}
paths=[x['path']for x in e['source_c']+e['ranges']+e['support_documents']]+[(O/'contract.md').relative_to(R).as_posix(),(O/'evidence.json').relative_to(R).as_posix()]
old={};out=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]{8}) \u2014 ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 out.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='entities',summary_ru=summaries[a],confidence='high',evidence_paths=list(dict.fromkeys(old.get('0x'+a,[])+paths)),details_ru=body.strip().split('\n\n')))
assert len(out)==4
(O/'notes.json').write_text(json.dumps(dict(functions=out),ensure_ascii=False,indent=2)+'\n',encoding='utf8');print('PASS',len(out),'cards')
