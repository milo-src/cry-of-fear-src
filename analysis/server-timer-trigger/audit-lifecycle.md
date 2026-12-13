# PASS272 — CFuncTimer lifecycle and native ownership

Static original-byte analysis only. Original server DLL: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native disassembly of all three primary bodies were read. Every instruction byte was compared with independent PE32 mapping of the original file. DLL/game execution, resources, commits and historical/catalog changes are excluded. Addresses/offsets below are hex; counts, byte lengths and export ordinals are decimal unless stated otherwise.

## Primary lifecycle scope

| Entry | End exclusive | Bytes | Proposed role |
|---|---|---:|---|
|101079b0|10107a0c|92|CFuncTimer_GetOrCreatePrivateData|
|101107d0|101107f1|33|CFuncTimer_SpawnInstallPlayerTouch|
|10115d10|10115d15|5|func_timer_ExportFactoryThunk|

Total 130 bytes. All three are absent from previous REVIEW markers. Companion JSON pins source hashes, full native bytes/assembly, 42 raw records, complete class and parent RTTI, all 72 derived slots, original exports and the inherited touch/origin field descriptors. The PlayerTouch body 1010eb90 belongs to a sibling full audit; its decorated export is the same address, not an additional function.

## Identity and correct base comparison

CFuncTimer vptr **101e4a84**, COL **10202398**, TypeDescriptor **1021fe64** (`.?AVCFuncTimer@@`), CHD **102023ac**, base array **102023bc**. Own base descriptor **102023d8** reports five bases below the class. The six records are:

| Descriptor | Type descriptor | Class |
|---|---|---|
|102023d8|1021fe64|CFuncTimer|
|102016cc|1021f9ac|CBaseTrigger|
|101f8694|1021c6a4|CBaseToggle|
|101f8640|1021c684|CBaseAnimating|
|101f85f0|1021c668|CBaseDelay|
|101f83c4|1021c59c|CBaseEntity|

The immediate base is **CBaseTrigger**, not CBaseToggle. Its vptr **101e1640** has COL 10201690, TypeDescriptor 1021f9ac, CHD 102016a4 and base array 102016b4 with five records. The derived native allocation size is **180 hex**. The CFuncTimer table has exactly **72 slots, 0x120 bytes**; the next bytes at **101e4ba4** begin the diagnostic string `STARTING TIMER AT...`, not a function pointer.

Full comparison of all 72 slots finds **only Spawn +2c=101107d0 differs from CBaseTrigger**. Selected inherited bindings:

| Slot | Address | Boundary |
|---|---|---|
|+34|10102480|CBaseToggle KeyValue|
|+38|10102b20|CBaseToggle Save|
|+3c|10102890|CBaseToggle Restore|
|+40|1010e940|CBaseTrigger ObjectCaps|
|+d0|1000db80|IsPlayer, exact bytes 33c0c3, returns full0|
|+e0|1000e2a0|mutable Think dispatcher|
|+e4|1000e2b0|mutable Touch dispatcher|
|+e8|1000e2e0|mutable Use dispatcher|
|+11c|100102d0|inherited final slot|

PlayerTouch 1010eb90 is **not a derived virtual Touch override**: Spawn installs it into object member +7c. The native BASE descriptor **10211850** identifies type 0b hex /11 decimal, name pointer 101a5f10 `m_pfnTouch`, private offset 7c, count1/flags0. The previously reviewed dispatcher 1000e2b0 forwards the original toucher stack argument to a nonnull callback using a tail JMP; the null path returns RET4. This dispatcher is inherited and not recounted.

There is no own Save/Restore wrapper or derived field table reached from this vtable. Allocation adds no space beyond the 180-hex base layout, and these lifecycle bodies do not introduce separate timer members. Existing inherited state/callback/entvars persistence remains the known Toggle→Animating→Delay→Entity chain. This absence is not a claim that callback globals are saved automatically; their lifetime and semantics belong to the separate callback audit.

## Factory 101079b0

cdecl `(entvars *V)`, plain RET, full EAX result. ESI caches V; caller argument slot is reused. Null V invokes CreateEntity through engine cell 10222f9c with no arguments. A nonnull returned edict becomes V=edict+80. The next unconditional instruction at 101079d1 reads edict=[V+20c]. If edict and its private field +7c are nonnull, the complete existing pointer is returned without vptr/type check or reinitialization.

Otherwise PvAllocEntPrivateData through 10223044 receives `(edict, 0x180)` as two cdecl DWORDs, caller cleanup8; even a null edict is passed. Successful allocation writes only [new]=101e4a84 and [new+4]=saved V. There is no constructor, zero-fill, timer initialization, classname write, callback assignment or Spawn invocation here.

A null CreateEntity result therefore reaches a read of address20c at 101079d1. A null allocation result XORs EAX to0 at 10107a04 and still writes [EAX+4]=ESI at **10107a06**. This is a genuine unsafe native failure path, not a safe null result or meaningful global variable. Existing-private return jumps over that store. Saved C's void/iRam00000004 artifacts lose the actual full EAX and branch structure. Engine attachment, initialization and lifetime are external boundaries.

## Spawn 101107d0

Thiscall `(M)`, no explicit arguments, plain RET. ESI saves M. Native order is:

1. Direct inherited InitTrigger **1010ba80(M)** with no stack arguments.
2. Reload fresh M.pev into EAX and form the pointer **&V.origin = V+8**.
3. Write **M+7c=1010eb90**, installing PlayerTouch.
4. cdecl **10119fe0(M, saved origin pointer)**, two DWORDs, caller cleanup8.
5. Restore ESI and return; EAX has only incidental helper output.

Both SetOrigin arguments are missing from saved C and are fixed by the native PUSH sequence. The origin is a pointer into the post-InitTrigger entvars, not a copied local Vector. The touch assignment occurs after origin pointer calculation but before helper invocation, so helper/engine callbacks can already observe it. No external call occurs between the pointer calculation and assignment. No post-helper overwrite or restoration of Touch happens.

Inherited InitTrigger semantics are already reviewed in server-changelevel-lifecycle and linked in server-booksimon-trigger: comparison of angles against mutable shared vector 10222f34..3c, optional SetMovedir; solid1/movetype0; SetModel; showtriggers-based NODRAW behavior. Those effects should remain the inherited helper's contract, not be reimplemented from this tiny Spawn or counted again. This local body itself does not directly set solid/effects/model.

The existing SetOrigin bridge **10119fe0** tests virtual +d0. In this concrete native table that binding is **1000db80**, whose three bytes return full0, so its player-only coordinate-copy path into object+618..620 does not apply under the unchanged class binding. It then uses a freshly read M.pev.edict with the previously supplied origin pointer for engine SetOrigin through 10222fb8. This is not equivalent to only assigning three origin floats; relinking behavior belongs to the engine/helper dependency. A helper callback changing M.pev would not retroactively change the already passed pointer.

ENTVARS descriptor **1021ab00** proves origin: type8, name pointer101e5118 `origin`, offset8, count1/flags0. No SetSize, DropToFloor, clamp, trace, timer start, timestamp write, Think/Use installation, repeated scheduling, output-target dispatch or clearing of other callback fields occurs in Spawn. The class name does not make this a periodic timer scheduler. The installed touch handler must determine what the timer measures; that behavior is audited separately.

## Original exports

The original export directory, EAT/name/ordinal-index cells and strings were independently mapped, not inferred from demangled source.

| Entry | Ordinal decimal | Name | Meaning |
|---|---:|---|---|
|10115d10|595|func_timer|5-byte E9 thunk to101079b0|
|1010eb90|224|?PlayerTouch@CFuncTimer@@QAEXPAVCBaseEntity@@@Z|same callback body audited separately|

func_timer occupies [10115d10,10115d15), bytes **e99b1cffff**. It is an E9 tail JMP, not a truncated CALL body. Input is the factory's cdecl entvars pointer; caller cleanup and EAX result/failure behavior are inherited. It adds no initialization, classname write, Touch binding, Spawn or timestamp operation. Expanded saved C repeats factory pseudocode; it is not additional native code.

## Limits

Full static coverage is established for these three lifecycle bodies and complete bounded class ownership. Original InitTrigger, SetOrigin, IsPlayer and callback dispatcher are already REVIEW dependencies; no additional closure credit is taken. No runtime/gameplay equivalence, timer accuracy, restored source compilation or lifecycle executable fixtures are claimed by this report. Source reconstruction must preserve the mutable callback binding and actual diagnostic timer behavior, not substitute a generic periodic timer based on the name.
