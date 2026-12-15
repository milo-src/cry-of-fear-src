"""Read-only replay of latch_capture.json; prints a concise verification result."""
from pathlib import Path
import json
from latch_capture import capture

root = Path(__file__).resolve().parent
expected = json.loads((root/'latch_capture.json').read_text('utf8'))
actual = capture()
assert actual == expected, 'Original binary/source/decoded capture differs'
assert len(actual['saved_corpus_matches']) == 2
assert actual['instruction_validated_accesses'][-1]['instruction'] == {
    'address': '0x100f44e0', 'instruction': 'mov BYTE PTR ds:0x10226474,0x0'}
assert actual['player_spawn_slot']['bytes_hex'] == '90400f10'
print(json.dumps(dict(status='PASS', absolute_candidates=11,
                      instruction_validated_accesses=11, writes=6,
                      saved_corpus_matches=2, new_review_credit=0,
                      target_executed=False)))
