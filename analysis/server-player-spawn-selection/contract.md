# Server player spawn selection and cooperative control — PASS176

Static reverse of the pinned original hl.dll; no target execution, source reconstruction or runtime parity claim. `capture.py` extracts native bytes without loading the DLL; `verify.py` uses a separate PE section mapper. Fifteen primary bodies, six complete support bodies and one bounded world-reset window are retained. Historical contracts remain snapshots. Names below are semantic proposals except PE exports / RTTI class names.

Notation: P/E/T are private objects, V=object+4 entvars pointer; edict=V+20c, private=edict+7c, embedded entvars=edict+80. Native save descriptors bind origin+8, angles+50, v_angle+74, fixangle+a0, solid+10c, effects+118, spawnflags+1a4, netname+1d4, message+1d8, iuser1+248. G=DWORD10223188: startspot+10, maxClients+90, string base+98, corroborated by the 32-bit SDK layout. Rules=DWORD10222ee4; the selector calls native slots20/2c/24, here described by their multiplayer/cooperative/deathmatch roles. These are native offsets, not a claim that the unmodified SDK vtable is layout-identical. Cache10226714 stores a private spawn pointer, not an edict or index.

Priority map: multiplayer numbered CoF spawn → cooperative generic branch OR deathmatch branch → startspot / info_player_start → generic diagnostic and world edict. Numbered CoF success bypasses cache update and final edict validation. Generic success updates the cache. Controller Use connects to numbered spawns through iuser1 and classname, not a player ID field in the spawn object.

## 0x100df180 — EntSelectSpawnPoint_NumberedCoopThenRules

Выбор точки появления P: сначала индивидуальные cof_coop_spawn1..4 в multiplayer, затем общий coop/deathmatch путь и fallback по startspot/info_player_start. Возвращает edict; особые CoF-точки обходят общий cache/validation, а deathmatch после полного обхода может нанести соседним игрокам 300 урона и всё равно выбрать занятую точку.

ABI cdecl(P), plain RET; P/V обязательны. Сохраняет исходный P.edict до вызовов rules. При rulesNULL сразу fallback. При rules.virtual20()!=0 перебирает signed indices1..G.maxClients, перечитывая верхнюю границу; 10119680(index) должен вернуть ровно P. Индексы1..4 dispatch через DWORD table100df67c →100df208/249/299/2e6. Для соответствующего classname перебирает 10118460(previous,name), начальные курсорыNULL, до первого V.iuser1==0 (полный DWORD). Возвращает его V.edict напрямую: нет отдельной проверки offset/NULL, origin, state, occupancy, нет записи10226714 или резервирования точки. При отсутствии разрешённой точки продолжается обход client indices; index>4 не имеет специальной ветви. 10119680 проверяет index>0 && index<=maxClients, edict!=NULL, edict.free DWORD==0, возвращает private+7c без IsPlayer.

После numbered-пути rules перечитывается. При virtual2c()!=0 ищет info_player_coop после cache10226714; кандидат должен иметь private!=NULL, edict!=NULL, engine EntOffsetOfPEntity(edict)!=0. При неудаче ищет info_player_start после заново прочитанного того же cache, с теми же проверками; затем общий fallback. В этой ветви нет проверки master, сферы занятости или нулевой позиции. Среди named PE exports именно этого DLL нет info_player_coop; это не доказывает невозможность такого classname во время игры.

При virtual2c()==0 перечитывает rules; для ненулевого rules.virtual24()!=0 deathmatch начинает с cache и вызывает RandomLong(1,5), столько раз продвигая 10118460(cursor,"info_player_deathmatch"). Нулевой результат между шагами не прерывает цикл. Если полученный private/edict/offset невалиден, делает ещё один lookup с текущим курсором; результат становится anchor. Далее do-loop: ненулевой кандидат →100e4ef0(P,candidate), требующий native state2 и отсутствие другого IsPlayer private в сфере128 (подробности PASS175). При успехе проверяет origin x/y/z; любая компонента, не равная нулю, принимает кандидата. Native UCOMISS/LAHF/TEST AH,44h/JP принимает также unordered NaN: 00 и44 имеют чётную parity; 40 (равенство, включая −0) нечётную. Нельзя заменить это ordered-nonzero predicate. Иначе следующий classname; остановка при равенстве private anchor. NULL не является самостоятельным выходом, следующий поиск сNULL может начать обход заново; отдельного лимита итераций нет.

После полного цикла невалидный anchor ведёт в fallback. Для валидного anchor перебирает 101186b0(previous,&candidate.V.origin,128.0f). Для каждого IsPlayer!=0 с edict, отличным от исходного P.edict, дважды получает world edict через PEntityOfEntIndex(0), переводит каждый ненулевой в entvars+80, иначеNULL. Вызывает target.virtual64(secondWorldEntvars,firstWorldEntvars,300.0f,0). Нет фильтров alive/health/team/visibility; 300 урона не гарантируют смерть. После обхода выбирает этот anchor без повторной проверки master, origin или занятости. Сфера каждый раз получает свежий candidate.V.origin; sphere helper не пропускает сущность с NULL private, такой результат заканчивает обход.

Fallback: G.startspot!=0 и строка непустая →10118590(NULL,resolvedStartspot), то есть targetname/alias helper из server-targets. Отсутствие результата сразу error, без дополнительного info_player_start. Непустой private проходит preliminary edict/offset check, но даже отрицательный результат этого check всё равно попадает на final recheck. Для startspot0/empty →первый info_player_start отNULL; отсутствие →error. Есть лишний preliminary EntOffset call, результат которого здесь не используется. Final100df641 требует fresh edict!=NULL и EntOffset!=0, пишет cache=private, возвращает свежий V.edict. Error100df42f вызывает AlertMessage(4,"PutClientInServer: no info_player_start on level"), затем возвращает PEntityOfEntIndex(0), не очищая cache. Это world fallback, не гарантированный NULL.

Cache — BSS DWORD; bounded native10120f30 в большом10120eb0 явно пишет0. Поиск прямых текстовых ссылок в сохранённом server C обнаружил selector и10120eb0; косвенные записи/lifetime этим не закрыты. Никакого перемещения самого P, настройки velocity или HP в этом selector нет; действия выполняют callers позже.

## 0x100a4d80 — CCoFSpawnPointOnOff_Use_CopyStateAndOptionalRelocate

Контроллер cof_spawnpointonoff находит первую цель по message, копирует ей iuser1 и при spawnflags&1 переносит соответствующего игрока1..4 к cof_coop_spawnN. Порядок: state copy →flag →classname →player →origin →angles →fixangle; это не toggle по useType.

Thiscall E, RET10h; четыре аргумента Use не читаются. V.message offset0 →выход; иначе10118590(NULL,G.stringbase+message), NULL →выход. Найденному T записывает T.V.iuser1=E.V.iuser1 полным DWORD до любых classname/flag checks. Если у контроллера spawnflags&1==0, на этом конец. Иначе четыре независимых case-sensitive сравнения с cof_coop_spawn1..4, каждое заново читает T.edict, embedded entvars.classname, stringbase. Преобразование NULL edict в0 не защищает последующее чтение classname поNULL. Тип цели для самой записи iuser1 не проверяется.

Для совпавшего N вызывает10119680(N), требует private!=NULL и virtuald0 IsPlayer()!=0; не проверяет rules, alive, destination iuser1 или occupancy. 10119fe0(P,&T.V.origin) повторно вызывает IsPlayer, приtrue копирует origin в P+618/+61c/+620, затем engineSetOrigin(P.edict,origin). После callback свежие T.V/P.V используются для копирования angles+50/+54/+58; свежему P.V.fixangle=1. v_angle, velocity здесь не меняются. Перенос возможен и когда state copy только что отключил точку (iuser1!=0).

После переноса не возвращается сразу: следующие classname comparisons ещё выполняются. При изменении classname внешним callback может сработать и последующая ветвь. Удерживаемый T private не перевалидируется после callbacks. Диспетчеризация именно vtable101c9bc8+e8; RTTI CCoFSpawnPointOnOff→CPointEntity→CBaseEntity.

## 0x1008f920 — CCoFCoopSpawn_EntvarsFactory

Фабрика CCoFCoopSpawn для всех четырёх numbered spawn exports: private allocation DC байт, vptr101c9d28, привязка pev+4; Spawn отдельно.

cdecl(entvars), plainRET. ПриNULL input пытается engineCreateEntity10222f9c и приуспехе использует edict+80; failure оставляетNULL, после чего читаетNULL+20c. Если содержащий edict ненулевой и private+7c уже есть, возвращает его без typecheck/reinit. Иначе PvAllocEntPrivateData10223044(edict,DC), затем vptr и pev. При allocationNULL native XOR EAX,EAX/MOV[EAX+4],ESI реально пишет поNULL+4 — нельзя переносить псевдокодный iRam00000004 в нормальную глобальную переменную. В теле нет отдельного zero-fill, конструкторных side effects или вызоваSpawn. RTTI CCoFCoopSpawn→CPointEntity→CBaseEntity.

## 0x10090280 — CCoFSpawnPointOnOff_EntvarsFactory

Фабрика контроллера cof_spawnpointonoff: DC байт и vptr101c9bc8; существующий private возвращается без проверки класса.

ABI и ветви как1008f920: NULL entvars→CreateEntity→embedded entvars; existing private shortcut; PvAllocEntPrivateData; vptr/pev assignment; при CreateEntity failure незащищённое чтениеNULL+20c, при allocation failure записьNULL+4. Не вызывает Spawn или Use. RTTI CCoFSpawnPointOnOff→CPointEntity→CBaseEntity; native Spawn slot2c=1009d3e0 и Use e8=100a4d80 связывают фабрику с настройкой/переносом.

## 0x101019d0 — CBaseDMStart_EntvarsFactory

Фабрика info_player_deathmatch: DC байт и vptr101df30c, RTTI CBaseDMStart→CPointEntity→CBaseEntity. Связывает точку с master state getter10102290.

cdecl(entvars), plainRET, тот же native factory pattern, включая existing-private unchecked return и NULL failure dereferences, что1008f920. Spawn slot2c=10102c40 унаследован от CPointEntity; KeyValue slot34=10102350; state slot58=10102290. Не вызывает Spawn/master lookup сама. Общие Save38=10018000, Restore3c=10017f30 не означают, что весь save/restore lifetime разобран этим пакетом.

## 0x1009ca80 — CCoFCoopSpawn_Spawn_HiddenPoint

Spawn индивидуальной CoF-точки: SetOrigin через10119fe0, solid=0, effects=80h полной записью, v_angle из общего вектора10222f34..3c.

Thiscall E, plainRET, vtable101c9d28+2c. Сначала helper(E,&E.V.origin), затем свежие V для solid/effects/v_angle; это замена effects, не OR. Вектор находится в zero-filled virtual section tail PE: начальные байты нулевые по loader contract, runtime неизменность не доказана. Собственного сброса iuser1, модели, movetype, health или callback installation нет. Не путать v_angle+74 с angles+50, которые читает контроллер при переносе.

## 0x1009d3e0 — CCoFSpawnPointOnOff_Spawn_HiddenController

Spawn контроллера выполняет ту же последовательность SetOrigin/solid0/effects80/v_angle, что numbered CoF spawn; значение iuser1 сохраняет для будущего Use.

Thiscall E, plainRET, vtable101c9bc8+2c. 10119fe0(E,&V.origin), свежий solid10c=0, effects118=80, v_angle74..7c из shared10222f34..3c. Не обнуляет message, iuser1, spawnflags и не устанавливает отдельный Use pointer: override уже находится в vtable+e8. Это отдельное native тело, не alias1009ca80.

## 0x10102290 — CBaseDMStart_GetState_FromMaster

Возвращает полный EAX2 при разрешающем master predicate и EAX0 при запрещающем; это GetState для проверки допустимости deathmatch-точки, не byte-only return.

Thiscall E с context stackarg, RET4. Передаёт10119060(E.V.netname,context), cdecl cleanup8; NEG EAX/SBB EAX,EAX/AND EAX,2 нормализует любой ненулевой результат в2. Native slot101df30c+58 подтверждает dispatch из100e4ef0. Support10102350 сравнивает KeyValue key с точным "master", AllocString(value) пишет netname1d4, handled=1; неизвестный key передаётся1000dba0. Семантика empty/missing/inverted master принадлежит уже разобранному10119060 в server-targets; эта обёртка её не переопределяет.

## 0x100aa1d0 — Export_cof_coop_spawn1

PE export cof_coop_spawn1 ordinal423 — пятибайтовый E9 tail-jump на1008f920 CCoFCoopSpawn factory.

Передаёт исходный entvars и ABI фабрике без дополнительного stack frame или Spawn. Номер1 задаётся classname, читаемым selector/controller, не отдельным полем/конструктором. Развёрнутое C-представление фабрики не означает наличие второго тела здесь; native body ровно5 байт.

## 0x100aa1e0 — Export_cof_coop_spawn2

PE export cof_coop_spawn2 ordinal424 — E9 tail-jump1008f920, тот же CCoFCoopSpawn и DC private allocation.

Ровно5 native bytes, без собственного Spawn/state init. Номер2 различается строкой classname и dispatch для client index2. Factory failure/existing-private поведение наследуется1008f920; расширенный псевдокод не отдельная реализация.

## 0x100aa1f0 — Export_cof_coop_spawn3

PE export cof_coop_spawn3 ordinal425 — E9 tail-jump1008f920, общий тип CCoFCoopSpawn.

Ровно5 bytes, тот же entvars аргумент и factory ABI, без собственного player binding/state reset/Spawn. Соответствие игроку3 реализуют selector100df180 и controller100a4d80 по classname.

## 0x100aa200 — Export_cof_coop_spawn4

PE export cof_coop_spawn4 ordinal426 — E9 tail-jump1008f920, общий DC factory и vptr101c9d28.

Ровно5 bytes; не отдельная spawn-функция для четвёртого игрока. Специальный ранний возврат четвёртой ветви находится в selector100df44e; фабрика здесь не проверяет index/maxClients и не включает точку.

## 0x100aa540 — Export_cof_spawnpointonoff

PE export cof_spawnpointonoff ordinal498 — E9 tail-jump10090280 CCoFSpawnPointOnOff factory.

Ровно5 bytes. Экспорт создаёт/получает private и не выполняет действие контроллера; последующее Use идёт через vtable+e8→100a4d80, Spawn через+2c→1009d3e0.

## 0x10102fb0 — Export_info_player_deathmatch

PE export info_player_deathmatch ordinal629 — E9 tail-jump101019d0 CBaseDMStart factory.

Ровно5 bytes, исходный entvars передаётся без изменения. Нативный тип имеет master KeyValue10102350 и state10102290; сам экспорт не выбирает кандидата, не проверяет занятость и не наносит урон.

## 0x10102fc0 — Export_info_player_start

PE export info_player_start ordinal630 — E9 tail-jump10047fd0 CPointEntity factory, не CBaseDMStart.

Ровно5 bytes. Полное support-тело10047fd0 подтверждает DC allocation/vptr101a249c/pev и тот же unchecked-existing-private/NULL failure pattern. CPointEntity vtable не содержит DM override master KeyValue/state: slot34=1000dba0,58=1000d9d0; общий Spawn slot2c=10102c40. Не добавлять сюда master gating из deathmatch при восстановлении.

# Remaining boundaries

The selector/control bodies and listed exports/factories are statically covered. Caller-side placement, player lifecycle, all rules predicates, alias/master lifetime, cache indirect writes, and save/load or multiplayer runtime equivalence remain separate work. The bounded10120eb0 reset does not mark its full body reviewed. No game files were changed; no target process was started.
