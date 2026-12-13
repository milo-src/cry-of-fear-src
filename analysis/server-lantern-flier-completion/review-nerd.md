# PASS278 — independent CFlier review

Reviewer: /root/decal250_review. Read-only review of another agent's five primary bodies, canonical C, complete captured native text, MD/JSON, and complete fixture implementation. No target execution, central edits or historical mutations.

**Verdict: no factual discrepancy found.** Independent PE mapper matched all five ranges (867 bytes), 242 decoded instructions, 35 raw blocks, six direct consumer CALL targets and ten dependency source hashes. Original hl.dll SHA256 is751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Final fixture rerun: **1528 cases /42069 steps /242 of242 instructions**.

Confirmed details:

- AttackSound10040460 consumes RandomLong(95,105), then RandomLong(0,1); second RNG has only two args despite trailing sound args already staged. Mutable sample table indexed without clamp. Fresh pev after callbacks, channel2 and full seven-DWORD emitter ABI.
- SpeedDelta100407d0 has RET12, unused first DWORD, SSE float32 desired−M.f0 stored over caller second slot. Positive d uses z*60+100 for negative/unordered z, otherwise z*100+100; native cap-vs-d JA returns d only ordered cap>d. Negative d uses z*50−150 and returns cap on <= or unordered cap. Zero/NaN d returns FLDZ without dereferencing direction. Third pointer slot overwritten by cap only when used.
- DesiredSpeed10040870 has RET8 and unused ECX. Ordered distance<128 returns100 without reading direction; equality/NaN take far path. z replaces caller distance slot, FMUL/FSUBR produce x87 400−z*(100 or600), without internal float32 final rounding. Negative/NaN z takes600 branch. Fixture finite probes are exactly representable in binary64 and do not claim universal80-bit x87 parity.
- DirectionSequence10040f50 uses fresh G and M3ac..3b4 after10119240. Scalar dot order is y-product+x-product then z-product, each SSE operation rounded; right/up basis positions match original. Strict absolute dominance gives documented tie and NaN routes. Vertical nonpositive fallback uses current deadflag: nonzero→fall,zero→down. Full LookupSequence EAX passes through; wrapper itself does not install sequence/frame.
- ImpactSound100410a0 rejects unsigned RNG outside0..3, including signed negatives. All four jump-table targets/labels verified. Second RNG0..10 plus95 wraps32 bits; fresh edict; channel3 seven-DWORD sound ABI. Table beyond native body is independently pinned.

Two verification refinements suggested and applied by the owner before final freeze: check next caller DWORD sentinel after native RET cleanup; explicitly state that fixture trusts captured JSON instructions and requires capture/packet verifier for PE-byte binding. Final source and rerun were inspected after these edits. No remaining actionable issue. All-instruction coverage remains a bounded fixture claim, not exhaustive inputs or runtime equivalence; mocked RNG/engine/model callbacks, masked FP behavior and x87 limitations are disclosed.

Reviewed author file pins (before portable filename normalization; original names below):
- `p278_nerd.md`: `5a81dd0a683b8934bfddde8e08e7669433e6d3b692d3507244f1b828e6f70309`
- `p278_nerd.json`: `76767cd52a54dd1d057bbd9025eeada4d6112416d21304a5b00b03d571a3f82c`
- `p278_nerd_fixtures.py`: `1d10552725fb1c825597b664d2f9817cb0dc33b7609e76f7d6e53451c5c8b39a`
- `p278_nerd_fixtures.md`: `a60cdccb309c05365e0ddaeaaf9e3d76ed071c6604b3f3ed396f9ab0fdf19e10`

Portable copies differ only by documented filename/path normalization and LF normalization; root verified this transformation against the reviewed originals. Current portable SHA256 values:
- `audit-nerd.md`: `497354b41662ec5fc5fc77d4064a00dace413543ee6c179d08714a1d25101f17`
- `audit-nerd.json`: `7de10d75eaaefeb651d366b7cb52cb7f71b6f832352b54a528907c9c2d7d431b`
- `fixtures_nerd.py`: `22bf1084629700d68385851cd1a0ca9989c2cdd66eb2db5489ded7944e77906e`
- `fixtures_nerd.md`: `6435e5147b6b9fa7bc231d940163baf57eea96cb99fc34e21d1cea6391407ca3`
