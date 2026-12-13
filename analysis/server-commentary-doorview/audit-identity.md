# PASS275 — commentary and door prop view native identity

Static original-byte audit of `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native disassembly were read for four assigned pending bodies: **194 bytes / 72 instructions**. Independent PE32 mapping confirms every instruction byte. Companion `audit-identity.json` stores full bytes, assembly, canonical C hashes, **47 raw pins**, 22 instruction checkpoints, complete class/parent virtual tables and export records. No DLL/game execution, resources, commits or central/historical edits. Addresses/offsets are hexadecimal; lengths, counts and ordinals are decimal.

# Native class identity

| Class | Factory | Size hex | Vtable | COL | Type descriptor | CHD / base array | Base records |
|---|---|---|---|---|---|---|---:|
|CCoFDevCommentary|1002c240|100|101aca34|101f98dc|1021cce0|101f98f0 / 101f9900|4|
|CDoorPropView|1002f020|368|101ad4ac|101f9a38|1021cd58|101f9a4c / 101f9a5c|6|

Commentary RTTI is **CCoFDevCommentary → CBaseAnimating → CBaseDelay → CBaseEntity**. Its own base descriptor is `101f9914`; actual immediate parent vtable is **101a3598**, COL `101f860c`, type `1021c684`, CHD `101f8620`, base array `101f8630`. Its **72 slots** occupy `[101aca34,101acb54)`; the boundary begins the string `dev_commentary`.

Door prop RTTI is **CDoorPropView → CBaseMonster → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity**. Its own base descriptor is `101f9a78`; actual immediate parent vtable is **101a4a3c**, COL `101f8b1c`, type `1021c834`, CHD `101f8af4`, base array `101f8b04`. The parent vtable was resolved by native type-descriptor/COL references, not by guessing a neighboring monster table. The derived **145 slots** occupy `[101ad4ac,101ad6f0)`; next bytes are literal `Raging nerd.`. CBaseMonster's corresponding 145-slot table ends at `101a4c80`, whose next DWORD is the next COL pointer `101f8b80`.

All **217 derived slots** were compared against all **217 parent slots**, including unchanged entries. Only these own overrides differ:

| Class | Slot | Own target | End exclusive | Bytes | Parent target | Baseline status |
|---|---|---|---|---:|---|---|
|Commentary|2c|1002c850 Spawn|1002c93b|235|1000e220|pending|
|Commentary|30|1002c7a0 Precache|1002c7cf|47|1000df90|pending|
|Commentary|40|1002c780 ObjectCaps|1002c79c|28|1000df20|pending|
|Commentary|118|1002c7d0 PlayerInitUnlockGate|1002c84d|125|1000e1e0|existing REVIEW|
|Door prop|2c|1002f0d0 Spawn|1002f16c|156|1000e220|pending|
|Door prop|30|1002f0c0 Precache|1002f0cc|12|1000df90|pending|
|Door prop|50|1002f0b0 constant zero|1002f0b3|3|100132a0|pending|

Commentary `1002c7d0` is **slot +118 PlayerInitUnlockGate**, not KeyValue. Its KeyValue slot +34 is inherited `101023c0`. Existing REVIEW commentary Think `1002c2a0`, Use `1002c4b0` and PlayerInitUnlockGate `1002c7d0` remain support only and are not new primary credit. The four factories/exports assigned here are all pending. Nonvirtual callbacks are covered by sibling audits; absence of a virtual override is not absence of a callback member.

# Persistence boundary

Neither class has an own Save or Restore override. Commentary slots +38/+3c are inherited **CBaseAnimating Save1000eaa0 / Restore1000ea60**. Door prop slots +38/+3c are inherited **CBaseMonster Save100c1ec0 / Restore100c19a0**. Full table equality proves these bindings.

The JSON therefore intentionally contains `save_tables: []`: no class-local table is consumed by an own persistence body in this scope. This does **not** mean the entities have no saved state; inherited class and ENTVARS persistence still applies. No local descriptor table is invented from the allocation size, mutable callbacks or adjacent readonly data, and no new serialization coverage is claimed for inherited wrappers.

## 0x1002c240 — CCoFDevCommentary_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CCoFDevCommentary размером 0x100 и связывает его с entvars.

Full range `[1002c240,1002c29c)`, 92 bytes. cdecl(entvars*), plain RET, full EAX return; ESI and EBP preserved. Caches input P in ESI. NULL P invokes engine CreateEntity through `10222f9c`; a non-NULL returned edict yields P=edict+80. Reads P.edict at +20c. If that edict is non-NULL and its privateData at +7c is nonzero, returns the exact existing pointer without a vtable/type check or reinitialization.

Otherwise invokes engine PvAllocEntPrivateData through `10223044` with `(edict,0x100)` and cdecl cleanup 8. Success writes only vptr `101aca34` and object+4=P before returning EAX. No constructor, allocation clearing, commentary unlock check, audio request, callback installation or Spawn is performed here. The original caller argument slot is reused for temporary P/allocation values, without changing the cdecl return contract.

Unsafe original paths are retained: NULL CreateEntity leaves ESI=0 and reaches `[ESI+20c]` at `1002c261`. NULL edict is forwarded to the allocator, not rejected. NULL allocation executes XOR EAX,EAX at `1002c294`, then still writes `[EAX+4]=ESI` at `1002c296`. Existing private data bypasses that write. Ghidra's void signature and apparent `iRam00000004` operation are not a safe NULL-return reconstruction.

## 0x1002c940 — cof_developer_commentary_ExportFactoryThunk

Экспорт cof_developer_commentary хвостовым переходом передаёт создание сущности фабрике CCoFDevCommentary.

Full range `[1002c940,1002c945)`, exactly five bytes `e9 fb f8 ff ff`: JMP `1002c240`. Original PE export ordinal **433**, name `cof_developer_commentary`, entry `1002c940`. No wrapper CALL, prologue, local RET, null check or additional initialization exists. Existing caller cdecl frame, factory EAX result and unsafe failure behavior carry through unchanged. Expanded saved C is presentation of the target factory, not extra native instructions.

## 0x1002f020 — CDoorPropView_GetOrCreatePrivateData

Получает private data сущности либо создаёт объект CDoorPropView размером 0x368 с базовой иерархией CBaseMonster.

Full range `[1002f020,1002f07c)`, 92 bytes. Same complete cdecl(entvars*) factory protocol: cache P in ESI; optional CreateEntity; read edict/privateData; return existing nonzero private pointer unchanged; otherwise allocate `(edict,0x368)` through `10223044`, cleanup 8. Successful new allocation receives vptr `101ad4ac` and object+4=P only. Full EAX is returned with plain RET. Existing private data is not verified to be CDoorPropView or CBaseMonster.

NULL CreateEntity reaches the P+20c dereference at `1002f041`. NULL edict is still passed to allocation. NULL allocation sets EAX=0 at `1002f074` and reaches `[EAX+4]=ESI` at `1002f076`. No clearing, monster constructor, MonsterInit, camera API, model assignment, callback installation or Spawn occurs in this factory. Its CBaseMonster RTTI ancestry alone is not evidence that these operations happen during allocation.

## 0x1002f170 — door_prop_view_ExportFactoryThunk

Экспорт door_prop_view перенаправляет создание сущности в фабрику CDoorPropView.

Full range `[1002f170,1002f175)`, exactly five bytes `e9 ab fe ff ff`: JMP `1002f020`. Native PE lookup confirms original export ordinal **527**, name `door_prop_view`, entry `1002f170`. It forwards the caller frame unchanged and adds no call, argument transformation, initialization or error handling. The full factory ABI/result and unsafe failure branches remain applicable; the decompiler's expanded factory text is not a second allocation implementation.

# Limits

Four complete primary bodies are covered statically. Complete native RTTI/virtual-table evidence establishes identity, inheritance and ownership, not gameplay behavior or functioning camera/commentary integration. No native-instruction fixtures were added by this identity subtask. Existing REVIEW support, inherited persistence, target execution, recovered compiling sources and whole-game equivalence receive no additional credit here.
