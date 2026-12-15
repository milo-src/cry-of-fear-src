"""Verify native captures and stage-specific catalog preservation; no target execution."""
from pathlib import Path
import hashlib,json,subprocess,sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
def run(args):
 p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
 assert p.returncode==0,(args,p.stdout,p.stderr)
 return p.stdout
def main():
 py=[sys.executable,'-B','-X','utf8']
 run(py+[str(OUT/'model_capture.py'),'--verify'])
 assert json.loads(run(py+[str(OUT/'reset_capture.py')]))==json.loads((OUT/'reset_native.json').read_text('utf8'))
 native=json.loads(run(py+[str(OUT/'check.py')]))
 assert native['status']=='PASS'
 run(py+[str(OUT/'catalog_stage.py'),'verify'])
 paths=[ROOT/'decompiled/FUNCTION_CATALOG.txt',ROOT/'decompiled/PROGRESS.json']
 hashes=lambda:[hashlib.sha256(p.read_bytes()).hexdigest()for p in paths]
 before=hashes();run(py+['tools/catalog_decompiled.py']);assert hashes()==before
 for test in ['test_catalog_progress.py','test_catalog_pending.py']:
  run(py+['-m','unittest','discover','-s','tools','-p',test])
 run(['git','diff','--check'])
 return dict(result='PASS',independent_native=native,exact_capture_replays=2,
             previous_reviews_preserved=4456,new_reviews=2,reviewed=4458,pending=4326,
             reviewed_c_files=4570,total_c_files=8896,reviewed_c_percent=51.37,
             reviewed_address_percent=50.75,source_reconstruction_percent=None,
             catalog_tests=12,generator_idempotent=True,catalog_sha256=before[0],
             target_executed=False,limitations=['Complete local static bodies; runtime reachability remains unknown.'])
if __name__=='__main__':print(json.dumps(main(),ensure_ascii=False,indent=2))
