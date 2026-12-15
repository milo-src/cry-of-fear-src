"""Independent exact-body selection and per-instruction static audit."""
from pathlib import Path
import hashlib, importlib.util, json, re
ROOT=Path(__file__).resolve().parents[2]
s=importlib.util.spec_from_file_location('established_pe',ROOT/'analysis/server-stranger-player-effect/capture.py')
h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
GROUPS=[dict(body='8b491485c9740c8b01ff504083e00283c808c3b80200000083c808c3',sha='357a9d5b826f37eb0551b8cc0e78d6ddbdc9222f3aa204af6978d9e99c5f33a5',total=10,selected=[0x10078510,0x100b3ea0]),
 dict(body='8b491485c974058b01ff5040b810000000c3',sha='f6bdb081c19d371369c94f5daf683e3877af01e9f782a29585a5f8c4f99d0c2e',total=5,selected=[0x100b2c90])]

def main():
 p=h.PE();files=list((ROOT/'decompiled/server/partial-pass/functions').glob('*.c'));assert len(files)==8000
 rows=[];count=0
 for g in GROUPS:
  body=bytes.fromhex(g['body']);assert hashlib.sha256(body).hexdigest()==g['sha'];matches=set()
  for path in files:
   m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',path.read_text('utf8'))
   if not m:continue
   a,e=map(lambda x:int(x,16),m.groups())
   if e-a+1==len(body) and p.raw(a,len(body))==body:matches.add(a)
  assert len(matches)==g['total'] and set(g['selected'])<=matches
  for a in g['selected']:
   expected=[(a,'mov ecx,DWORD PTR [ecx+0x14]'),(a+3,'test ecx,ecx'),(a+5,f'je 0x{a+(19 if len(body)==28 else 12):x}'),(a+7,'mov eax,DWORD PTR [ecx]'),(a+9,'call DWORD PTR [eax+0x40]')]
   if len(body)==28:expected += [(a+12,'and eax,0x2'),(a+15,'or eax,0x8'),(a+18,'ret'),(a+19,'mov eax,0x2'),(a+24,'or eax,0x8'),(a+27,'ret')]
   else:expected += [(a+12,'mov eax,0x10'),(a+17,'ret')]
   r=h.disassemble(p,a,len(body));assert [(int(i['address'],16),i['instruction']) for i in r['instructions']]==expected
   count+=len(expected)
  rows.append(dict(bytes_per_body=len(body),all_identical_complete=len(matches),selected=[hex(a) for a in g['selected']]))
 # Exhaustive two possible masked-bit states, plus examples of all-bit removal;
 # this is arithmetic contract checking, not execution of decoded instructions.
 for result in [0,1,2,3,8,10,0x80000000,0xffffffff]:
  assert ((result&2)|8)==(10 if result&2 else 8)
 print(json.dumps(dict(status='PASS',binary_sha256=h.EXPECTED,canonical_files_scanned=8000,
  primary_count=3,primary_bytes=74,primary_instructions=count,groups=rows,target_executed=False,
  interpreted_cases=0,scope='Complete selected bodies and fixed historical selection; no inferred owners or dynamic-target implementation.'),indent=2))

if __name__=='__main__':main()
