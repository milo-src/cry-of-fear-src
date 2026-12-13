"""Read-only independent verifier for PASS286 portable native refinements.

Run from any cwd: python -B analysis/local/p286_verify_packet.py
Optional --packet overrides analysis/server-rifle-frame-attack.
No target DLL is loaded/executed. Known Python instruction fixtures run with -B.
Correction schema is documented in verify_correction below.
"""
from pathlib import Path
import argparse
import hashlib
import json
import os
import re
import struct
import subprocess
import sys

DIGEST = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
SCOPE = {'a': ('0x10067260', 1615, 364),
         'b': ('0x100678b0', 721, 161),
         'c': ('0x10066540', 2577, 569)}
ORDER = ['0x10066540', '0x10067260', '0x100678b0']
REFINEMENTS = ORDER + ['0x100f5da0']
FIXTURES = {'a': (592, 101439, 364, 364),
            'b': (654, 45255, 161, 161),
            'c': (813, 68383, 567, 569)}
sha = lambda b: hashlib.sha256(b).hexdigest()
load = lambda p: json.loads(p.read_text(encoding='utf8'))


class PE:
    def __init__(self, path):
        self.path = str(path)
        self.data = Path(path).read_bytes()
        assert sha(self.data) == DIGEST, 'Original DLL digest differs'
        b = self.data
        assert b[:2] == b'MZ'
        nt = int.from_bytes(b[60:64], 'little')
        assert b[nt:nt+4] == b'PE\0\0'
        assert int.from_bytes(b[nt+4:nt+6], 'little') == 0x14c
        opt = nt + 24
        assert int.from_bytes(b[opt:opt+2], 'little') == 0x10b
        self.base = int.from_bytes(b[opt+28:opt+32], 'little')
        sh = opt + int.from_bytes(b[nt+20:nt+22], 'little')
        self.sections = []
        for i in range(int.from_bytes(b[nt+6:nt+8], 'little')):
            h = sh + 40*i
            self.sections.append(tuple(int.from_bytes(b[h+k:h+k+4], 'little')
                                       for k in (12, 16, 20)))

    def raw(self, address, size):
        rva = address - self.base
        for start, length, offset in self.sections:
            if start <= rva and rva + size <= start + length:
                p = offset + rva - start
                return self.data[p:p+size]
        raise AssertionError(('Unmapped PE data', hex(address), size))


def parse_asm(assembly, lo, hi, pe):
    """Verify continuation rows as bytes, then decode instruction columns."""
    pos = lo
    result = {}
    rows = 0
    for line in assembly.splitlines():
        match = re.match(r'^\s*([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})(?:\s|$)', line)
        if match:
            address = int(match[1], 16)
            code = bytes.fromhex(match[2])
            assert address == pos, (hex(address), hex(pos))
            assert pe.raw(address, len(code)) == code
            pos += len(code)
            rows += 1
        parts = line.split('\t')
        if len(parts) >= 3 and re.fullmatch('[0-9a-f]{8}:', parts[0]):
            address = int(parts[0][:-1], 16)
            assert address not in result
            result[address] = ' '.join(parts[2].split())
    assert pos == hi, (hex(pos), hex(hi))
    return result, rows


def verify_correction(j, pe):
    """Required JSON: binary_sha256, target_executed:false, new_review_credit:0,
    raw:[{address,size,bytes_hex,sha256,label}]. Additional explanatory keys allowed.
    Required exact pins: getter12B, correct/incorrect descriptors16B, both names.
    """
    assert j['binary_sha256'] == DIGEST
    assert j['target_executed'] is False and j['new_review_credit'] == 0
    pins = {}
    for q in j['raw']:
        address = int(q['address'], 16)
        size = q.get('size', q.get('bytes'))
        assert isinstance(size, int) and size > 0
        code = pe.raw(address, size)
        assert code.hex() == q['bytes_hex'] and sha(code) == q['sha256']
        assert address not in pins, ('Duplicate correction pin', q['address'])
        pins[address] = code
    expected = {
        0x100f5da0: bytes.fromhex('33c03881aa0300000f95c0c3'),
        0x10218c98: struct.pack('<IIIHH', 12, 0x101da58c, 0x3aa, 1, 0),
        0x101da58c: b'm_bJustJumped\0',
        0x10217fe8: struct.pack('<IIIHH', 15, 0x101d96fc, 0x22a4, 1, 0),
        0x101d96fc: b'm_flFlashLightTime\0',
    }
    for address, code in expected.items():
        assert pins[address] == code, ('Correction required exact pin', hex(address))
    process = subprocess.run(['objdump', '-d', '-Mintel', '--start-address=0x100f5da0',
                              '--stop-address=0x100f5dac', pe.path],
                             capture_output=True, text=True, encoding='utf8')
    assert process.returncode == 0, process.stderr
    decoded, _ = parse_asm(process.stdout, 0x100f5da0, 0x100f5dac, pe)
    assert decoded == {0x100f5da0: 'xor eax,eax',
                       0x100f5da2: 'cmp BYTE PTR [ecx+0x3aa],al',
                       0x100f5da8: 'setne al', 0x100f5dab: 'ret'}
    return len(pins)


def verify(packet):
    packet = Path(packet).resolve()
    root = packet.parents[1]
    assert packet.is_dir(), 'Portable packet does not exist: ' + str(packet)
    def repo(value):
        p = (root / value).resolve()
        assert p.is_relative_to(root), ('Path outside repository', value)
        assert not p.is_relative_to(root / 'analysis/local'), ('Nonportable local dependency', value)
        return p
    prior = (packet / 'prior-reviews.txt').read_text(encoding='utf8')
    historical = {}
    for block in re.findall(r'^\[REVIEW server:0x[0-9a-f]+\].*?\[/REVIEW\]', prior, re.M | re.S):
        address = re.match(r'\[REVIEW server:(0x[0-9a-f]+)\]', block)[1]
        assert address not in historical, ('Duplicate old REVIEW', address)
        historical[address] = block
    assert set(REFINEMENTS) <= set(historical), 'All four refined old summaries must be archived'
    audits = {g: load(packet / f'audit-{g}.json') for g in SCOPE}
    pe = PE(audits['a']['binary'])
    allins = {}
    totalbytes = points = rawcount = rowcount = 0
    for group, (entry, length, count) in SCOPE.items():
        audit = audits[group]
        assert audit['binary_sha256'] == DIGEST and audit['target_executed'] is False
        assert audit.get('new_review_credit', 0) == 0
        assert len(audit['ranges']) == 1
        r = audit['ranges'][0]
        assert r['entry'] == entry and r.get('start', entry) == entry
        lo, hi = int(entry, 16), int(r['end_exclusive'], 16)
        assert r['bytes'] == hi-lo == length
        code = pe.raw(lo, length)
        assert code.hex() == r['native_hex'] and sha(code) == r['native_sha256']
        assert sha(repo(r['source']).read_bytes()) == r['source_sha256']
        expected = {int(q['address'], 16): q['instruction'] for q in r['instructions']}
        assert len(expected) == len(r['instructions']) == count
        asm = (packet / (entry[2:] + '.asm')).read_text(encoding='utf8')
        saved, rows = parse_asm(asm, lo, hi, pe)
        assert saved == expected
        embedded, _ = parse_asm(r['assembly'], lo, hi, pe)
        assert embedded == expected
        proc = subprocess.run(['objdump', '-d', '-Mintel', f'--start-address={entry}',
                               f'--stop-address={r["end_exclusive"]}', audit['binary']],
                              capture_output=True, text=True, encoding='utf8')
        assert proc.returncode == 0, proc.stderr
        fresh, _ = parse_asm(proc.stdout, lo, hi, pe)
        assert fresh == expected
        assert not set(allins) & set(expected)
        allins.update(expected)
        rowcount += rows
        totalbytes += length
        for q in audit['raw']:
            size = q.get('size', q.get('bytes'))
            assert isinstance(size, int) and size > 0
            code = pe.raw(int(q['address'], 16), size)
            assert code.hex() == q['bytes_hex'] and sha(code) == q['sha256']
            rawcount += 1
        for d in audit['dependencies']:
            value = d.get('source', d.get('path'))
            if value:
                digest = d.get('source_sha256', d.get('sha256'))
                assert sha(repo(value).read_bytes()) == digest, value
            for key in ('review', 'catalog_review'):
                if key in d:
                    assert historical[d['address']] == d[key], (group, d['address'], key)
            assert value or 'review' in d or 'catalog_review' in d
        for q in audit.get('points', []) + audit.get('semantic_points', []):
            assert expected[int(q['address'], 16)] == q.get('instruction', q.get('exact_instruction'))
            points += 1
        if 'fixtures' in audit:
            f = audit['fixtures']
            for pathkey, hashkey in [('script', 'script_sha256'), ('report', 'report_sha256')]:
                assert sha(repo(f[pathkey]).read_bytes()) == f[hashkey]
            assert f['target_executed'] is False and f['new_review_credit'] == 0
    assert totalbytes == 4913 and len(allins) == 1094
    # Branch operands independently derived from relative opcodes, not pseudocode.
    branches = 0
    for address, instruction in allins.items():
        op = pe.raw(address, 1)[0]
        dest = None
        if op in (0xe8, 0xe9):
            dest = address+5+struct.unpack('<i', pe.raw(address+1, 4))[0]
        elif op == 0xeb or 0x70 <= op <= 0x7f:
            dest = address+2+struct.unpack('<b', pe.raw(address+1, 1))[0]
        elif op == 0x0f and 0x80 <= pe.raw(address+1, 1)[0] <= 0x8f:
            dest = address+6+struct.unpack('<i', pe.raw(address+2, 4))[0]
        if dest is not None:
            dest &= 0xffffffff
            assert instruction.endswith(hex(dest)), (hex(address), instruction, hex(dest))
            for entry, length, _ in SCOPE.values():
                lo = int(entry, 16)
                if lo <= dest < lo+length:
                    assert dest in allins
            branches += 1
    correction_pins = verify_correction(load(packet / 'correction.json'), pe)
    # Original author hashes are documentary provenance in frozen peer reports;
    # local draft files are deliberately not required for portable verification.
    mapping = load(packet / 'portability.json')['files']
    seen_sources = set()
    seen_portable = set()
    mapped_by_group = {g: set() for g in SCOPE}
    peertexts = {g: (packet / f'review-{g}.md').read_text(encoding='utf8') for g in SCOPE}
    for q in mapping:
        source = q.get('source', q.get('original'))
        source_sha = q.get('source_sha256', q.get('original_sha256'))
        assert re.fullmatch('[0-9a-f]{64}', source_sha)
        portable = q['portable']
        assert source not in seen_sources and portable not in seen_portable
        seen_sources.add(source)
        seen_portable.add(portable)
        assert sha(repo(portable).read_bytes()) == q['portable_sha256'], portable
        match = re.fullmatch(r'p286_([abc])(.+)', Path(source).name)
        assert match, ('Unexpected author provenance source', source)
        group, suffix = match.groups()
        mapped_by_group[group].add(suffix)
        assert source_sha in peertexts[group], ('Peer report lacks original SHA', source)
    for group in SCOPE:
        assert mapped_by_group[group] == {'.md', '.json', '_capture.py', '_fixtures.py', '_fixtures.md'}
        assert 'PASS' in peertexts[group]
    assert len(mapping) == 15
    # Fresh REA procedure_info evidence has its original query order.
    rea = packet / 'rea'
    assert load(rea / 'verification.json') == dict(input_unchanged=True, queries_succeeded=True,
                                                  target_executed=False, rea_exit_code=0)
    request = load(rea / 'request.json')
    assert request['sha256'] == DIGEST and request['target_executed'] is False
    assert request['queries'] == [dict(name='procedure_info', arguments=dict(procedure=a)) for a in ORDER]
    records = load(rea / 'evidence.json')['records']
    assert len(records) == 3
    index = load(root / 'decompiled/server/partial-pass/index.json')
    ranges = {a['ranges'][0]['entry']: a['ranges'][0] for a in audits.values()}
    for i, address in enumerate(ORDER):
        x = load(rea / f'{i:03d}-procedure_info.json')['structuredContent']
        assert x in records and x['subject']['digest']['sha256'] == DIGEST
        assert x['operation'] == 'procedure_info' and x['parameters']['procedure'] == address
        assert x['provider']['id'] == 'ghidra' and x['provider']['version'] == '12.1.4'
        result = x['normalized_result']
        r = ranges[address]
        old = next(q for q in index['functions'] if q['address'] == address)
        assert old['sha256'] == r['source_sha256']
        assert result['entrypoint'] == address
        body = result['body']
        assert body['available'] and body['contains_entry'] and not body['non_contiguous']
        expected = [dict(start=address, end=hex(int(r['end_exclusive'], 16)-1))]
        assert body['ranges'] == old['body']['ranges'] == expected
        assert body['total_bytes'] == body['span_bytes'] == r['bytes']
    results = {}
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
    for group, expected in FIXTURES.items():
        process = subprocess.run([sys.executable, '-B', '-X', 'utf8', str(packet / f'fixtures_{group}.py')],
                                 cwd=root, env=env, capture_output=True, text=True, encoding='utf8')
        assert process.returncode == 0, (group, process.stdout, process.stderr)
        f = json.loads(process.stdout)
        assert f.get('result', 'PASS') == 'PASS' and f['target_executed'] is False
        actual = (f['cases'], f['steps'], f.get('covered_instructions', f.get('covered')),
                  f.get('total_instructions', f.get('instructions')))
        assert actual == expected, (group, actual, expected)
        assert f.get('new_review_credit', 0) == 0
        assert f['uncovered'] == (['0x10066b4f', '0x10066e0f'] if group == 'c' else [])
        results[group] = f
        if 'fixtures' in audits[group]:
            reported = audits[group]['fixtures']
            for key in ('cases', 'steps', 'covered_instructions', 'total_instructions', 'uncovered'):
                assert reported[key] == f[key]
    notes = load(packet / 'notes.json')
    assert notes.get('new_review_credit', 0) == 0
    functions = notes['functions']
    assert [q['address'] for q in functions] == REFINEMENTS
    for q in functions:
        assert q['module'] == 'server'
        assert q.get('new_review_credit', 0) == 0
        assert q['summary_ru'] and q['details_ru'] and q['evidence_paths']
        for value in q['evidence_paths']:
            assert repo(value).is_file(), value
    contract = (packet / 'contract.md').read_text(encoding='utf8')
    for address in REFINEMENTS + ['0x10218c98', '0x10217fe8']:
        assert address[2:] in contract.lower(), ('Contract omits scope/correction', address)
    assert 'm_bJustJumped' in contract and 'm_flFlashLightTime' in contract
    return dict(result='PASS', target_executed=False, new_review_credit=0, new_c=0,
                refined_records=4, primary_bodies=3, primary_bytes=totalbytes,
                support_bytes=12, total_native_bytes=totalbytes+12,
                support_decoded_instructions=4, total_native_instructions=len(allins)+4,
                decoded_instructions=len(allins), assembly_byte_rows=rowcount,
                native_branch_checks=branches, raw_records=rawcount,
                correction_raw_records=correction_pins, semantic_checkpoints=points,
                rea_queries=3, historical_review_snapshots=len(historical),
                portable_author_files=len(mapping), native_subset_fixtures=results,
                limits='Three complete local native bodies plus corrected getter provenance; external helpers mocked. '
                       'Two Frame CRT callsites static-only. No DLL/game execution, reconstructed-source percentage '
                       'or whole-game/runtime equivalence claim.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    default = Path(__file__).resolve().parents[2] / 'analysis/server-rifle-frame-attack'
    parser.add_argument('--packet', type=Path, default=default)
    args = parser.parse_args()
    print(json.dumps(verify(args.packet), ensure_ascii=False, indent=2))
