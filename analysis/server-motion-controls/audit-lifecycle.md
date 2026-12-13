# PASS270 — motion entities: identity, factories, persistence and export boundary

Static original-byte audit only. Original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native instructions of all12 primary bodies were read. No game/DLL execution, builds, resources or historical/catalog edits. Companion JSON pins original raw bytes,213 vtable slots,18 descriptors, RTTI, exports and canonical-source hashes. All12 were absent from global REVIEW markers when checked. Existing Point factory10047fd0 is support only, not recounted.

## Exact body scope

| Entry | End exclusive | Bytes | Proposed role |
|---|---|---:|---|
|10107b90|10107bec|92|CMotionManager_GetOrCreatePrivateData|
|10107bf0|10107c4c|92|CMotionThread_GetOrCreatePrivateData|
|101085b0|1010860c|92|CTriggerMotion_GetOrCreatePrivateData|
|1010f5b0|1010f5e1|49|CMotionManager_Restore|
|1010f5f0|1010f621|49|CMotionThread_Restore|
|1010f830|1010f861|49|CTriggerMotion_Restore|
|1010fcd0|1010fd2f|95|CMotionManager_Save|
|1010fd30|1010fd8f|95|CMotionThread_Save|
|10110090|101100ef|95|CTriggerMotion_Save|
|10115d40|10115d45|5|motion_manager_ExportFactoryThunk|
|10115d50|10115d55|5|motion_thread_ExportPointFactoryThunk|
|10115f10|10115f15|5|trigger_motion_ExportFactoryThunk|

Total723 bytes. Other manager/worker/trigger controls belong to sibling audits. Addresses and offsets are hex; byte lengths, counts and export ordinals decimal unless explicitly qualified.

## Native class ownership

All three classes are direct CPointEntity subclasses, then CBaseEntity. Correct comparison vptr is CPointEntity101a249c, not CBaseTrigger and not direct CBaseEntity. All71 entries of each table were independently compared. Each next DWORD is the start of its literal class name, not another method. No new own Spawn/caps override appears in any of these three classes.

| Class | Size | Vptr | COL | TypeDescriptor | CHD / base array | True boundary |
|---|---|---|---|---|---|---|
|CMotionManager|ec|101e3ad4|10201fe8|1021fce4|10201ffc /1020200c|101e3bf0 CMotionManager|
|CMotionThread|fc|101e38b0|10201f98|1021fcc8|10201fac /10201fbc|101e39cc CMotionThread|
|CTriggerMotion|fc|101e366c|10201f48|1021fca8|10201f5c /10201f6c|101e3788 CTriggerMotion|

Each CHD has3 base records. Own descriptors1020201c/10201fcc/10201f7c respectively contain the derived type and two bases; common Point descriptor101f8430/type1021c5d4 and Entity descriptor101f83c4/type1021c59c. RTTI literal names are `.?AVCMotionManager@@`, `.?AVCMotionThread@@`, `.?AVCTriggerMotion@@`.

Own Manager overrides: KeyValue+341010c4e0..1010c61d (317 bytes); Save+381010fcd0; Restore+3c1010f5b0; post-Activate hook+481010ed60..1010ed81 (33); Use+e810113920..101139c7 (167). Own Worker overrides: Save+381010fd30, Restore+3c1010f5f0, Think+e010111c20..1011271d (2813). Own Trigger overrides: KeyValue+341010d250..1010d453 (515), Save+3810110090, Restore+3c1010f830, Use+e810114a20..1011546e (2638). These control addresses were pending when surveyed, but their semantics are outside this lifecycle report.

Slot48 is **not the main Activate slot**. Main Activate+44 remains10017250, whose already-reviewed native path sets M74 once-latch, calls Attach10017bc0, then fresh-vtable tail dispatches+48. See `server-parent-tree`, `server-map-callback-links`, `server-laser` and `server-lightning` contracts. Thus Manager1010ed60 is a post-activation hook; naming it main Activate conflates two stages. The fresh binding does not prove all timing/reentry semantics by itself.

## Three factories

10107b90 /10107bf0 /101085b0 are identical in control shape, with class-specific sizes/vptrs. ABI cdecl(entvars*V), plain RET/fullEAX object result, ESI and EBP preserved. ESI caches originalV; argument slot[EBP+8] is reused forV/result. If VNULL call CreateEntity10222f9c(), no arguments; nonNULLedict becomesV=edict+80. Then edict=[V+20c]; if edict and its private7c are nonNULL, return existingprivate unchanged, without checking type/vptr or reinitializing state.

Otherwise PvAllocEntPrivateData10223044(edict,size), two cdecl arguments/cleanup8, even if edictNULL. Allocation success writes only classvptr and object+4=savedV; Manager sizeec/vptr101e3ad4, Thread sizefc/vptr101e38b0, Trigger sizefc/vptr101e366c. No constructor/base constructor, explicit zeroing, expression/mode defaults, EHANDLE setter, classname write, Spawn, Think scheduling or worker initialization. Such operations belong to callers/engine dependencies.

Failure paths are not benign: CreateEntityNULL leads to read[20c] at10107bb1 /10107c11 /101085d1. AllocationNULL sets EAX0 and writes savedV to[4] at10107be6 /10107c46 /10108606. Existing-private paths jump past these writes to10107be9 /10107c49 /10108609. Saved C's merged iRam00000004 and void signature must not replace native branch/EAX semantics. Neither allocation safety nor engineattachment/lifetime is proven here.

## Native save descriptors

All descriptors count1/flags0. Type IDs below are decimal:1 string_t,10 raw integer field,4 EHANDLE. Raw tables and all literal-name pointers are in JSON. Generic widths are4 for these type IDs, but type4 native extent is8, as already established by actual serializer and handle contracts.

Manager table1021a360 (4), block101e3bf0:

| Entry | Type | Name pointer / name | Offset |
|---|---:|---|---|
|1021a360|1|101bfa78 m_iszPosition|dc|
|1021a370|10|101dfe34 m_iPosMode|e0|
|1021a380|1|101dfe80 m_iszFacing|e4|
|1021a390|10|101dfe8c m_iFaceMode|e8|

Thread table1021a300 (6), block101e39cc:

| Entry | Type | Name pointer / name | Offset |
|---|---:|---|---|
|1021a300|1|101bfa78 m_iszPosition|dc|
|1021a310|10|101dfe34 m_iPosMode|e0|
|1021a320|1|101dfe80 m_iszFacing|e4|
|1021a330|10|101dfe8c m_iFaceMode|e8|
|1021a340|4|101dfe98 m_hLocus|ec|
|1021a350|4|101dfcd4 m_hTarget|f4|

Handles occupyec..f3 andf4..fb, matching worker allocationfc. They are edict/serial pairs, not raw private-pointer DWORDs; wireID4 and generic-size4 do not shrink their native extent.

Trigger table1021a280 (8), block101e3788:

| Entry | Type | Name pointer / name | Offset |
|---|---:|---|---|
|1021a280|1|101bfa78 m_iszPosition|dc|
|1021a290|10|101dfe34 m_iPosMode|e0|
|1021a2a0|1|101dfe40 m_iszAngles|e4|
|1021a2b0|10|101dfe4c m_iAngMode|e8|
|1021a2c0|1|101bfa88 m_iszVelocity|ec|
|1021a2d0|10|101dfe58 m_iVelMode|f0|
|1021a2e0|1|101dfe64 m_iszAVelocity|f4|
|1021a2f0|10|101dfe74 m_iAVelMode|f8|

Manager/Thread facing is a different descriptor from Trigger angles. Equal offsets across classes do not justify merging their mode semantics. No vectors are stored inline in these own tables: expression fields use string_t; own mode fields use type10 raw integers. Descriptor names are original literals, not inferred user-facing keys. Whether KeyValue uses the same spelling is separately audited.

## Restore1010f5b0 /1010f5f0 /1010f830

All thiscall(M,reader), RET4, preserve originalM inESI; all exits propagate full EAX. Parent10017f30 receives M and original reader. ParentEAX0 returns immediately; every nonzero continues. Reader is then reloaded from caller slot[EBP+8] intoECX. ReadFields10117010(block,originalM,table,count), four stack DWORDs/callee cleanup16. Manager uses101e3bf0/1021a360/4, Thread101e39cc/1021a300/6, Trigger101e3788/1021a280/8.

No boolean normalization, second result check, local rollback, Spawn/Use/Think invocation, expression evaluation, default mode fixup, handle validation or motion restart appears. Parent may already have restored base state before failure. The fresh reader differs from cached writer below; an adversarial mocked parent changing caller context demonstrates ABI freshness, not a claim that real parent mutates its caller's argument.

Generic type1 restores string handles; type4 uses saved IDs/edict serial setters. Missing identities, partial-reader errors and generic zero-clear width4 for type4 cannot be promoted to guaranteed valid handles or full serial reset. Wrappers do not repair inconsistent target/locus relationships. No complete gameplay save/load roundtrip is established by these three bodies.

## Save1010fcd0 /1010fd30 /10110090

All thiscall(M,writer), RET4. ESI caches originalM and EDI caches original writer before parent10018000. ParentEAX0 short-circuits; every nonzero proceeds. After parent reread M.pev, G=[10223188], S=[G+98], raw targetname[pev+1d0]. Nonzero targetname→S+targetname; zero→S+classname[pev+0]. The test is on handle, not empty string content;32-bit addition wraps, no handle validity check.

ECX=cached originalEDI, not caller slot after parent. WriteFields1011adc0(ownerLabel,block,originalM,table,count), five arguments/callee cleanup20; complete EAX survives either owner-label branch. Constants/counts match respective Restore. Owner label is diagnostic context, not a changed block name or extra descriptor.

No expression evaluation, vector snapshots, worker enumeration, handle construction, cleanup, state rollback or target commands occur in these wrappers. Generic writer can omit zero fields and normally returns1 even with some diagnostics/overflow, so nonzero wrapper result is not proof of durable complete save. Inherited entvars/callback/timer fields are separate from these own tables. Shared serializer is support, not new coverage.

## Export boundaries and the motion_thread mismatch

motion_manager ordinal717 decimal, name1020f85d, VA10115d40: exact bytes`e94b1effff`, five-byte tail JMP10107b90. trigger_motion ordinal787, name1020fca5, VA10115f10: bytes`e99b26ffff`, tail JMP101085b0. Their cdecl entvars input, EAX result and caller cleanup pass directly through the class factory; no RET/Spawn/Use/initialization occurs in the thunk itself.

**motion_thread ordinal718**, name1020f86c, VA10115d50: bytes`e97b22f3ff`, tail JMP**10047fd0**, the already-reviewed CPointEntity factory. That support body allocatesdc/writes CPointEntity vptr101a249c. It is not CMotionThread factory10107bf0, which allocatesfc/writes101e38b0. Expanded saved C also shows Point allocation. This mismatch is original native evidence, not something to silently repair or reinterpret as a third class alias.

Actual worker construction uses the separate factory10107bf0 through creation helper10109510 (sibling audit); a classname literal alone does not determine allocation type. The export path cannot be treated as equivalent to manager-created CMotionThread without changing original behavior. Existing Point factory is pinned as support and not counted again. This report does not determine whether every possible load path uses the export or private construction.

## Reconstruction limits

Native metadata and full wrapper bytes establish identity, field layouts and ABI/order; shared serializers, engine allocator/edict lifetime, expression evaluator, scheduler and map creation/loading remain dependencies. No runtime or lifecycle instruction fixtures are claimed by this report. Source reconstruction must preserve the Point export mismatch, complete EAX semantics, real failure paths and class-specific field meanings until a separately authorized bug fix changes them deliberately.
