# PASS267 — trigger_cdaudio and target_cdaudio control entries

Static full-C/full-native audit of four wrappers. Original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. No target execution, game/resources/source implementation changes, commits, or historical packet edits.

Before this pass the catalog marks Touch101130e0 and Think10112800 `не разобрана`; both Use10113b40/10113b50 have only generic `шаблон` direct-call notes, not semantic REVIEW. Shared helpers are separately assigned to root and not counted by this control report.

## Complete ranges and provenance

All ends are exclusive. Canonical C files are `decompiled/server/partial-pass/functions/0xADDRESS.c`. Full C and all instructions were read, with independent original PE mapping and byte-for-byte objdump checks performed by the fixtures (212 bytes total).

| Entry | Range | Bytes | Native SHA256 |
|---|---|---:|---|
| Trigger Touch | 101130e0..10113101 | 33 | 3bdbb284aef45d646433bac95b85173e826e5d049e7615fce69e362f35fd4900 |
| Trigger Use | 10113b50..10113b58 | 8 | 6c653b1a83c7bb84ad2a63f52051bf192ada45cc79de8a4a9e0d314e6e4ccdf7 |
| Target Think | 10112800..101128a3 | 163 | bf35c829e03706d3cdb210646292a00009a098276ceaa9606b0ac9a8aa941887 |
| Target Use | 10113b40..10113b48 | 8 | 76af8850bad348b6096029b0516e2fb33971cd40417c38fb9b58261e3fe06cf2 |

Source C SHA256, respectively: `b51180385be4b445021a967e317f159d453005aaf9145510042fd8b74817e7ce`, `bd93f62915b063344d6410b6bb013cf9dfcedb17d8c9c510d693c19925daee15`, `2d42c9290d06b8469b4240ca82abbf9efbca3f873baa38fb2f6d9e019769a742`, `67e0ba4719a5378d144a69ed2494e74477d94d067b7e19f4eaf371e7ab5caac7`.

Lifecycle auditor identifies CTriggerCDAudio vptr101e1b24, 72 slots, CBaseTrigger101e1640 base; Touch+e4 and Use+e8. CTargetCDAudio vptr101e1c8c, 71 slots, direct CPointEntity base; Think+e0 and Use+e8. Full RTTI/export/table proofs remain the separate lifecycle audit's scope. Helper1010eb60 is the trigger action; helper1010eaa0 is the target action. No equivalence between their behavior is assumed here.

## Trigger Touch101130e0

Thiscall ECX=M, one other-private-object stack argument, **RET4**. Save original M in ESI. Load other into ECX, dereference its vtable, call **other.virtual+d0()**, no stack arguments. This is the established IsPlayer-style slot, not a local classname/RTTI inspection.

Test the full callback EAX: zero skips the action; **every nonzero value**, including100h/80000000h/ffffffffh, calls direct1010eb60 with ECX restored from saved ESI=M. The other object is not passed to the action as an argument or receiver. Mutations of the original caller argument slot or volatile ECX do not change the saved trigger receiver.

No NULL other/vtable guard, no alive/connected/validity guard, no use-mode or cooldown/once/debounce check in this wrapper. NULL other attempts a DWORD read at0; NULL vtable attempts slot read atd0. A nonzero predicate does not prove a live player. Callbacks may mutate object state or lifetime; ESI preservation is not a lifetime guarantee.

ESI and EBP restore. EAX is zero on the skip path and the helper's full EAX on the action path; there is no local normalization. The touch API does not thereby gain a documented Boolean success return. No direct own-field writes occur.

## Trigger Use10113b50 and Target Use10113b40

Both are thiscall Use wrappers with four caller-supplied DWORDs and **RET10h**. They never read those arguments (activator, caller, use type, float value): no ON/OFF/TOGGLE distinction, player/NULL activator test, range test, or comparison of float bits.

- Trigger Use: direct **CALL1010eb60**, followed by RET10h.
- Target Use: direct **CALL1010eaa0**, followed by RET10h.

ECX=this enters the helper unchanged. They are CALL/RET wrappers, **not tail JMP thunks**. The helper gets no explicit new argument. Full helper EAX propagates mechanically but remains incidental to the Use interface. Any helper side effects, self-disable/removal or audio commands belong to root's action contracts; do not infer them from these eight-byte wrappers. Neither wrapper's own lack of checks means the helper lacks checks.

## Target Think10112800 — one edict and radius polling

Thiscall ECX=M, no stack arguments, plain RET. Saves original M in EDI and aligns ESP to8, preserving EBP/EBX/ESI/EDI. Calls engine **PEntityOfEntIndex(1)** at slot10223068 (decimal72 from10222f48), cdecl one DWORD, cleanup4. The returned edict is cached in EBX.

**NULL edict returns immediately without rescheduling** and without calling the target action. This is not a loop that automatically retries every half second when index1 is absent. NonNULL edict does not undergo privateData, IsPlayer, alive, team, observer, or classname checks.

For nonNULL edict, dispatch fresh M.virtual+8 with **3f000000 = 0.5f**. This is the inherited relative scheduling wrapper1000e1f0→virtual4(delay,0), described by the existing parent-aware scheduler contracts (`analysis/server-queue-b/contract-parent.md`, `analysis/server-bubbling-lifecycle/contract.md`). It is not a direct guaranteed globals.time+0.5 or exact2Hz wall-clock promise. Scheduling happens before the radius test and action. The index1 edict is not reacquired after this callback.

After scheduler callback capture fresh **V=[M+4] in ESI**. Read current cached-edict origin at **edict+88/+8c/+90**, and own V.origin+8/+c/+10. The edict offsets account for the original entvars offset80h. Saved edict identity persists, but coordinates are read after the callback, so it may have moved.

Exact scalar FP sequence under ordinary masked SSE exceptions:

1. dx=f32(edict.x−V.x), dy=f32(edict.y−V.y), dz=f32(edict.z−V.z).
2. Square each in float32; sum **f32(f32(dy²+dx²)+dz²)**.
3. Promote float32 sum to double. `UCOMISD(0,sum); JA` calls libm1016be90 only for ordered negative sum; otherwise SQRTSD. The exceptional call remains in native despite ordinary real square sums not reaching it.
4. Narrow sqrt result to float32. Load radius from the captured **V+148**. Original ENTVARS descriptor **1021ad20** is type0, name pointer101e5250 **scale**, offset148/count1/flags0. Thus this class reuses original `pev.scale` as radius; no portable SDK layout guess is needed.
5. **COMISS(radius,distance); JB** skips action if ordered radius<distance **or unordered NaN**. Otherwise call direct1010eaa0 on saved original M. Ordered equality triggers; both radius/distance positiveInfinity compare equal and can trigger. Negative radius normally fails nonnegative distance; signed zero accepts zero distance. This NaN rejection differs from PASS266 visibility gates that used JA/JAE/JBE.

No epsilon, clamp, finite guard, hypot rescaling, squared-radius shortcut, or separate radius0 disable exists in this Think. Float32 squaring can overflow toInfinity. If libm is reached, ESI remains the captured V used for radius; no fresh M.pev read occurs after that helper. Original EDI receiver is used for the action even if callbacks changed other registers.

At return, restores aligned frame/registers; native RET at101128a2. EAX is incidental: NULL lookup leaves0, an action may leave its result, and a no-action path can leave callback values. There is no local normalized success return, no route/target dispatch, and no direct state writes in this Think. Action and scheduler may of course write state. No object-lifetime guarantee follows from saved pointers.

## Instruction fixtures and boundaries

`analysis/local/p267_control_fixtures.py`: **PASS323 cases / 9,765 native-subset steps / 68 of69 instructions**. All212 bytes are pinned and independently PE-checked. Only **1011287c**, the negative-square-sum exceptional libm CALL, is not reached through the natural numeric matrix; it was statically read, not claimed executed.

Touch matrix covers full-EAX predicate/helper values0/1/100/80000000/ffffffff, callback mutation, and other==M aliasing. Both Use wrappers cover arbitrary ignored parameters, enum/float extremes, full helper EAX, and exact RET16. Two explicit malformed Touch tests verify attempted unmapped reads at0/d0 without pretending to emulate Windows exception handling.

Think matrix covers zero/(3,4,0)/(0,0,5)/(1,2,3) positions, float overflow, Infinity and quietNaN; radii−Infinity/−1/−0/+0/4.999999/5/+Infinity/quietNaN; ordinary/lookup-mutation/scheduler-mutation paths. Scheduler mutation replaces own pev and moves cached edict plus new own origin to coincidence with radius0, proving post-callback reads. Additional NULL-index cases assert that scheduling and action are absent. Tests verify actual instructions, event ordering, exact args, preserved registers/frame, return sentinel, and explicit RET stack effects.

The shared frozen VM lacks JB and has a function-local math import that is unavailable during single-step UCOMISD/SQRTSD calls. Local TargetVM supplies these exact three instruction semantics; historical VM is untouched. Predicates, index lookup, scheduler, and actions are explicit mocks. This is not actual audio, full helper execution, target lifetime proof, arbitrary MXCSR/signalingNaN/DAZ/FTZ equivalence, or a game test.
