from pathlib import Path
import json,re
P=Path(__file__).resolve().parent;R=P.parents[1]
s=(P/'contract.md').read_text(encoding='utf8');e=json.loads((P/'evidence.json').read_text(encoding='utf8'))
refs=[q['path'] for q in e['source_c']+e['ranges']+e['support_documents']]
refs +=[(P/n).relative_to(R).as_posix() for n in ['contract.md','evidence.json']]
rows=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]+) — ([^\n]+)\n\n(.*?)(?=^# |^## |\Z)',s,re.M|re.S):
 parts=body.strip().split('\n\n')
 rows.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='server-weapon-persistence',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(refs)),details_ru=parts[1:]))
expected=['1011e820', '1011e860', '1011e8a0', '1011e8e0', '1011e920', '1011e960', '1011e9a0', '1011e9e0', '1011eae0', '1011eb20', '1011eb60', '1011eba0', '1011ebe0', '1011ec20', '1011ec60', '1011eea0', '1011ef00', '1011ef60', '1011efc0', '1011f020', '1011f080', '1011f0e0', '1011f140', '1011f2c0', '1011f320', '1011f380', '1011f3e0', '1011f440', '1011f4a0', '1011f500']
assert [r['address'][2:] for r in rows]==expected
assert 'PENDING_AUDIT' not in s
(P/'notes.json').write_text(json.dumps(dict(functions=rows),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print('Wrote30 server-weapon-persistence cards; inherited dependencies not recounted')
