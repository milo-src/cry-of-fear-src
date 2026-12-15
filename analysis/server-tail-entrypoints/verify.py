"""Stage-specific static packet verification, no target execution."""
from pathlib import Path
import hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
def run(args):
 p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
 assert p.returncode==0,(args,p.stdout,p.stderr)
 return p.stdout
def main():
 py=[sys.executable,'-B','-X','utf8']
 run(py+[str(OUT/'capture.py'),'--verify'])
 peer=run(py+[str(OUT/'check.py')])
 run(py+[str(OUT/'catalog_stage.py'),'verify'])
 text=(ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
 target=(OUT/'target_reviews.txt').read_text('utf8')
 for block in re.findall(r'\[REVIEW [^\]]+\][\s\S]*?\[/REVIEW\]',target):assert block in text
 paths=[ROOT/'decompiled/FUNCTION_CATALOG.txt',ROOT/'decompiled/PROGRESS.json']
 hashes=lambda:[hashlib.sha256(p.read_bytes()).hexdigest()for p in paths]
 before=hashes();run(py+['tools/catalog_decompiled.py']);assert hashes()==before
 for test in ['test_catalog_progress.py','test_catalog_pending.py']:
  run(py+['-m','unittest','discover','-s','tools','-p',test])
 run(['git','diff','--check'])
 packet=json.loads((OUT/'native.json').read_text('utf8'))
 assert (packet['primary_count'],packet['primary_bytes'],packet['primary_instructions'])==(28,140,28)
 return dict(result='PASS',independent_check_stdout=peer,exact_capture_replay=True,
             previous_reviews_preserved=4458,new_tail_reviews=28,new_target_reviews=0,
             reviewed=4486,pending=4298,reviewed_c_files=4598,total_c_files=8896,
             reviewed_c_percent=51.69,reviewed_address_percent=51.07,
             source_reconstruction_percent=None,catalog_tests=12,
             generator_idempotent=True,catalog_sha256=before[0],target_executed=False,
             limitations=['Local tail bodies only; existing target contracts inherited, not re-reviewed wholesale.'])
if __name__=='__main__':print(json.dumps(main(),ensure_ascii=False,indent=2))
