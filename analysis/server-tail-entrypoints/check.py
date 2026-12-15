"""Independent static audit: PE mapping/export parsing and x86 E9 rel32 decoding.
No author capture imports, DLL loading, execution, or catalog writes.
"""
from pathlib import Path
import hashlib, json, re, struct
ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
BINARY = Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
SHA = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
EXPECTED = '''10020000 1001f1a0 cof_keypadnew
10020fd0 10020600 camera
10020fe0 10020660 camera_model
100235e0 100184a0 boat
100393d0 10038d60 dualwield
10047e90 10045580 weapon_beretta
10047ea0 10045580 weapon_glock
1004e340 1004db90 item_key
1008f580 1008ce10 func_door
1008f590 1008ced0 func_door_rotating
1008f5a0 1008ce10 func_water
1008f5b0 1008ce70 momentary_door
100aa2f0 100908e0 cof_gamemenu
100aa790 10092020 env_particle
100aa7e0 10091ba0 env_shooter
100aa850 10091d20 gibshooter
100b2390 100b0f50 grenade
100b9980 101028e0 -
100baf30 100bafb0 -
100fa160 100125e0 player
100fc0a0 100fa1a0 aiscripted_sequence
100fc0c0 100fa1a0 scripted_action
100fc0e0 100fa1a0 scripted_sequence
10102f80 10047fd0 info_landmark
10102f90 10101a90 info_movewith
10115cc0 10107890 fireanddie
10115d20 10047fd0 info_teleport_destination
10115e20 10107770 trigger_changelevel'''


def main():
    data = BINARY.read_bytes()
    assert hashlib.sha256(data).hexdigest() == SHA
    assert data[:2] == b'MZ'
    nt = struct.unpack_from('<I', data, 60)[0]
    assert data[nt:nt+4] == b'PE\0\0'
    assert struct.unpack_from('<H', data, nt+4)[0] == 0x14c
    count = struct.unpack_from('<H', data, nt+6)[0]
    size = struct.unpack_from('<H', data, nt+20)[0]
    opt = nt+24
    assert struct.unpack_from('<H', data, opt)[0] == 0x10b
    base = struct.unpack_from('<I', data, opt+28)[0]
    sections = [struct.unpack_from('<8sIIII', data, opt+size+40*i) for i in range(count)]
    def raw(address, length):
        for _, _, rva, rawsize, offset in sections:
            delta = address-base-rva
            if 0 <= delta and delta+length <= rawsize:
                return data[offset+delta:offset+delta+length]
        raise ValueError(hex(address))
    def u32(address): return struct.unpack('<I', raw(address, 4))[0]
    def z(address):
        result = bytearray()
        while raw(address+len(result), 1) != b'\0':
            result += raw(address+len(result), 1)
            assert len(result) < 4096
        return result.decode('ascii')
    export_rva, export_size = struct.unpack_from('<II', data, opt+96)
    directory = base+export_rva
    functions, names = u32(directory+20), u32(directory+24)
    eat, enames, ordinals = [base+u32(directory+x) for x in (28, 32, 36)]
    exports = {}
    for i in range(names):
        name = z(base+u32(enames+4*i))
        ordinal = struct.unpack('<H', raw(ordinals+2*i, 2))[0]
        assert ordinal < functions
        exports.setdefault(base+u32(eat+4*ordinal), []).append(name)
    catalog = (ROOT/'decompiled/FUNCTION_CATALOG.txt').read_text('utf8')
    reviews = dict(re.findall(r'^\[REVIEW (\w+:0x[0-9a-f]+)\]\n(.*?)^\[/REVIEW\]', catalog, re.M|re.S))
    files = sorted((ROOT/'decompiled/server/partial-pass/functions').glob('*.c'))
    assert len(files) == 8000
    candidates = {}
    for path in files:
        text = path.read_text('utf8')
        match = re.search(r'// range: (0x[0-9a-f]+)-(0x[0-9a-f]+) inclusive', text)
        if not match: continue
        start, end = [int(x, 16) for x in match.groups()]
        if end-start != 4: continue
        body = raw(start, 5)
        if body[0] != 0xe9: continue
        target = (start+5+struct.unpack('<i', body[1:])[0]) & 0xffffffff
        if f'server:{hex(target)}' in reviews:
            candidates[start] = (target, path, body)
    rows = []
    for line in EXPECTED.splitlines():
        entry, destination, label = line.split()
        entry, destination = int(entry, 16), int(destination, 16)
        target, path, body = candidates[entry]
        assert target == destination
        assert sorted(exports.get(entry, [])) == ([] if label == '-' else [label])
        assert not export_rva <= entry-base < export_rva+export_size
        rows.append(dict(entry=hex(entry), target=hex(target), bytes_hex=body.hex(),
                         exports=exports.get(entry, []), source_sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
    # The initial pending selection is historical. New reviewed targets may expose
    # another eligible frontier; replay checks the frozen table, not a closed world.
    selected = {int(r['entry'],16) for r in rows}
    pending = {a for a in candidates if f'server:{hex(a)}' not in reviews}
    capture = json.loads((OUT/'native.json').read_text('utf8'))
    stored = {r['entry']: r for r in capture['functions']}
    assert set(stored) == {r['entry'] for r in rows}
    frozen = (OUT/'target_reviews.txt').read_text('utf8')
    target_reviews = dict(re.findall(r'(\[REVIEW server:(0x[0-9a-f]+)\][\s\S]*?\[/REVIEW\])', frozen))
    target_reviews = {address: body for body, address in target_reviews.items()}
    for row in rows:
        saved = stored[row['entry']]
        assert saved['target'] == row['target']
        assert saved['body']['native_hex'] == row['bytes_hex']
        assert saved['source_sha256'] == row['source_sha256']
        assert saved['body']['bytes'] == 5 and len(saved['body']['instructions']) == 1
        assert [n for e in saved['exports'] for n in e['names']] == row['exports']
        assert hashlib.sha256(target_reviews[row['target']].encode('utf8')).hexdigest() == saved['target_review_sha256']
        target_path = ROOT/saved['target_source']
        assert hashlib.sha256(target_path.read_bytes()).hexdigest() == saved['target_source_sha256']
    assert len(rows) == 28 and sum(bool(r['exports']) for r in rows) == 26
    print(json.dumps(dict(status='PASS', binary_sha256=SHA, primary_count=28,
        primary_bytes=140, primary_instructions=28, canonical_files_scanned=8000,
        pending_selected_count=len(pending & selected), additional_eligible_count=len(pending-selected), target_executed=False, interpreted_cases=0,
        scope='Complete five-byte E9 bodies and exact PE export labels; target REVIEW presence, not target re-review.',
        rows=rows), indent=2))


if __name__ == '__main__': main()
