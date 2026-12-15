"""Attach independently captured class bindings without guessing from code equality."""
from pathlib import Path
import json
OUT=Path(__file__).resolve().parent
def main():
    links=json.loads((OUT/'links.json').read_text('utf8'))
    data=json.loads((OUT/'notes.json').read_text('utf8'))
    names={'0x10078510':'CSuicider_ObjectCaps','0x100b3ea0':'CyclerFamily_ObjectCaps','0x100b2c90':'CRecharge_ObjectCaps'}
    expected={'0x10078510':['CSuicider'],'0x100b3ea0':['CCycler','CGenericCycler','CCyclerProbe'],'0x100b2c90':['CRecharge']}
    for n in data['functions']:
        rows=[r for r in links['owners'] if r['entry']==n['address']]
        assert [r['type_name']for r in rows]==expected[n['address']]
        n['proposed_name']=names[n['address']]
        n['details_ru']=[s.replace('Generic numerical behavioral name only: owner/class identity, original field name, symbolic capability bits and dynamic callers not inferred by code equality.', 'Class bindings are established separately by RTTI/vtables in links.json, never by code equality. ObjectCaps and CyclerFamily are analytical labels; original field names, symbolic bits and dynamic callers remain separate questions.') for s in n['details_ru'] if not s.startswith('Native owner binding:')]
        text='Native owner binding: '+ '; '.join(r['type_name']+' vtable'+r['vtable']+' slot40'+(' factory'+r['factory']+' vptr-store'+r['vptr_store'] if 'factory'in r else ' (no direct vtable-pointer occurrence in bounded raw scan; no factory claim)')for r in rows)
        n['details_ru'].append(text+'. These are concrete static bindings, not live dispatch or full class reconstruction. Supporting factory bodies receive no new REVIEW credit.')
        for path in ('analysis/server-linked-capability-variants/links.json','analysis/server-linked-capability-variants/links.md','analysis/server-linked-capability-variants/links_capture.py'):
            if path not in n['evidence_paths']:n['evidence_paths'].append(path)
    (OUT/'notes.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
if __name__=='__main__':main()
