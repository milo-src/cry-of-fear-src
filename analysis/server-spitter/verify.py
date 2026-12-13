"""PASS292 static packet verifier. Never executes the original game or DLL.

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
    require(sum(r['bytes'] for r in primary.values()) == 3199 and count == 873, 'Primary extent')
    require(native['primary_count'] == 19 and native['primary_bytes'] == 3199 and
            native['instructions'] == 873 and native['binary_sha256'] == SHA and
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
    require(c['name'] == 'CSpitter' and c['vptr'] == '0x101ba038' and
            c['factory'] == '0x100730c0' and c['allocation_bytes'] == 0x378 and
            c['vtable_slots'] == len(c['slots']) == 145 and c['parent_vptr'] == '0x101a4a3c',
            'CSpitter native identity')
    overrides = set()
    for i, slot in enumerate(c['slots']):
        a = struct.unpack('<I', raw(0x101ba038+4*i, 4))[0]
        p = struct.unpack('<I', raw(0x101a4a3c+4*i, 4))[0]
        require(slot['offset'] == hex(4*i) and slot['entry'] == hex(a) and
                slot['parent_entry'] == hex(p) and slot['is_override'] == (a != p), 'Vtable slot')
        if a != p:
            overrides.add(hex(a))
    require(len(overrides) == 15 and overrides | {'0x100730c0', '0x10073120',
            '0x10073300','0x10073e40'} == set(primary), 'Own-method scope closure')
    own_exports = [e for e in identity['exports'] if e['entry'] in primary]
    require(own_exports == [dict(name='?ActivateSpitter@CSpitter@@QAEXXZ',entry='0x10073120',ordinal=3),
                            dict(name='?InactiveThink@CSpitter@@QAEXXZ',entry='0x10073300',ordinal=147),
                            dict(name='monster_spitter', entry='0x10073e40', ordinal=705)], 'Entity and named exports')
    slots = {s['offset']: s['entry'] for s in c['slots']}
    require(slots['0x64'] == '0x10073c50' and slots['0x60'] == '0x1008c4d0' and
            slots['0x134'] == '0x100735a0', 'TakeDamage/Think override and inherited TraceAttack')
    require({d['global_address']: d['cvar'] for d in identity['skill_bindings']} == {
        '0x10226738': 'sk_spitter_health'}, 'Skill producer bindings')
    own_desc = identity['own_descriptors']
    require([(d['type'],d['name'],d['offset'],d['count'],d['flags']) for d in own_desc] ==
            [(10,'m_iActivated','0x370',1,0),(10,'m_iActivating','0x374',1,0)], 'Own serialized state')
    for i,d in enumerate(own_desc):
        a=0x10212d48+16*i
        typ,name,off,n,flags=struct.unpack('<IIIHH',raw(a,16))
        require(d['address']==hex(a) and (typ,hex(off),n,flags)==(d['type'],d['offset'],d['count'],d['flags'])
                and raw(name,len(d['name'])+1)==d['name'].encode()+b'\0', 'Own descriptor native pin')
    descriptors = identity['monster_descriptors']
    require(len(descriptors) == 49, 'Inherited save descriptors')
    for i, d in enumerate(descriptors):
        a = 0x10216e08 + 16*i
        typ, name, off, field_count, flags = struct.unpack('<IIIHH', raw(a,16))
        require(d['address'] == hex(a) and d['type'] == typ and d['offset'] == hex(off)
                and d['count'] == field_count and d['flags'] == flags, 'Descriptor layout')
        require(raw(name,len(d['name'])+1) == d['name'].encode()+b'\0', 'Descriptor name')
    producer = identity['skill_producer']
    q = raw(int(producer['entry'],16), producer['bytes'])
    require(q.hex() == producer['native_hex'] and hashlib.sha256(q).hexdigest() ==
            producer['native_sha256'] and H(R/producer['source']) == producer['source_sha256'],
            'Skill producer native/source identity')
    helper = identity['omitted_helper']
    require(helper['entry'] == '0x100731a0' and helper['end_exclusive'] == '0x100731f2' and
            helper['bytes'] == 82 and helper['source'] is None and helper['new_review_credit'] == 0 and
            helper['canonical_source_present'] is False, 'Omitted helper provenance')
    require(validate_native(helper) == 25, 'Complete omitted helper decode')
    gaps = identity['interfunction_gaps']
    require(len(gaps) == 18, 'Interfunction gap count')
    ordered = sorted(primary.values(), key=lambda r:int(r['entry'],16)); nonpadding=[]
    for gap, first, second in zip(gaps, ordered, ordered[1:]):
        a = int(first['entry'],16)+first['bytes']; e = int(second['entry'],16)
        q = raw(a,e-a); padding=all(v in (0x90,0xcc) for v in q)
        require(gap['start'] == hex(a) and gap['end_exclusive'] == hex(e) and
                q.hex() == gap['bytes_hex'] and gap['only_padding'] == padding, 'Exact interfunction gap')
        if not padding:nonpadding.append((a,e))
    require(nonpadding == [(0x10073192,0x10073200)] and raw(0x10073192,14)==b'\xcc'*14 and
            raw(0x100731f2,14)==b'\xcc'*14, 'One82-byte executable gap with padding on both sides')
    refs=identity['references']
    require(refs['target_start']=='0x100731a0' and refs['target_end_exclusive']=='0x100731f2' and
            refs['absolute_dword_candidates']==[] and refs['relative_e8_e9_candidates']==[], 'Bounded reference report')
    # Independently reject any raw stored-pointer or relative-byte candidate into the entire helper.
    for _,vs,rva,rs,rp in sections:
        q=b[rp:rp+rs]
        for i in range(max(0,len(q)-3)):
            if 0x100731a0 <= struct.unpack_from('<I',q,i)[0] < 0x100731f2:
                raise ValueError('Unexpected stored-pointer candidate')
        for i in range(max(0,len(q)-4)):
            if q[i] in (0xe8,0xe9):
                target=(base+rva+i+5+struct.unpack_from('<i',q,i+1)[0])&0xffffffff
                require(not 0x100731a0 <= target < 0x100731f2, 'Unexpected relative-byte candidate')
    summary = J(P/'rea-summary.json')
    require(summary['result'] == 'PASS' and len(summary['indexed_queries']) == 19, 'REA indexed queries')
    requests = J(P/'rea/request.json')
    require(requests['sha256'] == SHA and requests['target_executed'] is False and
            len(requests['queries']) == 21, 'Retained REA request provenance')
    require(requests['queries'][-2:] == [dict(name='procedure_info',
            arguments=dict(procedure='ram:0x100731a0'))] * 2,
            'Missing-helper observations are duplicate procedure_info requests')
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
        f=P/'rea'/row['file']; require(H(f)==row['sha256'], 'Missing lookup hash')
        result=J(f);require(result['isError'] is True, 'Missing procedure remains explicit error')
        error=json.loads(result['content'][0]['text'])['error']
        require(error['message']==row['message'] and
                'No procedure exists at the requested address: ram:0x100731a0' in error['message'],
                'Provider inventory boundary')
    require(J(P/'rea/verification.json')['queries_succeeded'] is False and
            J(P/'rea/verification.json')['rea_exit_code'] == 0, 'Partial queries and successful REA cleanup')
    authors = []
    for g, expected_count in [('a', 10), ('b', 4), ('c', 5)]:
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
    expected_peer_files['c'] = ['c_contract.md','c_notes.json','c_support.json','c_prior_reviews.txt','c_capture.py',
                                'c_fixtures.py','c_fixtures.json','c_helper_fixtures.py','c_helper_fixtures.json']
    require(set(manifest['peer_bound_files']) == set('abc') and
            all(set(manifest['peer_bound_files'][g]) == set(expected_peer_files[g]) for g in 'abc'),
            'All author artifacts require independent peer binding')
    for g, files in manifest['peer_bound_files'].items():
        peer = (P/(g+'_peer.md')).read_text('utf8')
        require('Result: **PASS**' in peer, 'Independent peer '+g)
        for f in files:
            require(H(P/f) in peer, 'Peer hash binding '+f)
    require(set(manifest['fixture_metrics']) == set('abc'), 'All three saved-body fixture groups')
    universes = {'a':251, 'b':419, 'c':203}
    for g, metrics in manifest['fixture_metrics'].items():
        report = J(P/(g+'_fixtures.json'))
        require(report['result'] == 'PASS' and report['target_executed'] is False, 'Fixture result '+g)
        keys = ['cases', 'decoded_steps', 'covered_instructions', 'total_instructions']
        require([report[k] for k in keys] == metrics and report['cases'] > 0,
                'Fixture frozen metrics '+g)
        require(report['total_instructions'] == universes[g], 'Primary fixture instruction universe')
        missing = [v if isinstance(v,str) else v['address'] for v in report['missing']]
        expected_missing = {'a':['0x1007344f','0x10073451','0x10073456','0x10073457','0x10073458'], 'b':['0x10073d0c'], 'c':[]}[g]
        require(manifest['static_only_instructions'][g] == expected_missing, 'Reviewed coverage exclusions')
        require(missing == expected_missing and report['covered_instructions'] + len(missing) == universes[g],
                'Explicit static-only instructions '+g)
    require(raw(0x1008ac70,5).hex() == '33c0c20400' and raw(0x10087940,3).hex() == 'c20000',
            'Original fixed-false ShouldGib and empty CallGib wrappers')
    a_report = J(P/'a_fixtures.json')
    require(a_report['cases'] == a_report['completed_cases'] + len(a_report['symbolic_faults']) and
            len(a_report['symbolic_faults']) == 4, 'Factory failures remain symbolic faults')
    helper_report=J(P/'c_helper_fixtures.json')
    require(helper_report['result']=='PASS' and helper_report['target_executed'] is False and
            helper_report['covered_instructions']==helper_report['total_instructions']==25 and
            helper_report['missing']==[] and helper_report['new_review_credit']==0, 'Separate omitted helper fixtures')
    pairs = [('capture.py', 'native.json'), ('a_support_capture.py', 'a_support.json'),
             ('b_support_capture.py', 'b_support.json'), ('c_capture.py', 'c_support.json')]
    if replay:
        pairs += [(g+'_fixtures.py', g+'_fixtures.json') for g in manifest['fixture_metrics']]
        pairs += [('c_helper_fixtures.py','c_helper_fixtures.json')]
    outputs = {}
    for script, expected in pairs:
        out = subprocess.check_output([sys.executable, '-B', '-X', 'utf8', str(P/script)], cwd=R,
              text=True, encoding='utf8', env=dict(os.environ, PYTHONDONTWRITEBYTECODE='1'))
        require(json.loads(out) == J(P/expected), 'Deterministic stdout replay '+script)
        outputs[script] = 'PASS'
    require(snapshot() == before and H(binary) == SHA, 'Replay changed packet or original DLL')
    return dict(result='PASS', target_executed=False, primary_bodies=19, primary_bytes=3199,
                primary_instructions=count, raw_pins=pins, dependencies=deps, fresh_rea_bodies=19,
                notes=19, omitted_native_helper=dict(bytes=82,instructions=25,new_review_credit=0), replays=outputs,
                limitations='Static analysis and decoded instructions with external mocks; no source/runtime equivalence.')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--replay', action='store_true')
    print(json.dumps(main(parser.parse_args().replay), ensure_ascii=False, indent=2))
