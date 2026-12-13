# PASS278 — CLantern native identity

Четыре полных canonical C/native тела:109bytes/40instructions. Оригинальный hl.dll SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 прочитан как PE, не загружен и не исполнялся. Это статический анализ, не восстановленные компилируемые исходники.

Actual CLantern vptr101b2024, COL101faca0, type1021d518, allocation1f8. Полные118slots до101b21fc, следующая строка начинается DWORD70616577. Parent CBasePlayerWeapon vptr101a7804 имеет118slots. RTTI CLantern→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity. Все236slots двух таблиц, COL/CHD/base arrays/PMDs и границы закреплены raw evidence.

Own overrides ровно11:2c→10050950 Spawn;30→100506a0 Precache;13c→100501a0 ItemInfo;144→100500b0 Deploy;14c→10050220 Holster;158→10050260 ItemPostFrame;180→10050ac0 inventory chain;1a8→10050700 melee;1c4→10050a40 Idle;1cc→10050940 ShouldWeaponIdle;1d4→100500e0 Fidget. Primary1a4 и Reload1c0 собственных overrides не имеют: совпадают с parent. Не переносить Flashlight toggle/no-op Reload в Lantern по аналогии. Связь с inherited method сама по себе не доказывает достижимость любого parent behavior.

Save38→1011ede0/Restore3c→1011e7a0 унаследованы; собственных wrappers в таблице нет.53 inherited descriptors Weapon27/Item26 здесь support-only, не новые REVIEW. Их native names сохраняются:128=m_iSprintState,140=m_iSuicideState,160=m_pPlayer,168=m_iId;1f4=m_iDefaultAmmo, не автоматически charge. Overlap type12 DWORD и повторяющиеся descriptor names не исправляются. Семантика сериализатора уже отдельно разобрана.

## 0x10050050 — CLantern_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет Lantern размером0x1f8 и записывает native vptr и pev.

Cdecl(entvars*),92B35instructions,[10050050,100500ac),plain RET/full EAX pointer,сохраняетESI/EBP. P cached вESI. NULL P вызывает CreateEntity через10222f9c; при nonNULL result P=edict+80. Затем current [P+20c] и, если edict nonNULL, private+7c; ненулевой private возвращается без RTTI/size/vptr checks и без новых writes объекту. Caller argument slot переиспользуется под P, затем allocation; это не output pointer.

Иначе PvAllocEntPrivateData через10223044(edict,1f8),cdecl cleanup8. При успехе только [object]=101b2024 и [object+4]=cached P. Нет constructor,memset,Spawn,моделей,света,таймеров или owner initialization. EAX целиком остаётся указателем. При CreateEntity NULL следующая native read[P+20c] выполняется сP0; приNULL edict allocator всё равно вызывается. При allocationNULL EAX=0, затем инструкция100500a6 пишет [EAX+4]=ESI. Это небезопасная запись по4, не гарантированный безопасныйNULL return. Ghidra void/iRam00000004 не меняет native ABI. В fixture target не исполнялся; возможный trap зависит от реальной доступности памяти.

## 0x10050940 — CLantern_ShouldWeaponIdle_True

Предикат slot1cc всегда возвращает полный DWORD1 без побочных эффектов.

[10050940,10050946),MOV EAX,1;RET. ECX/stack arguments/память не читаются, flags иST0 не меняются, результат не ограниченAL. Native parent имеет другой адрес1001ec60; имя роли подтверждено существующим generic frame consumer1011d560 и разобранным аналогичным Flare predicate1001ec70.

Bounded caller1011da74..1011da95 после virtual1cc делает TEST EAX,EAX, затем отдельно сравнивает W168 с11h и только при совпадении вызывает virtual1c4. Lantern Spawn/ItemInfo задают id10decimal=0ah. Поэтому постоянноеtrue само по себе НЕ гарантирует обычный Lantern Idle из этого action tail. Здесь нет изменения таймеров, прямого вызова Idle или полного доказательства всех callers. Предыдущий разбор generic frame/Flare predicate остаётся support-only.

## 0x10050ac0 — CLantern_InventorySlot_One

Возвращает индекс1 для выбора цепочки inventory.

[10050ac0,10050ac6),MOV EAX,1;RET. Native slot180, полныйEAX1, ignored receiver/arguments, flags/ST0/memory неизменны. Название не CanDrop/CanDeploy: уже разобранный caller100e2410 после virtual180 использует полныйEAX в[player+eax*4+2514], WeaponBox consumers используют ту же роль. Getter сам не вставляет предмет, не обходит список и не задаёт HUD position; bounds/owner/NULL проверки отсутствуют, поскольку receiver не читается. Число1 не означает произвольную bool normalization в callers.

## 0x10050ad0 — weapon_lantern_ExportFactoryThunk

Экспорт weapon_lantern передаёт исходный кадр вызова фабрике CLantern.

[10050ad0,10050ad5),единственнаяJMP10050050,5B. Original PE export ordinal824 подтверждёнname/ordinal/function-RVA cells. Это не второй allocation body: развёрнутый Ghidra C повторяет фабрику, но native thunk сохраняет cdecl argument/return frame и будущий полныйEAX фабрики. Нет дополнительногоCALL/RET,Spawn,включенияэффектов или проверкиallocationfailures. Factory и thunk — две исходные записи каталога, не две независимые реализации.

# Проверки и пределы

Полный static read всех109bytes иC, независимый original PE mapper/raw/native hashes, экспортнаяdirectory, actualRTTI/vtables/53supportsavefields, точные40instructionanchors. Bounded caller snippets подтверждают назначение двух getter slots, но не полный reachability graph. Factory/external allocation не исполняются; no original DLL execution/runtime parity. Сохранение записиREVIEW означает описанную статическую семантику, а не готовые восстановленные исходники.
