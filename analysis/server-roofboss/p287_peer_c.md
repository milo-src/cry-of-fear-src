# PASS287 independent peer C (root)

Result: PASS within declared static scope. Full C/native bodies for eight lifecycle/sound functions and fixture implementation were read. Independent current replay reproduced835 cases,81243 decoded steps,302/302 instructions. PE/source/raw/dependency hashes are checked by the fixture before interpretation.

Checked exact resource order and13-DWORD cleanup; DeathSound's normal null-sample emission rather than SND_STOP; PainSound exact0/1/2 branches; low-BYTE target flag and float takedamage50; shared bounds vector address without assuming PE-backed zero; two independent Head Precache cvar reads and third Spawn read including NaN; virtual Precache interpretation; Boss initialization ordering, post-MonsterInit fresh integer Z conversion; Head's asymmetric bounds, raw skill globals, independent clocks and double precision deadline addition; callback assignment and ResetSequenceInfo without MonsterInit.

Own field offsets are supported by descriptors; engine import base is10222f48, copied by100b4aa0. Parent MonsterInit is an external mocked boundary here, so pre-init Boss stores are not claimed final runtime state. Own/head offset368 types intentionally differ. Callback fixtures cover pointer/global mutation and resource failures but do not prove actual resource existence or live scheduler/audio/collision behavior.

No original DLL execution or source/gameplay equivalence. All external calls except selected virtual Precache are explicit mocks. The original C author's awaiting-peer status is retained as historical author text; this report records the subsequent independent acceptance.

Frozen author inputs at review:

```json
{
  "p287_c.md": "99f5e566a62e687b8d05a8d79d9d389827ebb9ded31ee7edb6784b4068d6d471",
  "p287_c.json": "f052b4fbe2d20dd7aab3ceae14b66a616cc09d47974af98cc1ad6d6fe5bfbc01",
  "p287_c_capture.py": "2b2b65f97293fe92cff28fd20fa396bdf3c7af5764936c888b69f907912014c2",
  "p287_c_fixtures.py": "66fe6f6dfd57bacfb49187e50a8693f47e7035d174bce5a4222e73b91dc1b5d9",
  "p287_c_fixtures.md": "70852c64aa3913f56b6dd9c7ecd41df650346ea95ec554ea47d8eee89c98f24c"
}
```
