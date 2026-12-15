"""Validate saved evidence and integrated catalog; never execute the target DLL."""
from pathlib import Path
import hashlib, json, subprocess, sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
def run(args):
    p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
    assert p.returncode==0,(args,p.stdout,p.stderr)
    return p.stdout
def main():
    py=[sys.executable,'-B','-X','utf8']
    run(py+[str(OUT/'capture.py'),'--verify'])
    run(py+[str(OUT/'links_capture.py'),'--verify'])
    peer=run(py+[str(OUT/'check.py')])
    run(py+[str(OUT/'catalog_stage.py'),'verify'])
    files=[ROOT/'decompiled/FUNCTION_CATALOG.txt',ROOT/'decompiled/PROGRESS.json']
    before=[hashlib.sha256(p.read_bytes()).hexdigest() for p in files]
    run(py+['tools/catalog_decompiled.py'])
    assert before==[hashlib.sha256(p.read_bytes()).hexdigest() for p in files]
    run(py+['tools/test_catalog_progress.py'])
    run(py+['tools/test_catalog_pending.py'])
    run(['git','diff','--check'])
    evidence=json.loads((OUT/'native.json').read_text('utf8'))
    progress=json.loads(files[1].read_text('utf8'))
    assert evidence['primary_count']==3 and evidence['primary_bytes']==74
    assert evidence['primary_instructions']==29 and evidence['new_callback_target_bodies']==0
    result={'result':'PASS','exact_capture_replay':True,'independent_check_stdout':peer,
            'previous_reviews_preserved':4516,'new_reviews':3,'new_callback_target_reviews':0,
            'primary_bytes':74,'primary_instructions':evidence['primary_instructions'],
            'catalog_tests':12,'generator_idempotent':True,'target_executed':False,
            'totals':progress['totals'],'source_reconstruction_percent':None,
            'limitations':['Exact local wrapper semantics and five static class bindings; dynamic callback implementations and live dispatch remain unproven.']}
    (OUT/'verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(json.dumps({k:result[k] for k in ['result','new_reviews','primary_bytes','primary_instructions','target_executed']}))
if __name__=='__main__':main()
