"""Integrate one frozen batch while preserving every previous REVIEW."""
from pathlib import Path
import hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2]; OUT=Path(__file__).resolve().parent
CAT=ROOT/'decompiled/FUNCTION_CATALOG.txt'
ENTRIES='10077140 100988f0 10098910 10098920 10098930 10098940 100b72d0 100c3c80 100ce900 100ce910 100d6850 100d6880 100d6890 100d68c0 100fb670 100fb680 100fb690 1010e930 1010e990 1010e9b0 1010e9c0 1010ea20 1010ea30'.split()
KEYS={'server:0x'+a for a in ENTRIES}
def sha(s):return hashlib.sha256(s.encode('utf8')).hexdigest()
def reviews(s):return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',s,re.M|re.S))
def digest(r):return sha(json.dumps(r,sort_keys=True,ensure_ascii=False))
def run(args):
 p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
 assert p.returncode==0,(args,p.stdout,p.stderr)
 return p.stdout
def main(mode):
 assert run(['git','branch','--show-current']).strip()=='main'
 s=CAT.read_text('utf8');r=reviews(s);bp=OUT/'baseline.json'
 if mode=='baseline':
  assert not bp.exists() and len(r)==4493 and not KEYS.intersection(r)
  bp.write_text(json.dumps({'reviews_sha256':digest(r),'catalog_sha256':sha(s),'reviewed':4493},indent=2)+'\n',encoding='utf8');return
 b=json.loads(bp.read_text('utf8'));ns=json.loads((OUT/'notes.json').read_text('utf8'))['functions']
 assert len(ns)==23 and {n['module']+':'+n['address']for n in ns}==KEYS
 if mode=='integrate':
  assert len(r)==4493 and digest(r)==b['reviews_sha256'] and sha(s)==b['catalog_sha256']
  assert not KEYS.intersection(r) and (OUT/'review.md').is_file()
  scope=json.loads((OUT/'scope.json').read_text('utf8'))
  assert scope['selection_catalog_review_count']==4493
  assert scope['selection_catalog_sha256']==hashlib.sha256(CAT.read_bytes()).hexdigest()
  assert {'server:'+a for a in scope['all_matching_entries']} - r.keys() == KEYS
  for n in ns:assert all((ROOT/p).is_file()for p in n['evidence_paths'])
  route='  LINKED CALLBACK ZERO 2026-12-15 — analysis/server-linked-capability-zero/contract.md:23 полных побайтно одинаковых обёртки; callback связанного объекта сохраняется, несмотря на возвращаемый ноль. Совпадение байтов не означает совпадение классов.\n'
  s=s.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
  s=re.sub(r'^  Актуально: .*$', '  Актуально: 2026-12-15. Linked callback wrappers:4516 REVIEW /4628 файлов из8896 C,4268 pending адресов. Статический разбор:52.02% C-файлов;51.41% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Продолжать до исчерпания доступного лимита; без сбросов и покупок.',s,flags=re.M)
  CAT.write_text(s,encoding='utf8',newline='\n')
  print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]))
 r=reviews(CAT.read_text('utf8'));assert len(r)==4516 and KEYS<=r.keys()
 assert digest({k:v for k,v in r.items()if k not in KEYS})==b['reviews_sha256']
 p=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
 assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records'])==(4516,4268,4628)
 assert p['catalog_sha256']==sha(CAT.read_text('utf8'))
 print('PASS:23 new reviews;4493 prior reviews unchanged;4268 pending')
if __name__=='__main__':
 assert len(sys.argv)==2 and sys.argv[1]in('baseline','integrate','verify')
 main(sys.argv[1])
