"""One follow-up WORKBOARD route; preserves REVIEW bodies and regenerates indexes."""
from pathlib import Path
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
CAT = ROOT / 'decompiled/FUNCTION_CATALOG.txt'


def reviews(text):
    return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]', text, re.M | re.S))


def main():
    assert subprocess.check_output(['git', 'branch', '--show-current'], cwd=ROOT, text=True).strip() == 'main'
    before = CAT.read_text('utf8')
    old_reviews = reviews(before)
    assert len(old_reviews) == 4452
    route = ('  УТОЧНЕНИЕ STRANGER 2026-12-15 — analysis/server-stranger-state-followup/contract.md: '
             'прямой Spawn-reset общего heartbeat latch, player+1ea4 связан с переходами/защитой урона, '
             'ограниченный поиск timer/activation. 0 новых REVIEW;4332 pending. '
             'Старые пакеты не менять; save/restore, bulk initialization и runtime остаются открыты.\n')
    if route not in before:
        assert before.count('[/WORKBOARD]') == 1
        after = before.replace('[/WORKBOARD]', route + '[/WORKBOARD]')
        after = after.replace('Актуально: 2026-12-13. Pass294:',
                              'Актуально: 2026-12-15. Уточнены lifecycle-связи Stranger (см. маршрут ниже). Pass294:')
        assert reviews(after) == old_reviews
        CAT.write_text(after, encoding='utf8', newline='\n')
    subprocess.run([sys.executable, '-B', '-X', 'utf8', 'tools/catalog_decompiled.py'], cwd=ROOT, check=True)
    assert reviews(CAT.read_text('utf8')) == old_reviews
    progress = json.loads((ROOT / 'decompiled/PROGRESS.json').read_text('utf8'))
    assert progress['totals']['reviewed'] == 4452
    assert progress['totals']['unreviewed'] == 4332
    print('PASS: all 4452 REVIEW bodies preserved; zero new review credit')


if __name__ == '__main__':
    main()
