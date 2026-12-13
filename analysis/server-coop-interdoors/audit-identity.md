# PASS273 — native identity and lifecycle of cooperative interdoors

Static original-byte analysis only. Server DLL: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native disassembly were read for the ten primary bodies below: **568 bytes / 202 instructions**. Instruction bytes match independent PE32 mapping. No DLL/game execution, resources, commits or central/historical edits. Companion `audit-identity.json` contains complete bytes, assembly, source hashes and **104 raw pins**. Addresses and offsets are hexadecimal; lengths, counts, ordinals and descriptor types are decimal unless explicitly marked.

M denotes the private object, P its `*(M+4)` entvars pointer, G the globals pointer at `10223188`, S the string pool at `G+98`.

# Native identity and bounded ownership

| Class | Factory | Size hex | Vtable | COL | Type descriptor | CHD / base array | Base records |
|---|---|---|---|---|---|---|---:|
|CInterDoorCoop|10049650|134|101b1060|101fa964|1021d390|101fa978 / 101fa988|4|
|CInterDoorCoopChangeLevel|100496b0|184|101b1300|101faa04|1021d3d4|101faa18 / 101faa28|5|
|CInterDoorDisableCoop|10049710|dc|101b11d0|101fa9b8|1021d3b0|101fa9cc / 101fa9dc|2|

RTTI establishes immediate bases **CBaseAnimating**, **CBaseToggle**, and **CBaseEntity**, respectively. Their actual comparison vtables are `101a3598`, `101a36bc`, and `101a2360`, with COLs `101f860c`, `101f865c`, and `101f8398`. All **215 derived slots** were compared, including unchanged entries. Coop has 72 slots ending at `101b1180`, where the class label begins. ChangeLevel has 72 slots ending at `101b1420`, whose next DWORD is the next COL pointer `101fa8b8`. Disable has 71 slots ending at `101b12ec`, where literal `inter_door_coop` begins. These boundaries are pinned; trailing string data is not a virtual method.

| Class | Own overrides: slot → entry |
|---|---|
|Coop|2c→1004ba00; 30→1004b5e0; 34→1004b0f0; 38→1004b710; 3c→1004b6d0; 40→1004b5a0; e8→1004bf00|
|ChangeLevel|2c→1004bad0; 30→1004b6a0; 34→1004b440; 40→1004b5c0; e8→1004c100|
|Disable|2c→1004bb50; e8→1004c360|

`1004c100` was already REVIEW before PASS273 and is not new credit. ChangeLevel inherits CBaseToggle persistence; Disable inherits CBaseEntity persistence. No extra own Save/Restore is inferred from class names or allocation sizes. The JSON records every inherited target and its catalog status. Exit export `1004db50` uses existing REVIEW factory `10047fd0`, whose actual class is **CPointEntity**, vtable `101a249c`, COL `101f8468`, type descriptor `1021c5d4`, size `dc`; it does not construct an additional exit subclass.

# Original save table

Coop table `10212540` contains exactly thirteen 16-byte descriptors, all count 1 / flags 0. Descriptor names are native strings, not decompiler guesses. The Save/Restore wrappers are audited by the parent agent; this section proves the metadata they consume.

| Descriptor | Offset | Native name | Type decimal |
|---|---|---|---:|
|10212540|110|m_sMusic|1|
|10212550|114|m_sLockedBy|1|
|10212560|118|m_sLockedMsg|1|
|10212570|11c|m_sUnlockedMsg|1|
|10212580|120|m_sProperTarget|1|
|10212590|124|m_sUseUnlock|1|
|102125a0|128|m_fNextUse|15|
|102125b0|12c|m_iMusicFadeOut|0|
|102125c0|130|m_iMusicFadeIn|0|
|102125d0|108|m_bSilentRoom|12|
|102125e0|100|m_bDisabled|12|
|102125f0|104|m_iNewLevelDoorSound|1|
|10212600|10c|pWalkEnt|3|

In particular, misleading `m_iMusicFade*` prefixes do not make those fields integers: native type 0 is the float field type, consistent with scalar floating-point accesses. ENTVARS descriptor `1021add0` independently names offset `168` as `frags`, type 0, count 1, flags 0. Literal `101a1370` is raw `00000000` (+0.0), used by Disable Use.

## 0x10049650 — CInterDoorCoop_GetOrCreatePrivateData

Возвращает существующие private data сущности либо выделяет объект CInterDoorCoop размером 0x134 и связывает его с entvars.

Full range `[10049650,100496ac)`, 92 bytes. cdecl(entvars*), plain RET, full EAX result. Caches input P in ESI. NULL input calls engine CreateEntity through `10222f9c`; a non-NULL edict becomes P=edict+80. Reads P.edict at +20c, then existing edict.privateData at +7c if edict is non-NULL. Existing private data is returned unchanged without RTTI/vtable validation or initialization.

Otherwise calls engine PvAllocEntPrivateData through `10223044` with `(edict,0x134)`, cdecl cleanup 8. Success writes vptr `101b1060` and object+4=P; no constructor, clearing, Spawn or class-name assignment occurs. Native failure behavior is unsafe: NULL CreateEntity reaches the P+20c read at `10049671`; NULL allocation sets EAX=0 then reaches `[EAX+4]=ESI` at `100496a6`. A NULL edict is passed to the allocator rather than rejected. The apparent void signature in saved C does not discard the actual EAX return.

## 0x100496b0 — CInterDoorCoopChangeLevel_GetOrCreatePrivateData

Возвращает существующие private data или выделяет объект CInterDoorCoopChangeLevel размером 0x184.

Full range `[100496b0,1004970c)`, 92 bytes. Same complete cdecl factory protocol as `10049650`: cache P, optional CreateEntity, unchecked existing private data, then PvAllocEntPrivateData(edict,0x184). New-object writes are vptr `101b1300` and object+4=P. It performs no constructor, field reset or Spawn. NULL CreateEntity faults at P+20c read `100496d1`; NULL allocation still reaches `[EAX+4]` at `10049706`. Full EAX and plain RET are preserved; caller owns argument cleanup.

## 0x10049710 — CInterDoorDisableCoop_GetOrCreatePrivateData

Получает private data контроллера отключения двери или создаёт объект CInterDoorDisableCoop размером 0xdc.

Full range `[10049710,1004976c)`, 92 bytes. Same cdecl protocol and unsafe failure paths as the preceding factories. Existing edict.privateData is returned without type checks. Allocation receives `(edict,0xdc)` and writes vptr `101b11d0`, object+4=P only. NULL CreateEntity reaches `10049731`; NULL allocation reaches the write through EAX=0 at `10049766`. There is no constructor, clearing or Spawn in this body, and no hidden success normalization.

## 0x1004b5a0 — CInterDoorCoop_ObjectCaps

Вызывает ObjectCaps связанного объекта при его наличии, затем всегда возвращает 8.

Full range `[1004b5a0,1004b5b2)`, 18 bytes. thiscall(), plain RET. Loads linked receiver from M+14. NULL skips the callback; otherwise invokes linkedObject.virtual+40 with that receiver and no stack arguments. Callback return is ignored. Final MOV EAX,8 overwrites the entire result: this is neither OR with inherited flags nor forwarding the linked object's flags. Callback side effects remain observable; there is no cycle or vtable guard.

## 0x1004b5c0 — CInterDoorCoopChangeLevel_ObjectCaps

Сохраняет побочный вызов ObjectCaps связанного объекта и возвращает постоянное значение 8.

Full range `[1004b5c0,1004b5d2)`, 18 bytes. Complete body is identical in behavior to `1004b5a0`: thiscall(), optional M+14 receiver's virtual+40, ignored callback EAX, then full EAX=8 and plain RET. It does not merge capabilities or call CBaseToggle's implementation directly.

## 0x1004c360 — CInterDoorDisableCoop_UseSetDisabledFromFrags

Для игрока-активатора находит первую сущность target с точным classname inter_door_coop и задаёт ей m_bDisabled: 1 при frags, равном нулю, иначе 0.

Full range `[1004c360,1004c44c)`, 236 bytes. thiscall(activator,caller,useType,value), RET16. Only activator is read from the four arguments. NULL activator returns; otherwise activator.virtual+d0 must return any nonzero full EAX. After that call reads fresh M.pev.target(+1cc); zero returns. Resolves exactly one candidate with cdecl `10118590(NULL,S+target)` and cleanup 8. NULL candidate returns. It neither enumerates all matches nor uses contextual resolver `10118500`.

Caches candidate.pev in EDI. Gets its edict at +20c, derives `(edict ? edict+80 : NULL)`, and unconditionally dereferences the resulting entvars.classname. Thus a NULL edict faults at `1004c3d2`, rather than safely rejecting the candidate. Classname is read from the edict's embedded entvars; cached candidate.pev remains the later factory argument. Fresh S is added to the classname ID. An inline case-sensitive byte comparison requires exact NUL-terminated literal `inter_door_coop` at `101b12ec`; ChangeLevel and other classnames fail, irrespective of RTTI. No external call occurs inside this comparison.

On match calls cdecl `10049650(cachedCandidateP)` and checks its returned EAX for NULL. That check does not repair the factory's unsafe allocation paths. No returned-vtable check occurs. Only then reads fresh controller M.pev.frags(+168). Native UCOMISS / LAHF / TEST AH,44 / JNP selects **argument 1 for ordered +0 or −0**, and **argument 0 for every ordered nonzero value and every NaN**. Literal comparison value is verified +0.0. Calls `1004acd0(door,argument)`; the independently audited helper writes only argument's low byte to M+100 (`m_bDisabled`), with RET4 and no normalization. Ignored helper EAX is not a success result.

M is retained across calls, but controller P/frags is read after the factory, so actual allocator callbacks can affect that final choice. Caller/useType/value, FireTargets, removal, master checks and direct controller state writes are absent. Return cleanup restores saved registers and discards all four Use arguments. The setter is an explicitly linked companion contract, not re-counted here.

## 0x1004db20 — inter_door_coop_ExportFactoryThunk

Экспорт inter_door_coop передаёт исходный аргумент фабрике CInterDoorCoop хвостовым переходом.

Full range `[1004db20,1004db25)`, 5 bytes, exact E9 JMP to `10049650`. Original export ordinal **639**. No prologue, CALL, extra initialization or local RET exists. Factory cdecl ABI, result and unsafe failure behavior carry through unchanged; expanded saved C is not additional native code.

## 0x1004db30 — inter_door_coop_changelevel_ExportFactoryThunk

Экспорт inter_door_coop_changelevel хвостовым переходом вызывает фабрику CInterDoorCoopChangeLevel.

Full range `[1004db30,1004db35)`, 5 bytes, E9 JMP to `100496b0`, original export ordinal **640**. It forwards the existing caller frame and adds no operation or argument conversion. Full factory contract applies unchanged.

## 0x1004db40 — inter_door_disable_coop_ExportFactoryThunk

Экспорт inter_door_disable_coop перенаправляет создание сущности в фабрику CInterDoorDisableCoop.

Full range `[1004db40,1004db45)`, 5 bytes, E9 JMP to `10049710`, original export ordinal **642**. No wrapper-side null validation, constructor, Spawn or stack cleanup is added; the target factory supplies the actual return.

## 0x1004db50 — inter_door_exit_coop_ExportPointEntityThunk

Экспорт inter_door_exit_coop создаёт обычный CPointEntity через уже разобранную фабрику.

Full range `[1004db50,1004db55)`, 5 bytes, E9 JMP to existing REVIEW `10047fd0`, original export ordinal **644**. This native binding is not a CInterDoorCoop factory and does not establish a separate exit class. The existing Point factory's vptr `101a249c`, RTTI and 71-slot table are pinned as supporting identity evidence; its body is not new PASS273 credit.

# Scope and remaining boundaries

All ten primary bodies were previously pending. Other own methods are assigned to companion audits; ChangeLevel Use `1004c100` and Point factory `10047fd0` are existing REVIEW dependencies. Native metadata and static contracts do not establish end-to-end multiplayer behavior, allocator behavior, rendering or recovered compiling source equivalence. No native-instruction fixtures were added by this identity subtask.
