# Cycler lifecycle: six complete local native bodies

Static analysis of SHA-pinned original hl.dll only. All six addresses were pending
(no REVIEW) before this batch. **775 bytes / 220 instructions**. Capture retains
each complete body, saved-C hash, strings/constants, save descriptor and three
vtable ranges. No game execution, implementation, interpreted fixtures or deployment.
RTTI identities come from prior server-linked-capability-variants/links.json.

## Native dispatch and saved field

CCycler table101d03f4 slot2c=100b41f0; CGenericCycler table101d0644
slot2c=100b4440; CCyclerProbe table101d088c slot2c=100b42f0. All three share
Save slot38=100b4010, Restore slot3c=100b3f50 and slot130=100bcdc0.
Native descriptor10216a18: type10, name **m_animate**, offset368, count1, flags0.
Original class names and field string are pinned; descriptive method names are
behavioral labels. These bindings do not prove every live map reaches each body.

## Common initializer100b3d90 — 181B

ECX receiver; seven DWORD stack slots: model pointer, by-value mins Vector3,
by-value maxs Vector3. Preserve EBP/ESI/EDI; **RET1c**, not RET4. Saved C's
one-parameter declaration omits 24 bytes. Non-null and first-byte-nonzero model
is the only validation; invalid non-null pointers may fault.

Valid model path, native order:

1. Read globalvars10223188->stringbase+98. Store literal101d0b10 (`cycler`)
   minus that base into fresh this.pev.classname+0; no string-allocation call.
2. Call10116990(model), retaining the supplied pointer in ESI.
3. Reload pev and call engine10222f50(pev.edict+20c,model); cleanup12 covers
   the model-precache argument plus SetModel's two arguments.
4. Directly call100b41f0 with ECX=this, **not virtual Spawn**.
5. Reload pev; call1011a030(pev,&stackMins,&stackMaxs), using addresses of the
   incoming by-value vectors at EBP+c and EBP+18. Cleanup12 then RET1c.

Missing/null/empty model path: snapshot current origin xyz floats, convert each
to double, call engine1022303c(4,`cycler at %.0f %.0f %0.f missing modelname`,
doubleX,doubleY,doubleZ). The third format really is `%0.f`. After diagnostic
callback, reload pev and call engine10222fa0(pev.edict+20c), cleanup36 then RET1c.
No classname write, model call, base Spawn or SetSize on that path. Removal's
engine behavior is external; no safe lifetime/reentrancy guarantees are invented.

## CCycler Spawn100b41f0 — 243B

ECX receiver, no stack args, preserves ESI, plain RET. First call1000e8d0
(previously reviewed InitBoneControllers). Then separate fresh pev reloads for
ordered DWORD stores: solid10c=3, movetype108=0, takedamage170=3f800000 (1.0),
effects118=0, health164=479c4000 (80000.0), yaw_speedb0=40a00000 (5.0).
Then read fresh pev.angles.y+54 and raw-copy into same pev.ideal_yaw+ac.

Reload receiver vptr and call virtual+130(this,168h); the three pinned tables
bind100bcdc0, previously reviewed Monster_ChangeYawWithIntegerSpeedAndOptionalController:
168h is signed integer speed360, not float bits. The x87 ST0 return is
explicitly discarded via FSTP ST0. After the call read **float**this+58, widen
to double, add pinned double1.0, round to float. Set own fields+ec=42960000
(75.0),+f0=0 before invoking freshly fetched virtual+10(this,computedFloat).
The three tables bind virtual+10 to1000d3b0, reviewed Entity_SetNextThink_DefaultFlag
in server-entity-defaults. This establishes the scheduler call for those concrete
tables; a changed runtime vptr can select another implementation. Do not treat
this+58 as an integer or fresh global time. Next call1000e9e0 (reviewed ResetSequenceInfo).

Reload pev once after that callback: if sequence12c==0 **and frame134 ordered
equal zero** (both signed zeros accepted; NaN rejected), write this+368=1 and
return without modifying framerate. Otherwise write this+368=0 and the same
captured pev.framerate13c=0. The UCOMISS/LAHF/TEST/JP branch explicitly rejects
unordered comparison. No clamps or catch-all NaN equality are appropriate.
Own field exclusions do not exclude callback effects.

## CGenericCycler Spawn100b4440 — 81B

ECX receiver, no arguments, no callee-saved register changes, plain RET after
common helper consumes28 bytes. Constructs by-value bounds mins(-16,-16,0),
maxs(16,16,72), reads current pev.model+b8 and global stringbase+98, and calls
100b3d90(this,resolvedModel,mins,maxs). No fallback model and no local null test;
common helper tests the resulting pointer/first byte. Original model string
offset zero is not itself interpreted as a null pointer here.

## CCyclerProbe Spawn100b42f0 — 126B

ECX receiver, no arguments, EBP frame preserved, plain RET. Read pev once; perform
scalar SSE origin.x+positive0, origin.y+positive0, origin.z+pinned float16.0.
Write x/y as QWORD then z as DWORD through a temporary stack float. X/Y additions
are real arithmetic: deleting them changes possible signed-zero/NaN/exception
behavior. No assertion about runtime floating-point control settings is made.
Then call100b3d90(this,`models/prdroid.mdl`,(-16,-16,-16),(16,16,16)), with
by-value vectors. Origin mutation precedes model validation/callbacks. No bounds
or origin relink occurs locally before the common path's engine helpers.

## Save100b4010 — 95B; Restore100b3f50 — 49B

Both ECX entity plus one stack context argument, RET4. Save preserves EBP/ESI/EDI;
Restore EBP/ESI. Save first calls100c1ec0(this,context); Restore100c19a0. These
base monster save/restore dependencies were reviewed in server-monster-state.
Full EAX zero short-circuits, propagated unchanged; otherwise continue:

- Save reloads pev and global stringbase; nonzero integer targetname offset1d0
  selects stringbase+targetname, otherwise stringbase+classname0. Context is ECX
  for1011adc0(selectedName,`CCycler`,this,10216a18,1). Return its EAX unchanged.
- Restore context is ECX for10117010(`CCycler`,this,10216a18,1); propagate EAX.

Saved C's void signatures omit this result propagation and context receivers.
Neither body assumes unconditional success1 or examines the selected string's
contents. No own Spawn/animation restart after Restore. Descriptor coverage of
m_animate does not imply these wrappers alone serialize the entire object.

## Reproduction and limits

`python -B analysis/server-cycler-core/lifecycle_capture.py --verify` recreates
the exact static capture. Dependencies such as SetModel/SetSize, model precache,
schedule callbacks, bone/sequence helpers and base serializers are not executed
or exhaustively re-reviewed here. This packet establishes complete local behavior,
not complete engine behavior, restored compilable source or visual verification.
