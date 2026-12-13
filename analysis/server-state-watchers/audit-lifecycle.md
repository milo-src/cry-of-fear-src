# PASS271 — CStateWatcher / CWatcherCount: lifecycle, identity and persistence

Static original-byte audit only. Binary: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native instructions of seven primary bodies were read. Every saved instruction byte was compared with the independently PE-mapped original. No target execution, builds, game/resource changes, commits or historical/catalog edits. Addresses/offsets below are hex; counts, sizes in bytes and export ordinals are decimal unless explicitly qualified.

## Exact lifecycle scope

| Entry | End exclusive | Bytes | Role |
|---|---|---:|---|
|10107dd0|10107e2c|92|CStateWatcher_GetOrCreatePrivateData|
|10108af0|10108b4c|92|CWatcherCount_GetOrCreatePrivateData|
|1010f6b0|1010f6e1|49|CStateWatcher_Restore|
|1010fe50|1010feaf|95|CStateWatcher_Save|
|10115d70|10115d75|5|multi_watcher_ExportFactoryThunk|
|10116000|10116005|5|watcher_ExportFactoryThunk|
|10116010|10116015|5|watcher_count_ExportFactoryThunk|

Total 343 bytes. All seven lack prior REVIEW markers. Companion JSON contains exact canonical source references and hashes, native bytes/hashes, 62 independently mapped raw records, all 144 class vtable entries, full RTTI, three own save descriptors and three supporting ENTVARS descriptors. Behavior bodies belong to sibling audits; no additional own method was discovered outside the declared group.

## Class identity and complete bounded ownership

Both classes directly inherit **CBaseToggle**, then CBaseAnimating, CBaseDelay and CBaseEntity. The correct comparison table is **101a36bc**, whose COL is 101f865c, TypeDescriptor 1021c6a4 (`.?AVCBaseToggle@@`), CHD 101f8670 and base array 101f8680 with four records. Its 72-slot table ends at 101a37dc; the next DWORD is another COL pointer 101f86b0. Comparison against a shorter CPointEntity table would miss the inherited slot +11c.

| Class | Native allocation size | Vptr | COL | Type descriptor | CHD | Base array | Own base descriptor |
|---|---|---|---|---|---|---|---|
|CStateWatcher|1c8 hex|101e0db0|102014f8|1021f918|1020150c|1020151c|10201534|
|CWatcherCount|180 hex|101e0f5c|10201550|1021f934|10201564|10201574|1020158c|

Both CHDs contain five base records. The shared descriptors are CBaseToggle 101f8694/type 1021c6a4, CBaseAnimating 101f8640/type 1021c684, CBaseDelay 101f85f0/type 1021c668, CBaseEntity 101f83c4/type 1021c59c. Each own descriptor has zero member displacement and the standard non-virtual PMD fields; there is no secondary object adjustment in these primary tables.

Each derived table contains exactly **72 slots, 0x120 bytes**. CStateWatcher boundary 101e0ed0 is the literal `CStateWatcher`. CWatcherCount boundary 101e107c is the next COL pointer 102015a8, not another method. All slots were compared individually, not only the expected overrides.

| Class | Own virtual bindings |
|---|---|
|StateWatcher|+2c Spawn 10110ab0; +34 KeyValue 1010c9c0; +38 Save 1010fe50; +3c Restore 1010f6b0; +40 ObjectCaps 1010e9d0; +58 1010b5b0; +5c 1010b5d0; +e0 Think 10112750|
|WatcherCount|+2c Spawn 10111240; +40 ObjectCaps 1010ea90; +5c 1010b630; +e0 Think 10112dd0|

The Count class has **no own KeyValue, Save or Restore**. Its inherited slots remain +34=10102480, +38=10102b20, +3c=10102890. Neither class owns Use +e8. Evaluator 1010a930 is a nonvirtual behavior helper in the full packet; it does not add a vtable slot. Supporting inherited handlers and serializers are not recounted.

## Factories: exact ABI and original failure paths

Both factories are cdecl `(entvars *V)` with plain RET and full EAX result. ESI caches the original/current V; the caller argument slot is reused as scratch. If V is NULL, CreateEntity through engine cell 10222f9c is called with no arguments. A nonnull returned edict produces V=edict+80; a null result leaves V null. The next unconditional load is edict=[V+20c]. If edict is nonnull and edict.private +7c is nonnull, the full existing pointer is returned without vptr/type check or reinitialization.

Otherwise PvAllocEntPrivateData through 10223044 receives `(edict, size)` as two cdecl DWORDs with caller cleanup 8, including when edict is null. Successful allocation writes only the exact vptr and object+4=saved V. There is no constructor call, zero-fill, default logic, array initialization, engine classname assignment, Spawn call or scheduling in these bodies.

| Factory | Size hex | Vptr write | CreateEntity-null read site | Allocation-null write site |
|---|---|---|---|---|
|10107dd0|1c8|101e0db0 at 10107e18|10107df1 reads [20c]|10107e26 writes saved V to [4]|
|10108af0|180|101e0f5c at 10108b38|10108b11 reads [20c]|10108b46 writes saved V to [4]|

The null-allocation path explicitly XORs EAX to zero and still stores [EAX+4]. It is not a safe null return. The existing-private path jumps past that bad store. Saved C's `void` and merged `iRam00000004` artifacts obscure both the real result and branch structure; native instructions are authoritative. Attachment, allocation initialization and engine lifetime remain external contracts, not assumed factory guarantees.

## Own save table and source-size implications

CStateWatcher block literal 101e0ed0 and table 10219fc0 are used by both wrappers. All type IDs here are decimal; count and flags are decoded as the native two 16-bit members.

| Descriptor | Type | Name pointer / exact native name | Private offset | Count | Flags |
|---|---:|---|---|---:|---:|
|10219fc0|10|101dfc58 / m_fLogic|180|1|0|
|10219fd0|10|101a231c / m_cTargets|184|1|0|
|10219fe0|1|101e00b0 / m_iTargetName|188|16|0|

Types 10 and 1 are integer DWORD and string_t respectively under the shared serializer contract. The 16 string handles occupy private offsets 188..1c7 inclusive, matching allocation size 1c8. This does not imply they are initialized or that runtime m_cTargets is automatically clamped to 16. The state/flags referenced by behavior can also belong to inherited private fields or ENTVARS; this three-row table is only the derived persistence block. Count has size 180 and no derived descriptor block; do not fabricate one from its entity name or use of ENTVARS fields.

## 1010fe50: Save

Thiscall `(M, writer)`, callee RET 4. ESI preserves M; EDI captures the initial writer before calling CBaseToggle Save 10102b20 with that writer. A full EAX equal to zero exits without the own block; any nonzero value proceeds. No bool normalization occurs.

After the parent returns, fresh M.pev and global G=[10223188] are loaded. The raw targetname handle at pev+1d0 chooses the diagnostic owner label: nonzero gives S+targetname, zero gives S+classname at pev+0, where S=[G+98]. This tests the handle rather than string contents and uses wrapping 32-bit pointer addition. No null or length validation is added.

ECX is restored from cached EDI, regardless of changes to the caller argument slot. WriteFields 1011adc0 receives `(owner label, "CStateWatcher", M, table 10219fc0, count 3)` as five stack DWORDs with callee cleanup 20. Both label branches return the serializer's full EAX unchanged. The label is diagnostic context, not an additional field or alternative block name.

No local rollback, array normalization, expression evaluation, state recomputation or entity lookup occurs. The base chain and generic serializer can leave partial effects. Shared WriteFields can return its ordinary success result despite some diagnostics/overflow, so this wrapper does not prove complete durable save output.

## 1010f6b0: Restore

Thiscall `(M, reader)`, callee RET 4. ESI preserves M; first invokes CBaseToggle Restore 10102890 with the initial reader. Full EAX zero exits; any nonzero value continues. The reader is then **reloaded from [EBP+8] after the parent call** and used as ECX. ReadFields 10117010 receives `("CStateWatcher", M, table 10219fc0, count 3)` as four stack DWORDs with callee cleanup 16. Full EAX is returned unchanged.

The reload differs from Save's cached EDI writer. It is an ABI/freshness fact, not a claim that the actual parent mutates its caller's argument slot. There is no own Spawn/Think, scheduling restart, watch-list resolution, mode repair or rollback. The inherited Toggle→Animating→Delay→Entity restore and generic field decoder retain their own error and partial-write semantics.

## Three true export aliases

| Entry | End exclusive | Ordinal decimal | Export / native name VA | Five native bytes | Destination |
|---|---|---:|---|---|---|
|10115d70|10115d75|721|multi_watcher / 1020f894|e95b20ffff|10107dd0|
|10116000|10116005|806|watcher / 1020fddb|e9cb1dffff|10107dd0|
|10116010|10116015|807|watcher_count / 1020fde3|e9db2affff|10108af0|

All are E9 relative tail JMPs, not CALLs with missing fallthrough. The original PE export name, ordinal-index and EAT cells were independently decoded and pinned. Cdecl input, caller cleanup, failure behavior and EAX result belong to the destination factory. The aliases add no mode/name write, Spawn, Think or wrapper RET. The two StateWatcher aliases therefore share identical factory behavior; any map classname differences arise elsewhere. Expanded saved C repeats factory pseudocode and must not be counted as extra native instructions.

## Supporting ENTVARS identity for Count behavior

Native descriptors independently corroborate: 1021add0 = type 0, name 101e52cc `frags`, offset 168, count 1/flags 0; 1021ae30 = type 10, name 101e5308 `impulse`, offset 188, count 1/flags 0; 1021afc0 = type 17, name 101e53e8 `noise`, offset 1ec, count 1/flags 0. Thus the Count threshold at pev+188 is a signed integer impulse field, not a private array entry or guessed float. The StateWatcher private +188 array and ENTVARS +188 impulse are different address spaces. These descriptors are support, not extra primary function reviews.

## Boundaries

Full static native coverage is claimed for the seven lifecycle bodies only. Sibling reports cover behavior, KeyValue and evaluator bodies. No lifecycle runtime fixtures or game equivalence are claimed here. The original resources and DLL were read only; recovered contracts are preparation for later source reconstruction, not original textual source recovery.
