"""Independent exact-body membership and transfer audit; static read-only PE."""
from pathlib import Path
import hashlib, importlib.util, json, re
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location('established_pe',ROOT/'analysis/server-stranger-player-effect/capture.py')
h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
SELECTED=[int(a,16) for a in '''10077140 100988f0 10098910 10098920 10098930 10098940 100b72d0 100c3c80 100ce900 100ce910 100d6850 100d6880 100d6890 100d68c0 100fb670 100fb680 100fb690 1010e930 1010e990 1010e9b0 1010e9c0 1010ea20 1010ea30'''.split()]
BODY=bytes.fromhex('8b491485c974058b01ff504033c0c3')
SHA='50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6'

def main():
 p=h.PE();files=list((ROOT/'decompiled/server/partial-pass/functions').glob('*.c'));assert len(files)==8000
 matching={}
 for path in files:
  m=re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',path.read_text('utf8'))
  if not m:continue
  start,end=map(lambda x:int(x,16),m.groups())
  if end-start==14 and p.raw(start,15)==BODY:matching[start]=path
 assert len(matching)==72
 assert len(SELECTED)==23 and set(SELECTED)<=matching.keys()
 assert hashlib.sha256(BODY).hexdigest()==SHA
 count=0
 for a in SELECTED:
  r=h.disassemble(p,a,15)
  expected=[(a,'mov ecx,DWORD PTR [ecx+0x14]'),(a+3,'test ecx,ecx'),(a+5,f'je 0x{a+12:x}'),
   (a+7,'mov eax,DWORD PTR [ecx]'),(a+9,'call DWORD PTR [eax+0x40]'),(a+12,'xor eax,eax'),(a+14,'ret')]
  assert [(int(i['address'],16),i['instruction']) for i in r['instructions']]==expected
  count+=len(expected)
 vt=0x101bb148;col=p.u(vt-4);td=p.u(col+12)
 assert p.z(td+8)=='.?AVCSubtitleChange@@' and p.u(vt+0x40)==0x10077140
 # Do not require pending membership after integration; the selection above is fixed.
 catalog=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 reviewed=set(re.findall(r'^\[REVIEW (server:0x[0-9a-f]+)\]',catalog,re.M))
 print(json.dumps(dict(status='PASS',binary_sha256=h.EXPECTED,canonical_files_scanned=8000,
  identical_complete_bodies=72,selected_primary_bodies=23,primary_bytes=345,primary_instructions=count,
  selected_still_pending=sum(f'server:{hex(a)}' not in reviewed for a in SELECTED),
  target_executed=False,interpreted_cases=0,
  scope='Complete selected bodies and anchor class-slot; other owner classes and dynamic callees not inferred.'),indent=2))

if __name__=='__main__':main()
