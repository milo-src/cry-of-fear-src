# PASS218 — три независимых механизма телепортации CoF

Статический разбор оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны полностью 12 прежних pending C-записей REA/Ghidra12.1.4 и соответствующие native bodies. Шесть полных зависимостей и три ограниченных native диапазона приложены для связей. Это не готовые оригинальные исходники и не проверка runtime parity. Игра и её ресурсы не изменяются.

Обозначения: H=this; V=pev; A=activator Use; T=объект Touch; P=результат player factory; M=объект по message; D=назначение по target; S=строковая база globalvars+98. Смещения шестнадцатеричные. Find=10118590: special-name lookup10118980, затем fallback по targetname10118480. Поэтому поиск нельзя сужать до буквального targetname. SetOrigin=10119fe0: вызов IsPlayer, условная запись 12 байт в entity+618..620, затем engine pfnSetOrigin. Вызовы могут менять состояние; свежие чтения после них важны.

| Класс / вход | Переносимый объект | Положение | Изменение взгляда / особенности |
|---|---|---|---|
| CCofEntTeleport Use | Find(H.target) | H.origin без +1/mins | Только SetOrigin; не сбрасывает velocity локально |
| CCofTeleport Use, player branch | Factory(A.pev), если IsPlayer и message==0 | D.origin; условно −mins.z; +1 | Только v_angle.y; сброс byte P+1ea4 |
| CCofTeleport Use, named branch | Ранее найденный Find(H.message) | D.origin + Z1 | Нет локальной записи v_angle и P+1ea4 |
| CTriggerCofTeleport Touch | T, если master разрешил и IsPlayer | D.origin; повторно проверяется IsPlayer для −mins.z; +1 | Все три v_angle; spawnflag1 удаляет H даже при D==NULL |

Эти варианты не заменяют стандартный trigger_teleport PASS216: здесь нет landmark-relative ветки, сравнения углов или FireTargets(noise). Таблица суммирует обычный путь; карточки ниже сохраняют повторные проверки и порядок действий.

## 0x100a6b80 — CCofEntTeleport_Use_MoveNamedEntityToSelf

thiscall(H,A,caller,useType,value), RET10, 58 байт100a6b80..100a6bb9. Все четыре stack-аргумента игнорируются. Find(0,S+H.V.target) вызывается без локальной проверки target==0; если найден E, выполняется SetOrigin(E,&свежий H.V.origin). Направление переноса — именованный объект к положению H, а не H к найденной цели.

Native100a6b91 читает target,100a6b98 передаёт start=NULL,100a6b9a вызывает Find;100a6ba4 пропускает перенос при NULL.100a6ba6 перечитывает H.pev и100a6ba9 берёт адрес origin+8 прямо в entvars, без копии в локальный vec3. Этот указатель передаётся SetOrigin100a6bae: возможные изменения H.origin при helper callback нельзя заменять заранее сохранённым значением. Cvoid(void) скрывает this и Use ABI; RET10 доказывает очистку четырёх DWORD.

Нет локальных IsPlayer/FL_CLIENT/master/CanTouch, проверки activator, useType, geometry/obstruction, velocity/angles/basevelocity/fixangle/ONGROUND, fade, FireTargets или удаления H. SetOrigin сам может писать player cache и всегда вызывает engine; поэтому «только присвоить origin» тоже неверно. Виртуальный Use e8 таблицы101c4894 непосредственно указывает сюда.

## 0x100a7990 — CCofTeleport_Use_PlayerOrNamedEntity

thiscall(H,A,caller,useType,value), RET10, 642 байта100a7990..100a7c11. Используется только A. Если A==NULL либо H.V.target string_t==0, немедленный выход. Если исходный H.V.message ненулевой, сначала сохранить M=Find(0,S+message), иначе M=NULL. После этого вызывается A.IsPlayer (virtual d0), при ненуле — player factory100125e0(A.pev). Это create-or-reuse helper, не dynamic_cast и не доказательство типа возвращённого private.

Выбор ветки: A.IsPlayer==0, factory==NULL или **свежий** H.V.message!=0 ведут в named branch100a7b3a. Player branch требует все три условия: ненулевые player predicate и P, а после factory message==0. M был найден до A.IsPlayer: нельзя объединить два чтения message или отложить его поиск. Даже named branch требует исходный A!=NULL и вызывает A.IsPlayer; factory может выполняться при player A и ненулевом message. Caller/useType/value, master и CanTouch не проверяются.

Player branch100a7a12: найти D=Find(0,S+свежий H.target); D==NULL возвращает без последующего переноса. Скопировать D.origin в local. Повторно P.IsPlayer100a7a5e; при ненуле Z=float32(Z−свежий P.V.mins.z), затем для любого результата Z=float32(Z+1.0). Передать local в SetOrigin(P,&local)100a7a8a. Непосредственно после helper **безусловно** скопировать local в P+618..620 (100a7a9d/100a7aa5). Это дополнительная запись после engine вызова, не та же условная запись cache внутри helper перед engine. Ghidra `piVar4[0x188]=(int)local_8` ошибочно выглядит как численное преобразование: native MOV копирует биты float, не CVTTSS2SI.

Далее свежие P.V.angles50..58 получают свежие D.V.angles; writable shared vector10222f34/38/3c копируется в свежий P.V.basevelocity2c..34; затем свежий basevelocity копируется в velocity20..28. Не подменять shared storage тремя непосредственными нулями. Третий прямой P.IsPlayer100a7aed: при ненуле **только** P.V.v_angle.y78=D.V.angles.y54 (100a7afd/100a7b00) и fixangle a0=1. Pitch74 и roll7c здесь не сбрасываются. Вне этого условия: свежие flags&=~200, свежий fixangle=1, **BYTE P+1ea4=0**100a7b2c, возврат RET10. При обычном player predicate всего четыре его вызова с учётом SetOrigin helper (один на A, два прямых на P, один в helper); результаты нельзя автоматически склеить.

Named branch100a7b3a: требуется свежий H.message!=0 и сохранённый M!=NULL; снова найти D по свежему H.target, D==NULL возвращает. Local=D.origin, Z=float32(Z+1), без mins-коррекции и без дополнительного player predicate. SetOrigin(M,&local)100a7ba6; затем M.angles=D.angles, shared vector→M.basevelocity→M.velocity, свежие flags&=~200, свежий fixangle=1. Нет локальной записи v_angle, дополнительной записи M+618 после helper или очистки M+1ea4 — даже если M оказался игроком. Сам SetOrigin всё ещё может обновить M+618 перед engine по своему IsPlayer.

Не проверяются destination classname, уникальность поиска, совпадение D/M/P/H, health/alive, наличие препятствий или успешность engine размещения. Не устанавливаются cooldown, Think, Touch, target/noise; нет локальных FireTargets, звука, fade, полного unfreeze или удаления. Один и тот же helper в разных ветках не делает их эквивалентными. Связь byte1ea4 с damage gate описана в разделе связей; полный lifecycle восстановления управления остаётся открытым.

## 0x10113110 — CTriggerCofTeleport_Touch_PlayerTransferAndOptionalRemove

thiscall(H,T), RET4, 384 байта10113110..1011328f. Master10119060(H+17c,T) должен вернуть ненулевой полный EAX; затем T.IsPlayer(d0) должен вернуть неноль. Нет локальной проверки T==NULL. Find(0,S+H.target) вызывается без проверки target string_t==0; при отсутствующем D переход1011316a идёт в cleanup1011326b, а не в общий ранний выход10113288.

При D!=NULL: local=D.origin; повторный T.IsPlayer10113195 управляет вычитанием свежего mins.z из local.z, затем ADDSS1.0 всегда. SetOrigin(T,&local)101131c1. После helper безусловно копируются 12 битовых байт local в T+618..620 (101131d4/101131dc); Ghidra float→int cast здесь тоже не соответствует MOV. Свежие T.angles=D.angles, shared vector10222f34→T.basevelocity, свежий basevelocity→velocity. Третий прямой T.IsPlayer10113224: при ненуле копируются **все три** D.angles в T.v_angle74..7c, затем fixangle=1. Независимо от этого результата свежие flags&=~200 и fixangle=1. Вместе с helper имеется до четырёх IsPlayer-вызовов на T.

Cleanup1011326b общий для успешного переноса и D==NULL: прочитать свежие H.pev.spawnflags; при bit1 установить H.Touch7c=NULL, затем Remove10119900(H). То есть одноразовый триггер расходуется и без найденного назначения, если master и первый IsPlayer прошли. Если master/первый IsPlayer отклоняют, cleanup не выполняется. Spawnflag проверяется после переносных callback, а не кэшируется на входе.

Это прямой виртуальный Touch-slot e4 таблицы101e4828, не только callback H+7c. Запись7c=NULL сама по себе не отключает override e4. Remove10119900 включает cleanup зависимостей, устанавливает FL_KILLME40000000 и очищает targetname1d0; это deferred removal, не немедленный destructor. До engine обработки удаления повторность/рекурсия Touch этой функцией не исключена. У helper возможна дополнительная последовательность UI-сообщений при byte H+0a!=0; не заменять весь helper одной OR flags. Полный support body сохранён, его прежняя аттестация не расширяется на engine scheduling.

Нет CanTouch10109c40, FL_CLIENT/FL_MONSTER mask, category flags, netname или iuser1 filters, landmark/message, FireTargets(noise), cooldown и очистки T+1ea4. Не добавлять сюда ограничения стандартного trigger_teleport и не приписывать ему восстановление damage permission из CCofTeleport player branch.

## 0x1009d900 — CCofEntTeleport_Spawn_HiddenPointAfterPrecache

thiscall(H), RET, 49 байт1009d900..1009d930. Сначала virtual Precache-slot30 (1009d905), затем свежий H.pev.solid10c=0, свежий effects118=80, свежий movetype108=0. Effects присваивается целиком, не OR; прочие биты прежнего effects теряются.

В таблице101c4894 Precache указывает на ранее разобранный пустой1000df90. Локально нет SetModel/SetOrigin, изменения углов, default target/message, установки Think/Touch/Use callback или вызова самого Use. Use наследует виртуальный dispatch e8=100a6b80. Spawn указывает на скрытый point entity, не InitTrigger brush.

## 0x1009df40 — CCofTeleport_Spawn_HiddenPoint

thiscall(H), RET, 40 байт1009df40..1009df67. Три последовательные записи со свежим H.pev: solid10c=0, effects118=80 целиком, movetype108=0. В отличие от1009d900 здесь вообще нет Precache-call.

Не добавляет model/origin/default destination, callbacks или вызовы; виртуальный Use e8=100a7990 из таблицы101c5b50 отвечает за перенос позже. Схожие Spawn нельзя сливать с сохранением только конечных полей: наличие Precache в соседнем классе — наблюдаемое отличие.

## 0x10110c30 — CTriggerCofTeleport_Spawn_InitTriggerTail

thiscall(H), полный native body ровно5 байт E9→1010ba80. Это Spawn-slot2c таблицы101e4828, tail call общего InitTrigger. Развёрнутое C-тело Ghidra не означает отдельную копию initializer в бинарнике.

InitTrigger преобразует ненулевые относительно shared vector углы в movedir через10102b80, ставит SOLID_TRIGGER1/MOVETYPE_NONE0, вызывает engine SetModel и при showtriggers ordered==0 добавляет EF_NODRAW80. Полный support body и прежний server-changelevel-lifecycle contract приложены. В самом thunk нет установки H.Touch7c: Touch реализован override e4=10113110. Это отличается от стандартного trigger_teleport Spawn PASS216, который после InitTrigger записывает callback7c.

## 0x10090880 — CCofEntTeleport_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10090880..100908db. При NULL pev вызывает pfnCreateEntity и при успехе берёт edict+80. Если pev.edict20c существует и edict.private7c ненулевой, возвращает этот private EAX без переинициализации. Иначе pfnPvAllocEntPrivateData(edict,dc); при ненулевом результате пишет vptr101c4894 и private+4=pev, возвращает private.

Native RTTI .?AVCCofEntTeleport@@; COL101fd95c, type1021e3c8. Нет Spawn или полного обнуления private. Не делать из Ghidra iRam00000004 запись на успешном reuse: native JNE100908d9 обходит её. CreateEntity failure оставляет NULL V с последующим разыменованием V+20c; allocation NULL ведёт к [0+4]=pev, не к безопасному возврату. Внешнее allocator поведение этим телом не установлено. Общие vslots и persistence приведены ниже.

## 0x10091240 — CCofTeleport_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10091240..1009129b. Та же native create/reuse схема: CreateEntity при NULL pev, существующий edict.private вернуть без записи, иначе allocation dc, vptr101c5b50, private+4=pev. Native RTTI .?AVCCofTeleport@@; COL101fdcf0, type1021e510.

От10090880 отличается установленной vtable; allocation size одинаков dc. Spawn и Use не вызываются; create/allocation failure paths остаются такими же небезопасными, не исправляются в описании под желаемый C++. Save/Restore не объявляют здесь собственных новых полей. Используемая в Use player factory100125e0 имеет иной размер281c и vtable CBasePlayer, это отдельная dependency, а не эта фабрика.

## 0x10108130 — CTriggerCofTeleport_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10108130..1010818b. CreateEntity при NULL, reuse существующего private, иначе allocation180, vptr101e4828 и private+4=pev. Native RTTI .?AVCTriggerCofTeleport@@; COL102022f0, type1021fe24.

Нет автоматического Spawn/Touch. Vtable содержит непосредственный Touch e4 и tail Spawn; persistence/KeyValue унаследованы от trigger. На reuse не проверяет совпадение класса/размера существующего private. Ошибочные allocation/CreateEntity пути такие же, как у двух point-фабрик. Сам факт типа180 не доказывает дополнительную сериализуемую переменную поверх trigger.

## 0x100aa2d0 — Export_cof_entteleport_FactoryTail

PE export cof_entteleport, ordinal441; полный body5 байт E9→10090880. Сохраняет caller аргумент/return address, выполняя фабрику CCofEntTeleport.

Развёрнутая фабрика в Ghidra C — представление thunk; в native нет второго allocation или самостоятельного переноса. Отдельная запись в корпусе, не дополнительная механика.

## 0x100aa5b0 — Export_cof_teleport_FactoryTail

PE export cof_teleport, ordinal507; native5 байт E9→10091240. Вход engine в фабрику CCofTeleport, не прямой вызов Use.

Не создаёт вторую копию логики из развёрнутого C и не очищает player+1ea4 сам: это делается позже в успешной player ветке100a7990. ABI фабрики и allocation failure paths сохраняются.

## 0x10115e50 — Export_trigger_cofteleport_FactoryTail

PE export trigger_cofteleport, ordinal773; native5 байт E9→10108130. Вход в фабрику CTriggerCofTeleport, отдельная адресная запись без отдельного алгоритма переноса.

Не вызывает Touch/Spawn непосредственно, не устанавливает master/flags; это состояние и последующий lifecycle engine. Export, RTTI, virtual Spawn/Touch и точные размеры связаны native данными.

# Native поля, dispatch и межсистемные связи

Во всех трёх vtable: slot4=10017110,8=1000e1f0,30=1000df90,e0=1000e2a0. Point-классы:34=1000dba0,38=10018000,3c=10017f30,40=1000df20,e4=1000e2b0. Их slot2c/e8 соответственно1009d900/100a6b80 и1009df40/100a7990. Trigger-класс:34=10102480,38=10102b20,3c=10102890,40=1010e940,e8=1000e2e0;2c/e4=10110c30/10113110. Это ссылки на унаследованные методы, не повторно восстановленные тела. Native descriptor records (15) устанавливают origin8,velocity20,basevelocity2c,angles50,v_angle74,fixanglea0,minsdc,movetype108,solid10c,effects118,spawnflags1a4,flags1a8,target1cc,message1d8 и TOGGLE.m_sMaster17c. fixangle/flags в save metadata имеют type0, несмотря на integer native операции; не исправлять metadata по предположению.

SetOrigin dependency10119fe0 принимает cdecl(entity,vec), вызывает virtual IsPlayer, при ненуле пишет12 байт entity+618, затем pfnSetOrigin(entity.pev.edict,vec). Для Use/Touch дополнительный локальный origin cache записывается уже после engine callback. Потребители cache и все эффекты engine linking/контактных callback этим проходом не закрыты. Shared vector10222f34..3c — writable storage; обычный нулевой baseline не означает immutable const.

Связь damage gate строго ограничена доказанными инструкциями. В ранее разобранном coop-door Use1004c100 цикл берёт P=10119680(index); bounded1004c280..1004c2a3 содержит ненулевую проверку P и MOV BYTE[P+1ea4],1 при1004c29d. Полный producer контракт в analysis/server-state-lifecycle/contract.md содержит также fade/freeze/capture перед сменой карты. В PlayerTakeDamage100f6030 bounded вход100f6030..100f6047 содержит CMP BYTE[this+1ea4],0 (100f603b), JNE100f64da; bounded exit100f64da..100f64e4 возвращает EAX0 через RET10. CCofTeleport successful player branch100a7b2c очищает тот же byte. Это обоснованное функциональное имя «флаг раннего отказа в уроне», а не восстановленное исходное имя поля и не доказанный полный state machine перехода.

Не установлено этим пакетом: все writers/reset1ea4, конкретные callers/карты, связывающие coop door с cof_teleport, полное снятие freeze/control flags, последующие потребители618, engine Touch/Use scheduling/реентрантность, размещение при коллизиях и engine применение fixangle/v_angle. Не считать отсутствие1ea4 clear в trigger/named branch багом реконструкции: это различие оригинальных локальных тел. Старые pending записи по трём CoF teleport классам закрываются этими12 карточками; перечисленные внешние связи остаются в рабочей очереди.

# Проверка и воспроизведение

`python analysis/server-cof-teleport/capture.py` читает оригинальный DLL и сохраняет ASM/metadata, не исполняя его. `python analysis/server-cof-teleport/write_notes.py` строит12 карточек из этого контракта. `python analysis/server-cof-teleport/verify.py` независимо отображает PE, проверяет bytes/ranges/hashes, authored semantic checkpoints, вызовы/ветви, vslots/RTTI, descriptors и exports. Проверка не заменяет runtime parity и не является вторым независимым аналитиком. Пакеты прошлых проходов оставлены неизменными.
