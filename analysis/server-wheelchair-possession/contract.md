# CWheelchair: посадка, выход, торможение и отдельная смерть пассажира

Статический полный разбор семи тел pass35; оригинальная hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это поведенческие контракты по saved C и полным native ranges, не восстановленные исходники и не runtime/визуальный тест. Baseline 2202 REVIEW / 6453 pending; только семь перечисленных primary увеличивают счётчик. Связанные lifecycle-функции разобраны отдельно в [Wheelchair lifecycle](../server-wheelchair-lifecycle/contract.md).

## Обозначения и границы

M — CWheelchair private object, P — текущий указатель пассажира M+384, V — соответствующие entvars по object+4; G — указатель10223188, G.time=float+0. Все смещения hex. M384 — сырой private pointer; P390 — отдельный EHANDLE m_pWheelchair, подтверждённый PLAYER descriptor. После внешних вызовов native часто заново читает M384/V; это не единый сохранённый P. Там, где первоначальная проверка прошла, повторных защит от NULL/reentrancy нет.

RTTI .?AVCWheelchair@@: vtable101a7fdc, COL101f9100, 145 последовательных code slots до240; следующий244 содержит COL101f915c. Native slots64=TakeDamage10086eb0,6c=Killed10086850. M368 называется m_bDead в собственной save table102130e0: FIELD_BOOLEAN type12 имеет сериализуемую ширину4, но здесь проверки и запись только BYTE. M36c..378 — wheelchairtime1..4 FIELD_TIME; M350 — MONSTER m_iClass. M37c/M380 остаются числовыми полями без доказанного имени. Собственная таблица не перечисляет M384; это не утверждение об отсутствии всех возможных механизмов восстановления связи.

ENTVARS подтверждает origin08,velocity20,angles50,avelocity5c,v_angle74,fixanglea0,body114 (skin110),sequence12c,frame134,health164,frags168,iuser1=248,iuser2=24c,fuser1..4=258..264. PLAYER: m_iHideHUD2500, m_iDualWeaponLeftAmmo5dc, RightAmmo5e0, m_iDeathBits5b4. Имена P1f24/P1f28/P1ef8 здесь не выдумываются: deadline/latch/marker — только поведенческие обозначения.

Engine bindings получены из initializer100b4aa0 (144 DWORD от10222f48) и eiface.h. SetPhysicsKeyValue=10223128; строки chr,1,2 — physics key/value, не model/userinfo. DropToFloor=10222fb0; MakeVectors=10222f94. IndexOfEdict=10223064 отличается от EntOffsetOfPEntity=10223060. Имена сообщений берутся из закреплённого регистратора: Wheelchair ID-global10226670, VGUIMenu10226580; это переменные ID, не wire ID числа. MessageBegin всегда передаёт здесь MSG_ONE=1, origin=NULL и текущий P.edict; затем указанные payload и MessageEnd.

Планирование различается: virtual8=1000e1f0 передаёт (delay,0) в virtual4=10017110, который прибавляет delay к G.time либо V.ltime для movetype7 и выбирает обычный/внутренний scheduler. Virtual10=1000d3b0 передаёт (absoluteTime,0) в virtualc=100171b0: время не прибавляется повторно. В простом пути записываются V.nextthink и M58/M5c; сложный путь пишет M58 и вызывает10018090/100c4880. Embark использует второй вариант; Disembark и player death think — первый. Shared vector10222f34..3c — изменяемый BSS; его runtime нулевое значение не доказано и не подменяется литералом(0,0,0).

## 0x10086370 CWheelchair_Embark

Посадка связывает пассажира EHANDLE, переносит здоровье, выдаёт четыре Browning и переводит коляску на MonsterThink с абсолютным сроком.

ABI: ECX=M, без stack arguments, RET. Единственный ранний guard — M384==NULL. По порядку вызываются на заново прочитанном P:100dd990(1,1),100f0ba0(0),100f2e10(0); затем P5dc=P5e0=-2. Первый helper очищает inventory slots1..3 либо1..6 в зависимости от P1e9c; второй удаляет inventory/ammo/HUD по своему контракту, третий сбрасывает dual viewmodel. Это не один атомарный reset и не обещание сохранения прежнего оружия.

Четыре отдельные CVarGetFloat: cof_wheelchair_maxspeed→V258, cof_wheelchair_maxturnspeed→V25c, cof_wheelchair_speedreduction→V260, cof_wheelchair_turnspeed→V264. Каждый ST0 округляется FSTP в float32 свежего V. Нет clamp/default/error branch. M80=10087640 WheelchairUse; затем10118460(NULL,"wheelchair_hide_spot") ищет classname через10118480/FindEntityByString, пропуская entries без private data, пока engine edict и EntOffsetOfPEntity ненулевые. Полученный private pointer сохраняется до отправки Wheelchair сообщения.

Сначала Wheelchair payload SHORT IndexOfEdict(M.edict), BYTE0. Если сохранённый hide pointer ненулевой,10119fe0(currentP,&hide.V.origin) вызывает SetOrigin; его предварительная копия в P618 зависит от virtuald0. Затем10017740(ECX=&currentP390,arg=M) устанавливает edict/serial EHANDLE. Chair V.health копирует текущий P.V.health бит-в-бит. SetPhysicsKeyValue(currentP.edict,"chr","1"). Нет поиска безопасного места посадки и нет проверки сохранённого hide pointer после message callbacks.

10119c00(P,&blackRGB,1.0f,0.0f,255,0) подготавливает ScreenFade: localRGB три нуля; отправляющий helper отдельно проверяет P!=NULL и virtuald4()!=0. Далее DWORD10226480=1 и BYTEcurrentP1ef8=1, после чего ровно четыре отдельных100e0a80(currentP,"weapon_browning_wheelchair",0,0), с повторным чтением M384 перед каждым. Затем10226480=0 без восстановления прежнего значения. Не сворачивать это в одну выдачу, не обещать четыре успешных предмета: результат каждого GiveNamedItem не проверяется. Marker1ef8 не восстанавливается после каждой выдачи; downstream100e4360 может его очистить при отправке inventory HUD.

В конце M78=10001160 CallMonsterThink (native tail dispatch virtual134; у CWheelchair он100c0430). Через virtual10 назначается f32(double(M58)+double(0.1)), где M58 читается после выдачи оружия; это НЕ now+0.1 и НЕ relative delay. Нет проверки M368/alive, восстановления управления, обнуления M37c/M380 или гарантии последующей WheelchairThink в этом теле. Control-disable выполняет caller WheelchairUse; прямой Embark его не делает.


## 0x10086200 CWheelchair_Disembark

Выход разрешён только при пассажире и незапертой смерти; отправляет detach, переносит игрока над коляской и очищает обе стороны связи.

ABI ECX=M, noargs RET. Если M384==NULL либо BYTE M368!=0, тело ничего не делает, даже не планирует think. Иначе первым отправляет Wheelchair SHORT-1,BYTE0. Потом chair V.velocity и, после свежего V, V.avelocity копируют shared vector10222f34..3c (XY MOVQ, Z DWORD). Это угловая скорость5c, не v_angle74, и не доказанное присваивание literalzero.

10086c10(M,"idle"), затем V.body=1,100deff0(currentP,1),P2500&=~8. EnableControl убирает V.flags1000; если BYTEP1ed0 был ненулевой, также очищает его и P1ecc; при нулевом latch P1ecc не меняется. P.origin получает chair.origin целиком и затем P.origin.z=f32(P.origin.z+36.0). P.angles копирует chair.angles; P.fixangle=1. В этой ветке нет SetOrigin, traces, проверки свободного пространства или новой установки P.velocity.

10017740(ECX=&currentP390,argNULL) очищает оба DWORD EHANDLE. Затем M384=0,M37c=0; M380 здесь не очищается. M80=WheelchairUse10087640,M78=WheelchairThink10087370,virtual8(+0). После scheduler callback заново читается V и V.iuser1=0. Dead latch M368 не сбрасывается, physics key chr здесь не возвращается к0, оружие не восстанавливается. Указатель vtable для планирования загружен перед записью callback полей, но внешнего вызова между ними нет.


## 0x10087640 CWheelchair_WheelchairUse

Use принимает только ненулевого player-like activator при свободной коляске, отключает его управление и вызывает Embark; toggle-выхода нет.

Native __thiscall: ECX=M; stack activator,caller,useType,floatValue; RET16. Только activator используется. Сначала activator!=NULL, затем activator.virtuald0()!=0, затем текущее M384==0. Caller/useType/value игнорируются; нет проверки здоровья, дистанции, M368 или команды USE_OFF.

M37c=0,M380=0;100125e0(activator.V)→M384. Это resolver/factory private player, не простой cast: возвращает существующий edict.private, либо выделяет281c и ставит Player vtable101a4da8. Allocation-failure path самого helper небезопасен. Use не проверяет результат повторно:100deff0(result,0), затем Embark(M). DisableControl ставит V.flags1000 и копирует shared vector в P.velocity; сохраняется условное снятие falling freeze. Нет второй occupancy проверки после callbacks, нет вызова Disembark и нет определённого bool return — оставшийся EAX не контракт результата.


## 0x10086eb0 CWheelchair_TakeDamage

Урон пассажиру синхронизируется с коляской; предсмертный порог перехватывается до base damage и запускает отдельную смерть с HP игрока=1.

ABI ECX=M; stack inflictor entvars*,attacker entvars*,float damage,bits; RET16, EAX возвращает результат base1008bc50 либо0. Если BYTE M368!=0: немедленный0. Сохраняет исходное D и H=chair.V.health. Ordered D>=H (COMISS/JB) заменяет effectiveD на+0 и пишет stack argument; отдельный COMISS/SETAE сохраняет тот же ordered lethal bool в BL до любого base callback. NaN не считается lethal и не обнуляется. Если effectiveD не orderedzero (включая NaN), вызывает1008bc50(M,исходные inflictor/attacker,effectiveD,неизменённые bits), сохраняет EAX; иначе base пропущен.

После base fresh M384: при пассажире и nonlethal копирует текущий chair.health в текущий player.health, затем common pain; при lethal пишет player.health=1.0. При отсутствии пассажира lethal всё равно повторно проверяет M384 перед death branch, а nonlethal идёт в common pain. Common pain вызывает100e9eb0 только если currentP!=NULL и effectiveD ненулевой/NaN. Base результат не определяет синхронизацию или pain. H/lethal не пересчитываются после base; negative damage, zero/negative health и NaN не нормализуются. При отсутствии пассажира finite lethal damage подавляется, death latch не ставится.

Lethal branch с пассажиром: SetPhysicsKeyValue(P.edict,"chr","2"); freshP.virtual22c() (concrete Player100ddc60 death vocal); freshP.virtual8(+0) ДО назначения Think. Затем freshP78=100f9ae0, freshP1f24=f32(freshG.time+2.0f), BYTEfreshP1f28=0; chairV.iuser2=1; BYTEM368=1; DWORDM350=7 (native descriptor m_iClass). External physics/vocal/scheduler callbacks происходят до установки M368: ранней reentrancy защиты нет.

Далее в точном порядке currentP100dd990(1,1),currentP100f0ba0(0),currentP100f2e10(0),P5dc=P5e0=-2; Wheelchair SHORT IndexOfEdict(currentchair.edict),BYTE1; MessageEnd; return сохранённого base result. При обычном конечном lethal base уже пропущен, поэтому result0. Не выполняет обычный PlayerKilled, Disembark, очистку EHANDLE или рестарт. Chair.health lethal ветка сама не уменьшает; player.health остаётся1 до возможных downstream callbacks. Отдельный CWheelchair Killed — пустой RET8. Вывод о неизменённом chair HP относится к собственным записям этого тела; внешние callbacks не считаются чистыми.

Base1008bc50 сохраняет исходные damage type bits и может менять health, condition bits, scheduler, вызывать virtual callbacks и Killed при своей отдельной проверке; здесь его не заменяют простой subtraction. Срабатывание специальной death branch определяется исходным D/H, а не итоговым здоровьем base. Pain/death vocal helpers выбирают sound по waterlevel, rules и персонажу; никакой новый звук или иной damage type сюда не добавляется.


## 0x100f9ae0 CBasePlayer_WheelchairPlayerDeathThink

После строгого срока и только в single-player однократно отправляет VGUIMenu35 с death-bit флагом; планирование продолжается на каждом вызове.

ECX=P,noargs RET. Проверки в порядке: ordered G.time>P1f24 (COMISS/JBE, равенство и NaN пропускаются); BYTEP1f28==0; rules10222ee4!=NULL; rules.virtual20()==0. Для закреплённых concrete SP/MP implementations возвраты0/1 соответственно; произвольные rules overrides остаются виртуальной границей. Нет проверок HP/deadflag/присутствия коляски.

До MessageBegin ставит BYTEP1f28=1. VGUIMenu: MSG_ONE,currentP.edict, payload BYTE0x23 (=35), затем BYTE((fresh BYTEP5b4&0x10)!=0), MessageEnd. Следовательно при повторном входе между message callbacks latch уже установлен; deathbits читаются после первого WriteByte, не заранее. Само значение35 не доказывает конкретный текст/действие клиентского окна.

На всех путях, включая ещё не наступивший срок, latch!=0, NULLrules и multiplayer, fresh P.virtual8(+0). Think pointer не очищается, deadline не сдвигается; load/restart/respawn напрямую не вызываются. Relative scheduler с delay0 не эквивалентен записи nextthink=literal0. Сеть и клиентский обработчик меню — отдельная граница, не обещание автоматического рестарта.


## 0x10087370 CWheelchair_WheelchairThink

Think синхронизирует здоровье, опускает коляску на пол и по двум независимым срокам уменьшает скорости/возвращает idle; новый nextthink сам не назначает.

ECX=M,noargs RET. При currentP!=NULL копирует P.health в chair.health raw. Всегда DropToFloor(chair.edict), результат игнорируется. Первый gate ordered freshG.time>M370; equality/NaN пропускает. Если открыт:10119320(&freshV.angles) напрямую MakeVectors без отрицания pitch. Затем три компонента velocity умножаются на V260=float reduction, с float32 MULSS; после свежего V и повторного чтения reduction аналогично все три компонента avelocity5c..64. XY записываются MOVQ, Z отдельно. Это не только горизонтальная/угловая yaw скорость и не frame-time friction.

После уменьшения берёт свежий V и длину velocity: s=f32(f32(f32(x*x)+f32(y*y))+f32(z*z)), sqrt выполняется double и округляется в float32 L. При ordered отрицательном double s вызывается libm1016be90, иначе SQRTSD (включая unordered). Cap=V258 читается после sqrt. Только ordered L>cap приводит к нормализации: ordered L==0 даёт unit(0,0,1), иначе inv=f32(1/L) и unit_i=f32(component_i*inv); итог f32(unit_i*cap). Native сохраняет исходный x до sqrt, y/z читает из того же cached V после; при выполненном clamp заново читает V.

Аналогично для avelocity, cap=V25c: float32 сумма x²+y²+z² → double sqrt → float32 L; сохранён z, x/y повторно читаются из cached V. Negative cap не исправляется: даже L=0 может пройти L>cap и дать(0,0,cap). Unordered L/cap не проходит clamp. Нет проверки конечности и нет floor cap0. Первый timeout затем M370=f32(double(freshG.time)+double(0.1)), ровно один шаг за вызов без catch-up; interval сложение double, в отличие от lethal deadline +2.0 через ADDSS.

Второй независимый gate ordered freshG.time>M374. Lookup1000e9b0(M,"idle") возвращает полный EAX; если он отличается от freshV.sequence, вызывается10086c10(M,"idle"), затем freshV.iuser1=0 и freshV.frags=raw0. Если sequence уже совпал — оба поля остаются. M374 это тело не обновляет; sequence helper также не пишет M374. Lookup NULLmodel возвращает0, отсутствие имени при ненулевом model даёт-1. SetSequence helper при result>=0 сбрасывает frame только для другого sequence либо Mfc==0, назначает sequence и ResetSequenceInfo; при result<0 выдаёт AlertMessage2 с исходной строкой "%s has no sequence named:%f\n" и name pointer, затем sequence=0 без ResetSequenceInfo. Неверный формат %f не исправляется.

Think не прибавляет driving impulse, не читает buttons, не меняет physics key и не планирует новый nextthink. Уменьшение скоростей действует и без пассажира, без проверки M368; CallMonsterThink/MonsterThink/другие callers определяют фактическую частоту. V264 turn speed загружен Embark, но здесь не используется; steering/input остаются в других телах, не объявленных завершёнными этим пакетом.


## 0x10086850 CWheelchair_Killed_NoOp

Concrete virtual Killed у коляски — пустой RET8; специальная смерть пассажира реализована в TakeDamage.

CWheelchair RTTI vtable+6c указывает10086850. Полное native тело — C2 08 00. ECX и два stack arguments (attacker/gib selector по вызывающему базовому ABI) не читаются. Ни памяти, ни EAX, ни arithmetic flags не меняет, вызовов нет. Saved Ghidra void(void) потерял два очищаемых аргумента. Нельзя приписывать возврат false/true, generic monster death, звук, stats, распад, очистку occupant или постановку m_bDead. Восстановление этого слота должно сохранить no-op, а не подставлять базовый Killed.

## Воспроизводимость и оставшиеся границы

capture.py закрепляет полные saved C/native ranges, PE bytes, RTTI, descriptors, literals, exports и API headers. verify.py независимо разбирает PE через struct, проверяет byte-contiguous ranges, raw reads, fields/vtables/exports, cards и critical instruction anchors. Initial pending blocks сохраняются при replay, поэтому интеграция каталога не ломает воспроизводимость. Source/ASM helper capture не увеличивает число REVIEW. Старые contract/notes не изменялись.

Эти семь тел закрыты полностью в указанном бинарнике. Factory/Spawn/Precache/Save/Restore/Classify — соседний lifecycle пакет. Фактическое управление направлением, другие animation/task callbacks, клиентский Wheelchair/VGUIMenu consumer и возможные внешние callers остаются отдельными задачами; этот документ не объявляет всю механику коляски законченной. LE32 data refs и lexical saved-C references — навигация, не полный dynamic call graph. Никаких изменений игры, ресурсов, запуска DLL, коммитов либо действий с кредитами.
