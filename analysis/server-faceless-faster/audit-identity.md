# PASS276 — Faceless / FacelessV / Faster identity and allocation

Static original hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Six primary bodies291bytes108instructions; all saved C/native body bytes read, fresh REA range evidence. No target execution. Companion audit-identity.json pins87 raw records and33 instruction checkpoints. Offsets/addresses hexadecimal; lengths/counts decimal.

# Native identity and persistence

All three classes **directly inherit CBaseMonster**, then CBaseToggle/CBaseAnimating/CBaseDelay/CBaseEntity. CFacelessV does not inherit CFaceless. Each factory allocates0x36c. CBaseMonster's actual RTTI-linked parent vtable101a4a3c has145slots ending101a4c80. Full derived tables each have145slots;435derived entries compared with the same145actualparent entries. Complete COL/CHD/base-descriptor chains, names and boundaries are pinned, not inferred from similarities between functions.

|Class|Factory|Vptr|End exclusive|Own overrides|Export / ordinal|
|---|---|---|---|---:|---|
|CFaceless|100393e0|101ae38c|101ae5d0|12|monster_faceless /685|
|CFacelessV|10039e50|101ae5e8|101ae82c|13|monster_facelessv /686|
|CFaster|1003ca00|101aee08|101af04c|14|monster_faster /687|

All three inherit Save slot38=100c1ec0 and Restore slot3c=100c19a0. There are no own Save/Restore wrappers or class-local tables consumed by such wrappers here: save_tables intentionally empty. This does not mean inherited ENTVARS/base state is unsaved. In particular private368 flinch deadline is not claimed persistent merely because allocation has this extra DWORD. No own schedule/task overrides appear; shared AI/scheduling behavior must be recovered through actual inherited methods and state fields, not fabricated here.

The full own-slot maps are in audit-identity.json. Constant predicates at170/174 are separate native bodies; condition filter at1dc is IgnoreConditions, not ObjectCaps. Faceless/V AttackSound helpers are nonvirtual; Faster adds the sound hook at22c, selecting faster/faster_death.wav. V/Faster override TraceAttack at60 while Faceless inherits1008c4d0. Existing CFaster1003cf70 KillMonster remains already REVIEW support, never additional credit.

## 0x100393e0 — CFaceless_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFaceless размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[100393e0,1003943c),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at100393ee. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at10039418 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101ae38c at10039428 and object+4=P at1003942e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at10039401; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at10039434, then still writes[EAX+4]=ESI at10039436. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

## 0x10039e40 — monster_faceless_ExportFactoryThunk

Экспорт monster_faceless передаёт исходный кадр вызова фабрике CFaceless хвостовым переходом.

Full range[10039e40,10039e45),5bytes1instruction: JMP100393e0. PE export directory independently identifies name monster_faceless,ordinal685,entry10039e40. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.

## 0x10039e50 — CFacelessV_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFacelessV размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[10039e50,10039eac),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at10039e5e. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at10039e88 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101ae5e8 at10039e98 and object+4=P at10039e9e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at10039e71; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at10039ea4, then still writes[EAX+4]=ESI at10039ea6. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

## 0x1003ab90 — monster_facelessv_ExportFactoryThunk

Экспорт monster_facelessv передаёт исходный кадр вызова фабрике CFacelessV хвостовым переходом.

Full range[1003ab90,1003ab95),5bytes1instruction: JMP10039e50. PE export directory independently identifies name monster_facelessv,ordinal686,entry1003ab90. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.

## 0x1003ca00 — CFaster_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFaster размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[1003ca00,1003ca5c),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at1003ca0e. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at1003ca38 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101aee08 at1003ca48 and object+4=P at1003ca4e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at1003ca21; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at1003ca54, then still writes[EAX+4]=ESI at1003ca56. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

## 0x1003d690 — monster_faster_ExportFactoryThunk

Экспорт monster_faster передаёт исходный кадр вызова фабрике CFaster хвостовым переходом.

Full range[1003d690,1003d695),5bytes1instruction: JMP1003ca00. PE export directory independently identifies name monster_faster,ordinal687,entry1003d690. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.

# Limits

This audit identifies six factories/exports and their actual class metadata. Shared inherited methods and existing support are not newly counted. No fixture execution of these factories, DLL/game execution, compiling source reconstruction or whole-game equivalence is claimed. Sibling audits describe every assigned own behavior body; exact pointers and dependencies are retained for reconstruction later.
