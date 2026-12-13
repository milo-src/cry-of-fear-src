from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-coop-interdoors',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['10049650', '100496b0', '10049710', '1004aca0', '1004acd0', '1004ace0', '1004ad10', '1004b0e0', '1004b0f0', '1004b440', '1004b5a0', '1004b5c0', '1004b5e0', '1004b6a0', '1004b6d0', '1004b710', '1004b770', '1004b7d0', '1004b850', '1004ba00', '1004bad0', '1004bb50', '1004bb90', '1004be50', '1004bf00', '1004c360', '1004db20', '1004db30', '1004db40', '1004db50']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote 30 server-coop-interdoors cards; inherited dependencies not recounted')
