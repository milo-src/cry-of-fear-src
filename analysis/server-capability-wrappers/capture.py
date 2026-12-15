"""Read-only full-body capture of four pending capability-shaped wrappers."""
from pathlib import Path
import importlib.util
import json
import re

ROOT = Path(__file__).resolve().parents[2]
HELPER = ROOT / 'analysis/server-stranger-player-effect/capture.py'
spec = importlib.util.spec_from_file_location('frozen_pe', HELPER)
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
ENTRIES = [0x1001e610, 0x1001e640, 0x1001e660, 0x1001e680]


def capture():
    pe = m.PE()
    rows = []
    for entry in ENTRIES:
        path = ROOT / f'decompiled/server/partial-pass/functions/{hex(entry)}.c'
        raw = path.read_bytes()
        match = re.search(rb'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive', raw)
        assert int(match[1], 16) == entry
        row = m.disassemble(pe, entry, int(match[2], 16) + 1 - entry)
        row.update(source=path.relative_to(ROOT).as_posix(), source_sha256=m.H(raw))
        rows.append(row)
    return dict(binary_sha256=m.EXPECTED, helper_sha256=m.H(HELPER.read_bytes()),
                target_executed=False, ranges=rows, functions=len(rows),
                bytes=sum(r['bytes'] for r in rows),
                instructions=sum(len(r['instructions']) for r in rows))


if __name__ == '__main__':
    print(json.dumps(capture(), ensure_ascii=False, indent=2))
