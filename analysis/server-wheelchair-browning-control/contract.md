# PASS220 — управление Browning: команды → координаты → выстрел / reload → redeploy

Статический анализ оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Одна новая полная карточка10018440; шесть полных support bodies; два ограниченных диапазона существующих больших функций. Полный dispatcher10018d60 и PrimaryAttack10026180 заново полностью разобранными не объявляются. Сохранены9 C-файлов как исходные ссылки; семь полных ASM плюс два bounded. Старая документация закреплена hashes и не переписана. Здесь уточняются связи, поэтому рост счётчика мал и не измеряет объём нового понимания.

## 0x10018440 — CBasePlayerWeapon_CreateOrReusePrivateEntity

cdecl(pev), plain RET, полный92-байтный диапазон10018440..1001849b. При pev==NULL engine CreateEntity; при успехе V=edict+80. Если V.edict20c существует и edict.private7c ненулевой, вернуть private в EAX без смены vtable, проверки класса/размера, Spawn или инициализации. Иначе PvAllocEntPrivateData(V.edict,1f8), затем vptr101a7804 и private+4=V. RTTI .?AVCBasePlayerWeapon@@, COL101f8eb0,type1021c98c. CreateEntity failure оставляет NULL V с дальнейшим чтением20c; allocation NULL ведёт к [0+4]=V. Это ensure-private factory, не проверяемое приведение указателя к оружию.

Связь с Browning: три client command ветки сначала проверяют activeItem.id168==20, вызывают эту base factory и требуют ненулевой результат. Затем повторно берут activeItem.pev и вызывают10018500, у которого allocation size218/vptrCBrowningWheelchair, но reuse также не проверяет runtime type. Следовательно, исходная логика полагается на согласованность activeItem/id/private. Успешный10018440 сам по себе не доказывает, что указатель имеет дополнительный Browning range1f8..217. Не исправлять эти условия в описании под безопасный dynamic_cast. Статический producer/consumer bridge в следующих разделах уточняет значение200/20c и порядок1f8/1f0, не доказывая полноту всех алиасных writers во всём бинарнике.

# Граница анализа и входные условия

Native bounded dispatcher1001ab68..1001aea0 находится внутри10018d60. Входные EDI=command и EBX=pev опираются на прежний общий dispatcher C/контракт; локально каждое имя сравнивается1000aba0. Его полный support body возвращает EAX1 при побайтовом case-sensitive равенстве двух NUL-строк, EAX0 при первом различии. Нулевая проверка означает «команда не совпала», это не strcmp==0. Общий отказ1001cc40 за пределами bounded диапазона; не приписывать ему дополнительных действий здесь. На успехе каждой ветки свой cookie check и RET. Ограничения общей авторизации/состояния до входа сюда этим пакетом не устанавливаются.

Обозначения: P=player factory100125e0(pev); active=P+252c; W=результат base factory10018440(active.pev), B=результат Browning factory10018500(свежий active.pev). Поля и pointers перечитываются после вызовов. Это важно при повторных lookup/engine callbacks; здесь нет единой закреплённой ссылки на active на все записи.

# wheelchairendvec — точка назначения

Literal101a8a68. Диапазон1001ab68..1001ac69: после совпадения имени P должен быть ненулевым; active!=NULL; DWORD active+168==20;10018440(active.pev)!=NULL. Нет локального test busy100e4ed0, readiness timer, wheelchair EHANDLE, alive или ammo для этой команды.

Затем последовательно Cmd_Argv(1)→atoi1016b55e, Cmd_Argv(2)→atoi, Cmd_Argv(3)→atoi. Три signed integer результата сохраняются, все parsing calls происходят до stores. Для каждого компонента заново взять P.active.pev и вызвать10018500; MOVD/CVTDQ2PS округляет signed int к float32, MOVSS записывает B+20c,210,214 соответственно1001ac14/31/51. Между writes active перечитывается; нет повторных id/NULL проверок результата Browning factory.

Никакого локального Cmd_Argc/minimum count, atof, clamp, world bounds, нормализации или преобразования системы координат. Семантика malformed/overflow текста — внешняя CRT atoi dependency, не новая спецификация parser в этом пакете. При больших целых float32 теряет младшие разряды согласно conversion mode; дробные текстовые координаты не проходят как float напрямую. Команда сама не стреляет и не вызывает virtual1a4. Native descriptor PASS219 называет это m_vEndVector/typeVECTOR7.

# wheelchairfire1 — начало выстрела и отдельные gates

Literal101a8a7c. Диапазон1001ac6a..1001ae21: P/active/id20/base factory gates, затем100e4ed0(P)==0. После него W.virtual1d0(), результат передаётся третьимDWORD в1011bfc0(W.nextPrimary1cc,current G.time,result). Полный native1011bfc0 читает **только первые два** float stack аргумента, COMISS(now,deadline)/SETAE даёт fullEAX1 только при ordered now>=deadline; unordered отклоняется. Результат virtual predicate не используется helper для решения, но сам вызов сохраняется.

Если ready: W.fireOnEmpty1b8=1 при (clip1e4==0 и registry[id].field0!=0) ИЛИ (registry[id].maxClip==−1 и P.reserve[W.virtual168()]==0). Registry stride2c, bases10231890 и102318a4. При ложных условиях старый1b8 **не сбрасывается**. Signed/нулевые проверки именно такие, нет <=0 вместо==0. Затем Cmd_Argv1/2/3→atoi так же целиком до stores; три fresh Browning factory и signed int→float32 stores в200/204/208 (1001adaa/c7/e9).

После координат вызвать100f5eb0(P), затем снова прочитать P.active.pev, вызвать10018500 и его virtual1a4. Поэтому ammo-sync callback расположен между stores и выстрелом; нельзя заменить четвёртый lookup прежним W без дополнительного доказательства. Ни нормализации input вектора, ни копии endvec из этих координат, ни очистки1f8 эта ветка не выполняет. Внешний PrimaryAttack сам содержит дополнительные fire gates и может не выстрелить после успешного client command.

# Почему m_vAimingVector здесь является началом луча

Native bounded10026640..1002678f внутри10026180: P.virtual228(out) заполняет стандартный origin,100dfea0(out,delta) берёт global forward. Потом EHANDLE.HasMatchingEdict10017780(P+390). При нуле передаются стандартный origin/forward и W.accuracyVector18c..194. При ненуле в bullet helper передаются **W+200/204/208 как source origin**, P.pev.v_angle74..7c как исходный direction parameter, а каждая компонента accuracyVector получает ADDSS float constant101ab664 (ранее описанное0.0349). Native pushes10026703..1a лежат в том же stack vec3 месте, где альтернативная ветка10026762..7a кладёт стандартный origin. Не переименовывать native m_vAimingVector в доказанное исходное «direction»: descriptor name и фактическое использование различаются.

Сходятся1002677f: ECX=свежий P, out local, count1; CALL10088ca0. Контракт server-bullet-traces с собственными bytes/hashes уже устанавливает дальнейшее: при player!=NULL, matching EHANDLE+390 и active private helper успехе endvec20c..214 заменяет конечную точку трассы; helper также выполняет Cmd_Argv/atoi с неиспользуемыми результатами и первоначально задаёт distance0. Эту большую функцию не считаем заново прочитанной полностью. Поэтому цепь установлена как client endvec→сохранённое поле→ранее проверенный endpoint consumer, а client fire1 coords→native source-origin arguments. Нет доказательства отсутствия иных writers/alias consumers, pointer подмен или внекадрового обновления этих координат.

# wheelchairreload — запрос, а не мгновенная заправка

Literal101a8a8c, bounded1001ae22..1001aea0. P/active/id20/base factory gates; затем fresh active.pev→10018500→virtual1c0. Нет локального busy helper100e4ed0 или timer gate на уровне этой command ветки (они есть у fire1). Но concrete Reload10026880 имеет собственные проверки, поэтому командный вход не означает безусловный reload.

Полный Reload10026880..1002699d: сначала читает reserve=P.reserve[W.ammoIndex1dc] без NULL owner guard; требуется signed reserve>0. COMISS(nextPrimary,time)/JA отклоняет только ordered nextPrimary>time, unordered пропускает при продолжающемся FP execution. W.sprintState128!=1 и signed<=2; suicideState140==0. delta=wrap32(13−clip); signed delta>=reserve допускает, иначе требуется delta!=0. Не заменять на обычное clip<13: overfull и отрицательные значения имеют иной путь.

При допуске W.reloadSpeed138=0, sprintState128=2. Если сохранённый P!=NULL и EHANDLE(P+390) matching: получить handle pointer100177a0, его pev→10018800, вызвать10086c10(receiver,`reload`). Literal `reload` остаётся подготовленным на стеке для animation helper после nested вызовов, Ghidra здесь плохо восстанавливает аргументы. Затем **clip1e4=0 до** DefaultReload1011c560(W,13,3,float3.0,0,0). Возвращённый EAX не проверяется; после helper byte1f8=1 и magout sound на свежем owner.edict channel1,volume1,attenuation0.8,flags0,pitch100.

Критичное уточнение времени: DefaultReload имеет RET14, то есть пять stack DWORD, но из них читает только maxClip и animation. Переданный float3.0 не используется в его native body как длительность. На успехе вызывается10120210(W,animation3), затем virtual1d0/virtual198 и DWORD1f0=1. Deadline рассчитывает ранее описанный model-sequence duration helper, а не фиксированные3 секунды из третьего аргумента. При отказе parent возвращает0, однако concrete Reload всё равно устанавливает waiting1f8 и проигрывает magout после заранее обнулённого clip. Это важная граница отсутствия rollback, а не обещание, что такой отказ возникает при обычном игровом состоянии.

Последующий цикл связан с PASS219 и server-glock-frame: Browning PostFrame prepass смотрит byte1f8!=0 && DWORD1f0==0; при успехе draw0/magin, byte1f8=0, четыре float timers=now+1. После prepass всегда общий frame1011d560. В нём reload completion при1f0!=0 и готовом P308 переносит ammo и затем сбрасывает1f0 (кроме item flag20). Значит, когда1f0 снимается именно этим общим frame, waiting redeploy станет доступен лишь на **следующем** входе Browning PostFrame. Общий completion не сбрасывает128; в Browning prepass тоже нет такого сброса. Не копировать Glock-specific W128 reset сюда без отдельного writer. Полная внешняя политика sprint/weapon switching пока остаётся открытой.

# Состояние очереди и воспроизведение

Закрыта новая pending factory10018440; новые связи для уже описанных command/attack/reload не увеличивают счётчик восстановленных функций. Разрешены прямые пути writes200/20c, reload1f8 producer,1f0 completion→следующий prepass и persistence PASS219. Открыты exhaustive alias/bulk writers, command upstream/client sender, callbacks с заменой active/owner, runtime path activation и полное исходное имя/назначение всех соседних fields. Сохранённые координаты VECTOR7 не получают автоматического POSITION_VECTOR8 semantics по этому имени.

`capture.py` воспроизводит статические native evidence; `verify.py` независимо отображает PE, проверяет bytes/hashes/ranges, инструкции bridges, factory RTTI и command literals. Семантический вывод автора отдельно от byte checks; нет независимого второго аналитика и runtime теста. Игра и исходные ресурсы не менялись.
