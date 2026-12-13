# PASS290 independent peer review B

Result: **PASS**

Review started from immutable canonical/native bodies while the author finished; final artifact review and replay occurred only after the author's explicit freeze message. Scope: eight complete C/native procedures10071ab0,10071d50,10071dc0,10072000,10072110,10072150,10072540,10072730; **2,020 bytes /530 instructions**. Reviewed all seven frozen B author artifacts and all eight proposed catalogue notes. No author file was edited and this peer assigns no new catalogue credit.

## Independent evidence and replay

Independently parsed the original PE section table, fixed SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, and compared the exact native intervals, byte counts and hashes. Independently reran objdump for each full body, checking contiguous addresses, original instruction bytes and normalized decoded text against native.json. Canonical C source hashes matched. All50 support pins matched original PE bytes; all15 prerequisite source hashes matched. The12 fixed historical REVIEW blocks matched both b_prior_reviews.txt and the supplied pre-pass snapshot analysis/local/fullpass290-prior-reviews.json. Replay itself uses the retained snapshot, not mutable current catalogue state.

Ran both frozen scripts with python -B -X utf8, consuming stdout without writing reports. b_support_capture.py output equals b_support.json; b_fixtures.py output equals b_fixtures.json as parsed JSON. Reproduced **1,179 cases /65,619 decoded steps /529 of530 instruction addresses**. The sole unexecuted primary instruction is CALL1016be90 at100725fc. Its ordered-negative squared-length route was read statically; no negative sum or fake PC transition was injected to inflate coverage.

Before and after replay, SHA256, size and nanosecond mtime were compared for32 distinct files: seven B artifacts, shared native.json, original DLL, eight primary canonical C sources and15 dependency sources. All unchanged, including the immutable VM. No original DLL loading/execution, game windows, desktop input or audio was used. Historical packets, catalogue and implementation were untouched.

## Substantive cross-checks

- HandleAnimEvent uses complete event DWORD and exact IDs1/2/3. The five-DWORD melee ABI passes55.0f, signed-CVTT skill, bits4,0,0 and relies on RET20. Native skill globals and producer windows correspond to single/both slash inputs. Low-byte target flags28h gate the impulse, without a separate IsPlayer or successful-damage check. ID1 subtracts right*100 with punch z=-18; ID2 adds right*100 with z=+18; ID3 subtracts forward*100 and preserves punch z. All set punch x5 and preserve y. Fresh target/global reads and scalar float32 operation order match the complete body.
- The two Classify calls remain distinct. First0 or second1 selects wall; other nonzero-first/non1-second selects flesh; NULL hit selects miss. All three native sample arrays, RNG bounds, pitch addition and cdecl cleanup were checked. Direct AttackSound10071a10 at10071d38 follows a separate nonzero RNG gate, not a virtual slot.
- Exact helper10071dc0 is XOR EAX,EAX;RET. Its three caller windows are direct CALL/TEST/JNE exits; Alert and Pain also use EAX0 as the first RNG lower bound. The original source method name and slot are deliberately not invented. This matches the independently authored A caller contracts.
- IgnoreConditions preserves the complete base mask, rereads activity/timer/global time after the callback, treats timer>=now and now>timer differently, and excludes unordered comparisons from both update decisions. It does not become a Boolean or direct activity change.
- Precache custom model string_t overrides the BYTE gore switch. Three model requests and15 sound requests occur in the documented order without helper-result branches. SetYawSpeed includes ST0 float32 rounding, signed truncation and signed-int-to-float conversion with fresh pev afterward.
- Spawn is genuinely asymmetric: mins.x/y derive from NEG32(trunc(scale)); maxs remain(8,8,72). Native overflow/INT_MIN behavior is retained by the fixture oracle. Only ordered ±0 health loads the skill value; NaN/negative health is not defaulted. Zero SIMD scratch survives external calls through stack storage. Listed state writes precede final MonsterInit, whose callback may change them. No copied symmetric hull or post-init correction was introduced.
- TakeDamage checks exact full bits==2. It computes midpoint subtraction, y²+x²+z² with native float32 rounding, double sqrt then float32 narrowing. The all-zero direction uses(0,0,1); unordered length takes reciprocal multiplication. Force receives pre-reduction damage; after its callback fresh pev/velocity and reread caller damage are used. Reduction is literal double0.3, not float0.3. Damage is then cached before Alive/Pain while final inflictor, attacker and bits remain reread. The synthetic callback cases correctly distinguish these lifetimes rather than assuming every parameter is either globally cached or fresh.
- TraceAttack has seven stack DWORDs including Vector12 by value and RET28. Its own hitgroup copy occurs for takedamage nonzero or NaN, before delegation; ordered±0 skips only that own write. Every original argument bit is forwarded, including signedzero and NaN vector payload. Inherited source rejection does not undo the already performed own write. No local safe-NULL promise is made.

The local VM extensions were inspected against the actual instructions. 128-bit scratch stores preserve the spill ranges used by Spawn/TakeDamage; MOVQ/UNPCKLPS retain the used low lanes; x87 results are explicitly consumed; scalar double multiplication and conversions preserve the required lower-lane computations. External calls are named mocks with volatile-register clobbering and explicit RET cleanup. Unrecognized calls fail. Return checks retain saved registers, ESP, return marker, argument sentinel and x87 balance.

No blocking mismatch or copy-paste semantic error found. Primary byte counts, note count, fixture metrics and omitted instruction agree. Minor internal import label `sewer_combat_vm` is only a local module label; it imports the pinned common native_vm.py, not a sewerboss implementation, and does not change semantics or evidence provenance.

## Limits retained

The pass establishes bounded original-instruction contracts, not recovered original source text, full gameplay fidelity or a complete class reconstruction. The CRT fallback is static-only; numerical cases assume ordinary masked FP behavior and do not prove signaling-NaN traps, arbitrary MXCSR/x87 modes or exact NaN propagation beyond specified assertions. Engine trace/audio/resource work, force internals, inherited handlers, model quantization, scheduler, allocation and object lifetime remain mocked or independently reviewed dependencies. No forced helper outcome or invented coverage was used.

## Frozen author SHA256

- `b_contract.md`: `21f33598bb1c56c613d7c0ff56d9a8cae4744b3d4dc4d7c90c59f8e4a93c902c`
- `b_notes.json`: `99521ef1f930a2dcc128a13813c40c40a738be4df0a30eae78ee939a65778a21`
- `b_support_capture.py`: `f5ff3770a238ee40e78a99a26910b47035268c25b918f2f79460108d7d5651b9`
- `b_support.json`: `67f1bbb0885df527cadb39d935a7f7a767727124cd97a74d1f5ed70d684a4270`
- `b_prior_reviews.txt`: `7c43c75d8c3a563cb03249132af13fa549005909e227c662bb0f0f7a79a35f0a`
- `b_fixtures.py`: `86ed63a06780b084502714723f8a5d5af1d58b517a8da60dab51acd0c5f36c93`
- `b_fixtures.json`: `d580125dd5b1ea1b8c493cd52277ac053896d1c01cd5a90afed7bfa4ac58bbaf`

Shared primary capture at review:

- `native.json`: `6ea71d4d697fd564296cf8ed4071514c1226acf07c45193bd5b774d71a5c0737`
