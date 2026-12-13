# PASS285 B — independent peer review

Result: **PASS for the stated static scope**, 2026-12-13. No blocking discrepancy found. Reviewer read all four canonical C bodies, every instruction of their native disassembly, the complete author capture, fixture implementation/oracles and immutable base VM. The original DLL was read as data only; no target or game execution.

## Frozen inputs

| File | SHA-256 |
|---|---|
| `analysis/local/p285_b.md` | `4aa1c2b29da2541fb21b8bb3748a6013353f6298c395ea2e9444a4ac41c27336` |
| `analysis/local/p285_b.json` | `10f561a473a0b855df045988a034c69aa42caf557c30bc5076924b176a161ec6` |
| `analysis/local/p285_b_capture.py` | `dc223f7385e90cf13151f16e287a59c97abe873b1e25be984913b5672973e9c6` |
| `analysis/local/p285_b_fixtures.py` | `54fee1c8d9ca72a8bfb10b8c9d628b9e6607347c0b0fbe07630e9dfe83d3a6ba` |
| `analysis/local/p285_b_fixtures.md` | `9b544991843080f4f483119c9d8d48b0b74339c2c9bb5cf443f189cc6e503728` |

## Independent checks

- A separately written inline PE mapper read DOS e_lfanew, COFF section count/optional-header size, PE32 ImageBase and section RVA/raw offsets. It matched every primary byte and hash against the original server SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
- Fresh bounded objdump with `--insn-width=16` independently reconstructed and compared all 290 instruction records across 4 bodies / 1,251 bytes: `[10066f60,10067153)`, `[100682a0,1006848b)`, `[10068490,10068520)`, `[10068520,10068595)`. No gap, duplicated byte or incorrect end boundary found.
- Independently matched all 28 raw pins, 20 dependency entries, 46 instruction checkpoints and four canonical source hashes. All nine embedded supporting REVIEW strings still exactly exist in the current catalog. This checks provenance; supporting bodies are not newly counted primary work.
- Read the relevant existing duration, forward-copy, ScreenFade, persistence, usermessage registry and SDK ABI descriptions. Raw native descriptors independently name `vuser2` at pev+274 and `viewmodel` at pev+bc; raised is BYTE gameplay at W+106 although FIELD_BOOLEAN serialization is four bytes.
- Reran `python -X utf8 analysis/local/p285_b_fixtures.py`: exit 0, PASS **1,925 cases / 48,249 steps / 290 of 290 instructions**, uncovered empty. Per-entry top-level cases: PostZoom 33, ToggleZoom 1,756, Zoom 28, Idle 108. Nested actual PostZoom executions contribute steps and coverage, not an extra top-level case.

## Native findings confirmed

1. **PostZoom:** the raised BYTE is sampled once, before the branch and callbacks. MessageBegin has four arguments despite incomplete first-call Ghidra C. Native argument-slot reuse explains delayed stack cleanup; End takes no leftover stack arguments. Raised branch sends CameraZoom 666/1/1, then IronSights coordinates 0,0,0 and bytes 30,1; writes vuser2.x=30 and scope viewmodel before Fade. Exit sends only IronSights with final byte 0, then Fade, then freshly reads override/stringbase and restores viewmodel. It does not itself write vuser2.x on exit.
2. **ToggleZoom:** three COMISS/JA gates use one time snapshot; equality and masked unordered comparisons pass. Movement/scripted DWORD blockers follow. Enter sets raised before three-argument animation 7, schedules .1 before assigning Zoom Think, then Fade. Exit clears raised before animation 8 and makes an actual direct native call to PostZoom, which can choose its own branch after callback mutation. Nonzero breath BYTE is cleared before mode-8 HoldBreath(0), seven-DWORD sound follows, then CameraZoom 666/0/0 and fresh vuser2.x=90. Final fresh time plus exact double .25 is rounded to float and broadcast into four deadlines by one MOVUPS.
3. **Idle:** global-forward copy is unconditional before gates; it is not autoaim. Only idle deadline and two states gate animation 0. Actual player weaponanim is pushed before GetModelPtr; that callback receives only the edict, while the staged sequence remains for duration(model,sequence). This corrects the misleading decompiler split of arguments. Float32-return duration is added to fresh time through x87 and only the idle deadline is stored.
4. **Zoom:** unconditional CameraZoom 400/1/1; fresh owner receives vuser2.x=85 before scheduler(.15); PostZoom Think is assigned after scheduler, overwriting an earlier Think mutation. It neither tests raised nor changes attack deadlines. This establishes sender/callback ordering, not real elapsed scheduler execution.
5. Raw registration slices correctly store the just-returned RegUserMsg EAX after staging arguments for the next registration. CameraZoom/IronSights/HoldBreath globals are dynamic ID cells, not fixed wire IDs.

## Fixture/oracle assessment and limitations

The fixture interprets freshly decoded native instructions and handles the nested CALL/RET into PostZoom without substituting a Python PostZoom algorithm. External message, animation, scheduler, Fade, sound, vector-copy and model/duration boundaries are explicit mocks with volatile-register clobbers. Event-list/state/timing oracles are separate from instruction dispatch and exercise branch gates, NaN/Inf, low-byte versus adjacent bytes, return stack/callee-saved registers, repeated owner/global rereads, reentrant mutation ordering and actual sequence staging. SIMD broadcast extension correctly writes 16 bytes; lower-lane conversions suffice for these bodies because SHUFPS immediately broadcasts the calculated lane.

The immutable VM is intentionally bounded, not a complete x86 CPU. Ordinary masked FP behavior is modeled; arbitrary signaling NaNs, trapping modes, alternate precision/rounding, FTZ/DAZ, asynchronous mutation and invalid-pointer/lifetime behavior are not proven. Full PC coverage is not exhaustive input coverage. External mocks do not prove engine wire encoding, client CameraZoom/IronSights interpretation, sound output, rendering or runtime equivalence. Raw surviving EAX is not a newly inferred semantic API return type.

**Keep OPEN:** existing Frame `10066540` REVIEW explicitly covers only the hold-breath subset; the full zoom/reload/motion frame body remains unfinished. Existing Primary/Reload/Factory/Save/Restore are support-only, without extra credit. No claim that all CRifle behavior or compilable original sources are restored. Source reconstruction percentage remains unassessed.

Only this peer report was authored. The five frozen author files, historical contracts, game resources, source implementation and central catalog were not edited. Capture regeneration was deliberately not run because it writes the frozen JSON; its logic was read and independently checked instead.
