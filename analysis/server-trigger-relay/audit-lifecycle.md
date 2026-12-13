# PASS263 — CTriggerRelay identity, factory, KeyValue, Spawn and ObjectCaps

Independent static audit of original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full five assigned native bodies and canonical C read; all instruction and continuation bytes compared with original PE and contiguous bounds checked. No DLL execution, game/resource changes, catalog edits or frozen packet edits. Only this report was written.

## Identity and pending ownership

Native factory101087f0 writes vptr101e04d4. Its preceding DWORD points to MSVC CompleteObjectLocator1020140c; five DWORDs are `(0,0,0,1021f8c0,10201420)`. TypeDescriptor1021f8c0 has exact name `.?AVCTriggerRelay@@` at+8. ClassHierarchyDescriptor10201420 is `(signature0,attributes0,numBaseClasses3,baseArray10201430)`. Base descriptors and types:

| Descriptor | TypeDescriptor | Exact RTTI name | Contained bases | PMD / attributes |
|---|---|---|---:|---|
|10201440|1021f8c0|.?AVCTriggerRelay@@|2|(0,-1,0),40h|
|101f85f0|1021c668|.?AVCBaseDelay@@|1|(0,-1,0),40h|
|101f83c4|1021c59c|.?AVCBaseEntity@@|0|(0,-1,0),40h|

Original PE export directory binds **trigger_relay, ordinal795, RVA115f90 → VA10115f90**. Export is five bytes `e9 5b 28 ff ff`, tail JMP101087f0. It is not a second inlined factory despite expanded Ghidra export pseudocode.

Vtable bounded code-pointer run is11ch bytes, ending after slot118. DWORD at101e04d4+11c is69725443 (`CTri`), beginning following literal, not another method. Comparing all71 entries with CBaseDelay vptr101a3478 finds exactly these six differing slots:

| Slot | CTriggerRelay body | Base entry | Meaning / catalog state before pass |
|---|---|---|---|
|2c|10111130|1000e220|Spawn — PENDING|
|34|1010d660|101023c0|KeyValue — PENDING|
|38|10110150|10102ac0|Save — PENDING|
|3c|1010f8b0|10102850|Restore — PENDING|
|40|1010ea60|1000df20|ObjectCaps — PENDING|
|e8|10115680|1000e2e0|Use — PENDING|

Factory101087f0 and export10115f90 are also PENDING in FUNCTION_CATALOG. Thus eight own pending records identified, not71 inherited methods. Save and Restore labels are **10110150 Save /1010f8b0 Restore**, confirmed both slot and callees:10102ac0→WriteFields1011adc0 vs10102850→ReadFields10117010. These two bodies and Use are handled by other audits; not claimed newly analyzed fully here. All other bounded vtable entries match CBaseDelay exactly, including slots110→10088250,114→100882c0,118→1000e1e0. No new custom destructor, Precache or Think inferred.

## Assigned full-body bounds

| Entry | End exclusive | Bytes | SHA256 original range |
|---|---|---:|---|
|101087f0|1010884c|92|7bcc323bbc6f698d2a9ccd69ffb63deee4a30f930e2494788bb57075742422f4|
|1010d660|1010d7f6|406|8cc37b1a9e4cadfe66b2130e7df3e9083ba77add9ea0aaf0fe205926feb27a80|
|1010ea60|1010ea6f|15|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|
|10111130|10111133|3|b6cbececf1b07e74f37d57710c68c31f0b92cb08d51093252b321b07542e177b|
|10115f90|10115f95|5|73e6e7cddc3b2e272754356f91a5e7dd17be7d4692d3db1b23c9d16d71fc7336|

521 primary bytes. KeyValue table is separate32 bytes1010d7f8..1010d818, not code. The two bytes between function and table are 66 90 (two-byte NOP/alignment), not counted as primary body. Canonical C paths are `decompiled/server/partial-pass/functions/0xADDRESS.c`.

## 101087f0 — CTriggerRelay_CreateOrReuse

One cdecl stack argument entvars*, ordinary RET. ECX is not this. ESI preserves supplied entvars pointer; caller argument slot is rewritten during factory processing. Full EAX contains existing/new private pointer on successful path, although saved C says void.

1. If input entvars nonNULL, skip entity creation. Otherwise engine CreateEntity slot10222f9c is called with no stack args. NonNULL returned edict → ESI=edict+80h. Null result leaves ESI0. Updated ESI written into input stack slot.
2. Read edict DWORD[ESI+20c] into ECX. There is NO ESI NULL guard here. Failed CreateEntity therefore proceeds to read address20c, not a clean return0.
3. If edict nonNULL, read edict.private7c into EAX. If nonNULL, immediately restore registers and return EAX. No dynamic type/vptr validation, allocator call, pev refresh or other write to existing object. A foreign existing private object is not converted into CTriggerRelay by this path.
4. If edict NULL or privateNULL, call engine PvAllocEntPrivateData slot10223044 with `(edict,0xf8)`; two cdecl DWORD args/ADD ESP8. Even NULL edict is forwarded to allocator, not locally rejected. Store returned pointer into original argument stack slot.
5. NonNULL allocation: write DWORD[new]=101e04d4 then DWORD[new+4]=saved ESI; return new pointer in EAX. No base-constructor CALL, memset, field initialization, Spawn, KeyValue or model setup occurs in this factory. Engine allocation zeroing cannot be assumed from these instructions alone.
6. NULL allocation: XOR EAX,EAX then MOV[EAX+4],ESI. This writes to address4 before the nominal epilogue, normally a fault. Do not repair this into graceful error handling in an evidence-preserving reconstruction. Saved Ghidra `iRam00000004` reflects this real bad-pointer path, but its shared expression misleadingly suggests the existing-private success path also writes address4; native existing-private branch jumps directly10108849 and performs NO such store.

ESI restored on both normal returns; EBP/ESP restored. Engine callbacks may change global state, but assigned new.pev uses the saved ESI. Object sizef8 fits custom fields ec/f0/f4, but factory itself does not assign those values or prove their allocation defaults. Native failures and external allocator behavior are separate facts.

## 10115f90 — trigger_relay export

E9 tail JMP101087f0, no local data access, stack changes, CALL or RET. Inherits factory's one-argument cdecl interface and actual behavior, including existing-object return and failure paths. Original caller return address is retained. The export symbol itself is recovered from PE; the analytical factory name is descriptive, not an original debug symbol.

## 10111130 — CTriggerRelay_Spawn_NoOp

Whole body `c2 00 00` (RET0), no inputs read, no calls, no memory writes, no EAX initialization. Called as no-stack-argument virtual+2c. Not a Boolean-return function; incidental incoming EAX is unchanged. No setting of solid, movetype, effects, classname, use-type, master/alt target, callbacks or nextthink. In particular it does NOT set default use type1 as familiar SDK variants may do. Resulting state depends on allocator/KeyValue/Restore or prior state, not this Spawn.

## 1010ea60 — CTriggerRelay_ObjectCaps_ForwardSideEffectThenZero

thiscall(R), no stack arguments, RET. Native sequence:

```text
ECX = DWORD[R+14]
if ECX != 0:
    EAX = DWORD[ECX]
    CALL DWORD[EAX+40]       // ECX is the linked object, not R
XOR EAX,EAX
RET
```

This always returns complete DWORD0 on normal return, but is NOT side-effect-free when R+14 is nonNULL. The linked object's virtual40 is invoked with no stack arguments, returned flags discarded; no OR/AND or forwarding of its return. Pointer is read once, not repeatedly followed. No self-cycle detection, vptr-null guard or local protection against exceptions/nonreturn. Child callback may mutate relay state; wrapper still zeroes EAX afterwards. Do not name +14 as a specific extension type without additional producer/type evidence. In zero-pointer branch no vtable access happens. Other registers have ordinary volatile semantics, so do not claim ECX remains relay or linked object after arbitrary callback.

## 1010d660 — CTriggerRelay_KeyValue

thiscall(R,KeyValueData* K), RET4 on all paths. K+4 is key pointer, K+8 value pointer, K+c full DWORD handled flag. R saved in EDI, K in EBX; key pointer initially saved ESI. The three key comparisons are complete case-sensitive, NUL-terminated inline strcmp loops using unsigned-byte CMP/SBB ordering, two bytes per loop. No pointer validation, length bound, lowercase conversion, prefix match or alternate spelling.

Recognized exact keys, in order:

| Literal address | Exact key | Action |
|---|---|---|
|101a52a0|master|AllocString(K.value) → DWORD[R+f0]; then K.handled=1|
|101e0058|m_iszAltTarget|AllocString(K.value) → DWORD[R+f4]; then K.handled=1|
|101d3f38|triggerstate|CRT atoi(K.value) → native dispatch → DWORD[R+ec]; then K.handled=1|

For first two, engine AllocString slot10223054 receives exactly one raw char* argument and caller cleanup4. Full EAX is stored as string_t even if0 or high-bit set; no check, default fallback, conversion by subtracting pool base or freeing previous ID. R field store precedes handled=1. K and R are retained across callback; writes use retained pointers, not pointers reloaded from caller memory. No other recognized field is reset.

For triggerstate, direct cdecl1016b55e is CRT `_atoi` (canonical C binding); one argument/cleanup4. The wrapper does not implement numeric parsing itself, so whitespace, overflow, NULL-value behavior and conversion failure belong to CRT contract. Native CMP EAX,7 / JA makes range check UNSIGNED; all negative int32 results go to default. For0..7, dispatch table1010d7f8 contains these eight DWORD targets:

| atoi result | Jump target | Stored R.ec | Diagnostic semantics where known |
|---:|---|---:|---|
|0|1010d757|0|USE_OFF|
|1|1010d7cf|1|USE_ON|
|2|1010d76f|3|USE_TOGGLE|
|3|1010d7cf|1|USE_ON|
|4|1010d787|4|USE_KILL|
|5|1010d79f|5|raw5, no invented SDK meaning|
|6|1010d7cf|1|USE_ON|
|7|1010d7b7|2|USE_SET|
|all unsigned>7|1010d7cf|1|USE_ON|

Mapping is not identity and not clamp: input2 stores3, input7 stores2; input3/6 and invalid-range results store1. Numeric value5 is retained despite prior diagnostic-name helper returning UNKNOWN for5. Do not replace native table with an SDK enum-to-value table. Every mapped branch writes R.ec then K.handled=1 and returns RET4; no resource loading/dispatch occurs. Atoi result remains incidental EAX; no reliable Boolean return is normalized.

Unknown key: PUSH same K, restore ECX=R, CALL101023c0 CBaseDelay_KeyValue. That callee cleans its one argument; wrapper then restores registers and RET4 consumes own caller argument. It does NOT force K.handled=0 or1 before/after delegation. Existing catalog REVIEW and `analysis/server-queue-b/contract-extra.md` establish base handling `delay` via atof→float R+dc, `killtarget` via AllocString→R+e0, otherwise CBaseEntity_KeyValueExtensions1000dba0. Reuse that contract; do not recount base body or silently drop unknown keys. EAX after delegation is incidental callee return.

## Reconstruction boundaries and useful fixture cases

Five full bodies/521 bytes, native export/RTTI/vtable/class hierarchy and exact KV table are established. Other three own pending records are identified with correct slots but assigned elsewhere. No source-level struct padding, constructor invariants, allocator zeroing, runtime engine outcomes or full relay interaction inferred. Linked-object+14 concrete type remains unresolved. CRT atoi detailed conversion and engine string allocation are dependencies.

Suggested instruction fixtures, if requested: complete inline string comparisons including mismatched case/prefix/suffix; all eight triggerstate dispatch entries and signed negative/large outputs; AllocString zero/high-bit return with field-before-handled observation; unchanged handled on mocked fallback; ObjectCaps absent/present linked object and discarded nonzero result; true no-op Spawn preserving memory and EAX; factory existing-private path (no allocation/no pev rewrite), allocation success, CreateEntity nonnull, and bounded expected invalid-memory accesses on CreateEntity/allocation failure. Do not execute real DLL or silently make bad-pointer factory paths safe.
