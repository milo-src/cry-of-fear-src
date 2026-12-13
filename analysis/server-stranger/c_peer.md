# PASS293 independent C peer — CStranger lifecycle and identity

Result: **PASS**

Independent bounded review, 2026-12-13. Original DLL read-only; no target loading/execution, game resources, historical packet, catalogue or author-file edits. This peer writes only `c_peer.md`.

## Read coverage and independent evidence checks

Read the complete canonical C and every native instruction for all three author functions, the entire C contract, all three notes, capture and fixture implementations, fixed prior evidence and frozen result. Pseudocode return/float expressions are not treated as original source or authority over native instructions.

| Entry | Role | Bytes | Instructions |
|---|---|---:|---:|
| 10076310 | Precache | 65 | 17 |
| 10076360 | SetYawSpeed | 52 | 18 |
| 100763a0 | Spawn | 331 | 83 |
| Total | Three saved bodies | 448 | 118 |

Independently parsed PE headers/sections, mapped VAs to file-backed offsets, and verified all144 raw pin bytes, hashes and recorded file offsets. Fresh objdump instruction decoding agrees byte-contiguously with all three full primary ranges; canonical C range hashes agree. Also read complete canonical/native support wrappers10116990 (78B),10116a30 (10B),1011a030 (29B) and engine-table binder100b4aa0 (34B). Their boundaries remain external mocks in fixtures, not credited as newly reviewed functions. All12 dependency hashes and nine frozen REVIEW blocks agree with the pre-PASS293 snapshot (4438 entries); replay does not query the mutable catalogue.

Independently unpacked COL/type descriptor/CHD/base array and PMDs, confirmed CStranger RTTI and parent CBaseMonster. Checked factory's literal allocation36ch/vptr101bac60 writes directly in original bytes, all145slots against parent101a4a3c, and exactly11 overrides. Overrides plus factory75f30 and export766e0 exactly close the13 saved entries. Full846-name export enumeration selects only monster_stranger ordinal706; its native E9 destination is75f30. Table end101baea4 is followed by models/stranger.mdl, as stated.

Checked inherited Save38→100c1ec0, Restore3c→100c19a0 and MonsterInit13c→100c0200. Independently decoded all49 parent descriptors, including each name, offset, type, count and flags, and verified the parent Save PUSH49/table10216e08 provenance bytes. Own serialization is not invented; absence of M368 from these49 descriptors is correctly scoped. Existing Save/Restore error/cleanup and MonsterInit rules/scheduling contracts are preserved as dependencies, not runtime guarantees.

Verified full skill-producer raw/source hash plus exact afc64 PUSH101cdfac (sk_stranger_health), afc69 CALL100fc6c0, afc6e FSTP1022682c window. This supports a dynamically refreshed health slot, not an assumed configuration value. All12 adjacent intervals agree with original bytes:11 nonempty CC-only gaps and one zero-length boundary76310..76310. No omitted executable bytes exist in those bounded intervals; this is not a global closure claim.

## Semantic and fixture audit

- Precache's string_t fallback and wrapping ADD32 are preserved. Model callback precedes death then voice-loop sound pointers, each pointer loaded after the preceding callback. Three independent cdecl arguments are removed together; failures/results do not gate later resource calls. The sound wrapper genuinely tail-jumps the engine callback with the original argument stack.
- Yaw narrows x87 ST0 to float32 before CVTTSS2SI, then uses MOVD/CVTDQ2PS and a fresh pev load. Signed zero, fractions, float32 boundary rounding, INT_MIN conversion fallback for NaN/Inf/out-of-range, and callback replacement of pev all agree with native code and explicit oracles. No clamp/default is fabricated.
- Spawn's unusual aligned stack restores through EBX, including four incoming alignments. Bounds are based on integer truncation followed by wrapping NEG32, so negative values invert XY and INT_MIN gives the same negative extreme on both sides. Height72 is independent. The pending cvar argument plus three bounds arguments explain ADD ESP10h; there is no extra bounds parameter.
- The zero XMM spill/reload across the bounds callback is preserved. Fresh pev writes solid3/movetype4/blood247, with skill replacement only for ordered health equal to either signed zero; negative, nonzero, infinite and NaN health remain. View(0,0,28), FOV0.5, state0 and cap340h precede the final fresh MonsterInit virtual. They are pre-callback writes, not unconditional final runtime state; callbacks may reject or replace them. No direct yaw/flags/nextthink or direct Think call is invented.

Read all fixture assertions, call adapters and instruction overrides. External resource/file/model operations, cvar return, bounds, virtual Precache and MonsterInit are explicit named mocks. Volatile registers/XMM are clobbered across callbacks; callee-saved registers, return stack, x87 push/pop balance and state visible at callback boundaries are checked. Boundary cases include custom/wrapped IDs, ignored return values, changed resource arrays, all documented float/int edge cases, fresh pev/string base/health/vslot, and last-callback mutation. No primary instruction is replaced by a semantic-only shortcut.

## Exact replay and preservation

Ran stdout-only `python -B -X utf8` replays of `c_capture.py` and `c_fixtures.py`. Both JSON results match their frozen files exactly. An outer36-path snapshot retained identical SHA256, size and nanosecond mtime before/after: all seven C artifacts, native/scope, original DLL, immutable VM/dependencies, canonical sources and frozen prior snapshot remained unchanged.

Result: **984 cases / 75524 decoded steps /118 of118 primary instructions**; missing[]. Groups: Precache12, Yaw16, Spawn956. Finite tests model ordinary masked round-nearest FP only; alternate rounding/FTZ/DAZ, unmasked exceptions, arbitrary malformed pointers and engine lifetime behavior remain outside the claim.

## Frozen SHA256 bindings

| Artifact | SHA256 |
|---|---|
| c_capture.py | `6a58b3c608a51165dede036365fbc3677782e5364c80c12a5f54b97b1919d251` |
| c_support.json | `fe27e91fe9f2277ca575c6f1f72893dfc07b96bc3f4010552d82435098aa694e` |
| c_contract.md | `f00fe727a6cb80b16cb280733e3515af518283471de581e36f83bcaad542dbfd` |
| c_notes.json | `2ee6050c774c65c87c15eb89833b00befdd16291fcac28e7751a951cad8d58cc` |
| c_prior_reviews.txt | `c7a4a010601d8a390f253264cd4fda674c8df8e8aa2a70703ef894a3a8e47e1c` |
| c_fixtures.py | `2229bf393d8f34328ef8239a46e1decd0805f57f35045b973130b9bf70535ff3` |
| c_fixtures.json | `6defc54efff487c7b634ea1230252f19f77a73735d0f27fcb10fd6075d19a61d` |
| native.json | `a5839b794e8cda76df111b64bb3b422498539ce810c5c73b720a0148433002b8` |
| scope.json | `0bea1f190d0bcacdb99db6987cc1fc91570f24ac5856f3091dd831fcba5c837e` |

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Immutable shared VM SHA256: `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.

## Findings and limits

No acceptance-blocking discrepancy found in the frozen C scope. Instruction coverage does not establish exhaustive equivalence, reconstructed compilable source percentage, transitive engine behavior, real resource loading/audio or gameplay parity. The separate later lead concerning player BYTE1f04 was not reviewed or credited here. No new scope follows this finite peer.
