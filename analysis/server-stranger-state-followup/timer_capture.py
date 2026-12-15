"""Bounded read-only timer/activation reference search. Never executes hl.dll."""
from pathlib import Path
import hashlib
import importlib.util
import json
import re
import subprocess

ROOT = Path(__file__).resolve().parents[2]
HELPER = ROOT / 'analysis/server-stranger-player-effect/capture.py'
spec = importlib.util.spec_from_file_location('pass294_capture', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def capture():
    pe = helper.PE()  # Requires original server SHA256.
    command = ['objdump', '-d', '-Mintel', str(helper.BINARY)]
    assembly = subprocess.check_output(command, text=True)
    matches = []
    for line in assembly.splitlines():
        if not re.search(r'\+0x1f0[04]\]', line):
            continue
        m = re.match(r'^([0-9a-f]{8}):\s+((?:[0-9a-f]{2} )*[0-9a-f]{2})\s+(.+)$', line)
        assert m, line
        address = int(m[1], 16)
        raw = bytes.fromhex(m[2])
        assert pe.raw(address, len(raw)) == raw
        matches.append(dict(address=hex(address), instruction=m[3].strip(),
                            displayed_bytes=raw.hex()))
    sources = []
    pattern = re.compile(r'0x(?:1f00|1f04|7c0|7c1)\b')
    corpus = sorted((ROOT / 'decompiled/server/partial-pass/functions').glob('*.c'))
    for path in corpus:
        lines = [(i, s) for i, s in enumerate(path.read_text('utf8').splitlines(), 1)
                 if pattern.search(s)]
        if lines:
            sources.append(dict(path=path.relative_to(ROOT).as_posix(),
                                sha256=helper.H(path.read_bytes()), matches=lines))
    bodies = []
    for address in [0x100762b0, 0x100e2560]:
        path = ROOT / f'decompiled/server/partial-pass/functions/{hex(address)}.c'
        m = re.search(r'// range: 0x([0-9a-f]+)-0x([0-9a-f]+) inclusive', path.read_text('utf8'))
        assert int(m[1], 16) == address
        bodies.append(helper.disassemble(pe, address, int(m[2], 16) + 1 - address))
    return dict(binary_sha256=helper.EXPECTED, helper_sha256=helper.H(HELPER.read_bytes()),
                target_executed=False, new_review_credit=0, command=command,
                objdump_version=subprocess.check_output(['objdump', '--version'], text=True).splitlines()[0],
                decoded_displacement_matches=matches, source_files_searched=len(corpus),
                source_matches=sources, validated_existing_bodies=bodies,
                limitations=['Linear disassembly search, not exhaustive control-flow discovery.',
                             'Pattern excludes computed aliases, other operand forms, bulk initialization and save metadata.',
                             'Offsets alone do not prove receiver type; only two existing audited bodies are identified here.',
                             'Displayed byte prefixes may wrap; full body capture verifies every byte separately.',
                             'No new complete function review or runtime behavior is claimed.'])


if __name__ == '__main__':
    print(json.dumps(capture(), ensure_ascii=False, indent=2))
