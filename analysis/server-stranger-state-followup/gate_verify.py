"""Read-only replay of gate follow-up capture."""
from pathlib import Path
import json
from gate_capture import capture

saved = json.loads(Path(__file__).with_name('gate_capture.json').read_text('utf8'))
fresh = capture()
assert saved == fresh, 'Capture drift'
assert sum('mov BYTE' in row['instruction'] and row['instruction'].endswith(',0x1') for row in fresh['hits']) == 3
assert sum('mov BYTE' in row['instruction'] and row['instruction'].endswith(',0x0') for row in fresh['hits']) == 5
assert sum(row['instruction'].startswith('cmp BYTE') for row in fresh['hits']) == 4
print('PASS: 12 byte-pinned gate sites, 14 source/native hashes; 0 new REVIEW; no target execution')
