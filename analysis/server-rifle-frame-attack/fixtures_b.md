# PASS286 B — rifle Reload instruction fixture

Run: `python -X utf8 analysis/local/fixtures_b.py`.

Result: **654 cases / 45,255 interpreted steps / 161 of 161 instruction addresses**, zero uncovered; primary range100678b0..10067b81,721bytes; `target_executed=false`.

| Group | Cases |
|---|---:|
| Entry gates | 120 |
| Capacity, indexed reserve and byte widths | 288 |
| Raised branch and duration results | 240 |
| Callback mutations | 2 |
| Floating time values | 4 |

Before interpreting, reread original PE/SHA, independently map every native range/raw pin, decode with objdump and compare every instruction and source/dependency SHA. Base VM is immutable `analysis/server-customdecal-senders/native_vm.py`, SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`. The local subclass adds only the required ADD/convert double, packed broadcast/store and x87 add/pop operations.

Cases cover signed negative/zero/positive reserve; deadline equality/future/NaN; both state guards; raised byte; ignored other deadlines; clip0/1/4/5/6/−1/INT_MIN/INT_MAX; reserve index wrap; old waiting/stop flags and adjacent-byte preservation; optional HoldBreath message/sound; actual sequence snapshot before GetModelPtr; zero/negative/finite/infinite/NaN duration; large/negative/nonfinite times. Oracles assert observed call packets and contract fields rather than invoking a second high-level implementation of Reload.

Mutation scenarios establish late owner/time reads, guard decisions not repeated, PostZoom observing animation-restored raised state, scheduler's Think change overwritten by the subsequent direct store, waiting208 set before model query yet not restored after a callback changes it, and cached sequence surviving model callback mutation. Exact stack reuse is checked through final ESP, return sentinel, unchanged caller word and EBP/EBX/ESI/EDI. RET is accounted for explicitly, including its pop. FPU push/pop/depth are checked.

Mocks: weapon animation RET0c; scheduler RET4; named player sequence RET8; direct PostZoom; engine Begin/Byte/Coord/End/GetModelPtr; EmitSound; duration helper ST0. PostZoom's own branches have a separate prior audit; this fixture does not execute them or count their instructions. Byte API arguments occupy full stack DWORDs. End consumes none. Duration receives exactly(model,saved actual sequence), whereas GetModelPtr receives only(edict).

Limitations: no native DLL execution; no renderer/client behavior, actual audio, scheduler callback timing, engine wire encoding, full helper internals or rebuilt-source equivalence. Address coverage does not prove all memory aliasing, callbacks, invalid pointers, states or branch combinations. FPU arithmetic models the required finite float32 inputs and final float32 storage using host arithmetic, not arbitrary x87 extended/control-word state. NaNs are checked by classification, not payload; signaling exceptions and MXCSR DAZ/FTZ/alternate rounding are outside scope. Infinite/NaN mocked durations deliberately exercise caller behavior, not guarantee all such values arise from every real model.

The five author files are local drafts for peer/integration. Existing REVIEW coverage count does not increase: this deepens one previously reviewed body. No game files or historical contracts are changed.
