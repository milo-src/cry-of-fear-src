# Book Simon: trigger activation и навигация wheelchair

PASS120, original hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Четыре новых полных локальных разбора: factory10107e90, Spawn10110b20, PlayerTouch1010ec60, export10115dd0. Native PE exports и выбранные vtable slots закреплены в evidence.json. Восемь C/ASM диапазонов включают четыре support тела. Статический анализ, без исполнения DLL, изменения ресурсов и переноса в игру.

Обозначения: T=trigger private object, V=*(T+4), G=*10223188, S=G.stringbase+98. Offsets hex. Поля entvars: origin8,angles50,solid10c,movetype108,effects118,target1cc,targetname1d0,message1d8,iuser1=248. Имена API сопоставлены с enginefuncs/eiface.h; имени поля message нельзя приписывать поиск classname.

Связь с прежним разбором: multiplayer Think100c9ae0 выбирает trigger и native100ca2b5 записывает selected.pev.iuser1=1. Отбор и потенциальный выход за30-entry stack array описаны в server-multiplayer-flow; этот пакет не повторяет и не исправляет оригинальную выборку. TriggerTouch ниже потребляет этот arm marker. Spawn самого trigger не ставит iuser1=1. Не доказано, что multiplayer — единственный возможный writer во всей игре.

Уточнение очереди PASS119: базовые producers player.m_pWheelchair уже разобраны в server-wheelchair-possession, а не являются неизвестными целиком. WheelchairUse10087640 сохраняет пассажира M384 и вызывает Embark10086370; native10086492..100864a3 передаёт chair M в EHANDLE setter10017740 с ECX=P390. Disembark10086200 очищает тот же EHANDLE через10086327 и затем M384. PASS119 BookSimon Think использует именно этот handle. Полные lifecycle, damage/death, скрытие пассажира и physics key chr описаны там; незакрыты глобальная полнота writers, raw pPlayer lifetime, восстановление связей после save/load и реальные map encounter dependencies. Повторно засчитывать эти старые функции нельзя.

## 0x10107e90 — GetClassPtr_CTriggerBookSimon

Factory для trigger_booksimon: получает entvars*, возвращает существующий private либо выделяет0x180 и записывает vtable101e4d44/pev. Собственная инициализация arm marker, Touch/Use, модели и solid отсутствует.

cdecl один аргумент V, plain RET. При V==NULL вызывает CreateEntity через10222f9c; если результат nonNULL, V=edict+80. Если engine вернулNULL, native всё равно читает[V+20c], без безопасного выхода. При существующем V.edict и edict.private7c!=NULL возвращает этот pointer EAX, не проверяет runtime class и не перезаписывает vtable/pev.

Если edictNULL либо privateNULL: PvAllocEntPrivateData(edict,0x180), после успешного результата только [new]=101e4d44 и [new+4]=V. Нулевая инициализация остальных bytes здесь не реализована, не выводится из двух stores; это граница engine allocator. При allocationNULL native XOR EAX,EAX и MOV[EAX+4],ESI: это действительный незащищённый store по адресу4, не декомпиляторная глобальная переменная iRam00000004. Constructor/helper для базового класса здесь не вызывается.

Выбранные native slots: +2c→10110b20 Spawn, +30→1000df90, +38→10102b20, +3c→10102890, +40→1010e940, +d0→1000db80, +e4→1000e2b0, +e8→1000e2e0. Пакет не объявляет эти унаследованные методы новыми разобранными функциями. Concrete IsPlayer1000db80 имеет bytes33c0c3, возвращает0.

## 0x10115dd0 — trigger_booksimon_export

Именованный PE export trigger_booksimon, ordinal762: ровно5 native bytes E9 relative jump на factory10107e90. Сохранённый длинный C показывает развёрнутую фабрику, но не отдельную вторую реализацию.

Сохраняет cdecl аргумент entvars* и результат EAX фабрики. Сам не вызывает Spawn, не создаёт Book Simon и не меняет iuser1. Размер native тела10115dd0..10115dd4 установлен независимо от объёма Ghidra C; имя/ordinal/address подтверждены PE export directory, не предположены по строкам.

## 0x10110b20 — CTriggerBookSimon_Spawn

Spawn сначала вызывает inherited InitTrigger1010ba80, затем устанавливает Touch7c=1010ec60 и перелинковывает текущий origin через10119fe0(T,&V.origin). Никакого arm marker, нового Think/Use или spawnpoint lookup в этом теле нет.

thiscall ECX=T, noargs RET. InitTrigger сравнивает angles с writable shared vector10222f34..3c: при любом неравенстве/NaN вызывает SetMovedir10102b80, потом solid1, movetype0, SetModel(V.edict,S+V.model). CVarGetFloat(showtriggers) округляется float32; только ordered ±0 даёт effects|80. Ненулевой/NaN не снимает ранее установленный NODRAW. Это уже подтверждённый базовый contract server-changelevel-lifecycle, теперь привязан к конкретному trigger.

После InitTrigger заново читает V, вычисляет &V.origin, записывает Touch, затем PUSH origin/PUSH T/CALL10119fe0. Оба cdecl аргумента потеряны в сохранённом Spawn C. SetOrigin helper проверяет virtuald0; concrete slot здесь1000db80=0, поэтому player-only копии в T618/620 нет. Затем engine SetOrigin10222fb8 получает свежий V.edict и исходный origin pointer. Нет clamp позиции, trace, DropToFloor или локальной проверки результата callbacks. Остальные callback поля не очищаются.

## 0x1010ec60 — CTriggerBookSimon_PlayerTouch

Экспортированный PlayerTouch (ordinal225) срабатывает на nonNULL player-like toucher только при точном V.iuser1==1 и V.message!=0. Пытается создать monster_booksimon у разрешённой по message цели; затем активирует собственный target и помечает trigger к удалению даже при неудаче создания.

thiscall ECX=T, один stack CBaseEntity* toucher, RET4. Guard порядок: toucher!=NULL, toucher.virtuald0()!=0, свежий T.pev.iuser1==1, T.pev.message!=0. iuser1=2/−1 не подходят. Нет дополнительного alive/deadflag, master, classname, distance, multiplayer rules или boss-exists guard. Toucher после IsPlayer не используется и не становится activator выходных целей. При message string_t0 тело ничего не расходует и marker остаётся1; пустая строка по ненулевому string_t отличается от0.

FindEntityByTargetname-like10118590(NULL,S+message) — общий resolver из server-targets: он поддерживает special alias/group paths, затем fallback по targetname. Это не FindEntityByClassname(info_simon_spawnpoint), несмотря на текст предупреждения. Нет проверки класса возвращённого объекта, нет перечисления нескольких точек и случайного выбора внутри Touch. При результате nonNULL берёт один и тот же найденный V для origin+8 и angles+50, вызывает10017950("monster_booksimon",&origin,&angles,ownerNULL). Внешний Create может выполнить Spawn; результат EAX здесь вообще не проверяется. Ни frags, ни iuser2/4, ни targetname нового босса trigger дополнительно не копирует.

При resolverNULL вызывает AlertMessage(level4,"Sick Simon Spawn: no info_simon_spawnpoint on level"); строка без добавленного newline. После обоих путей продолжение одинаковое. Свежий V.target1cc!=0 → FireTargets10101ff0(S+target,activator=T,caller=T,useType3,value+0.0f). Это прямой FireTargets, не UseTargets с delay/killtarget: собственный m_flDelay здесь не читается. Возможные alias side effects относятся к закреплённому contract resolver/FireTargets.

После FireTargets (либо при target0) вызывает10119900(T), затем заново T.pev и записывает iuser1=0. Remove helper сначала может выполнить bossbar cleanup и10102c50, затем OR flags40000000 (FL_KILLME) и targetname=0. Это отметка на последующее удаление, не прямой engine free; запись iuser1 после helper соответствует native. В данном Touch нет очистки Touch7c/Use80/Think78 или удаления message. Поскольку arm очищается только после внешних resolver/Create/FireTargets/cleanup callbacks, раннего reentrancy latch нет. Повторный вложенный Touch до финальной записи потенциально видит1; достижимость такой рекурсии на штатной карте не проверялась.

Support Create10017950 переводит classname pointer в string_t вычитанием S, вызывает engine CreateNamedEntity, проверяет returned edict и EntOffsetOfPEntity; затем получает private без отдельного NULL guard, присваивает owner/origin/angles, DispatchSpawn100167d0 и возвращает private. NULL/error печатает "NULL Ent in Create!\n", возвращает0. Следовательно успешный return не доказывает полноценный boss encounter, а failed Create не предотвращает target firing/расход trigger на caller site.

Открытая граница: конкретные map значения message/target и спецалиасы; внешние writers iuser1; унаследованные KeyValue/save/restore именно в полном encounter; engine removal timing и callback reentrancy. Общий MonsterThink100c0430 уже имеет полный локальный contract в server-monster-initialization, а его Move100c0750 — в server-monster-movement: прежнее обозначение их целиком открытыми было устаревшей навигацией. Открыты raw pPlayer lifetime, остальные derived callbacks и save/load связи босса с wheelchair. Локальные Spawn/Touch/export/factory здесь закрыты без утверждения о полной реконструкции игры.
