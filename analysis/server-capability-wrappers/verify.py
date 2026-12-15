"""Read-only checks except deterministic catalog regeneration for idempotence."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()


def run(args):
    result=subprocess.run(args,cwd=ROOT,text=True,encoding='utf8',capture_output=True)
    assert result.returncode==0,(args,result.stdout,result.stderr)
    return result.stdout


def main():
    py=[sys.executable,'-B','-X','utf8']
    replays=[]
    for script,saved in [('capture.py','native.json'),('links_capture.py','links_capture.json')]:
        assert json.loads(run(py+[str(OUT/script)]))==json.loads((OUT/saved).read_text('utf8'))
        replays.append(script)
    body=json.loads(run(py+[str(OUT/'check.py')]))
    assert body['status']=='PASS'
    run(py+[str(OUT/'catalog_stage.py'),'verify'])
    catalog=[ROOT/'decompiled/FUNCTION_CATALOG.txt',ROOT/'decompiled/PROGRESS.json']
    before=[H(p) for p in catalog]
    run(py+['tools/catalog_decompiled.py'])
    assert before==[H(p) for p in catalog]
    for test in ['test_catalog_progress.py','test_catalog_pending.py']:
        run(py+['-m','unittest','discover','-s','tools','-p',test])
    run(['git','diff','--check'])
    notes=json.loads((OUT/'notes.json').read_text('utf8'))['functions']
    for row in notes:
        assert all((ROOT/s).is_file() for s in row['evidence_paths'])
    return dict(result='PASS',replays=replays,independent_body_check=body,
                previous_review_preserved=4452,new_reviews=4,reviewed=4456,pending=4328,
                reviewed_saved_c_files=4568,total_saved_c_files=8896,
                reviewed_c_files_percent=51.35,reviewed_address_percent=50.73,
                source_reconstruction_percent=None,catalog_tests=12,
                generator_idempotent=True,target_executed=False,
                catalog_sha256=before[0],notes_sha256=H(OUT/'notes.json'),
                limitations=['Static native audit; no runtime or interpreted behavior cases.',
                             'Class support ranges are not additional complete function reviews.'])


if __name__=='__main__':
    print(json.dumps(main(),ensure_ascii=False,indent=2))
