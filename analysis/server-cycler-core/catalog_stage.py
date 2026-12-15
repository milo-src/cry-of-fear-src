"""One-shot integration of ten Cycler-family bodies, preserving old reviews."""
from pathlib import Path
import hashlib, json, re, subprocess, sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
CAT=ROOT/'decompiled/FUNCTION_CATALOG.txt'
ENTRIES='100b3d90 100b3e90 100b3f50 100b4010 100b41f0 100b42f0 100b4440 100b4620 100b4700 100b49c0'.split()
KEYS={'server:0x'+a for a in ENTRIES}
def sha(s): return hashlib.sha256(s.encode('utf8')).hexdigest()
def reviews(s): return dict(re.findall(r'^\[REVIEW ([^\]]+)\]\n(.*?)^\[/REVIEW\]',s,re.M|re.S))
def digest(r): return sha(json.dumps(r,sort_keys=True,ensure_ascii=False))
def run(args):
    p=subprocess.run(args,cwd=ROOT,capture_output=True,text=True,encoding='utf8')
    assert p.returncode==0,(args,p.stdout,p.stderr)
    return p.stdout
def main(mode):
    assert run(['git','branch','--show-current']).strip()=='main'
    s=CAT.read_text('utf8'); r=reviews(s); bp=OUT/'baseline.json'
    if mode=='baseline':
        assert not bp.exists() and len(r)==4530 and not KEYS.intersection(r)
        bp.write_text(json.dumps({'reviewed':len(r),'reviews_sha256':digest(r),'catalog_sha256':sha(s)},indent=2)+'\n',encoding='utf8')
        return
    b=json.loads(bp.read_text('utf8'))
    if mode=='integrate':
        assert len(r)==b['reviewed'] and digest(r)==b['reviews_sha256'] and sha(s)==b['catalog_sha256']
        notes=[]
        for prefix in ('actions','lifecycle'):
            notes+=json.loads((OUT/(prefix+'_notes.json')).read_text('utf8'))['functions']
        assert len(notes)==10 and {n['module']+':'+n['address'] for n in notes}==KEYS
        for n in notes:
            assert all((ROOT/p).is_file() for p in n['evidence_paths'])
        assert (OUT/'review.md').is_file() and (OUT/'contract.md').is_file()
        (OUT/'notes.json').write_text(json.dumps({'functions':sorted(notes,key=lambda n:n['address'])},ensure_ascii=False,indent=2)+'\n',encoding='utf8')
        route='  CYCLER CORE 2026-12-15 — analysis/server-cycler-core/contract.md: модели, анимация, обработчики Use/Think/TakeDamage, Save/Restore; 10 полных тел и отдельные ограничения статического анализа.\n'
        s=s.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
        line='  Актуально: 2026-12-15. CCycler:4540 REVIEW /4652 файлов из8896 C,4244 pending адресов. Статический разбор:52.29% C-файлов;51.68% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Продолжать до исчерпания доступного лимита; без сбросов и покупок.'
        s=re.sub(r'^  Актуально: .*$',lambda m:line,s,flags=re.M)
        CAT.write_text(s,encoding='utf8',newline='\n')
        print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]))
    current=reviews(CAT.read_text('utf8'))
    assert len(current)==4540 and KEYS<=current.keys()
    assert digest({k:v for k,v in current.items() if k not in KEYS})==b['reviews_sha256']
    p=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
    assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records'])==(4540,4244,4652)
    assert p['catalog_sha256']==sha(CAT.read_text('utf8'))
    print('PASS: 10 new reviews; 4530 prior reviews unchanged; 4244 pending')
if __name__=='__main__':
    assert len(sys.argv)==2 and sys.argv[1] in ('baseline','integrate','verify')
    main(sys.argv[1])
