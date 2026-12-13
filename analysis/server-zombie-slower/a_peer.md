# PASS290 independent peer — A

Result: **PASS**

Reviewer: independent C author/peer. Scope: all eleven A primary canonical C/native bodies, seven frozen A artifacts, dependency pins, fixed prior snapshot, decoded fixtures and eleven notes. No author, central catalogue, shared VM, original resource or game file was edited. This report is the only peer output.

Reviewed complete bodies:10071950,100719b0,10071a10,10071a70,10071a80,10071a90,10071dd0,10071f40,10071f80,100727a0,100727b0. Their canonical ranges/source hashes and original PE section mapping/native bytes match **827 bytes /256 decoded instructions**. Independent original DLL SHA256 is751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Shared `native.json` SHA256 is6ea71d4d697fd564296cf8ed4071514c1226acf07c45193bd5b774d71a5c0737.

## Checks and findings

- Factory's cdecl argument reuse,36c allocation, exact two DWORD initialization, existing-private return, and both original null hazards agree with native. Both exports are single JMP aliases; expanded pseudocode is not incorrectly counted as another native factory.
- All three sound routines have correct staged-argument interpretation. Exact-zero10071dc0 justifies suppression-path exclusion without a guessed health predicate. Alert/Attack pitch arithmetic wraps32; Pain uses signed random gate<2 after both earlier RNG calls. Sound volume1/attenuation.8/channel2 and fresh pev after RNG agree with bytes and pinned sound tables. The direct Attack call at10071d38 is real and is not promoted into a vtable override.
- Two range predicates are full EAX0/RET8. Classify uses one DWORD load plus CMOVNE, preserving arbitrary nonzero classification values.
- Killed uses an initial low-byte latch test then DWORD OR, chooses actor counter670/674 by W200 bit04000000, commits the latch before null-sample audio, reloads pev at documented callback boundaries, sets condition100 and ideal state8, and follows owner/private fallback rules. The health comparison is ordered strict<-99; equality and NaN skip zeroing. The five omitted gib-action instructions are correctly retained as static-only because the entire original ShouldGib body is exact EAX0/RET4. Mocking a true result simply to claim coverage would be incorrect; this packet does not do so.
- Think executes indices0/1/2, signed int-to-float conversion and three controller calls, each with a real FSTP ST0, then tail-jumps inherited Think with restored frame/ECX. The full pinned51-byte controller wrapper and its prior dependency preserve the distinction between caller behavior and actual controller quantization.
- All24 raw pins and13 dependency hashes independently match. Nine embedded REVIEW blocks exactly match `fullpass290-prior-reviews.json`, not merely the mutable current catalogue. Source/SDK/VM dependencies and11 unique notes are consistent; all notes use subsystem `monsters` and retain canonical/raw/contract evidence paths. The manually omitted helper722b0 is not confused with these19 saved-C primaries or with an established death-call path.

No blocking or corrective finding was identified.

## Independent replay

Read the complete fixture, mocks and expected-result checks before replay. Ran `a_support_capture.py` and `a_fixtures.py` with PYTHONDONTWRITEBYTECODE=1 and UTF-8 stdout; both returned0 and their parsed JSON exactly matched frozen reports. Outer SHA256, file size and modification-time snapshots of all seven A files were identical before/after.

Observed **PASS634 cases, 26,699 decoded steps, 251/256 primary instruction addresses**,627 ordinary exits and seven explicit symbolic faults. The five static-only addresses are10071def/df1/df6/df7/df8. Faults are the two factory hazards repeated through both exports plus the unguarded Killed attacker pointer. Fixture assertions cover exact stack cleanup, preserved registers, callback reload/order cases, counter/pitch wrapping, signed/float boundaries, and84 controller-loop cases. The scripts re-decode original ranges before using the immutable VM; these are bounded decoded-instruction fixtures, not high-level implementations masquerading as native tests.

## Frozen artifact SHA256

| File | SHA256 |
|---|---|
| a_contract.md | 9007782f766d6d78a9c4bf16aec6b0491f77d560b60d218ad6f8e008abba7b95 |
| a_support_capture.py | 7accd4805100743b856c25838477a667e1ac60499d0dd4245787f0c42c52165c |
| a_support.json | 01a7679063bc3e22ac9e0806479355397ef76e7b77f5bd4bef874a7ce853b663 |
| a_prior_reviews.txt | 8ee1f51e5bc18fc997c7baff9ba70bbccba12574078a5747e1b40229c1032c10 |
| a_fixtures.py | 92b17691e936afdb1eb609844d670d26366a24da2934a6bbf403e208bee3fe75 |
| a_fixtures.json | 98f0af3d5175e442718112198c9c81c7ff7752c5a12d2e5b6fb3ae0fe6d5bbf2 |
| a_notes.json | 4514e3cde83301410cf9d0ac4eb2ae32e1bfaf37804974f8c9e5cabef6a72145 |

## Limits accepted

This establishes a bounded static contract for11 saved C bodies, not recovered compilable original sources or whole-class/game equivalence. Allocation, engine RNG/audio/fallbacks, award/player/owner/death/controller and inherited Think are explicit call mocks; their full transitive runtime behavior is not executed. The excluded five instructions are statically read, not interpreted with fictional helper returns. Invalid arbitrary pointers, callback object destruction, all reentrancy, nondefault FP modes, real sound/model rendering and gameplay reachability remain outside the proof. Original DLL/game execution did not occur.
