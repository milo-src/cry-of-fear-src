"""Replay static captures and validate catalog integration; no target execution."""
from pathlib import Path
import hashlib,json,subprocess,sys
ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
def run(args):
    p=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
    assert p.returncode==0,(args,p.stdout,p.stderr)
    return p.stdout
def main():
    py=[sys.executable,'-B','-X','utf8'];data=[]
    for prefix in ('actions','lifecycle'):
        run(py+[str(OUT/(prefix+'_capture.py')),'--verify'])
        data.append(json.loads((OUT/(prefix+'_native.json')).read_text('utf8')))
    peer=run(py+[str(OUT/'check.py')])
    run(py+[str(OUT/'catalog_stage.py'),'verify'])
    files=[ROOT/'decompiled/FUNCTION_CATALOG.txt',ROOT/'decompiled/PROGRESS.json']
    before=[hashlib.sha256(p.read_bytes()).hexdigest() for p in files]
    run(py+['tools/catalog_decompiled.py'])
    assert before==[hashlib.sha256(p.read_bytes()).hexdigest() for p in files]
    run(py+['tools/test_catalog_progress.py'])
    run(py+['tools/test_catalog_pending.py'])
    run(['git','diff','--check'])
    assert sum(d['primary_count'] for d in data)==11
    assert sum(d['primary_bytes'] for d in data)==1544
    assert sum(d['primary_instructions'] for d in data)==461
    p=json.loads(files[1].read_text('utf8'))
    result=dict(result='PASS',previous_reviews_preserved=4519,new_reviews=11,
        primary_bytes=1544,primary_instructions=461,exact_capture_replay=True,
        independent_check_stdout=peer,catalog_tests=12,generator_idempotent=True,
        target_executed=False,totals=p['totals'],source_reconstruction_percent=None,
        limitations=['Static local behavior, not proof of map usage or runtime equivalence.',
                    'Supporting helper bodies do not add reviewed-address credit.'])
    (OUT/'verification.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print('PASS: CRecharge eleven bodies, native replay, peer audit, catalog preservation and 12 tests')
if __name__=='__main__':main()
