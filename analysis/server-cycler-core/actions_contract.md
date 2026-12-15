# Cycler shared actions — animation controls rather than ordinary damage

Four complete local server bodies:100b4620 (173 bytes),100b4700 (149),100b49c0 (52),100b3e90 (3). Total **377 bytes / 91 instructions**. Original server SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; DLL read as data only. Complete native bytes/disassembly and canonical C hashes are retained in `actions_native.json`.

## Shared native bindings and state

The three concrete RTTI-backed tables CCycler101d03f4, CGenericCycler101d0644 and CCyclerProbe101d088c all bind slot64→100b4620, slotbc→100b3e90, slote0→100b4700, slote8→100b49c0. Their scheduling slot8 points1000e1f0. These methods are shared; do not describe them as exclusive implementations of one derivative. Role names TakeDamage/IsAlive/Think/Use follow the established slot map rather than newly recovered private symbol text.

Private+368 is the animation-enable state m_animate, tested as an entire DWORD. The companion lifecycle packet pins descriptor10216a18: name m_animate, offset368, type10, count1, flags0. Base animation offsets ec/f4/f8/fc denote frame rate, last-event-check time, sequence-finished and sequence-loops, backed by the native names in the [animation-state packet](../server-animation-state/contract.md). Entvars offsets12c/134/138/13c are sequence/frame/animtime/framerate. These private and entvars frame rates are different fields. State updates described below do not assume normal boolean values in an existing object.

## 100b4620 — shared TakeDamage slot

ECX receiver; ESI saved. Both exits RET10h consume four incoming stack arguments without reading any of them. Return EAX is explicitly zero. This ABI matters: the Ghidra `void`-argument display does not mean a caller can omit the four damage arguments or their cleanup. Neither branch reads attacker/inflictor/damage/bits, subtracts health, delegates to base damage or guarantees absence of other side effects.

### Animation enabled: any nonzero private+368

Read entry pev, increment sequence DWORD+12c with native wrapping INC, then call1000e9e0 ResetSequenceInfo with ECX still receiver. This helper can invoke model callbacks, update private frame rate/loop state and timing; its detailed behavior is a dependency, not inlined assumptions.

After helper return, read private frame-rate float+ec and compare with +0 using UCOMISS / LAHF / TEST AH,44h / JP. The sequence-reset branch executes **only for ordered equality**, including -0. NaN/unordered skips that branch under masked exceptions; it must not be interpreted as equality simply because UCOMISS sets ZF for unordered. Floating exception modes still apply.

If the rate is ordered zero, reload pev, set sequence=0, call ResetSequenceInfo again. This second callback is distinct and can see different model state. There is no loop searching all valid sequences and no second rate test after fallback. Regardless of rate outcome, reload pev after the last callback, set frame=0 and return zero. No local maximum-sequence bound is checked before the increment; callback behavior owns invalid sequence handling.

### Animation disabled: private+368 equals0

Set entry pev.framerate=1.0f. Call1000eda0 with ECX receiver and explicit float32 interval bits3dcccccd (approximately0.1); its RET4 consumes that argument. Pop/discard the x87 ST0 result using FSTP ST(0); it is an elapsed interval, not a frame number or boolean. After return, reload pev and force framerate=0, overriding callback/helper changes to that field.

Reload pev again. Read frame float32, convert to binary64 via CVTPS2PD and place it on stack; read sequence DWORD from the same pev. Call engine pointer1022303c with `(1,"sequence: %d, frame %.0f\n", sequence, promotedFrameDouble)`. This is a variadic five-DWORD/20-byte call including the two-word double; caller cleans14h. The diagnostic uses values fetched after frame advance and framerate reset. Then return EAX=0 with RET10h. No frame reset is added on this branch beyond the frame helper's own behavior; explicit0.1 is not interchangeable with elapsed-time fallback0.

## 100b4700 — shared Think slot

ECX receiver; ESI saved; no explicit stack arguments, plain RET. First call receiver.virtual+8(float32 bits3dcccccd), then read current private+368. Scheduling occurs even when animation is disabled. The virtual call may mutate state before this flag read; do not cache enable state or pev across it.

If enabled, call1000eda0(receiver,+0.0f) and discard returned ST0 with FSTP ST(0). That helper's zero-interval path uses elapsed-time fallback as separately documented in the [frame-advance contract](../server-studio-events/contract.md). If disabled, skip frame advance. Neither case skips the following finished/loop checks.

Read full DWORD private+f8; if zero, return. If nonzero, read private+fc; if nonzero, return. Thus the restart block runs exactly when sequence-finished is nonzero and sequence-loops is zero, using post-callback values. It can run while animation is disabled.

Restart writes in order:

1. Read current globalvars time bits and current pev, store pev.animtime+138.
2. Reload pev, set framerate+13c=1.0f.
3. Write private sequence-finished+f8=0.
4. Reload globalvars pointer/time and write private last-event-check+f4. This is a distinct time read, not one reused timestamp.
5. Reload pev, set frame+134=0.
6. Reread animation-enable+368. If zero, reload pev and set framerate=0; otherwise leave1.

No ResetSequenceInfo call, sequence increment/reset, loops write, health effect or diagnostic occurs in Think. Private frame rate+ec is untouched locally. The two time transfers are raw DWORD copies; the restart block has no own time comparison or clamp. No additional callbacks occur inside this block, but distinct loads/stores are preserved without claiming concurrent-access safety.

## 100b49c0 — shared Use slot

ECX receiver; four ignored incoming stack arguments consumed by RET10h. No callbacks or local nonvolatile-register writes. Cache old DWORD+368 in EDX, normalize new state to `(old == 0 ? 1 : 0)` with XOR/TEST/SETE and store it. This is logical negation of the whole DWORD, not bitwise inversion or XOR1: old2 and oldffffffff both become0.

Load pev after the state store. Branch on cached old value: old0 sets pev.framerate=1.0f; any old nonzero sets it to0. Caller use-type/value/activator/caller are ignored, so no USE_ON/USE_OFF semantics are inferred. No sequence/frame/timer reset, think scheduling or frame advancement occurs. EAX happens to contain loaded pev at return; no deliberate boolean return is established.

## 100b3e90 — shared slotbc zero

Exactly `XOR EAX,EAX; RET`, three bytes/two instructions. Returns full zero without reading receiver, fields, health or state, without callbacks or object stores. Plain RET, no explicit argument access/cleanup. It is the IsAlive-role slot for these three proven tables; this constant does not establish entity lifetime, deletion or immunity to the animation-control TakeDamage handler. XOR modifies arithmetic flags; incoming flags are not preserved. No additional owners beyond the three pinned tables are asserted.

## Verification and remaining boundaries

`python -B -X utf8 analysis/server-cycler-core/actions_capture.py --verify` checks original DLL SHA, complete saved primary ranges/native bytes/source hashes, RTTI and all three concrete slot maps, diagnostic literal and dependency hashes. Primary local control flow is fully documented; called model/animation/scheduling helpers remain separately reviewed dependencies and receive no new body credit here.

There are no interpreted instruction test cases, native DLL execution, gameplay/visual tests, compiling game reconstruction or deployment. Actual model validity, callback outcomes, map dispatch, ownership/lifetime and complete runtime animation parity remain outside these local static contracts.
