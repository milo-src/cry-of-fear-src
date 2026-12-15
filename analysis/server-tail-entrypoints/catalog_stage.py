"""Integrate exact tail-entry reviews, preserving all prior human review text."""
from pathlib import Path
import hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
CAT=ROOT/'decompiled/FUNCTION_CATALOG.txt'
H=lambda s:hashlib.sha256(s.encode('utf8')).hexdigest()
def reviews(s):return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',s,re.M|re.S))
def digest(r):return H(json.dumps(r,sort_keys=True,ensure_ascii=False))
def run(args):
 p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
 assert p.returncode==0,(args,p.stdout,p.stderr)
 return p.stdout
def main(mode):
 assert run(['git','branch','--show-current']).strip()=='main'
 b=json.loads((OUT/'baseline.json').read_text('utf8'))
 ns=json.loads((OUT/'notes.json').read_text('utf8'))['functions']
 new={n['module']+':'+n['address']for n in ns};assert len(ns)==len(new)==28
 s=CAT.read_text('utf8');r=reviews(s)
 if mode=='integrate':
  assert len(r)==4458 and digest(r)==b['reviews_sha256'] and H(s)==b['catalog_sha256']
  assert not new.intersection(r)
  assert (OUT/'review.md').is_file() and (OUT/'contract.md').is_file()
  for n in ns:assert all((ROOT/p).is_file()for p in n['evidence_paths'])
  route='  РАЗБОР TAIL ENTRYPOINTS 2026-12-15 — analysis/server-tail-entrypoints/contract.md:28 полных пятибайтовых E9-переходов в ранее разобранные функции; цели не засчитываются повторно.4486 REVIEW,4298 pending. Экспортные имена и ABI различены; не считать это восстановлением всей логики классов.\n'
  assert route not in s
  s=s.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
  s=re.sub(r'^  Актуально: .*$', '  Актуально: 2026-12-15. Tail entrypoints:4486 REVIEW /4598 файлов из8896 C,4298 pending адресов. Статический разбор:51.69% C-файлов;51.07% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Минимум остатка лимита40%; operational stop45%.',s,flags=re.M)
  CAT.write_text(s,encoding='utf8',newline='\n')
  print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]).strip())
 r=reviews(CAT.read_text('utf8'));assert len(r)==4486 and new<=r.keys()
 assert digest({k:v for k,v in r.items()if k not in new})==b['reviews_sha256']
 p=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
 assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records'])==(4486,4298,4598)
 assert p['catalog_sha256']==H(CAT.read_text('utf8'))
 print('PASS:28 new tail-entry reviews;4458 previous unchanged;4298 pending')
if __name__=='__main__':
 assert len(sys.argv)==2 and sys.argv[1]in['integrate','verify']
 main(sys.argv[1])
