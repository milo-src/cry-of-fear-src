"""PASS290 static packet verifier. Never executes the original game or DLL.

Run with --replay to repeat the explicitly mocked decoded-instruction fixtures.
Captures and fixtures must emit JSON on stdout and leave the packet untouched.
"""
from pathlib import Path
import argparse, hashlib, json, os, re, struct, subprocess, sys
sys.dont_write_bytecode = True
P = Path(__file__).resolve().parent
R = P.parents[1]
H = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
J = lambda p: json.loads(p.read_text('utf8'))
SHA = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'

def require(ok, message):
    if not ok:
        raise ValueError(message)

def snapshot():
    return {p.relative_to(P).as_posix(): (H(p), p.stat().st_size, p.stat().st_mtime_ns)
            for p in P.rglob('*') if p.is_file() and '__pycache__' not in p.parts}

def main(replay):
    before = snapshot()
    manifest = J(P/'manifest.json')
    require(set(before)-{'manifest.json'} == set(manifest['files']), 'Exact manifest inventory')
    for name, digest in manifest['files'].items():
        require(before[name][0] == digest, 'Manifest hash ' + name)
    native = J(P/'native.json')
    binary = Path(native['binary'])
    b = binary.read_bytes()
    require(hashlib.sha256(b).hexdigest() == SHA, 'Original DLL SHA256')
    nt = struct.unpack_from('<I', b, 60)[0]
    op = nt+24
    sz = struct.unpack_from('<H', b, nt+20)[0]
    base = struct.unpack_from('<I', b, op+28)[0]
    require(b[:2] == b'MZ' and b[nt:nt+4] == b'PE\0\0' and
            struct.unpack_from('<H', b, op)[0] == 0x10b, 'Original PE32')
    sections = [struct.unpack_from('<8sIIII', b, op+sz+40*i)
                for i in range(struct.unpack_from('<H', b, nt+6)[0])]
    def raw(a, n):
        for _, vs, rva, rs, rp in sections:
            d = a-base-rva
            if 0 <= d and d+n <= rs:
                return b[rp+d:rp+d+n]
        raise ValueError('Unmapped address ' + hex(a))
    def validate_native(row):
        a = int(row['entry'], 16)
        n = row['bytes']
        q = raw(a, n)
        require(q.hex() == row['native_hex'] and hashlib.sha256(q).hexdigest() ==
                row['native_sha256'], 'Native bytes '+row['entry'])
        asm = subprocess.check_output(['objdump', '-d', '-Mintel', '--insn-width=16',
              f'--start-address={a}', f'--stop-address={a+n}', str(binary)], text=True)
        pc = a
        ins = []
        for line in asm.splitlines():
            m = re.match(r'\s*([0-9a-f]{8}):\s*([0-9a-f ]+)\t(.+)$', line)
            if m:
                at = int(m[1], 16)
                chunk = bytes.fromhex(m[2])
                require(at == pc and raw(at, len(chunk)) == chunk, 'Instruction byte continuity')
                pc += len(chunk)
                ins.append(dict(address=hex(at), instruction=' '.join(m[3].split())))
        require(pc == a+n and ins == row['instructions'], 'Decoded instruction array '+row['entry'])
        return len(ins)
    rows = J(P/'scope.json')['functions']
    scope = {r['entry']: r for r in rows}
    primary = {r['entry']: r for r in native['ranges']}
    require(len(rows) == len(native['ranges']) == len(scope) == len(primary) == 19 and
            set(scope) == set(primary), '19 unique saved bodies')
    count = 0
    for a, row in primary.items():
        s = scope[a]
        require(row['bytes'] == s['bytes'] and row['source'] == s['source'] and
                H(R/row['source']) == row['source_sha256'] == s['source_sha256'], 'Saved source '+a)
        m = re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive',
                      (R/row['source']).read_text('utf8'))
        require(m and int(m[1], 16) == int(a, 16) and int(m[2], 16)+1 ==
                int(row['end_exclusive'], 16) == int(a, 16)+row['bytes'], 'Canonical bounds '+a)
        count += validate_native(row)
    require(sum(r['bytes'] for r in primary.values()) == 2847 and count == 786, 'Primary extent')
    require(native['primary_count'] == 19 and native['primary_bytes'] == 2847 and
            native['instructions'] == 786 and native['binary_sha256'] == SHA and
            native['target_executed'] is False, 'Native capture metadata')
    pins = deps = 0
    for g in 'abc':
        d = J(P/(g+'_support.json'))
        require(d['binary_sha256'] == SHA and d['target_executed'] is False, 'Support provenance '+g)
        for pin in d.get('raw', []):
            q = raw(int(pin['address'], 16), pin.get('size', pin.get('bytes')))
            require(q.hex() == pin['bytes_hex'] and hashlib.sha256(q).hexdigest() == pin['sha256'],
                    'Raw support pin '+g+pin['address'])
            pins += 1
        for dep in d.get('dependencies', []):
            name = dep.get('source', dep.get('path'))
            require(H(R/name) == dep.get('source_sha256', dep.get('sha256')), 'Support dependency '+name)
            deps += 1
        for row in d.get('ranges', []) + d.get('support_ranges', []):
            validate_native(row)
            if row.get('source'):
                require(H(R/row['source']) == row['source_sha256'], 'Support source')
    identity = J(P/'c_support.json')
    require(len(identity['classes']) == 1, 'One target class')
    c = identity['classes'][0]
    require(c['name'] == 'CZombie' and c['vptr'] == '0x101b9b74' and
            c['factory'] == '0x10071950' and c['allocation_bytes'] == 0x36c and
            c['vtable_slots'] == len(c['slots']) == 145 and c['parent_vptr'] == '0x101a4a3c',
            'CZombie native identity')
    overrides = set()
    for i, slot in enumerate(c['slots']):
        a = struct.unpack('<I', raw(0x101b9b74+4*i, 4))[0]
        p = struct.unpack('<I', raw(0x101a4a3c+4*i, 4))[0]
        require(slot['offset'] == hex(4*i) and slot['entry'] == hex(a) and
                slot['parent_entry'] == hex(p) and slot['is_override'] == (a != p), 'Vtable slot')
        if a != p:
            overrides.add(hex(a))
    require(len(overrides) == 14 and overrides | {'0x10071950', '0x10071a10', '0x10071dc0',
            '0x100727a0', '0x100727b0'} == set(primary), 'Own-method scope closure')
    own_exports = [e for e in identity['exports'] if e['entry'] in primary]
    require(own_exports == [dict(name='monster_slower', entry='0x100727a0', ordinal=702),
                            dict(name='monster_zombie', entry='0x100727b0', ordinal=715)], 'Entity exports')
    require({d['global_address']: d['cvar'] for d in identity['skill_bindings']} == {
        '0x102267b0': 'sk_zombie_health', '0x102267b4': 'sk_zombie_dmg_one_slash',
        '0x102267b8': 'sk_zombie_dmg_both_slash'}, 'Skill producer bindings')
    helper = identity['omitted_helper']
    require(helper['entry'] == '0x100722b0' and helper['end_exclusive'] == '0x1007252d' and
            helper['bytes'] == 637 and helper['source'] is None and
            helper['canonical_source_present'] is False and helper['new_review_credit'] == 0,
            'Omitted native helper provenance')
    require(validate_native(helper) == 150, 'Omitted helper full decoded extent')
    require(identity['switch_targets'] == ['0x100723c2', '0x100723e3', '0x10072404', '0x10072425'],
            'Omitted helper four-target switch')
    gaps = identity['interfunction_gaps']
    require(len(gaps) == 18, 'Interfunction gap count')
    nonpadding = []
    for gap in gaps:
        a = int(gap['start'],16)
        e = int(gap['end_exclusive'],16)
        q = raw(a,e-a)
        padding = all(v in (0x90,0xcc) for v in q)
        require(q.hex() == gap['bytes_hex'] and gap['only_padding'] == padding, 'Gap byte identity')
        if not padding:
            nonpadding.append((a,e))
    require(nonpadding == [(0x100722a8,0x10072540)], 'One executable gap, never classified as padding')
    refs = identity['references']
    require([(r['address'],r['target']) for r in refs['absolute_dword_candidates']] ==
            [('0x10072530','0x100723c2'),('0x10072534','0x100723e3'),
             ('0x10072538','0x10072404'),('0x1007253c','0x10072425')], 'Only own switch pointers in bounded scan')
    require([(r['address'],r['target'],r['opcode']) for r in refs['relative_e8_e9_candidates']] ==
            [('0x100724d4','0x100724d9','0xe8')], 'Raw relative byte candidate')
    decoded_pcs = {r['address'] for r in helper['instructions']}
    require('0x100724d4' not in decoded_pcs and '0x100724d2' in decoded_pcs and
            raw(0x100724d2,10).hex() == 'c786e800000000000000', 'Embedded E8 is not a call instruction')
    summary = J(P/'rea-summary.json')
    require(summary['result'] == 'PASS' and len(summary['indexed_queries']) == 19, 'REA indexed queries')
    seen = set()
    for row in summary['indexed_queries']:
        f = P/'rea'/row['file']
        require(H(f) == row['sha256'], 'REA file hash')
        j = J(f)['structuredContent']
        d = j['normalized_result']
        a = d['entrypoint']
        require(a == row['entry'] and a in primary and a not in seen, 'REA unique identity')
        seen.add(a)
        require(j['operation'] == 'procedure_info' and j['subject']['digest']['sha256'] == SHA and
                j['evidence_id'] == row['evidence_id'], 'REA origin')
        require(d['length'] == d['body']['total_bytes'] == row['bytes'] == primary[a]['bytes'] and
                d['body']['available'] and not d['body']['non_contiguous'], 'REA body extent')
        require(d['body']['ranges'] == [dict(start=a, end=hex(int(a,16)+primary[a]['bytes']-1))], 'REA body ranges')
    require(J(P/'rea/verification.json')['input_unchanged'] is True and
            J(P/'rea/verification.json')['target_executed'] is False, 'REA immutable input')
    require(len(summary['unindexed_queries']) == 2, 'Two explicit missing-procedure observations')
    for row in summary['unindexed_queries']:
        f = P/'rea'/row['file']
        require(H(f) == row['sha256'], 'Missing-procedure evidence hash')
        result = J(f)
        require(result['isError'] is True, 'Missing procedure not counted as successful query')
        error = json.loads(result['content'][0]['text'])['error']
        require(error['message'] == row['message'] and
                'No procedure exists at the requested address: ram:0x100722b0' in error['message'],
                'Explicit provider inventory boundary')
    require(J(P/'rea/verification.json')['queries_succeeded'] is False and
            J(P/'rea/verification.json')['rea_exit_code'] == 0, 'Partial query result and successful REA cleanup')
    authors = []
    for g, expected_count in [('a', 11), ('b', 8)]:
        notes = J(P/(g+'_notes.json'))['functions']
        require(len(notes) == expected_count, 'Author scope '+g)
        authors += notes
    notes = J(P/'notes.json')['functions']
    require(notes == authors and len(notes) == 19 and {n['address'] for n in notes} == set(primary), 'Merged notes')
    for n in notes:
        require(n['module'] == 'server' and n['subsystem'] == 'monsters' and
                primary[n['address']]['source'] in n['evidence_paths'], 'Note scope '+n['address'])
        for ref in n['evidence_paths']:
            require((R/ref).is_file(), 'Note evidence '+ref)
    expected_peer_files = {
        g: [g+suffix for suffix in ['_contract.md','_notes.json','_support.json','_prior_reviews.txt',
                                    '_support_capture.py','_fixtures.py','_fixtures.json']]
        for g in 'ab'}
    expected_peer_files['c'] = ['c_contract.md','c_support.json','c_prior_reviews.txt','c_capture.py',
                                'c_fixtures.py','c_fixtures.json']
    require(set(manifest['peer_bound_files']) == set('abc') and
            all(set(manifest['peer_bound_files'][g]) == set(expected_peer_files[g]) for g in 'abc'),
            'All author artifacts require independent peer binding')
    for g, files in manifest['peer_bound_files'].items():
        peer = (P/(g+'_peer.md')).read_text('utf8')
        require('Result: **PASS**' in peer, 'Independent peer '+g)
        for f in files:
            require(H(P/f) in peer, 'Peer hash binding '+f)
    require(set(manifest['fixture_metrics']) == set('abc'), 'Both saved-body groups and omitted helper fixtures')
    for g, metrics in manifest['fixture_metrics'].items():
        report = J(P/(g+'_fixtures.json'))
        require(report['result'] == 'PASS' and report['target_executed'] is False, 'Fixture result '+g)
        metric_keys = ['cases', 'steps', 'reached_instructions', 'total_instructions'] if g == 'c' else [
            'cases', 'decoded_steps', 'covered_instructions', 'total_instructions']
        require([report[k] for k in metric_keys]
                == metrics and report['cases'] > 0, 'Fixture frozen metrics '+g)
        if g in 'ab':
            require(report['total_instructions'] == {'a':256, 'b':530}[g], 'Primary fixture instruction universe')
            missing = [v if isinstance(v,str) else v['address'] for v in report['missing']]
            require(report['covered_instructions'] == {'a':251, 'b':529}[g] and missing == {
                'a':['0x10071def','0x10071df1','0x10071df6','0x10071df7','0x10071df8'],
                'b':['0x100725fc']}[g], 'Explicit static-only instructions')
        else:
            require(report['new_review_credit'] == report['canonical_c_files'] == 0 and
                    report['manual_native_helpers'] == 1 and report['manual_native_bytes'] == 637 and
                    report['reached_instructions'] == report['total_instructions'] == 150 and
                    report['static_only_instructions'] == [], 'Separate omitted-helper fixture coverage')
    pairs = [('capture.py', 'native.json'), ('a_support_capture.py', 'a_support.json'),
             ('b_support_capture.py', 'b_support.json'), ('c_capture.py', 'c_support.json')]
    if replay:
        pairs += [(g+'_fixtures.py', g+'_fixtures.json') for g in manifest['fixture_metrics']]
    outputs = {}
    for script, expected in pairs:
        out = subprocess.check_output([sys.executable, '-B', '-X', 'utf8', str(P/script)], cwd=R,
              text=True, encoding='utf8', env=dict(os.environ, PYTHONDONTWRITEBYTECODE='1'))
        require(json.loads(out) == J(P/expected), 'Deterministic stdout replay '+script)
        outputs[script] = 'PASS'
    require(snapshot() == before and H(binary) == SHA, 'Replay changed packet or original DLL')
    return dict(result='PASS', target_executed=False, primary_bodies=19, primary_bytes=2847,
                primary_instructions=count, raw_pins=pins, dependencies=deps, fresh_rea_bodies=19,
                notes=19, omitted_native_helper=dict(bytes=637, instructions=150, new_review_credit=0), replays=outputs,
                limitations='Static analysis and decoded instructions with external mocks; no source/runtime equivalence.')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--replay', action='store_true')
    print(json.dumps(main(parser.parse_args().replay), ensure_ascii=False, indent=2))
