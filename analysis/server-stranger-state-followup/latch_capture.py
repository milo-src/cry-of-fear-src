"""Read-only bounded 10226474 search. Prints JSON; never loads/executes the DLL.

Run with python -B -X utf8. Output retention is caller-owned.
"""
from pathlib import Path
import sys, json, struct, re

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'analysis/server-stranger-player-effect'))
from capture import PE, disassemble, BINARY, EXPECTED, H


def capture():
    pe = PE()
    address = 0x10226474
    needle = struct.pack('<I', address)
    candidates = []
    sections = []
    for name, vs, rva, rs, rp in pe.sections:
        name = name.rstrip(b'\0').decode('ascii')
        data = pe.data[rp:rp+rs]
        sections.append(dict(name=name, virtual_address=hex(pe.base+rva),
                             file_offset=rp, raw_size=rs, virtual_size=vs))
        pos = 0
        while True:
            pos = data.find(needle, pos)
            if pos < 0:
                break
            candidates.append(dict(address=hex(pe.base+rva+pos),
                                   file_offset=rp+pos, section=name))
            pos += 1

    ranges = []
    accesses = []
    for entry in [0x100e2560, 0x100f4090]:
        source = f'decompiled/server/partial-pass/functions/{hex(entry)}.c'
        raw = (ROOT/source).read_bytes()
        match = re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive', raw)
        assert int(match[1], 16) == entry
        end = int(match[2], 16) + 1
        result = disassemble(pe, entry, end-entry)
        result.update(source=source, source_sha256=H(raw),
                      semantic_scope='Only latch accesses and immediate context reviewed; complete byte decode is not complete semantic review.')
        ranges.append(result)
        rows = result['instructions']
        for i, row in enumerate(rows):
            if '0x10226474' not in row['instruction']:
                continue
            start = int(row['address'], 16)
            stop = int(rows[i+1]['address'], 16) if i+1 < len(rows) else end
            data = pe.raw(start, stop-start)
            at = data.find(needle)
            assert at >= 0
            access = 'read-compare' if row['instruction'].startswith('cmp BYTE') else 'write'
            assert access == 'read-compare' or row['instruction'].startswith('mov BYTE')
            accesses.append(dict(owner=hex(entry), instruction=row, access=access,
                                 encoded_address=hex(start+at), bytes_hex=data.hex(),
                                 context=rows[max(0, i-4):i+5]))
    # These are byte candidates first, then checked against independently decoded
    # instructions anchored at saved function starts and exact original bytes.
    assert {r['encoded_address'] for r in accesses} == {r['address'] for r in candidates}
    assert len(candidates) == 11
    assert sum(r['access'] == 'write' for r in accesses) == 6
    assert pe.u(0x101a4da8+0x2c) == 0x100f4090
    matches = []
    for path in sorted((ROOT/'decompiled/server').rglob('*.c')):
        raw = path.read_bytes()
        lines = raw.decode('utf8').splitlines()
        hits = [dict(line=i+1, text=s) for i, s in enumerate(lines) if '10226474' in s]
        if hits:
            matches.append(dict(source=path.relative_to(ROOT).as_posix(),
                                source_sha256=H(raw), hits=hits))
    helper = ROOT/'analysis/server-stranger-player-effect/capture.py'
    return dict(binary=BINARY.as_posix(), binary_sha256=EXPECTED,
                target_executed=False, static_only=True, new_review_credit=0,
                imported_helper=dict(path=helper.relative_to(ROOT).as_posix(),sha256=H(helper.read_bytes())),
                sections=sections, absolute_dword_candidates=candidates,
                instruction_validated_accesses=accesses, ranges=ranges,
                saved_corpus_matches=matches,
                player_spawn_slot=pe.pin(0x101a4da8+0x2c, 4, 'CBasePlayer vtable +2c ->100f4090'),
                limits=['Exact overlapping DWORD search in file-backed PE sections only; not headers, virtual-only bytes, computed/indirect aliases, wider overlapping stores or runtime patches.',
                        'All 11 exact address byte candidates belong to decoded BYTE accesses in the two saved bodies. This is not a proof that no other code can modify the byte.',
                        'Only reset-site context is semantically reviewed in 100f4090; complete objdump decoding does not complete player Spawn reverse engineering.',
                        'Saved .c text search excludes other modules, assembly-only and unsaved decompiler output. No native DLL execution or behavioral replay.'])


if __name__ == '__main__':
    print(json.dumps(capture(), ensure_ascii=False, indent=2))
