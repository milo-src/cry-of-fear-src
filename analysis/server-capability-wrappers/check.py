"""Independent read-only raw PE/source pin check; does not execute target code."""
from pathlib import Path
import hashlib
import json
import re
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BINARY = Path('D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll')
EXPECTED = '751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641'
H = lambda value: hashlib.sha256(value).hexdigest()
MASK = '8b491485c9740c8b01ff504083e00283c808c3b80200000083c808c3'
PINS = {
    0x1001e610: (MASK, 11),
    0x1001e640: ('8b491485c974058b01ff504033c0c3', 7),
    0x1001e660: ('8b491485c974058b01ff5040b810000000c3', 7),
    0x1001e680: (MASK, 11),
}


def check():
    data = BINARY.read_bytes()
    assert H(data) == EXPECTED
    assert data[:2] == b'MZ'
    nt, = struct.unpack_from('<I', data, 0x3c)
    assert data[nt:nt+4] == b'PE\0\0'
    machine, count = struct.unpack_from('<HH', data, nt+4)
    assert machine == 0x14c
    optional_size, = struct.unpack_from('<H', data, nt+20)
    optional = nt+24
    assert struct.unpack_from('<H', data, optional)[0] == 0x10b
    base, = struct.unpack_from('<I', data, optional+28)
    sections = []
    for i in range(count):
        at = optional + optional_size + i*40
        virtual_size, rva, raw_size, file_offset = struct.unpack_from('<IIII', data, at+8)
        sections.append((rva, raw_size, file_offset))
    capture = json.loads((HERE/'native.json').read_text(encoding='utf8'))
    assert capture['binary_sha256'] == EXPECTED
    assert capture['target_executed'] is False
    assert {int(r['entry'], 16) for r in capture['ranges']} == set(PINS)
    for row in capture['ranges']:
        entry = int(row['entry'], 16)
        expected, instructions = PINS[entry]
        raw = bytes.fromhex(expected)
        offsets = [offset+entry-base-rva for rva, size, offset in sections
                   if 0 <= entry-base-rva and entry-base-rva+len(raw) <= size]
        assert len(offsets) == 1
        actual = data[offsets[0]:offsets[0]+len(raw)]
        assert actual == raw
        assert row['native_hex'] == expected and row['native_sha256'] == H(actual)
        assert int(row['end_exclusive'], 16) == entry+len(raw)
        assert row['bytes'] == len(raw) and len(row['instructions']) == instructions
        source = (ROOT/row['source']).read_bytes()
        assert H(source) == row['source_sha256']
        span = re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive', source)
        assert int(span[1], 16) == entry and int(span[2], 16)+1 == entry+len(raw)
        assert b'// non_contiguous: false' in source
    assert (capture['functions'], capture['bytes'], capture['instructions']) == (4, 89, 36)
    return dict(status='PASS', functions=4, bytes=89, instructions=36,
                original_sha256=EXPECTED, target_executed=False,
                interpreted_cases=0, runtime_cases=0,
                scope='Independent PE mapping, exact body bytes and saved-source hashes/ranges; static semantics reviewed separately.')


if __name__ == '__main__':
    print(json.dumps(check(), indent=2))
