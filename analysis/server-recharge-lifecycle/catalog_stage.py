"""One-shot integration of eleven CRecharge bodies, preserving old reviews."""
from pathlib import Path
import hashlib, json, re, subprocess, sys
ROOT=Path(__file__).resolve().parents[2]
OUT=Path(__file__).resolve().parent
CAT=ROOT/'decompiled/FUNCTION_CATALOG.txt'
ENTRIES='100b2b00 100b2b60 100b2b80 100b2cb0 100b2d50 100b2d80 100b2db0 100b2df0 100b2e50 100b2ee0 100b3170'.split()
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
        assert not bp.exists() and len(r)==4519 and not KEYS.intersection(r)
        bp.write_text(json.dumps({'reviewed':len(r),'reviews_sha256':digest(r),'catalog_sha256':sha(s)},indent=2)+'\n',encoding='utf8')
        return
    b=json.loads(bp.read_text('utf8'))
    if mode=='integrate':
        assert len(r)==b['reviewed'] and digest(r)==b['reviews_sha256'] and sha(s)==b['catalog_sha256']
        notes=[]
        for prefix in ('actions','lifecycle'):
            notes+=json.loads((OUT/(prefix+'_notes.json')).read_text('utf8'))['functions']
        assert len(notes)==11 and {n['module']+':'+n['address'] for n in notes}==KEYS
        for n in notes:
            assert all((ROOT/p).is_file() for p in n['evidence_paths'])
        assert (OUT/'review.md').is_file() and (OUT/'contract.md').is_file()
        (OUT/'notes.json').write_text(json.dumps({'functions':sorted(notes,key=lambda n:n['address'])},ensure_ascii=False,indent=2)+'\n',encoding='utf8')
        route='  CRECHARGE 2026-12-15 — analysis/server-recharge-lifecycle/contract.md: создание, ключи карты, заряд/таймер/звуки, Save/Restore; 11 полных тел и отдельные ограничения статического анализа.\n'
        s=s.replace('[/WORKBOARD]',route+'[/WORKBOARD]')
        line='  Актуально: 2026-12-15. CRecharge:4530 REVIEW /4642 файлов из8896 C,4254 pending адресов. Статический разбор:52.18% C-файлов;51.57% адресных записей. Восстановленные собираемые исходники: процент не оценён. Только реверс/документация. Продолжать до исчерпания доступного лимита; без сбросов и покупок.'
        s=re.sub(r'^  Актуально: .*$',lambda m:line,s,flags=re.M)
        CAT.write_text(s,encoding='utf8',newline='\n')
        print(run([sys.executable,'-B','-X','utf8','tools/catalog_decompiled.py','--notes',str(OUT/'notes.json')]))
    current=reviews(CAT.read_text('utf8'))
    assert len(current)==4530 and KEYS<=current.keys()
    assert digest({k:v for k,v in current.items() if k not in KEYS})==b['reviews_sha256']
    p=json.loads((ROOT/'decompiled/PROGRESS.json').read_text('utf8'))
    assert (p['totals']['reviewed'],p['totals']['unreviewed'],p['totals']['c_files_in_reviewed_records'])==(4530,4254,4642)
    assert p['catalog_sha256']==sha(CAT.read_text('utf8'))
    print('PASS: 11 new reviews; 4519 prior reviews unchanged; 4254 pending')
if __name__=='__main__':
    assert len(sys.argv)==2 and sys.argv[1] in ('baseline','integrate','verify')
    main(sys.argv[1])
