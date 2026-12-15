"""Read-only evidence replay, catalog preservation, and documentation scope check."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
H = lambda b: hashlib.sha256(b).hexdigest()


def run(args):
    return subprocess.check_output(args, cwd=ROOT, text=True, encoding='utf8')


def main():
    replays = []
    for script, saved in [('timer_capture.py', 'timer.json'),
                          ('gate_capture.py', 'gate_capture.json'),
                          ('latch_capture.py', 'latch_capture.json')]:
        assert json.loads(run([sys.executable, '-B', '-X', 'utf8', str(OUT / script)])) == json.loads((OUT / saved).read_text('utf8'))
        replays.append(script)
    cat = ROOT / 'decompiled/FUNCTION_CATALOG.txt'
    baseline = run(['git', 'show', 'HEAD:decompiled/FUNCTION_CATALOG.txt'])
    current = cat.read_text('utf8')
    pattern = r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]'
    old = dict(re.findall(pattern, baseline, re.M | re.S))
    assert dict(re.findall(pattern, current, re.M | re.S)) == old
    assert len(old) == 4452
    progress = json.loads((ROOT / 'decompiled/PROGRESS.json').read_text('utf8'))
    assert progress['catalog_sha256'] == H(current.encode('utf8'))
    previous_progress = json.loads(run(['git', 'show', 'HEAD:decompiled/PROGRESS.json']))
    assert {k:v for k,v in progress.items() if k != 'catalog_sha256'} == {k:v for k,v in previous_progress.items() if k != 'catalog_sha256'}
    allowed = {'decompiled/FUNCTION_CATALOG.txt', 'decompiled/PROGRESS.json'}
    tracked = run(['git', 'diff', '--name-only', 'HEAD']).splitlines()
    assert set(tracked) <= allowed, tracked
    assert run(['git', 'branch', '--show-current']).strip() == 'main'
    return dict(result='PASS', replays=replays, preserved_reviews=len(old),
                new_review_credit=0, pending=4332, catalog_sha256=progress['catalog_sha256'],
                tracked_changes=tracked, target_executed=False,
                limitations=['Checks static captures and catalog integrity only; no runtime equivalence.'])


if __name__ == '__main__':
    print(json.dumps(main(), ensure_ascii=False, indent=2))
