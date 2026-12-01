"""Rebuild local cards with all prior evidence; no global catalog writes."""
from pathlib import Path
import json,re
O=Path(__file__).resolve().parent;R=O.parents[1]
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));s=(O/'contract.md').read_text(encoding='utf8')
summaries={
'100aa5a0':'Экспорт cof_survivalmode: точный пятибайтовый хвостовой переход к фабрике private data.',
'1009d520':'Spawn survival: precache, SetOrigin, solid/effects и копирование v_angle.',
'100991e0':'Precache survival_timeplus.wav с возвратом engine index.',
'100a58f0':'Use survival: gate iuser2==1, частичная инициализация таймера и адресные Timer start сообщения.',
'100a03d0':'SurvivalThink: strict clock gates, счётчики, Timer broadcast, completion latch и callbacks.'}
paths=[x['path']for x in e['source_c']+e['ranges']+e['support_documents']]+[(O/'contract.md').relative_to(R).as_posix(),(O/'evidence.json').relative_to(R).as_posix()]
old={};out=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]{8}) \u2014 ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 out.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='entities',summary_ru=summaries[a],confidence='high',evidence_paths=list(dict.fromkeys(old.get('0x'+a,[])+paths)),details_ru=body.strip().split('\n\n')))
assert len(out)==5
(O/'notes.json').write_text(json.dumps(dict(functions=out),ensure_ascii=False,indent=2)+'\n',encoding='utf8');print('PASS',len(out),'cards')
