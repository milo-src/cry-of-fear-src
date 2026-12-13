# PASS292 independent B peer review

Result: **PASS**

Reviewed all four complete canonical C bodies and every native instruction, the final contract and all four catalog notes, support capture/JSON/fixed REVIEW snapshots, complete decoded-instruction fixture implementation and report. Scope:10073120,10073300,100735a0,10073c50;1,625 bytes /419 native instructions. This review grants no catalog credit or game-restoration claim.

## Finding resolved before acceptance

The InactiveThink prose initially said there was no private/pev NULL guard. Native TEST EDI/JE at1007333a and10073399 explicitly rejects NULL private results before reading their pev. I reported this to the author and root. The author corrected both contract and matching note to distinguish the checked private result from its unguarded pev pointer. I reread the corrected wording and checked both final SHA values. No author file was edited by this reviewer. No remaining blocker was found; code/fixture behavior and metrics did not require a change.

## Native and contract review

ActivateSpitter: virtual13c/MonsterInit runs before DWORD+370=1. No prior active-state guard or direct active-Think install is introduced. Callback effects on Think and other fields survive; +374 is not cleared. Full seven-instruction body and plain RET agree.

InactiveThink: full DWORD activated/activating gates; exact case-sensitive player string loop and repeated sphere search with fresh origin/global reads; no player-health/LOS substitute. On match, appear sequence precedes schedule0.66; only after the schedule callback are Think=10073120 and activating=1 written. Fresh time+1 fills float+368. Optional target uses found player for BOTH caller and activator, with raw stringbase+target ID, and no fabricated rollback. Miss/gated paths schedule0.1. The native NULL-result guard is now correctly documented.

Think: verified separate first/second EHANDLE checks and controller reset on transient second failure. Snapshot own pev before resolver is distinct from fresh yaw after yaw callback. Single-step ±360 corrections, ordered comparisons and ST0 disposal match. Strict ordered now>deadline precedes Alive, another validity check and low-byte condition10h. Two enemy resolvers separately provide view_ofs pointer and origin pointer; fields are read in native order. Normalization remains an explicit external mock; three RandomFloat additions retain asymmetric z bounds, are not renormalized, and preserve x87 float32 store order. Wire MessageBegin/Byte/Coord/signed WORD model reads/Byte/End order is exact, followed by sequence and fresh projectile owner with saved attachment origin and direction*900. Cooldown consumes RandomFloat even without a shot when expired+alive, reloads the clock after RNG, then final inherited MonsterThink always runs on normal exits. There is no fabricated activation/visibility/ammo gate.

TakeDamage: verified exact bits==2, unguarded inflictor on that path, absmax+absmin midpoint and float32 square-sum order y²+x² thenz². Ordered zero-length fallback is up; NaN follows reciprocal behavior. Force uses pre-reduction current caller damage, returns ST0, and fresh pev receives velocity effects. Reduction reloads caller damage AFTER force, uses original double0.3, then caches local damage before Alive/Pain. Later changes to caller damage do not replace that local, while inflictor/attacker/bits are reloaded. Full EAX/BYTE waiting gates, full BaseDamage result and RET16 agree. This was not confused with the previous class's reload-after-Pain behavior. Native CRT call10073d0c remains explicitly static-only; no negative square sum was patched in to claim coverage.

## Independent verification

A separate inline reviewer PE section mapper checked original binary SHA, all four range bytes/hashes, canonical C source hashes, fresh complete objdump output and exact captured instruction strings. Checked19 raw pins and22 source dependencies;18 fixed historical REVIEW bodies matched the prepass292 snapshot and local prior-review file. The replay does not query current mutable catalog. Slot64→10073c50 and slot134→100735a0 were separately checked. All note details were compared to the reviewed contract and found identical after correction.

Final stdout-only support and fixture replays both matched their stored JSON exactly. Actual result:556 cases /30,297 decoded steps /418 of419 primary instruction addresses. Breakdown:3 activation,26 inactive,104 active Think,423 damage. Sole missing address10073d0c CALL1016be90 is the documented negative-square-sum CRT fallback. The fixture's external mocks, local opcode extensions, callback mutations, floating oracles, stack cleanup, register preservation and x87 accounting were read rather than accepting only a PASS label.

An outer snapshot covered36 distinct files: all seven final B author files, native/scope, the original DLL, four canonical primary sources and22 dependency sources (including immutable VM and three headers). SHA-256, byte size and nanosecond mtime were unchanged across both final replays. Only this report was written afterwards. Original DLL SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Immutable VM SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6.

Static/native interpretation remains bounded: external engine, EHANDLE, normalizer, controller, projectile and inherited frame effects are mocks; actual spatial ordering, model/network/audio/game behavior was not observed. Arbitrary extended precision, unmasked exceptions, NaN payload identity, invalid pointer lifetime and recursive callbacks are not proven. The one uncovered native call is retained explicitly. Original DLL execution, game/resource changes, catalog/history edits and commits did not occur.

## Final bound inputs

| File | SHA-256 |
|---|---|
| b_contract.md | `95943aa60941ac9e6b5a9629369ec25f4b92424d507d19c41f0ab5e04f47e50f` |
| b_notes.json | `ad9f33730b76a3964ee7dd45c623baeb2d6cabefbcfb27696902385e410ec5b8` |
| b_support_capture.py | `67e74990249e718c48f12c7961a97b3efdf30034d11d0e6189bb179586fbfc14` |
| b_support.json | `29a613500e17a3c8e5ea0a30725c0032fdd2227ca17edc5da936f54f2c16e8e9` |
| b_prior_reviews.txt | `86aaaa0b8785b29c348b1ba316f4628c41e2266c72102f0c6332ff6e163efbda` |
| b_fixtures.py | `0c9395467628a0d51ec5aee2dd6ebeb5864f5231163d497d39e4ffee510e90f0` |
| b_fixtures.json | `82faf8442d28225a919a3985f8734bfaeae57ff5735c80cb3d019353ff03ea76` |
| native.json | `054d0c91a7a16afe6a1fdb82c075e2436e563a4c8066af31bd88fee166ee467e` |
| scope.json | `e2d29dc92de973fe5fde8a283d15777759cfacb9a5b14adb2a5be6e4fc393f8a` |
