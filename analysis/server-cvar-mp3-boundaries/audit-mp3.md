# PASS268 CTriggerMP3: remaining lifecycle boundary

Static original-only audit. Original server `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C and every native instruction read for the four remaining primary bodies,30 bytes. Original factory C/native reread only as existing support, not recounted. No target execution, game/resource changes, builds, commits or historical-document/catalog edits. Addresses/offsets hex; ordinals decimal; all end bounds exclusive. JSON stores source hashes, decoded byte checks, exact raw RTTI/tables/exports and explicit existing-review flags.

## Exact class and inheritance

Factory101084f0 allocates dc, writes vptr101e4438. Original COL1020220c, TypeDescriptor1021fdd4 `.?AVCTriggerMP3@@`,CHD10202220,BCA10202230,count2. Own descriptor1020223c has type1021fdd4,contained1,PMD(0,-1,0),attr40h,hierarchy10202220. Base descriptor101f83c4 has type1021c59c `.?AVCBaseEntity@@`,contained0,PMD(0,-1,0),attr40h. Direct base is CBaseEntity, not CBaseTrigger/CBaseDelay/CPointEntity despite export names.

Compared all71 entries against correct CBaseEntity vptr101a2360 (COL101f8398/type1021c59c). Exactly two overrides: +40=1010ea40 ObjectCaps versus base1000df20; +e8=101148b0 Use versus base1000e2e0. Use already has semantic REVIEW. Table span11ch; next DWORD at101e4554 is10202258 next COL, not additional virtual method. No own Spawn/KeyValue/Save/Restore: inherited slots1000e220/1000dba0/10018000/10017f30 remain existing dependencies. No own serialization descriptor inferred.

Existing factory101084f0 and Use101148b0 are explicitly excluded from new records. Catalog factory REVIEW references `analysis/graphics/music-server-state-contract.md`; Use references established music-server-protocol/state contracts. Those documents already relate the three aliases to one factory and player music queue. Their mention of export aliases is supporting evidence, not separate existing REVIEW records for the thunk addresses. No evidence is silently promoted from queue semantics to real FMOD playback here.

## New primary scope

| Entry | End exclusive | Bytes | Proposed identity | Prior status |
|---|---|---:|---|---|
|1010ea40|1010ea4f|15|CTriggerMP3_ObjectCaps|no REVIEW|
|10115c80|10115c85|5|ambient_fmodstream_ExportFactoryThunk|no REVIEW|
|10115f20|10115f25|5|trigger_mp3_ExportFactoryThunk|no REVIEW|
|10115f30|10115f35|5|trigger_mp3audio_ExportFactoryThunk|no REVIEW|

New total4 records/30 bytes. Factory101084f0..1010854c=92 bytes and Use101148b0..10114a1a=362 bytes are existing-reviewed support, not an additional454 bytes of new closure. JSON differentiates these with new_primary/existing_review fields. No whole-class requeue or duplicate count.

## ObjectCaps1010ea40

Thiscall ECX=M,no stack arguments,plain RET,15 bytes. Load ECX=[M+14]; if nonNULL, read linked vptr and call linked.virtual+40 with linked as receiver. Then XOR EAX,EAX and RET. Normal result is full0 regardless of linked return; callback side effects remain. Null link skips callback but still returns0. No local object writes, capability OR/AND,DONT_SAVE flag, self-cycle/null-vptr guard or M reread after callback. Linked concrete class/lifetime not established by this body. It is not a side-effect-free constant-zero function, nor does return0 remove inherited persistence.

## Three alias exports

Original PE name/ordinal/function arrays independently establish:

| Name | Ordinal decimal | Entry | Five native bytes | Destination |
|---|---:|---|---|---|
|ambient_fmodstream|377|10115c80|e96b28ffff|101084f0|
|trigger_mp3|788|10115f20|e9cb25ffff|101084f0|
|trigger_mp3audio|789|10115f30|e9bb25ffff|101084f0|

All three are actual5-byte E9 tail JMP thunks. Cdecl entvars pointer, return EAX and caller cleanup pass through unchanged. No own RET, Use call, music path handling, queue operation, classname assignment or playback occurs in these bodies. Different export spellings do not imply three classes or three independent factory implementations. Expanded Ghidra export C copies factory behavior and loses the short native boundary.

## Existing factory support, not a new REVIEW

Full92-byte native factory reread corroborates vptr/size and export ABI: cdecl(V),plain RET,EAX object,ESI savedV. NULL input calls CreateEntity10222f9c; nonNULL edict→V=edict+80h. Edict=[V+20c],nonNULL private7c returned without type/vptr checks or rewrites. Otherwise PvAllocEntPrivateData10223044(edict,dc),cdecl2/cleanup8,success writes vptr101e4438 and object+4=savedV. No constructor/base-constructor,zero-fill,Spawn or own music defaults.

Original failure behavior remains: CreateEntityNULL leads to read[20c] at10108511; allocationNULL setsEAX0 then writes savedV to[4] at10108546. Existing-private path jumps to epilogue and does not perform that write, despite merged Ghidra iRam00000004 pseudocode. Caller argument slot is reused forV/result. These support observations are not a revision/recount of the frozen historical factory packet.

## Reused music contracts and limits

- `analysis/graphics/music-server-state-contract.md`: numeric factory/vtable relation, queue persistence and exact stop recipient evidence.
- `analysis/graphics/music-server-protocol.md`: existing Use101148b0, player mutable queue and PostThink PlayMP3 route; fade uses nativefrags168, not health164.
- `analysis/graphics/music-message-contract.md`: bounded existing client message/context linkage and explicit playback boundaries.

This pass adds native RTTI/full-table ownership and individual remaining thunk/caps contracts. It does not claim a new full Use audit, complete audio playback reconstruction, runtime queue delivery, inherited engine initialization or allocator safety. No fixtures or runtime execution are claimed for these four bodies; all30 bytes were statically decoded and independently PE-checked. Any combined PASS268 packet with unrelated remaining trigger classes must preserve this four-record boundary and existing support exclusions.
