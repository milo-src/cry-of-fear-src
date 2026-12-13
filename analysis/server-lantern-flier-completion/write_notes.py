from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-lantern-flier-completion',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['10040460', '100407d0', '10040870', '10040f50', '100410a0', '10050050', '100500b0', '100500e0', '100501a0', '10050220', '10050260', '100506a0', '10050700', '10050940', '10050950', '10050a40', '10050ac0', '10050ad0']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote18 server-lantern-flier-completion cards; inherited dependencies not recounted')
