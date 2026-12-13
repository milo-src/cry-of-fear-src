# PASS286 B — independent peer review

**PASS — no blocking findings.** Reviewer: `/root/rifle_frame286`. Review scope is the full local Reload body, not the entire CRifle class or runtime parity. No author, central, historical, game or resource files were edited. Only this peer report was created.

## Frozen author identity

| File in analysis/local | SHA256 |
|---|---|
| p286_b.md | f3d775748660e72ac4f768bd5c5d636aee8eedc57135877512730750224ede61 |
| p286_b.json | 3e3613583ff4a7f75d199c3c385685db40850a35f2dbbb184d25fc05b794d39a |
| p286_b_capture.py | 69410430b9209f52efe039aabe314df867aed45ebda7f590285e883b689f7a82 |
| p286_b_fixtures.py | 73e8fef44b665b4ce66b113ff1705981d804c47bf10e90e5897c54205e6f0724 |
| p286_b_fixtures.md | 7ac433e4c0f3bc4b58e910da9c008aa24eb111c4c48b7df09e0be68f56e64ecf |

Read all five files, full canonical `decompiled/server/partial-pass/functions/0x100678b0.c`, and independently obtained full original native `[100678b0,10067b81)` with objdump. All **721 bytes /161 instructions** included. Original `hl.dll` SHA256 verified as `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

An independent PE mapper used explicit little-endian PE/header/section offsets, rather than importing author capture code. It verified full range bytes/SHA, exact161 decoded instruction records, **23 raw pins**, all **19 dependency hashes**, canonical C SHA and every semantic-point record. All passed. Capture source was read but not executed, since it writes the frozen JSON; independent mapping supplies the verification without mutating author files.

Ran the unchanged author fixture: **654 cases /45 255 steps /161 of161 instruction addresses, no uncovered**, original target never executed. Read interpreter extensions and mock cleanup/state changes; the immutable base interpreter SHA is checked by the fixture. Additionally ran eight independent capacity/NaN combinations through decoded instructions, including scoped clip5, unscoped clip5/6/INT_MIN/INT_MAX/−1, negative reserve, plus an expected NULL-owner fault. All passed. NULL fault occurs at100678c3 before any reserve gate, matching the contract's absence of NULL protection.

## Concrete findings checked against native

1. **Signed reserve and permissive timer.** TEST EDX/ JLE100678cc demands signed reserve>0. COMISS(deadline,now)/JA100678e2 rejects only ordered future; equality and masked NaN pass. W128 and W140 are separate DWORD guards. No second/third/idle deadline, BYTE104/105, capacity, HP or InfiniteAmmo guard is silently added.

2. **Capacity quirk is correctly stated.** At10067a50..10067a69, space is wrap32(5−clip), then signed JGE against positive reserve, otherwise TEST space/JZ. Because reserve is positive, space0 cannot take JGE and is rejected; every nonzero space continues on one branch or the other. Therefore exact clip5 is the only rejected DWORD in unraised branch, including overflow cases. Scoped branch bypasses this capacity logic completely. Neither branch transfers clip/reserve here.

3. **Mixed-width flags.** Stores106 at10067917, heldP3bc at1006793a, waiting208 at100679f3/10067a72 and reload104 at10067ac5 are BYTE. Cancel105 is not cleared. Native descriptors and fixture neighbor-byte assertions support the distinction; type12 serializer width is not conflated with gameplay BYTE width.

4. **Scoped order and deferred contract.** Raised0 precedes animation8; direct PostZoom reads fresh raised under its own known contract. HoldBreath release is optional; CameraZoom666/0/0 is unconditional within scoped path. After CameraZoom End, P is loaded before waiting208=1 and V274=90. Descriptor1021b0d0 establishes vuser2.x, not entvars.fov. Then actual weaponanim is staged before GetModelPtr. This call does not schedule DoReload or touch Think itself. Its waiting flag is consumed by the separately audited Frame; author correctly leaves that downstream boundary explicit.

5. **Staged model ABI is accurate.** PUSH V21c at10067a10 survives GetModelPtr(edict). ADD ESP,4 discards only edict; PUSH returned model then duration(model,saved sequence), cleanup8. Animation8 is not a substitute for actual weaponanim. Duration returns ST0, x87 FADD fresh now then FSTP rounds once to float; SHUFPS/MOVUPS broadcasts that result to four deadlines. This correctly differs from the Frame's FSTP-before-SSE-add path and from ordinary reload's separate ADDSS stores.

6. **Unraised shell scheduling.** Cached nonzero clip selects mode200=2 and time204=f32(double(now)+.4). Zero clip leaves both prior fields untouched. Then W138=0, W128=2, BYTE104=1 before animation4. Four deadlines use four fresh G loads with ADDSS1. Named rifle_reload_start follows, then fresh P4f4=f32(double(now)+1.5). These events are ordered before virtual8(.66f), and Think=DoReload is stored only after scheduler returns, overwriting scheduler's own Think mutation.

7. **ABI and output.** Both returns are plain RET; EBP/ESI are saved and restored; caller EBX/EDI stay intact. MessageBegin/Byte/Coord stack reuse and End's no-argument contract agree with native cleanup. Animation RET0c, named RET8 and scheduler RET4 are handled explicitly. Scoped EAX=G, ordinary successful EAX=scheduler result; no boolean claim is made. Fixture checks return sentinel, ESP and caller word, preserved registers and FPU depth/push-pop balance.

8. **Callback boundaries are honest.** Owner/time changes are followed only where native reloads them; staged sequence is retained across model mutation; raised restored by animation is visible to PostZoom; waiting208 can be changed after its store without an invented final restore. External effects are explicit mocks. The tests do not claim native execution, actual sound/client rendering, wire encoding or full scheduler parity.

## Limits and disposition

No correction is required for the reviewed scope. The author correctly marks this as **zero new REVIEW credit** and an expansion of one existing summary. Primary, full Frame and helpers must retain their own evidence/coverage rather than inheriting readiness from this result. Address coverage is not exhaustive proof over all memory aliases, malicious pointers, callbacks or floating-point environments. x87 control-word/80-bit details, FP traps/DAZ/FTZ and NaN payloads remain expressly outside the bounded fixture. Source reconstruction percentage remains unassessed.

Approved for root integration after normal packet normalization and final immutable-reference checks. This peer review does not modify or supersede historical evidence.
