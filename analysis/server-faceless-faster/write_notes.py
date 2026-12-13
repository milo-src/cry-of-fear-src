from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-faceless-faster',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['100393e0', '10039440', '100394a0', '10039500', '10039510', '10039520', '10039540', '100397a0', '10039810', '10039980', '100399f0', '10039ac0', '10039b00', '10039c50', '10039e40', '10039e50', '10039eb0', '10039f10', '10039f70', '10039f80', '10039f90', '10039fb0', '1003a210', '1003a310', '1003a380', '1003a620', '1003a690', '1003a790', '1003a7d0', '1003a920', '1003ab10', '1003ab90', '1003ca00', '1003ca60', '1003cac0', '1003cb20', '1003cb30', '1003cb40', '1003cb60', '1003cbc0', '1003ce60', '1003cf60', '1003cf90', '1003d100', '1003d170', '1003d280', '1003d2c0', '1003d410', '1003d600', '1003d690']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 50 server-faceless-faster cards; inherited dependencies not recounted')
