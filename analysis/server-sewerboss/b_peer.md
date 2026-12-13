# PASS289 independent peer review B

Result: **PASS**

Scope: all eight B primary procedures, complete canonical C and complete native bodies: 1006c180,1006c190,1006c1a0,1006c1c0,1006c380,1006c3f0,1006c560,1006c940. Total **1,216 bytes /342 decoded instructions**. Reviewed b_contract.md, b_notes.json, b_support_capture.py, b_support.json, b_prior_reviews.txt, b_fixtures.py and b_fixtures.json. No author file was edited. This accepts the bounded original-native contracts, not game execution or source-equivalence.

## Independent evidence checks

Independently parsed the original PE section table, fixed SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, and compared every primary byte interval/native hash. Independently reran objdump for all eight exact bounds and compared contiguous instruction addresses, bytes and normalized instruction text. Checked all31 support pins against PE and all20 dependency source hashes. The17 fixed REVIEW blocks match the retained prior snapshot and were additionally compared to the current catalogue at this review; capture/replay itself reads only the fixed snapshot.

Executed the two author stdout-only scripts using python -B -X utf8. Fresh support output equals b_support.json and fresh fixture output equals b_fixtures.json as parsed JSON. Result: **978 cases /32,970 decoded steps /337 of342 reached instructions**. The five excluded addresses are1006c40f,1006c411,1006c416,1006c417,1006c418. Independently reread helper1008ac70 bytes33c0c20400 (XOR EAX,EAX;RET4) and10087940 bytesc20000 (RET0), confirming that the gib-action path is unreachable with this exact original helper. No alternate mock return manufactures coverage.

Before and after replay, SHA256, size and nanosecond mtime were compared for38 files: all seven B author artifacts, shared native/identity, original PE, eight canonical primary C and20 dependency sources (deduplicated). All remained unchanged. No DLL was loaded or executed, no game window/input/audio was used, and no central/history/catalogue file was changed.

## Native/contract findings

- Range predicates both return full EAX0 and RET8 without reading this/arguments. Classify uses one DWORD M350 load and CMOVNE, preserving high-bit custom classifications; default is numeric7.
- HandleAnimEvent gates exact event1, delegates other values with RET4, and passes five arguments to melee including signed CVTTSS2SI skill and literal1080h. The hit return is not a successful-HP-damage Boolean. Low-byte flags28h gate the impulse block; full player predicate and factory success only gate the camera helper. Fresh target pev and forward basis are read after callbacks. The original repeats Classify rather than caching its first result. Singleton sound tables, all sound/RNG stack cleanup, and nonzero direct AttackSound call1006c368 are correct.
- IgnoreConditions uses a separate368 deadline, not the serialized36c electrocute timer. Activity1e accepts ordered deadline>=now; activities1a/1b require strict ordered now>deadline before now+2f. NaN paths and inherited full mask preservation match native.
- Killed tests a byte latch then ORs the DWORD latch before sound. Counter selection uses M200 bit04000000h and DWORD counters670/674 with wrap. Null attackerV is not defended before its20c access. Engine fallback, owner callback, Touch7c clear, inherited death callback and fresh health<-99 ordered clamp are correctly separated. common/null.wav uses flags0, not SND_STOP. The unreachable gib path is documented, not hidden.
- MonsterThink clears any nonzero skin only for ordered now>deadline36c. UCOMISS/LAHF/TEST44 behavior makes NaN yaw unequal: skin1 gets+0, skin0 gets120; equal negative zero is preserved on the skin1 branch. The final JMP100c0430 is a tail boundary with inherited side effects outside this wrapper.
- TakeDamage accepts exact DWORD100h, not flags containing100h. Alive and low-byte waiting gates affect PainSound only; timer/skin/activity/base damage proceed otherwise. Native float32-time to double+2.5 to float32 is preserved rather than the decompiler's apparent integer cast. Timer/skin writes precede callbacks; final inflictor/attacker/damage are reread from caller stack while bits is pushed as literal100h. No unsupported claim of a direct physics freeze is made.

The fixture's local VM extensions were read against the used instructions: low64 MOVQ and paired UNPCKLPS are sufficient here, ADDSD/CVTPD2PS uses the low scalar lane, JB uses carry, and tail/RET cleanup checks retain original stack boundaries. Mock calls explicitly preserve only nonvolatile registers, clobber volatile registers/XMM and supply declared return values. Full source/native support remains distinct from mocked helper execution. Callback mutation tests are synthetic observations, not live-engine claims.

No blocking mismatch found. One harmless documentation remnant exists: b_support_capture.py's opening docstring mentions an explicit --write option, although its actual CLI has no such branch and always prints JSON. The read-only replay guarantee is supported by code and observed metadata; the stale wording does not affect contracts or results.

Limits retained: decoded instruction-address coverage is not exhaustive path/state proof; missing gib instructions are statically audited only. Engine callbacks, trace/player/resource behavior, inherited Think/death/damage internals, save/load roundtrip, alternate FP environments, signaling-NaN traps, arbitrary pointer faults and reentrant lifetime safety are outside this bounded fixture. Eight proposed notes were checked; no new REVIEW credit is assigned by this peer.

## Frozen author SHA256

- `b_contract.md`: `dfcff310137f6875c6a0dda29e88b39c5fdb14a4a804c4ea1dae4ee3336f7edb`
- `b_fixtures.json`: `6ac8f84977c21392ecbf2d9b0b4903c01a7deea4b5e6ccb30aa01e1e1787f26c`
- `b_fixtures.py`: `995ba9d552c102d572597f7b219f77134984fc72e85d83205742343e7610b0e5`
- `b_notes.json`: `080670beec0ae5efe6ddeafae20957b5f5f3d5c80c679d6a865e2e5d6dc636c7`
- `b_prior_reviews.txt`: `51857314878c4eea6ef8dafbf7b3ef4f302b6e5f1674a5524f388f7fef3062b2`
- `b_support.json`: `bdd3e5b7a68834df3cef4846d798c3a1fe2504998e032e2874d32d7fa1e7c748`
- `b_support_capture.py`: `04a1a1bfeee15e7178ae49b23329f482def62216fe83fc8afdb133f6dfc9858d`

Shared evidence at review:

- `native.json`: `b0d3819f25d73b01003f331d1502d9c7ac622ebeeffdced6e9667769cc43bd99`
- `identity.json`: `7bc16c4d851deaafb07e6d821eaa020f64bf7259344b8d75add30985a5f1062f`
