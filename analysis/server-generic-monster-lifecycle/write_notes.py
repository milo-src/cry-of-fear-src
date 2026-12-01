"""Rebuild local cards with all prior evidence; no global catalog writes."""
from pathlib import Path
import json,re
O=Path(__file__).resolve().parent;R=O.parents[1]
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));s=(O/'contract.md').read_text(encoding='utf8')
summaries={'100b0b50': 'Spawn: original captured size, exact model fallbacks and bounds, ordered health default, callbacks, two random chest numbers/bodygroups.', '100b08c0': 'Precache primary model and optional freshly read gib-model token.', '100b0770': 'KeyValue exact three keys with native stores and inherited fallback.', '100b09e0': 'Save inherited state then four CGenericMonster descriptors; full writer result.', '100b0940': 'Restore inherited state then four CGenericMonster descriptors; full reader result.', '100b0650': 'Classify returns nonzero m_iClass verbatim or default11.', '100b0eb0': 'Use RET16 ignores inputs, formats chest code, finds first player and writes native m_iKeypadNumber2040.'}
paths=[x['path']for x in e['source_c']+e['ranges']+e['support_documents']]+[(O/'contract.md').relative_to(R).as_posix(),(O/'evidence.json').relative_to(R).as_posix()]
old={};out=[]
for a,name,body in re.findall(r'^## 0x([0-9a-f]{8}) \u2014 ([^\n]+)\n\n(.*?)(?=^## |\Z)',s,re.M|re.S):
 out.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='monsters',summary_ru=summaries[a],confidence='high',evidence_paths=list(dict.fromkeys(old.get('0x'+a,[])+paths)),details_ru=body.strip().split('\n\n')))
assert len(out)==7
(O/'notes.json').write_text(json.dumps(dict(functions=out),ensure_ascii=False,indent=2)+'\n',encoding='utf8');print('PASS',len(out),'cards')
