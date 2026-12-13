# PASS281 — CSyringe native identity and small entry points

Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, static reads only. Root fully read all12 canonical C and all851 decoded instructions/3335 bytes; the following3 bodies contribute103 bytes/38 instructions. Names are semantic annotations, not recovered debug symbols.

Factory1007a4e0 allocates200h, writes actual vptr101bbb70. COL101fc120/type1021dba8/CHD101fc134 bind CSyringe→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity; all base mdisp0. Own118slots end at101bbd48, where the model-path literal begins. Actual parent101a7804 supplies118slots. Twelve differ:2c Spawn7b600;30 Precache7afc0;38 Save1011f500;3c Restore1011ec60;13c ItemInfo7aa00;144 Deploy7a670;14c Holster7aa70;158 Frame7abc0;1a4 Primary7b040;1a8 Secondary7b110;1c4 Idle7b700;1cc ReturnOne7b5f0. Short gameplay addresses have prefix100. Both Save/Restore already reviewed in PASS280, not recounted.

Inherited slots and helper names are supported by the existing weapon-frame/M16 contracts. In particular slot1a8 is the shared secondary-action dispatch, not tertiary1ac. Slot1cc is a separate common-tail predicate, not inventory selector180. Do not copy CM16-specific names to different slots. `b_HasUsed` at1fc is the one native CSyringe save descriptor in PASS280; target1f8 is separate. Its absence from this class's one-field table is not proof of absence from every possible save path.

## 0x1007a4e0 — CSyringe_GetOrCreatePrivateData

Получает существующий private object либо выделяет200h байт и привязывает CSyringe vptr/pev.

Полный [1007a4e0,1007a53c),92 байта/35инструкций; cdecl(entvars*),plain RET, EAX pointer despite Ghidra void. P cachedESI. NULL P calls CreateEntity via10222f9c; nonNULL edict→P=edict+80h. Затем P+20c→edict; nonNULL edict/private7c returns existing private, без проверки RTTI/size/vptr и без writes объекту. Иначе PvAllocEntPrivateData(edict,200h), cdecl cleanup8; success пишет только[obj]=101bbb70 и[obj+4]=cachedP. Не вызывает Spawn/constructor/memset и не задаёт stock/target/таймеры.

CreateEntityNULL оставляетP0 и ведёт к чтению адреса20ch. NULL edict допускается аргументом allocator. AllocationNULL ведёт к XOR EAX,EAX и записи[EAX+4]=P по адресу4, а не безопасному NULL-return. Это оригинальная инструкция; реальный fault зависит от доступной памяти. Никакой реальный fault/DLL execution в проверках не выполняется.

Caller argument slot [EBP+8] также изменяется:1007a4e7 пишет исходныйP,1007a4fe resolvedP после CreateEntity,1007a521 allocator result. На existing-private path в caller slot остаётсяP, а на allocation path он заменён allocated pointer, включаяNULL. Это не новый аргумент и не скрытый return buffer; plainRET оставляет удаление аргумента caller. Fixtures проверяют эту мутацию, соседний canary и RET effect.

## 0x1007b5f0 — CSyringe_CommonFrameTailPredicate_One

Собственный virtual1cc возвращает полный DWORD1 без чтения объекта.

[1007b5f0,1007b5f6): MOV EAX,1;RET. Не читает ECX/аргументы, не меняет flags/ST0/память. Это не inventory slot180 и не непосредственный запуск idle. В уже разобранном1011d560 common-tail вызывает1cc и при nonzero ещё проверяет weaponid==11h перед1c4; штатный CSyringe ItemInfo/Spawn задаётid8. Поэтому одна эта связь не доказывает вызов CSyringe WeaponIdle из общего tail при обычномid8. Все остальные dispatch callers здесь не инвентаризированы; original source имя hook пока неизвестно.

## 0x1007b7a0 — weapon_syringe_ExportFactoryThunk

Экспорт weapon_syringe передаёт исходный кадр вызова фабрике CSyringe.

[1007b7a0,1007b7a5): единственный E9 JMP1007a4e0; native PE ordinal837 закреплён name/ordinal/address cells. Никаких собственных allocation/Spawn/NULL guards/изменения аргументов. Развёрнутая копия фабрики в Ghidra C не является вторым native телом. Return value и unsafe failure paths полностью принадлежат factory.

# Checks and limits

`capture_identity.py` regenerates12 byte-complete ASM listings, original RTTI/236virtual slots/export cells and hashes. `fixtures_identity.py`:76 bounded cases,1348 interpreted steps,38/38 small-body instructions;16 NULL-pev missing-read cases. CreateEntity and allocator are explicit mocks. Sparse reads model missing memory; address4 writes are recorded symbolically. This does not execute the DLL or verify engine allocation/lifetime/runtime parity. Root metadata independently tied to existing PASS280 persistence. Full factory/getter/export review is new;4 named Syringe callbacks and Save/Restore remain historical support.
