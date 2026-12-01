from pathlib import Path
import json,re
O=Path(__file__).resolve().parent
e=json.loads((O/'evidence.json').read_text(encoding='utf8'));c=(O/'contract.md').read_text(encoding='utf8');cards=[]
for a in e['primary']:
 section=c.split('## 0x'+a+' — ',1)[1].split('\n## ',1)[0];name,body=section.split('\n',1)
 paths=[r['path']for r in e['source_c']+e['ranges']+e['support_documents']]+['analysis/server-monster-diagnostics-hooks/contract.md','analysis/server-monster-diagnostics-hooks/evidence.json',e['api_binding']['header']['path']]
 parts=[x.strip()for x in re.split(r'\n\s*\n',body)if x.strip()]
 cards.append(dict(module='server',address='0x'+a,proposed_name=name,subsystem='monsters',summary_ru=parts[0],confidence='high',evidence_paths=list(dict.fromkeys(paths)),details_ru=parts))
(O/'notes.json').write_text(json.dumps(dict(functions=cards),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
