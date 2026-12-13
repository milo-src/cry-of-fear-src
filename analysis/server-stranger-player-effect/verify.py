"""Verify PASS294 static evidence; never load the target DLL or interpret its code."""
from pathlib import Path
import hashlib, json, os, re, subprocess, sys
sys.dont_write_bytecode = True
P = Path(__file__).resolve().parent
R = P.parents[1]
H = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
J = lambda p: json.loads(p.read_text('utf8'))
from capture import PE, BINARY, EXPECTED

def snapshot():
    return {p.relative_to(P).as_posix(): (H(p), p.stat().st_size, p.stat().st_mtime_ns)
            for p in P.rglob('*') if p.is_file() and '__pycache__' not in p.parts}

def main():
    before = snapshot()
    manifest = J(P/'manifest.json')
    assert set(before)-{'manifest.json'} == set(manifest['files'])
    assert all(before[k][0] == v for k,v in manifest['files'].items())
    pe = PE()
    native = J(P/'native.json')
    scope = J(P/'scope.json')['functions']
    assert (native['primary_count'],native['primary_bytes'],native['instructions']) == (1,1222,304)
    assert len(scope) == len(native['ranges']) == 1 and not native['target_executed']
    row = native['ranges'][0]
    assert row['entry'] == scope[0]['entry'] == '0x100e2560'
    assert row['source'] == scope[0]['source'] and H(R/row['source']) == row['source_sha256'] == scope[0]['source_sha256']
    assert row['bytes'] == scope[0]['bytes'] == 1222
    raw = pe.raw(0x100e2560,1222)
    assert raw.hex() == row['native_hex'] and hashlib.sha256(raw).hexdigest() == row['native_sha256']
    assert row['end_exclusive'] == '0x100e2a26'
    summary = J(P/'rea-summary.json')
    assert summary['result'] == 'PASS' and len(summary['indexed_queries']) == 1 and not summary['unindexed_queries']
    observation = summary['indexed_queries'][0]
    f = P/'rea'/observation['file']
    assert H(f) == observation['sha256']
    evidence = J(f)['structuredContent']; body = evidence['normalized_result']
    assert evidence['operation'] == 'procedure_info' and evidence['subject']['digest']['sha256'] == EXPECTED
    assert evidence['evidence_id'] == observation['evidence_id']
    assert body['entrypoint'] == observation['entry'] == '0x100e2560'
    assert body['length'] == body['body']['total_bytes'] == observation['bytes'] == 1222
    assert body['body']['available'] and not body['body']['non_contiguous']
    assert body['body']['ranges'] == [dict(start='0x100e2560',end='0x100e2a25')]
    rv = J(P/'rea/verification.json')
    assert rv['input_unchanged'] and rv['queries_succeeded'] and not rv['target_executed'] and rv['rea_exit_code'] == 0
    support = J(P/'support.json')
    assert support['binary_sha256'] == EXPECTED and not support['target_executed']
    for pin in support['raw']:
        value = pe.raw(int(pin['address'],16),pin.get('size',pin.get('bytes')))
        assert value.hex() == pin['bytes_hex'] and hashlib.sha256(value).hexdigest() == pin['sha256']
    for dep in support['dependencies']:
        assert H(R/dep.get('source',dep.get('path'))) == dep.get('source_sha256',dep.get('sha256'))
    for r in support.get('ranges',[]):
        value = pe.raw(int(r['entry'],16),r['bytes'])
        assert value.hex() == r['native_hex'] and hashlib.sha256(value).hexdigest() == r['native_sha256']
        if r.get('source'): assert H(R/r['source']) == r['source_sha256']
    notes = J(P/'notes.json')
    assert notes == J(P/'body_notes.json') and len(notes['functions']) == 1
    note = notes['functions'][0]
    assert note['module'] == 'server' and note['address'] == row['entry'] and note['subsystem'] == 'vitals'
    assert row['source'] in note['evidence_paths']
    assert all((R/f).is_file() for f in note['evidence_paths'])
    audit_text = (P/'audit.md').read_text('utf8')
    assert 'PASS' in audit_text
    assert H(P/'body_contract.md') in audit_text and H(P/'body_notes.json') in audit_text
    audit = J(P/'audit_checks.json')
    assert audit['result'] == 'PASS' and not audit['target_executed']
    assert audit['primary_bodies'] == 1 and audit['primary_bytes'] == 1222 and audit['decoded_instruction_count'] == 304
    assert audit['interpreted_cases'] == audit['interpreted_instruction_count'] == 0
    assert len(audit['semantic_points']) == 52 and len(audit['branch_targets']) == 46
    assert audit['native_sha256'] == row['native_sha256']
    outputs = {}
    for script,expected in [('capture.py','native.json'),('support_capture.py','support.json'),('audit_checks.py','audit_checks.json')]:
        out = subprocess.check_output([sys.executable,'-B','-X','utf8',str(P/script)],cwd=R,
              text=True,encoding='utf8',env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'))
        assert json.loads(out) == J(P/expected), script
        outputs[script] = 'PASS'
    assert snapshot() == before and H(BINARY) == EXPECTED
    return dict(result='PASS',target_executed=False,primary_bodies=1,primary_bytes=1222,
        decoded_instruction_count=304,interpreted_cases=0,interpreted_instruction_count=0,
        raw_pins=len(support['raw']),dependencies=len(support['dependencies']),fresh_rea_bodies=1,
        notes=1,replays=outputs,limitations='Static byte/control review only; no interpreted execution, game execution or source/runtime equivalence.')

if __name__ == '__main__':
    print(json.dumps(main(),ensure_ascii=False,indent=2))
