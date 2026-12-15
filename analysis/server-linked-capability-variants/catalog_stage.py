"""One-shot catalog integration; preserve all pre-existing REVIEW blocks."""
from pathlib import Path
import hashlib, json, re, subprocess, sys
ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
CAT = ROOT / 'decompiled/FUNCTION_CATALOG.txt'
def sha(s): return hashlib.sha256(s.encode('utf8')).hexdigest()
def reviews(s): return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]', s, re.M | re.S))
def digest(r): return sha(json.dumps(r, sort_keys=True, ensure_ascii=False))
def run(args):
    p = subprocess.run(args, cwd=ROOT, capture_output=True, text=True, encoding='utf8')
    assert p.returncode == 0, (args, p.stdout, p.stderr)
    return p.stdout
def main(mode):
    assert run(['git', 'branch', '--show-current']).strip() == 'main'
    s = CAT.read_text('utf8'); r = reviews(s)
    baseline = OUT / 'baseline.json'
    if mode == 'baseline':
        assert not baseline.exists() and len(r) == 4516
        baseline.write_text(json.dumps({'reviews_sha256': digest(r), 'catalog_sha256': sha(s), 'reviewed': len(r)}, indent=2)+'\n', encoding='utf8')
        return
    b = json.loads(baseline.read_text('utf8'))
    notes = json.loads((OUT/'notes.json').read_text('utf8'))['functions']
    keys = {n['module']+':'+n['address'] for n in notes}
    assert keys == {'server:0x10078510','server:0x100b3ea0','server:0x100b2c90'}
    if mode == 'integrate':
        assert len(r) == b['reviewed'] and digest(r) == b['reviews_sha256'] and sha(s) == b['catalog_sha256']
        assert not keys.intersection(r)
        scope=json.loads((OUT/'scope.json').read_text('utf8'))
        assert scope['selection_catalog_review_count']==4516
        assert scope['selection_catalog_sha256']==hashlib.sha256(CAT.read_bytes()).hexdigest()
        assert {'server:'+a for g in scope['groups'] for a in g['all_matching_entries']} - r.keys() == keys
        assert (OUT/'review.md').is_file() and (OUT/'contract.md').is_file()
        for n in notes:
            assert all((ROOT/p).is_file() for p in n['evidence_paths'])
        route = '  LINKED CAPABILITY VARIANTS 2026-12-15 — analysis/server-linked-capability-variants/contract.md: три полных тела числовых capability-масок; различать NULL-link и callback с результатом0, сохранять побочные эффекты.\n'
        s = s.replace('[/WORKBOARD]', route+'[/WORKBOARD]')
        s = re.sub(r'^  Актуально: .*$', '  Актуально: 2026-12-15. Linked capability variants:4519 REVIEW /4631 файлов из8896 C,4265 pending адресов. Статический разбор:52.06% C-файлов;51.45% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. По указанию пользователя продолжать до исчерпания доступного лимита; без сбросов и покупок.', s, flags=re.M)
        CAT.write_text(s, encoding='utf8', newline='\n')
        print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]))
    current = reviews(CAT.read_text('utf8'))
    assert len(current) == 4519 and keys <= current.keys()
    assert digest({k:v for k,v in current.items() if k not in keys}) == b['reviews_sha256']
    p = json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
    assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records']) == (4519,4265,4631)
    assert p['catalog_sha256'] == sha(CAT.read_text('utf8'))
    print('PASS: 3 new reviews; 4516 prior reviews preserved; 4265 pending')
if __name__ == '__main__':
    assert len(sys.argv)==2 and sys.argv[1] in ('baseline','integrate','verify')
    main(sys.argv[1])
