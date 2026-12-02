# cof_entityrestore: snapshot and reconstruction of marked world items

Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, static analysis only. Четыре новых полных native/C entry; два полных Create helper — support, уже имеют REVIEW. Игра, ресурсы и реализация порта не меняются. Saved C — decompiler output, не original source. Все offsets/addresses hex; количества записей/indices десятичные.

Capture закрепляет все шесть native ranges, RTTI, concrete vtable prefix, EAT export, строки и семь native field descriptors. Проверка independently maps оригинальный PE и сверяет каждый byte row плюс ABI/control-flow anchors. Авторский семантический разбор не выдаётся за второго аналитика или runtime equivalence.

## Маршрут и layout

`cof_entityrestore` ordinal440 → E9 factory1008fc20 → vptr101c7f0c, RTTI CCoFEntityRestore (COL101fe440, type1021e7f4), allocationDCh. Slots2c=Spawn1009ce00,e8=Use100a3d10;34=1000dba0,38=10018000,3c=10017f30,40=1000df40. Никакого собственного derived Save/Restore в этих slots. Это map entity с буфером В ИГРОКЕ, не самостоятельный файловый save/load.

Для полученного player P буфер состоит из четырёх раздельных областей. Обрабатываются ровно50 slots, индексi=0..49:

| Адрес | Шаг | Что копируется |
|---|---|---|
|P+19ac+4*i|4|raw pev.message string_t; также gate восстановления|
|P+1a80+12*i|12|origin XYZ raw bytes|
|P+1cdc+4*i|4|raw pev.classname string_t|
|P+1da8+4*i|4|weapon clip DWORD или0; специальный−666|

Имя C++ этих cache arrays не доказано. Native descriptors называют pev.impulse188, pev.armorvalue1c0, pev.message1d8, pev.owner19c и pev.v_angle74; weapon private+1e4=m_iClip, item private+168=m_iId. Не путать private clip с entvars.dmg+1e4.

## 0x1008fc20 — CCoFEntityRestore_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX; выделяет DCh bytes и устанавливает vptr101c7f0c и pev+4. Существующий edict.private7c возвращается без проверки класса, без Spawn или очистки player cache.

NULL V→CreateEntity10222f9c→при успехе edict+80h. Затем V.edict20c/private7c, при отсутствии private  AllocEntPrivateData10223044(edict,DCh). Constructor stores ограничены vptr/pev; zero-fill здесь нет. CreateEntity failure оставляет NULL V для dereference; allocation failure XOR EAX,EAX→[EAX+4]=V. Это не безопасные NULL returns. Decompiler iRam00000004 не заменяет native normal return existing-private path.

## 0x1009ce00 — CCoFEntityRestore_SpawnHiddenPoint

Thiscall(E), plain RET. Cdecl10119fe0(E,&E.pev.origin8), затем с повторными pev reads V.solid10c=0 и V.effects118=80h целиком.

Свежий pev.v_angle74..7c получает raw12 bytes runtime reference vector10222f34..3c (MOVQ первых8 и DWORD третьего компонента). Не подразумевается неизменно нулевой global. Нет изменений movetype, impulse, target, private player cache либо собственных SetModel/Precache/schedule. SetOrigin call передаёт объект и указатель, не сводится к присваиванию origin. Spawn не делает snapshot автоматически.

## 0x100a3d10 — CCoFEntityRestore_UseSnapshotOrRecreateMarkedItems

Thiscall(E,activator*,caller*,useType,float value), RET10h на всех выходах. NULL activator возвращает; иначе100125e0(activator.pev), NULL private возвращает. Нет virtuald0/IsAlive/owner/type guard. Полученный P — activator-derived, НЕ первый найденный player, как вDoctorWeaponSet. Caller/useType/value игнорируются. Native stack slot входного activator затем переиспользуется подP, а вsnapshot loop — подsaved nextSlot counter; это не мутация caller object.

Выбор режима — один read E.pev.impulse188: любое nonzero включает восстановление изcache, zero — очистку и snapshot мира. Отрицательный impulse тоже restore. Mode не перечитывается послеcallbacks; нет отдельного success code, transaction, retry-state или собственного FireTargets.

**Restore, impulse!=0.** ESI=P+1cdc, EBX=P+1a80, counter=50. Создание разрешено только при cached message (ESI−330h) !=0; classname и signed message не валидируются. Сначала exact case-sensitive сравнение STRING(classname) с `item_key`. При равенстве вызывается100179f0("item_key",cachedMessage,&cachedOrigin,&10222f34,P.edict,optionalModel0); return игнорируется. Message передан ДО первого Spawn внутри helper. Затем независимо от результата key branch повторно читаются current stringbase/classname и вызывается1013f5f0(name,"weapon_"). Это substring search, не prefix test. Cache, изменённый callback, может изменить второй выбор.

При nonNULL substring вызывается10017950(classname,&cachedOrigin,&10222f34,P.edict). NULL result пропускает weapon stores. При nonNULL: new.pev.message получает СВЕЖИЙ cachedMessage; new.m_iClip1e4 получает СВЕЖИЙ cacheClip; затем вызывается new.virtual2c Spawn. Helper10017950 уже вызвалDispatchSpawn100167d0: это дополнительный прямой Spawn после полей. Helper игнорирует DispatchSpawn EAX и возвращает cached private, поэтому nonNULL не доказывает живой объект или успешный gamerules admission. Vptr snapshot взят до clip store. Owner — player.edict; angles — reference vector. Original angles/velocity/health этим телом не переносятся.

После каждого slot БЕЗУСЛОВНО записываются message0, origin=ТЕКУЩИЙ reference vector, classname0, clip0. Pointers продвигаются на4/12; обработка завершается после50 slots. Очистка выполняется и при message0, неподдерживаемом classname, Create failure или Spawn rejection. Собственного rollback/retry нет: неудачно восстановленная запись теряется. Sentinel−666 передаётся как raw m_iClip, без преобразования в0; его дальнейшая интерпретация зависит от concrete Spawn. Restore сам не пишет armorvalue666 и не удаляет исходные объекты мира.

**Snapshot, impulse==0.** Сначала все50 slots очищаются теми же четырьмя операциями, включая origin=runtime reference vector. Затем ровно один engine PEntityOfEntIndex(1), ДО проверки maxEntities. Index=1, nextSlot=1. При signed maxEntities>1 обходятся edicts с индексами1..maxEntities−1. EDI увеличивается на32Ch на каждом шаге; повторного PEntityOfEntIndex нет.

Кандидат проходит последовательные проверки: EDI!=NULL; edict.free DWORD==0; edict не совпадает с E.pev.edict; float[edict+240h] ordered equal666.0; signed nextSlot<=50; edict.private7c!=NULL. Edict+240h соответствует pev.armorvalue1c0 при pev=edict+80h. UCOMISS/LAHF/TEST44/JP отвергает NaN и любое неравенство: это не ≥666 и не сравнение raw bits.

Для принятого private Q копируются message изQ.pev1d8, origin изQ.pev8..10, classname изQ.pev0. Между копиями pev перечитывается. Даже message0 или classname, который restore не поддерживает, занимает slot. Далее strstr(STRING(Q.classname),"weapon_"). Nonweapon даёт cacheClip0. Для weapon читается Q.m_iClip1e4; если clip==0 и DWORD[102318a4+2Ch*Q.m_iId168]!=0, сохраняется−666, иначе исходный clip. Runtime ItemInfo поле — maxClip по прежнему inventory-drop. Условие именно !=0, поэтому−1 также проходит. Нет bounds check ID, проверки weapon class, clamp clip или decode sentinel; умножение ID*44 использует native32bit address arithmetic.

После принятого slot pointers продвигаются на4/12 и nextSlot увеличивается. NULL private не расходует slot. После50 записей scan всё равно продолжается до maxEntities, просто не принимает новые объекты. Edict с free!=0 или NULL пропускается без нового чтения G; прочие пути перечитывают G перед loop condition. Nonweapon с marker666 также сохраняется. Нет RemoveEntity, изменения pickup/armorvalue или фильтра по owner/distance/targetname. Это обход мира, а не inventory list игрока.

Код предполагает contiguous edict pool со stride32Ch. Начальный NULL от PEntityOfEntIndex(1) не завершает scan: после первого skip EDI+=32Ch, дальнейший ненулевой адрес может быть невалидным. Cached player/edict/private pointers не защищены от callback lifetime; string_t не копирует строку. Начальная очистка выполняется даже при maxEntities<=1: старый snapshot теряется без новых записей. Сохранение этих player fields между картами или через savegame здесь не доказано.

## 0x100aa2c0 — Export_cof_entityrestore_PrivateFactory

PE export cof_entityrestore ordinal440: пять native bytes E9→1008fc20. Прозрачный cdecl factory entry, передающий entvars argument и full EAX.

Не вызывает Spawn отдельно, не проверяет cache/activator и не меняет ABI. Раскрытый decompiler factory body не означает дополнительного native выполнения; EAT и tail branch сверены.

## Связи с существующими контрактами и остаток

[Inventory drop](../server-inventory-drop/contract.md) уже устанавливает armorvalue666.0 у выброшенных ключей и оружия. Теперь показан конкретный consumer этого marker: snapshot cof_entityrestore. Это один producer→consumer путь, не полный список writers666. Там же закреплены ITEM/WEAPON descriptors и runtime ItemInfo maxClip. [Post-restore placement](../server-postrestore-placement/contract.md) содержит прежний разбор strstr1013f5f0; substring semantics не заменяется StartsWith.

Полные support10017950/100179f0 сверены: CreateNamedEntity→EntOffsetOfPEntity gate→private7c→owner/transform→DispatchSpawn. Второй helper дополнительно пишет message/optionalModel до DispatchSpawn. EntOffset result не является private pointer: после gate private читается изedict безNULLguard. Оба helper игнорируют DispatchSpawn EAX и возвращают initial private. При engine allocation/offset failure: AlertMessage(1,"NULL Ent in Create!\n")→EAX0. Это объясняет потерю cache при failed recreate. Support повторно не получают REVIEW.

Открыты остальные cache array writers/readers/reset/save, map Use callers и межкарточная сценарная цепь, полный marker666 producer graph, engine edict pool lifetime, concrete weapon/key Spawn interpretation−666, ItemInfo initialization и callback mutations. Native операции буфера установлены, но название entity не доказывает полноценного savegame restoration. Игровая реализация остаётся нетронутой.
