# CRecharge lifecycle — eight complete local bodies

Static original server analysis only. Eight pending catalog addresses checked before
integration: 100b2b00, 100b2b60, 100b2b80, 100b2d50, 100b2db0, 100b2df0,
100b2e50, 100b3170. Combined **708 bytes / 252 instructions**. No DLL execution,
interpreted fixtures, gameplay tests, implementation or deployment. Native RTTI
ownership is pinned in the prior server-linked-capability-variants links packet.
Current table101cebb8 pins Spawn+2c, Precache+30, KeyValue+34, Save+38,
Restore+3c and state+5c. Method names other than exported func_recharge are
behavioral/SDK-supported labels rather than recovered private symbols.

## Factory100b2b00 and export100b3170

Factory92B, cdecl one stack entvars argument, saves EBP/ESI, plain RET. If the
argument is null, call engine pointer10222f9c and form returned edict+80 when
non-null; then dereference chosen entvars+20c. Existing non-null edict.private+7c
returns directly. Otherwise call allocator10223044(edict,194h). A non-null result
receives vptr101cebb8, then +4=entvars. Allocation failure zeroes EAX and still
stores [EAX+4]; null creation has no safe local recovery either. Do not repair
these failure paths in the description or claim allocator initialization of other
fields. Factory does not call Spawn. Export table explicitly maps `func_recharge`
to100b3170; its complete5B body tail-jumps factory100b2b00 without a new frame.

## State100b2b60

29B, ECX receiver, no stack args/preserved-register changes, plain RET, no stores
or calls. If DWORD[this+18c]==2, full EAX=4. Otherwise return EAX=2 when
DWORD[this+188] is any nonzero value (including negative), else0. This is not a
positive-juice test. Saved C's byte return is narrower than actual defined EAX.
The slot5c state codes are not asserted to cause particular live rendering/UI.

## KeyValue100b2b80

269B, ECX receiver and one stack pointer K, RET4; preserves EBP/EBX/ESI/EDI.
Read key pointer K+4 once. Case-sensitive NUL comparisons occur in this exact
order: style, height, value1 (inline), value2, value3, dmdelay (1000aba0 returns
full EAX1 equality/0 mismatch, independently captured69B). style/height/value1/
value2/value3 are accepted but their values are ignored: write K.handled+0c=1.
dmdelay alone calls1016b55e with freshly read K.value+8, stores returned EAX into
this+184, then sets handled1. This is the saved-C atoi import call; no range check,
clamp, time conversion or validation is added by this body. Detailed CRT parsing
and overflow behavior remain external. Other keys call10102480(this,K) with ECX
restored and return without a local handled write. No null/length guards.

## Precache100b2d50

34B, no receiver state read, no explicit stack args, plain RET. Calls10116a30
three times in order with `items/suitcharge1.wav`, `items/suitchargeno1.wav`,
`items/suitchargeok1.wav`; aggregate caller cleanup12 occurs after the third call.
The separately captured10B bridge tail-jumps engine pointer10222f4c, preserving
the stack argument. No model precache or audio playback occurs in this local body;
actual resource loading/failure handling belongs to the engine callback.

## Native save table102169c8

Five16B records contain native names, types, offsets, count1, flags0:

| Name | Offset | Native type code |
|---|---|---|
|m_flNextCharge|180|15|
|m_iReactivate|184|10|
|m_iJuice|188|10|
|m_iOn|18c|10|
|m_flSoundTime|190|15|

These are real descriptor strings, not names guessed from field arithmetic. Type15
is the time-shaped save field convention; type10 integer. Serializer behavior and
cross-version compatibility are not established by these five records alone.

## Restore100b2db0 and Save100b2df0

Restore49B: ECX entity, one stack restore-context argument, EBP/ESI preserved,
RET4. First call10017f30(this,context), test full EAX; zero returns unchanged.
Nonzero invokes10117010 on ECX=context with arguments (`CRecharge`,this,
102169c8,5), then returns that call's EAX unchanged. No unconditional success1,
Spawn call, cache clearing or per-field custom postprocessing is present.

Save95B: ECX entity, one stack save-context argument, EBP/ESI/EDI preserved,
RET4. First call10018000(this,context); zero returns unchanged. On nonzero reload
this.pev, read pev+1d0 targetname offset and globalvars10223188->stringbase+98.
Use targetname if nonzero, otherwise pev+0 classname offset, added to the same
stringbase. Call1011adc0 on ECX=context with arguments (selected string,
`CRecharge`,this,102169c8,5), returning its EAX unchanged. The saved C hides
context receiver usage and declares void; native exposes result propagation.
No fallback is based on string emptiness: the integer offset's zero test selects.
Base restore/save and serialization internals remain dependencies, not expanded
to a complete save-game reconstruction here.

## Spawn100b2e50

135B, ECX entity, preserves ESI, plain RET, no stack args. Exact order:

1. Call current virtual+30 with ECX=this (CRecharge table binds Precache).
2. Reload pev; write solid+10c=4. Reload pev; write movetype+108=7.
3. Reload pev and call10119fe0(this,pev+8), passing the current origin pointer.
4. Reload pev and call1011a030(pev,pev+dc,pev+e8), current mins/maxs pointers.
5. Reload pev and global stringbase; call engine10222f50(pev.edict+20c,
   stringbase+pev.model+b8). Arguments are formed before that engine callback.
6. Only after it returns, CVTTSS2SI global float10226870 to signed integer EAX;
   cleanup accumulated28 stack bytes, store EAX into this+188 m_iJuice.
7. Reload pev; write frame+134=0 as raw DWORD.

The float conversion truncates toward zero for valid representable inputs. It
does not clamp negative juice; NaN/overflow produce integer-indefinite80000000
when SSE invalid exceptions are masked, otherwise can trap. No assumption about
runtime MXCSR or numeric global initialization is proved. Solid4/movetype7 are
SDK SOLID_BSP/MOVETYPE_PUSH conventions. No own writes initialize the other four
save fields or set Use/Think callbacks in this body. Helpers/callbacks can have
effects beyond its own stores; do not infer globally unchanged state from that.

## Reproduce / scope

`python -B analysis/server-recharge-lifecycle/lifecycle_capture.py --verify`
re-reads SHA-pinned original PE and verifies exact complete-body capture, source
hashes, strings, table pins and export evidence. Two supports total79B are not
new primary records. This is complete local-body static analysis, not a proof of
the complete charger mechanic, runtime reachability of all branches, or restored
compiling source. Game resources and prior frozen packets remain unchanged.
