# MP5: map entity сохранения/восстановления патронов и export thunks

Pass173: восемь новых REVIEW из прежней очереди; baseline3280 REVIEW/5380 pending,3392 reviewed-record C/8772 total. Полные восемь primary C/native прочитаны, пять helpers — только support. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static reverse, без исполнения игры, изменения ресурсов, порта или RTX. Байты, экспортная таблица, RTTI, native fields и вспомогательные контракты закреплены в evidence.json; capture/verify воспроизводят проверку.

E=private CMP5ModeSaveRestoreMP5,V=[E4],R=приведённый CHalfLifeRules. Offsets/addresses hex; числа/counts decimal. `cof_mp5modesaverestore` — map entity, а не файловый serializer. RTTI цепочка CMP5ModeSaveRestoreMP5→CBaseEntity, оба mdisp0. Vptr101b4760: Spawn2c→1005c5a0, KeyValue34→1005c420, ObjectCaps40→1005c590, Use e8→1005c5f0. Save38/Restore3c наследуются10018000/10017f30, IsPlayer d0→1000db80 constant0. Таблица доslot118 сохранена; это не утверждение о всех дальнейших словах памяти.

Навигация: [MP5 lifecycle](../server-mp5-lifecycle/contract.md), [ammo/role gating](../player-role-mp5/contract.md), [weapon lookup](../server-inventory-combine/contract.md), [ammo registry](../server-item-rules/contract.md). R.dc — mode-enable byte, R.e0/e4 — используемые здесь float snapshots clip/reserve; исходные C++ имена этих трёх fields не установлены. Они отличаются от роли player+c4 и virtual rules20. Сам Use не вызывает file I/O или serializer.

## 0x1005c3a0 — ammo_mp5_ExportTailToFactory

Native export `ammo_mp5`, ordinal383, состоит ровно из E9 tail-JMP1005a2c0. Сохраняет входной stack V и caller return address, не добавляет отдельного создания/Spawn. Предлагаемая ABI cdecl(entvars*), underlying EAX=private; export не преобразует результат в bool.

Полный factory1005a2c0 ранее разобран: приVNULL пытается CreateEntity и используетedict+80, получаетprivate черезV.edict20c→edict7c; existing private возвращает без RTTI/reinit. Иначе allocE0, vptr101b4614(CMP5Ammo),private4=V. ОтказCreateEntity ведёт кNULL+20c read, отказallocator —NULL+4 write; thunk ничего не исправляет. Ghidra C показывает развёрнутую фабрику в пятибайтном range — это decompiler tail expansion, не вторая копия native тела. [Сохранённый factory contract](../player-role-mp5/contract.md) задаёт детали, поддерживающий factory файл не засчитывается повторно.

## 0x1005c3b0 — weapon_mp5_ExportTailToFactory

Native export `weapon_mp5`, ordinal827, ровно E9 tail-JMP1005a320. Один inherited stack V/cdecl, native EAX результата фабрики передаётся наружу; собственного return cleanup или spawn dispatch нет.

Factory1005a320 alloc1FC, vptr101b4288(CMp5),private4=V; existing private возвращается без проверки класса/смены pev. NULLCreateEntity/NULLallocator не имеют безопасного возврата, как описано в [lifecycle](../server-mp5-lifecycle/contract.md). Этот export также используется созданием по classname, но не следует считать сам вызов factory полной выдачей оружия в inventory: Spawn/pickup/Use и внешняя engine цепь отдельно. Полный C псевдокод длиннее его единственной native инструкции по причине tail expansion.

## 0x1005c3c0 — CMP5ModeSaveRestoreMP5_GetOrCreatePrivate

Cdecl(V), plain RET, EAX=existing/new private. Создаёт служебный CMP5ModeSaveRestoreMP5 через allocDC и vptr101b4760; primary полное тело, exportcof_mp5modesaverestore1005c760 прыгает сюда.

VNULL→engine CreateEntity10222f9c; nonNULL result→V=edict+80. NULL result не вызывает early-return: далее чтение[V20c]. Если edict nonNULL и[edict7c]nonNULL — немедленно вернуть existing pointer, без RTTI, без записиprivate4 или полей режима. Иначе PvAllocEntPrivateData10223044(edict,DC), без отдельного отказа дляedictNULL. NonNULL allocation→[EAX]=vptr,[EAX4]=V,return; NULL→XOR EAX,EAX,MOV[EAX4],V, то есть write по4. Ghidra iRam00000004 не является настоящим global singleton.

Нет local memset, base ctor call, KeyValue, Spawn, init R.dc/e0/e4 или заполненияcallbacks. Начальное обнуление allocation и driver entity lifecycle остаются внешним контрактом. Даже ненулевой existing pointer может иметь другой класс; factory не удостоверяет тип.

## 0x1005c420 — CMP5ModeSaveRestoreMP5_KeyValue

Thiscall E, один KVD*, RET4. Последовательные точные case-sensitive NUL comparisons ключа[KVD4]: `type`, `movewith`, `skill`, `style`. Recognized keys устанавливают DWORD[KVD0c]=1; unknown устанавливает0 и возвращается без forwarding в base KeyValue.

`type`: atoi1016b55e(value[KVD8])→signed EAX→CVTDQ2PS→V.health164=float32(integer). Это ключ type, не mode; health используется как selector и не является здесь HP персонажа. Только позже Use сравнивает его с1. Не parseFloat и не clamp0/1; дробный/ошибочный ввод следует CRT atoi, finite/overflow policy не вводится заново.

`movewith`: engine AllocString10223054(value)→E18 m_MoveWith string_t; `skill`: atoi(value)→E60 m_iLFlags; `style`: atoi(value)→E64 m_iStyle. Native descriptors связывают имена; key skill не доказывает запись глобальной difficulty. Остальные поля сохраняются. KVD.classname0 не читается. Нет NULL pointers guard, изменения R, активации Use или разрешения parent m_pMoveWith14 в этом методе; deferred parent resolution отдельно.

## 0x1005c590 — CMP5ModeSaveRestoreMP5_ObjectCapsZero

Thiscall E, без stackargs, plain RET, всегда EAX0 при нормальном возврате. Если E14 m_pMoveWith ненулевой, вызвать его virtual40 с ECX=parent; его result отбрасывается, затем XOR EAX,EAX.

Вызов parent сохраняет возможные side effects, но не наследует bits. Parent NULL сразу0. Никаких stores/caps flags/save writes; нулевая маска сама по себе не означает FCAP_DONT_SAVE. Объект имеет inherited base Save/Restore slots, которые этим вызовом не исполняются. Рекурсивный parent cycle не ограничен локально.

## 0x1005c5a0 — CMP5ModeSaveRestoreMP5_SpawnInvisibleNonsolid

Thiscall E, без stackargs, plain RET. Сначала10119fe0(E,&current V.origin), затем freshV.solid10c=0, freshV.effects118=80h (полная замена, неOR), затем currentV.v_angle74/78/7c копируется изglobal10222f34..3c. Не сбрасывает V.angles50 и не меняет health selector164.

SetOrigin wrapper cdecl(entity,position*) вызывает entity.virtuald0; при ненулевом result дополнительно копирует position→entity618..620, затем всегда engine SetOrigin10222fb8(currentV.edict,position). Для конкретной native таблицы CMP5ModeSaveRestoreMP5 d0constant0, поэтому player-copy ветка не выполняется и короткая allocationDC не используется как player. Position* заранее ссылается на прежний V.origin; после virtual callback helper перечитывает current V дляedict, но исходный pointer сохраняет.

Копируемый global vector находится в zero-filled virtual хвосте PE .data, не имеет file-backed bytes. Это доказывает начальное zero-fill, а Spawn читает текущие12bytes; неизменность в runtime не заявляется. Все последующие V pointers перечитываются послеSetOrigin. Нет Precache, модели, bounding-box setup, Think, Use callback assignment или R.dc/e0/e4 writes. Use — overridevtablee8, а не callback, который этот Spawn обязан установить.

## 0x1005c5f0 — CMP5ModeSaveRestoreMP5_UseCacheOrRestoreAmmo

Thiscall E, четыре stackDWORD, RET10h; тело вообще не читает эти аргументы (activator/caller/use-type/value на стандартном Use ABI). Проверяет globalrules10222ee4 nonNULL, затем __RTDynamicCast(rules,0,CGameRules,CHalfLifeRules,0)101411d6. ПриNULL cast либо BYTE[Rdc]==0 return. R сохраняется вESI до конца, после callbacks globalrules/cast/enable заново не проверяются. Это не rules.virtual20 multiplayer gate и не проверка роли игрока.

Читает V.health164 и UCOMISS сfloat1.0; LAHF/TEST AH,44h/JP выбирает restore ТОЛЬКО при ordered exact1.0. Любое другое значение, включаяNaN, идёт в cache branch при maskedFP exceptions. KeyValue type записывает сюда float преобразованногоatoi, но возможные другие writers этим не исключены.

Restore branch: Create10017950("weapon_mp5",&V.origin,&V.angles,NULLowner). ПриNULLresult return; иначе __RTDynamicCast(result,0,CBaseEntity,CMp5,0). NULLcast простоreturn: ранее созданная сущность здесь не удаляется. Послеsuccessfulcast W1e4=CVTTSS2SI(float[R.e0]), W1f4 m_iDefaultAmmo=0. Clip не clamp к30/неотрицательному, дробь truncates, NaN/overflow follows native conversion. Создание происходит ДО поиска игрока; никакого inventory-add/touch непосредственно в данномUse нет.

Сохранить float reserve=[R.e4] вlocal; COMISS(+0,reserve)/JAE пропускает выдачу для ordered reserve<=0, но **unorderedNaN проходит**, в отличие от поверхностного C `reserve>0`. Записи clip/defaultammo уже выполнены в обоих случаях. При разрешённом gate10118460(NULL,"player") ищет первый подходящий private поclassname; NULL→return, созданныйMP5 сохраняется. Иначе N=CVTTSS2SI(savedReserve), player.virtual94(N,"mp5",N,1),RET10 со стороныcallee; return value ignored. Count и maxCarry обаN, последнийDWORD1 — реальный аргумент, не boolean результата. При finite0<reserve<1 будет вызов сN0; NaN может дать native integer-indefinite. ВозвратGiveAmmo, обычные caps90/300 и caller activator не используются для изменения этой последовательности. Полный resulting ammo зависит отcallee, не объявляется прямым присваиванием запасу.

Cache branch:10118460(NULL,"player")→P; NULLreturn.100e0310(P,27)→W; NULLreturn без изменения cache. Этотhelper проходит шесть headsP2514..2528 иnext164, вызываетitem.virtual174; возвращает именноnonNULL result сid168==27, не обязательно исходныйitem. Никакого dynamic_cast кCMp5 вcacheветке нет, в отличие отrestore. Затем100dfe60("mp5")→index и без проверки читаетDWORD[P2540+4*index]. Registry helper ищет case-foldedname вslots1..31, возвращает−1приотсутствии; тогда реальный адресчтенияP253c, а не защищённый отказ. Wclip читается послеlookup callback, P/R/W pointers сохранены, snapshots не фиксируются до поиска.

Порядок stores: R.e0=CVTDQ2PS(signed W1e4), затемR.e4=CVTDQ2PS(signed ammoDWORD). Int→float может терять младшиебиты при большихзначениях, обратныйrestore не гарантирует exact round-trip. Старые R.e0/e4 сохраняются, если поискP/W неуспешен; return не обнуляет cache. Нет списания/изъятия MP5, записиR.dc, снятияselector, удаленияE или одноразового latch. Повторныйrestore способен повторно Create, повторныйcache заново обновляет значения. Сохранение этих rules-полей между картами/вфайл и все их другие writers — отдельная незакрытая граница, имя класса не доказывает их persistence.

10118460 — cdecl(startEntity,classname), передаёт(startEntity,"classname",classname) в10118480. Последний получает start edict либоNULL; повторяет FindEntityByString10222f80 иEntOffsetOfPEntity10223060. NULLedict либоoffset0 заканчиваетпоиск0; nonNULLprivate[edict7c] возвращается, иначе поискпродолжаетсясэтогоedict. Это поискprivate, неIndexOfEdict player1, не edict-return и невыборпоUse activator. Sharedcallbacks, lifetime и concrete player.virtual94 отдельно.

## 0x1005c760 — cof_mp5modesaverestore_ExportTailToFactory

Native export `cof_mp5modesaverestore`, ordinal474, ровно E9 tail-JMP1005c3c0, inherited cdecl(V). Не выполняет Use илиsave самостоятельно; это linker entry entity factory.

Сохраняет stack/caller return и передаёт результат фабрики EAX. Новый REVIEW относится к отдельному сохранённому C-файлу экспортного входа; factory1005c3c0 имеет самостоятельную карточку. Нельзя считать развёртку декомпилятора вторым native выделением памяти. Engine-связь classname→export и последующий DispatchSpawn требуют своих контрактов.

## Остаточные связи

Восемь новых карточек описывают текущие локальные тела функций. Для полного MP5/runtime остаются: ресурсы/анимации/сеть; initialization/lifetime/save полей R.dc/e0/e4; точный порядок engine spawn и role-filtering; player GiveAmmo с последним аргументом1; карты, использующие type. Эти функции не исполнялись; неизвестное поведение allocator/CRT/callbacks не заменено «безопасной» реконструкцией. Следующая соседняя группа — real_camera/view_point и её связи с картой и камерой.
