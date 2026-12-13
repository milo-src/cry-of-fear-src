# PASS293 B independent review

Result: **PASS**

Scope: four canonical C bodies and their complete original native instruction streams: `10076060` (105 bytes, 30 instructions), `10076140` (354 bytes, 97 instructions), `100762b0` (96 bytes, 29 instructions), `100764f0` (491 bytes, 118 instructions). Total 1,046 bytes / 274 instructions. All seven B artifacts were read, including the complete fixture interpreter adapters/oracles and capture script; four note details were compared to the contract. No substantive defect or unresolved blocker was found. This is bounded static and decoded-instruction verification, not a fully restored class or executed game.

## Independent evidence checks

An independent PE section mapper checked original binary SHA256, all four complete native byte ranges and hashes, all canonical source hashes, 15 raw pins and 20 dependency hashes. A separate fresh `objdump -d -Mintel --insn-width=16` disassembly matched every stored instruction and address; each decoded byte span was checked against mapped PE bytes with contiguous range consumption. All 15 frozen REVIEW bodies matched the pre-pass `analysis/local/fullpass293-prior-reviews.json` snapshot and their ordered concatenation matched `b_prior_reviews.txt`. Replay does not consult the mutable catalog.

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Immutable VM SHA256: `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.

## Native behavior and fixture review

- HandleAnimEvent dispatch uses full DWORD event IDs 5/6/7. Rendering writes reload `pev` in native order. ID7 calls the existing deferred removal helper; other IDs tail-jump to the base event handler after restoring the original argument/frame. There is no event NULL guard or immediate-free claim.
- Killed tests the low memory byte bit80 before attacker access. First-death credit preserves full-EAX player classification, fresh monster flag reads and wrapping DWORD increments. The survival reward occurs before fresh death memory and voice-stop operations. The exact stopped sound is `stranger/st_voiceloop.wav`, channel1, zero volume/attenuation, SND_STOP20h, pitch100. Owner fallback/private resolution and virtual callback order are retained. The final health comparison uses COMISS/JBE: ordered health below -99 becomes zero, while unordered values skip the write. ShouldGib is independently pinned to `33 c0 c2 04 00`; the five dependent gib-path instructions are correctly excluded from executed coverage.
- Think resolves the EHANDLE twice rather than reusing the first result. The first resolved object supplies full-EAX player classification; the second supplies `pev` to the reuse-or-allocate player helper. Only a non-NULL helper result with byte1f04 equal to zero receives one. Unknown field purpose remains numeric. The terminal inherited Think transfer is an actual tail jump, with stack/nonvolatile assertions in the fixture.
- TakeDamage handles only exact damage bits2 in its special path. Midpoint, subtraction, square/sum order, double square root, float normalization and zero/unordered behavior match native. Force runs before fresh velocity access and before the caller damage reload. Damage is then multiplied by double0.3 and cached before Alive/Pain callbacks; remaining caller arguments are reloaded before base damage. Actual Pain slot238 points to inherited `10014050`, whose complete three-byte body is `c2 00 00` (RET0). Counterfactual mutation hooks are explicitly local reload/ABI probes, not claimed behavior of this concrete no-op. Base return EAX and RET16 are preserved.
- Fixtures interpret the captured decoded instructions through an immutable VM subclass, verify call cleanup/tail transfer/nonvolatile state, and explicitly mock external engine/helper behavior. The five ShouldGib-dependent instructions and the negative-sqrt CRT call at `100765ac` remain static-only; no synthetic branch coverage is credited. Arbitrary MXCSR/FP traps, inherited implementations, lifetime safety and full engine behavior remain outside the finite model.

## Replay and preservation

Both `python -B -X utf8 analysis/server-stranger/b_support_capture.py` and `python -B -X utf8 analysis/server-stranger/b_fixtures.py` completed with stdout JSON exactly equal to their saved reports. The UTF-8 interpreter option is required for reliable redirected Unicode output under this machine's default cp1251 console encoding; an initial invocation without that option failed during JSON printing, not evidence computation, and was rerun explicitly in UTF-8.

Fixture result: **1,304 cases / 57,429 decoded steps / 268 of 274 instructions**. Groups: event12, Killed819, Think50, TakeDamage423. Six static-only instructions: `1007615f`, `10076161`, `10076166`, `10076167`, `10076168`, `100765ac`.

Outer SHA256, byte size and nanosecond mtime snapshots were unchanged across both successful replays for **35 distinct paths**: all seven authored B files, native/scope, original DLL, four canonical bodies, dependencies and the fixed baseline snapshot. No target DLL execution, game/resource/catalog/historical edits or author changes were performed. Only this review report was written.

## Frozen artifact SHA256

- `b_contract.md`: `566d9c6b688280415c51dc257e647378ea9287bcbc60129a13df4d5541878452`
- `b_notes.json`: `0147b088fe0c97a1ec3d9439e2d6d490a44f75b1cb7f9288a12c0fcc04903b80`
- `b_support_capture.py`: `588332de12991a4795037bd37be470612206b60443df9390c6d092d2d9964676`
- `b_support.json`: `d1beb2353055ea92d78323e22bd3b59391cb521f19a26e282a86fc49b58dad4e`
- `b_prior_reviews.txt`: `4ccfda37c701340d7a9ced42b9dce3dc2292761b6e46c0e7ba0c4205830fe4e3`
- `b_fixtures.py`: `d611cf73a7177b4756597753ed987c49f539939b7f5bc8a59e0531f5f1c073a9`
- `b_fixtures.json`: `fd81d2e029b456c300d59dac9c0c9e9a43a53eec5f18974e4f344c037214f7e5`
- `native.json`: `a5839b794e8cda76df111b64bb3b422498539ce810c5c73b720a0148433002b8`
- `scope.json`: `0bea1f190d0bcacdb99db6987cc1fc91570f24ac5856f3091dd831fcba5c837e`
