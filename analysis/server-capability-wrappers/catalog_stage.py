"""Stage-specific catalog integration; preserve every existing REVIEW verbatim."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
CAT = ROOT / 'decompiled/FUNCTION_CATALOG.txt'
NEW = {'server:' + a for a in ['0x1001e610','0x1001e640','0x1001e660','0x1001e680']}
H = lambda b: hashlib.sha256(b).hexdigest()


def reviews():
    return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]', CAT.read_text('utf8'), re.M | re.S))


def digest(rows):
    return H(json.dumps(rows, ensure_ascii=False, sort_keys=True).encode('utf8'))


def main(mode):
    assert subprocess.check_output(['git','branch','--show-current'],cwd=ROOT,text=True).strip() == 'main'
    if mode == 'prepare':
        assert not (OUT/'baseline.json').exists()
        old = reviews()
        assert len(old) == 4452 and not NEW.intersection(old)
        baseline = dict(review_count=len(old), reviews_sha256=digest(old),
                        catalog_sha256=H(CAT.read_bytes()),
                        progress=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8')))
        (OUT/'baseline.json').write_text(json.dumps(baseline, ensure_ascii=False, indent=2)+'\n','utf8')
        print('Baseline retained:4452 REVIEW')
        return
    baseline = json.loads((OUT/'baseline.json').read_text('utf8'))
    old = reviews()
    if mode == 'integrate':
        assert len(old)==4452 and digest(old)==baseline['reviews_sha256']
        assert H(CAT.read_bytes())==baseline['catalog_sha256']
        notes=json.loads((OUT/'notes.json').read_text('utf8'))['functions']
        assert {n['module']+':'+n['address'] for n in notes}==NEW and len(notes)==4
        assert (OUT/'review.md').exists()
        text=CAT.read_text('utf8')
        route=('  РАЗБОР CAPABILITY WRAPPERS 2026-12-15 — analysis/server-capability-wrappers/contract.md: '
               'CBoat,CCofTelephone,CPuzzleBarButton,CWheelchair;4 новых REVIEW,4456 всего;4328 pending. '
               'Полные89B/36 инструкций; callback сохраняется даже при константном return; только статический разбор.\n')
        assert route not in text
        text=text.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
        text=re.sub(r'^  Актуально: .*$',
                    '  Актуально: 2026-12-15. Capability wrappers:4456 REVIEW /4568 файлов из8896 C,4328 pending адресов. Статический разбор:51.35% C-файлов;50.73% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Минимум остатка лимита40%; operational stop45%.',text,flags=re.M)
        CAT.write_text(text,encoding='utf8',newline='\n')
        subprocess.run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')],cwd=ROOT,check=True)
    now=reviews()
    assert len(now)==4456 and NEW<=now.keys()
    assert digest({k:v for k,v in now.items() if k not in NEW})==baseline['reviews_sha256']
    progress=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
    assert progress['totals']['reviewed']==4456 and progress['totals']['unreviewed']==4328
    assert progress['totals']['c_files_in_reviewed_records']==4568
    assert progress['catalog_sha256']==H(CAT.read_text('utf8').encode('utf8'))
    print('PASS:4 new REVIEW;4452 previous REVIEW unchanged;4328 pending')


if __name__=='__main__':
    assert len(sys.argv)==2 and sys.argv[1] in ['prepare','integrate','verify']
    main(sys.argv[1])
