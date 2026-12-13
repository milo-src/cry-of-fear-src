# PASS286 C — bounded instruction fixtures

Command: `python -X utf8 analysis/local/fixtures_c.py`.

Result: **813 cases; 68 383 steps; 567 / 569 instructions**. Target executed=false. Capture replay and source/native/raw/dependency SHA checks pass. Base interpreter is immutable `analysis/server-customdecal-senders/native_vm.py` SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; subclass adds required CVTPD2PS, ADDSD, JB and explicit UCOMISD/SQRTSD semantics. The latter two avoid the base method's local-import scoping problem when invoking one instruction at a time; historical interpreter was not edited.

| Group | Cases | Independent expectations |
|---|---:|---|
| hold-breath | 288 | BYTE raised/held, button1000, >=1 stamina, strict cooldown/NaN, send1 and no stamina debit |
| cock | 40 | signed phase clear, ordered deadlines, phase1→2/2→0, exact ±15 impulse |
| eject | 80 | any nonzero mode; only mode2 DEC clip wrap; clear before callback |
| script-active | 90 | DWORD input mask801, wrapped counter, signed threshold, staged RNG/shake arguments |
| script-prepare | 20 | state1 settle versus Start, .33/.35 double constants, equality/NaN |
| forced-unzoom | 18 | animation8/PostZoom/release/CameraZoom666 and fresh vuser2.x90 |
| reload-flags | 72 | BYTE208 dispatcher, BYTE105 cancel, state2 reset based on cached BYTE104 |
| movement | 120 | JustJumped predicate, state0/1/2/5/7, positive/zero/NaN speed, exact flag40000, sequences/order |
| movement-deadlines | 64 | strict W1cc and W1d4 gates, now/deadline NaN, no raised gate |
| mutations | 11 | fresh/cached owners/state/time/model arguments; same-frame callbacks; unordered loop test |
| duration-specials | 5 | negative/zero/normal/NaN/infinite durations, same-frame start+loop |
| byte-widths | 1 | neighboring nonzero bytes do not trigger flags |
| time-specials | 3 | 2^24, Infinity, NaN, single-precision breath deadline |
| null-owner-fault | 1 | entry NULL check does not protect later owner dereference |

Every normal case runs entry through epilogue, explicitly verifies/emulates plain RET, original ESP+4, return sentinel, caller canary, EBP/EBX/ESI/EDI preservation, final ECX=W base dispatch, and propagated EAX. Fault case stops at a modeled unmapped dereference, not native execution.

The two unexecuted addresses are `10066b4f` and `10066e0f`, the CRT sqrt_precise fallbacks. Their preceding floating expression is sum of float32 squares; under usual masked IEEE arithmetic finite sum is nonnegative, overflow gives +Inf, and NaN makes the UCOMISD/JA branch false. They are retained as static instructions and not force-covered using impossible ordinary input. FP exception/trap environments and alternative rounding/DAZ/FTZ are not modeled.

Mocks: MessageBegin/Byte/Coord/End, EmitSound, view impulse, EjectBrass, ScreenFade/Shake, RNG, virtual ScriptedStart/Stop, animation, PostZoom, virtual Reload, JustJumped getter, GetModelPtr, sequence duration, base weapon frame. Mocks expose all local arguments and apply documented callee/caller cleanup; volatile integer registers are poisoned after calls. JustJumped returns the already proven normalized BYTE predicate. Model returns a synthetic pointer; duration returns supplied float through ST0. Specific callback hooks mutate memory to distinguish cached/fresh reads. No mock asserts full downstream engine behavior.

Particularly meaningful probes: HoldBreath End reassigns owner and time before stores; cock impulse advances time to execute forward phase same frame; ejection callback re-arms mode after clear; Reload sets BYTE104 before Frame snapshots it; animation changes actual sequence before GetModelPtr and model changes it again after staging; positive cached velocity becomes NaN at loop recomputation; forced-exit animation restores raised1 before PostZoom; JustJumped callback turns reload on after outer cached gate; RNG changes owner but shake keeps initial P; Stop changes state2→1 enabling Start next; negative duration enables motion entry+loop same frame.

These are static decoded-instruction fixtures, not a game test, visual verification, compiler output equivalence, or recovered-source percentage. Root peer verification remains required before central refinement.
