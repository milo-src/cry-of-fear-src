# PASS279 — CM16 native identity and factory aliases

Полностью прочитаны пять canonical C и native тел: 111 байт / 40 инструкций. Оригинальный hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 прочитан как PE, не загружен/исполнен. Предлагаемые имена — семантические аннотации, не восстановленные debug symbols.

## Принадлежность, layout и persistency support

Factory записывает actual CM16 vptr101b2264, allocation204. COL101facfc, type1021d530, CHD101fad10, base array101fad20. RTTI цепочка CM16→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity. Собственная таблица содержит118slots и заканчивается перед101b243c (следующий DWORD70616577 — начало строки). Actual parent101a7804 также118slots. Все236slots, полные native RTTI descriptors и границы закреплены.

От actual parent отличаются20slots:2c Spawn527e0;30 Precache51c70;38 Save1011f2c0;3c Restore1011eae0;12c AimEnter51250;130 AimExit50f80;13c ItemInfo50e40;144 Deploy50c20;14c Holster50ec0;158 ItemPostFrame51540;178 suicide start52940;17c suicide cancel52ac0;180 inventory52df0;1a4 Primary51d50;1a8 melee52050;1ac Secondary52c50;1b0 bursttoggle52d20;1c0 Reload51ed0;1c4 Idle52d10;1d4 Fidget50d10. Короткие адреса в этом перечне имеют префикс100. Shoot10052120 и SuicideShot10052bc0 вызываются напрямую/через callback, не являются отдельными virtual slots этой таблицы. Primary/Reload уже имели REVIEW ранее; текущий этап не изменяет и не пересчитывает их старые карточки.

53 inherited Weapon/Item descriptors сохранены отдельно. Собственный descriptor1021b730 имеет type12,count1,flags0,native name b_BurstMode,offset200. Native Save1011f2c0/Restore1011eae0 привязывают этот один descriptor к section literal CM16 по101e67e4 после общего Weapon serializer. Их полные95/49байт прочитаны здесь для metadata binding, но отдельные REVIEW этих wrappers остаются pending: не заявляется новый разбор всей persistence-системы. Тип12 descriptor сам по себе не доказывает byte ширину всех serializers; gameplay methods обращаются к W200 как BYTE.

Подтверждённые native имена: W178 m_bIronSights;W198 m_flKickPerShot;W19c m_flCurrentKick;W1a0 m_flNextKickReductionTime;W128 m_iSprintState;W140 m_iSuicideState;W1f4 m_iDefaultAmmo. W1f8 имеет class-specific burst counter usage и не должен переноситься из spread-settings pointer layout другого класса. Player descriptors:21ea m_bInfiniteAmmo (type12);2298 m_iExtraSoundTypes (type10);2814 m_iViewValue (type10). SeedP2288, extra-sound deadlineP22a0 и W1b8 описываются по употреблению/существующим контрактам; в выбранных native save tables для них нет подтверждённого имени. Нельзя выдавать их предположительные имена за найденные поля оригинального исходника.

## 0x10050ae0 — CM16_GetOrCreatePrivateData

Возвращает existing private object либо выделяет CM16 размером0x204 и записывает native vptr/pev. Не создаёт отдельный MP5K-класс при вызове через соответствующий alias export.

Полный диапазон [10050ae0,10050b3c),92байта/35инструкций; cdecl(entvars*),plain RET, полный EAX pointer,сохранениеESI/EBP. P cached вESI. NULL P вызывает CreateEntity через10222f9c; nonNULL edict→P=edict+80. Затем [P+20c]→edict; nonNULL edict/private+7c возвращает существующий private без RTTI/size/vptr checks и без записи объекту. Caller argument slot переиспользуется под P/allocator result.

Иначе PvAllocEntPrivateData10223044(edict,204),cdecl cleanup8. При успехе только [object]=101b2264,[object+4]=cachedP. Нет constructor,memset,Spawn,ammo/burst/default state initialization или модели. При CreateEntityNULL native затем читает[P+20c] с P0. NULL edict не запрещает allocator call. При allocatorNULL инструкция10050b36 пишет [EAX+4]=ESI после XOR EAX,EAX: это небезопасная запись по4, не безопасный NULL-return. Реальный trap зависит от доступности памяти; оригинальный target не запускался. Ghidra void/iRam00000004 — не доказательство void ABI.

## 0x10052d10 — CM16_WeaponIdle_NoOp

Собственный virtual1c4 обработчик idle немедленно возвращает, не меняя weapon,анимации и таймеры.

Полный диапазон [10052d10,10052d13),одна инструкция C2 00 00: RET0. Она снимает только return address; ноль дополнительных DWORD аргументов. Данные объекта и явные аргументы не читаются; ECX/flags/ST0/EAX не меняются. RET читает адрес возврата со стека и меняет ESP/EIP. EAX не задаётся как0/false или1/true. Slot1d4 Fidget10050d10 — другое тело, поэтому пустой Idle не означает отсутствия всех idle/fidget animations. От parent1c4 по1001f060 таблица отличается явно.

## 0x10052df0 — CM16_InventorySlot_One

Возвращает полный DWORD1 как индекс inventory chain, через virtual180.

[10052df0,10052df6),MOV EAX,1;RET. Ignored receiver/arguments; flags,ST0,память неизменны. Назначение подтверждено существующим player caller100e2410: virtual180 result используется как полный индекс[player+EAX*4+2514]. Getter сам ничего не вставляет и не обходит; отсутствие bounds/owner проверки обусловлено тем, что receiver вообще не читается. Это не bool CanDeploy/CanDrop и не HUD position из ItemInfo.

## 0x10052e10 — weapon_m16_ExportFactoryThunk

Экспорт weapon_m16 передаёт неизменённый кадр вызова фабрике CM16.

[10052e10,10052e15),единственный E9 JMP10050ae0,5байт. Native export ordinal825 подтверждён name/ordinal/function-RVA cells. Нет дополнительного CALL/RET,Spawn,смены модели/режима или проверкиNULL. Возврат/аргументы целиком определяются фабрикой. Развёрнутый Ghidra C не является вторым native allocation implementation.

## 0x10052e20 — weapon_mp5k_ExportAliasToCM16Factory

Экспорт weapon_mp5k является вторым прямым alias к той же фабрике CM16.

[10052e20,10052e25),единственный E9 JMP10050ae0,5байт; native export ordinal828. Byte-level target идентичен weapon_m16, allocation/vptr те же204/101b2264. Сам alias не устанавливает MP5K модели,другой itemid,урон,темп или burst state и не меняет caller argument. Возможные различия последующих map/entity configuration задаются за пределами этого thunk; из экспортного имени нельзя выдумать отдельный runtime class.

# Проверки и границы

Все111primary bytes и40instructions сверены с исходным PE; original C SHA, точные disassembly, полный RTTI/vtables/54save descriptors,3Playerfield descriptors и2export aliases сохранены в audit-identity.json. Небольшие existing consumer fragments подтверждают назначения slots без нового REVIEW кредита. Serializer binding bodies support-only, сами serializers pending. Для пяти identity bodies отдельные fixtures пока не заявлены; независимый peer review завершён без расхождений (review-identity.md). Никаких original DLL/game execution, готовых восстановленных исходников или runtime equivalence.
