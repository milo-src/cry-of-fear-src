# PASS274 — CCutsceneModel identity and lifecycle

Static original-byte audit of `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native disassembly were read for all three assigned bodies: **100 bytes / 38 instructions**. Independent PE32 mapping confirms every instruction byte. Companion `audit-identity.json` pins native assembly, complete bytes, canonical C hashes, **33 raw records**, 13 instruction checkpoints and original export metadata. No target execution, game/resource changes, commits or central/historical edits. Addresses and offsets below are hexadecimal; lengths, descriptor types, counts and ordinals are decimal.

# Identity and complete virtual ownership

Factory `1002b730` allocates `0x190` bytes and writes vptr **101ac848**. The original RTTI chain is:

| Record | Address |
|---|---|
|Complete object locator|101f9888|
|Type descriptor, `.?AVCCutsceneModel@@`|1021ccc0|
|Class hierarchy descriptor|101f989c|
|Base array, four entries|101f98ac|
|Own base descriptor|101f98c0|

Bases are **CCutsceneModel → CBaseAnimating → CBaseDelay → CBaseEntity**. The immediate parent is CBaseAnimating, whose actual vptr **101a3598**, COL **101f860c**, type descriptor **1021c684**, CHD **101f8620** and base array **101f8630** are independently pinned. All **72 derived slots** were compared against all 72 parent slots. The derived table ends at **101ac968**, where the literal `animation17` begins; it does not extend into that string array.

| Slot | Own target | End exclusive | Bytes | Parent target |
|---|---|---|---:|---|
|2c|1002c030, Spawn|1002c0fb|203|1000e220|
|30|1002bee0, Precache|1002bf0f|47|1000df90|
|34|1002b7a0, KeyValue|1002bea6|1798|101023c0|
|38|1002bf50, Save|1002bfaf|95|1000eaa0|
|3c|1002bf10, Restore|1002bf41|49|1000ea60|
|50|1002b790, constant-zero getter|1002b793|3|1000d570|

These are the only own virtual overrides and all were pending at the checked PASS273 baseline. Nonvirtual animation helpers belong to the sibling audit, not this virtual ownership claim. The zero getter occupies **+50**, not ObjectCaps (+40). The existing parent catalog calls `1000d570` **Entity_Virtual50_ConstantZero**; this audit therefore uses the precise slot-based name rather than inventing a more specific semantic name from SDK slot order. No additional own Use/Think/ObjectCaps override is present; callbacks can still be assigned through inherited private members by other bodies.

# Native persistence descriptors

Table **102120d8** has four native 16-byte descriptors, all flags 0. Full table bytes and every name string are pinned.

| Descriptor | Native name | Offset | Type decimal | Count |
|---|---|---|---:|---:|
|102120d8|m_iNumAnimations|188|10|1|
|102120e8|m_cAnimation|104|1|33|
|102120f8|m_iCurrentAnimation|18c|10|1|
|10212108|m_iSequenceAdjust|100|10|1|

The array is **33 string handles**, not a 33-byte character buffer: native type 1 is FIELD_STRING in the existing serializer contract. Its 33 four-byte entries fill `[104,188)`, followed by the two integer fields at 188 and 18c. Type 10 is the integer descriptor type. These four records describe the class's local block; inherited ENTVARS and CBaseAnimating fields remain the base persistence responsibility. The actual Save/Restore bodies are audited separately and are not given additional credit here.

## 0x1002b730 — CCutsceneModel_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CCutsceneModel размером 0x190 и связывает его с entvars.

Full range `[1002b730,1002b78c)`, 92 bytes. cdecl(entvars*), plain RET, full EAX return; preserves ESI and EBP. Caches input P in ESI. NULL P invokes engine CreateEntity through `10222f9c`; a non-NULL returned edict yields P=edict+80. Reads P.edict at +20c. A non-NULL edict with nonzero privateData at +7c returns that exact private pointer unchanged, without checking its vtable or rerunning initialization.

Otherwise invokes engine PvAllocEntPrivateData through `10223044` with `(edict,0x190)`, then cdecl cleanup 8. Success writes only vptr `101ac848` and object+4=P before returning EAX. This body does not call a constructor, zero the allocation, initialize the animation array/count, set classname, install callbacks, or call Spawn. Those operations must not be attributed to the factory solely because the allocation often comes from an engine-managed pool.

Native failure paths remain unsafe: NULL CreateEntity leaves P zero and reaches the dereference `[ESI+20c]` at `1002b751`. A NULL edict is passed directly to the allocation callback rather than rejected. NULL allocation executes XOR EAX,EAX at `1002b784`, then still writes `[EAX+4]=ESI` at `1002b786`. Existing private data bypasses that write. The original caller argument slot is reused internally, including storing the allocator result, but the eventual return is still full EAX. Ghidra's void signature and apparent `iRam00000004` assignment do not replace this concrete ABI and control flow.

## 0x1002b790 — CCutsceneModel_Virtual50_ConstantZero

Собственный виртуальный метод в слоте +0x50 всегда возвращает полный ноль и не читает состояние модели.

Full range `[1002b790,1002b793)`, exactly `33 c0 c3`: XOR EAX,EAX; RET. The installed vtable proves ownership and slot +50. ECX/this and any caller-supplied stack data are unread; no stack arguments are removed by this body. There are no calls, floating-point operations, conditions, state writes or dependence on current animation. Full EAX is cleared, not merely AL. The inherited implementation at `1000d570` has the existing catalog role Entity_Virtual50_ConstantZero, so this is a distinct concrete override with the same proven result, not an ObjectCaps implementation.

## 0x1002c230 — cutscene_model_ExportFactoryThunk

Экспорт cutscene_model хвостовым переходом передаёт создание сущности фабрике CCutsceneModel.

Full range `[1002c230,1002c235)`, 5 bytes, original native bytes `e9 fb f4 ff ff`, JMP `1002b730`. PE export lookup independently confirms name `cutscene_model`, original ordinal **519** and entry `1002c230`. No wrapper CALL, prologue, local RET, null check or additional initialization exists. It preserves the caller's cdecl argument frame and delegates full EAX result and failure behavior to the factory. Expanded saved C is decompiler presentation of the target, not a second 92-byte body.

# Limits

All three assigned records were previously pending. Full RTTI and slot comparison establishes class identity and ownership, not complete animation playback semantics. No native-instruction fixtures were added by this identity subtask. Engine allocator behavior, game execution, source reconstruction completeness and runtime equivalence are outside this static audit.
