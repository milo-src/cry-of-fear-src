"""One-time import of two reviewed local entity-state helpers; no game changes."""
from pathlib import Path
import hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
CAT=ROOT/'decompiled/FUNCTION_CATALOG.txt'
NEW={'server:0x1001f0f0','server:0x100278b0'}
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
 s=CAT.read_text('utf8');r=reviews(s)
 if mode=='integrate':
  assert len(r)==4456 and digest(r)==b['reviews_sha256'] and H(s)==b['catalog_sha256']
  ns=[]
  for name in ['model_notes.json','reset_notes.json']:
   ns+=json.loads((OUT/name).read_text('utf8'))['functions']
  assert len(ns)==2 and {n['module']+':'+n['address']for n in ns}==NEW
  assert (OUT/'review.md').is_file() and (OUT/'contract.md').is_file()
  for n in ns:
   assert all((ROOT/p).is_file()for p in n['evidence_paths'])
  (OUT/'notes.json').write_text(json.dumps({'functions':ns},ensure_ascii=False,indent=2)+'\n','utf8')
  route='  РАЗБОР ENTITY STATE HELPERS 2026-12-15 — analysis/server-entity-state-helpers/contract.md:1001f0f0 и100278b0,2 новых REVIEW;4458 всего,4326 pending. Точные сравнения модели и порядок записи полей; только native/static, не runtime.\n'
  assert route not in s
  s=s.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
  s=re.sub(r'^  Актуально: .*$', '  Актуально: 2026-12-15. Entity state helpers:4458 REVIEW /4570 файлов из8896 C,4326 pending адресов. Статический разбор:51.37% C-файлов;50.75% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Минимум остатка лимита40%; operational stop45%.',s,flags=re.M)
  CAT.write_text(s,encoding='utf8',newline='\n')
  print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]).strip())
 r=reviews(CAT.read_text('utf8'))
 assert len(r)==4458 and NEW<=r.keys()
 assert digest({k:v for k,v in r.items()if k not in NEW})==b['reviews_sha256']
 p=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
 assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records'])==(4458,4326,4570)
 assert p['catalog_sha256']==H(CAT.read_text('utf8'))
 print('PASS:2 new reviews;4456 prior unchanged;4326 pending')
if __name__=='__main__':
 assert len(sys.argv)==2 and sys.argv[1]in['integrate','verify']
 main(sys.argv[1])
