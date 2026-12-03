# Client event shell: выброс гильз, начальные векторы и выбор игрока

PASS243. Четыре полных тела оригинального client.dll (SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360) получены через REA/Ghidra12.1.4 и сверены с машинным кодом. Сохранены full Evidence, normalized C и точные ASM ranges. Все addresses/offsets hex; игровые числа и длительности decimal. Исследование статическое: DLL не исполнялась, исходники игры и ресурсы не менялись. Названия функций аналитические; SDK используется для типов API и сопоставления, но его поведение не заменяет native.

## 0x1004e000 — Event_EjectBrass_TempModel

Передаёт создание гильзы в engine R_TempModel с углами (0,rotation,0) и временем жизни 2.5. Cdecl(origin*,velocity*,float rotation,int model,int soundtype), plain RET; EAX callback сохраняется. Ghidra пишет void: native не стирает TEMPENTITY* результата движка, но исходный C return type по этому одному факту не доказан.

Полное тело [1004e000,1004e04a). В локальном vec3 по EBP−c/x и EBP−4/z записывает точный float+0, по EBP−8/y копирует bits rotation. Затем вызывает [pEfxAPI101b2754+c0](origin,velocity,&angles,2.5f,model,soundtype). SDK32 slotc0 соответствует R_TempModel; указатели origin/velocity и ints передаются без изменений, не копируются и не проверяются. После call снимает шесть DWORD arguments. Нет собственной аллокации, проверки model/soundtype/NULL result, выбора случайной скорости, gravity, столкновений или воспроизведения звука. Копирование stack-local angles и дальнейшая жизнь TEMPENTITY — контракт callback движка, не доказанный этой обёрткой.

Связь с предыдущим [studio weapon packet](../client-studio-weapon/contract.md):10090130 при kind101ba478==3 передаёт attachment[1], vector101ba480..488 /20,rotation0,EV_FindModelIndex("models/shell.mdl"),soundtype1. Это отдельный путь, он НЕ вызывает1004e050 для генерации случайной скорости. Нельзя добавлять туда общий random shell calculation при точном восстановлении.

## 0x1004e050 — Event_GetDefaultShellInfo_CoF

Вычисляет два выходных vec3 — скорость и позицию гильзы — из event_args, базовых origin/velocity, basis vectors и трёх scales. Cdecl(args*,origin*,velocity*,ShellVelocity*,ShellOrigin*,forward*,right*,up*,forwardScale,upScale,rightScale), plain RET; осмысленного return value не устанавливает. Полное тело [1004e050,1004e24f), без ограничений NULL, нормализации направлений или проверки alias.

Сначала view_ofs=(0,0,28), idx=args.entindex(+4).1004e370(idx) проверяет только диапазон игроков. Если false, args.ducking вообще не читается и высота остаётся28. Если true,1004e310(idx): true→pEventAPI+18 EV_LocalPlayerViewheight(&view_ofs), callback может изменить все три компонента; false и args.ducking(+2c)==1→z12; любое другое значение ducking оставляет28. В этой функции нет дополнительного запрета callback в first-person spectator mode. Поэтому matching spectator target, распознанный1004e310, также получает локальную viewheight. Не подменять условием из соседнего EV_GetGunPosition1004e250.

Затем ровно два pfnRandomFloat[101b2714] вызова в порядке (80.0f,120.0f), (10.0f,30.0f). Каждый x87 return сохраняется в float32 (fR,fU); второй FSTP отложен до1004e115, но предшествует использованию fU. В native именно эти диапазоны; локальный SDK ev_common.cpp имеет50–70 и100–150 и не является здесь эквивалентным оригиналом. Коэффициент forward speed25.0f прочитан из10142824. Random endpoint policy/PRNG остаются engine-owned.

Для каждого i=0,1,2 native SSE вычисляет ShellVelocity[i] = (((right[i]*fR)+velocity[i])+(up[i]*fU))+(forward[i]*25). Каждое MULSS/ADDSS округляет согласно MXCSR; нет FMA или умножения на frametime. Позиция: i=0 → (((up[0]*upScale)+(origin[0]+view_ofs[0]))+(forward[0]*forwardScale))+(right[0]*rightScale); i=1,2 → (((origin[i]+view_ofs[i])+(up[i]*upScale))+(forward[i]*forwardScale))+(right[i]*rightScale). Формулы приведены с порядком operands/группировкой машинного кода, включая отличающийся порядок первого сложения X. Не переставлять операции ради совпадения с текстом SDK/decompiler.

Записи чередуются Vx,Ox,Vy,Oy,Vz,Oz по1004e13e/172/1a4/1da/20a/246. Исходные vector components перечитываются после предыдущих stores; нет снимков всех входов. Поэтому гарантии для произвольного перекрытия input/output нет. Некоторые точные aliases могут работать, но нельзя обещать общий memcpy/memmove-подобный контракт. Event args используется только для entindex/ducking; переданные origin/velocity — отдельные параметры, автоматического чтения args.origin/args.velocity нет.

Bounded native caller1004fba3..1004fbdc подтверждает11 stack arguments и scales20,−12,4 перед CALL1004e050. Само вызывающее weapon event тело этим пакетом заново не считается разобранным. SDK eventscripts.h/ev_common.cpp подтверждает предполагаемые имена basis/scales; native call signature и полный arithmetic независимо установлены из stack offsets и SSE instructions.

## 0x1004e310 — Event_IsLocalOrObservedPlayer

Определяет локальность события с учётом first-person spectator target. Cdecl(int idx), возвращает полный EAX0 или1, plain RET (Ghidra bool не описывает всю ширину результата). Полное тело [1004e310,1004e362); само по себе idx не валидирует и entity не получает.

Если global mode105593b8==4, результат (target105593bc==idx), engine EV_IsLocal не вызывается и spec_pip pointer не читается. Иначе при mode==0 вызывает pEventAPI101b2758+10 EV_IsLocal(idx−1); subtraction32-bit wrapping без clamp, callback result любой nonzero→1, zero→0 через NEG/SBB/NEG. При mode!=0/4 сначала читает float[[1018e998]+c]. Это spec_pip: [view-control](../client-view-control/contract.md) связывает observer S1018da88+f10 с регистрацией spec_pip; arithmetic адреса даёт1018e998. Указатель не проверяется на NULL.

Только ordered float equality spec_pip.value==2.0f (1013e3e0) выбирает target==idx. Иначе, включая NaN, вызывается engine EV_IsLocal(idx−1). Точная цепочка UCOMISS/LAHF/TEST AH,44/JNP: equality даёт AH&44=40, нечётную parity→JNP taken; unordered даёт44, чётную parity→JNP not taken. +/−infinity,0,1,3 не выбирают target. Mode отрицательный также nonzero и проверяет spec_pip. Не заменять float comparison int truncation, не добавлять guard target>0: target0/idx0 даётtrue в режиме наблюдения.

[Observer modes](../client-observer-modes/contract.md) связывает mode/target с кешами entity_state.iuser1/iuser2. Названия first-person/inset соответствуют также SDK IS_FIRSTPERSON_SPEC; численные4/2 и ветви остаются первичным контрактом. Lifetime target и валидность выбранной entity эта функция не проверяет.

## 0x1004e370 — Event_IsPlayerIndexRange

Возвращает полный EAX1 ровно при signed idx>=1 и signed idx<=GetMaxClients(); иначе0. Cdecl(int idx), plain RET; полное тело [1004e370,1004e38f). Для idx<1 сразу возвращает0 без engine call.

Для положительного idx вызывает engine[101b2698] GetMaxClients ровно один раз и сравнивает signed int32. Нулевой/отрицательный максимум отклоняет все положительные индексы. Верхняя граница включительна. Ни GetEntityByIndex, ни entity.player, ни наличие подключённого/живого игрока не проверяются: helper означает диапазон индекса, а не существование сущности. Signed INT_MIN отклоняется до callback; INT_MAX допустим при maxClients INT_MAX. Нет локального hardcoded лимита32/64.

# Уточнение очереди и границы

1004e000 из очереди PASS242 теперь разобран как wrapper. Engine R_TempModel и последующий temp-entity update/collision/sound/lifetime остаются открытыми: время2.5 и soundtype сами по себе не доказывают физику гильзы.1004e250 EV_GetGunPosition — отдельное полное тело следующего разбора; его дополнительное spectator условие нельзя переносить в1004e050. Остальные callers weapon events, PRNG и callback implementations требуют самостоятельной проверки.

Пункт PASS241/242 «owner/reset10542bc0» уточнён по уже существующему [AttachCam packet](../client-camera-attach/contract.md):1006f890 принимает index, через GetEntityByIndex сохраняет borrowed entity pointer10542bc0; при index<=0 очищает его и выбирает detach transition. Hook wrapper1006e4b0 связывает AttachCam. Эти тела уже REVIEW и повторно НЕ считаются. Открыты прочие reset sites (включая1006e2e0), lifetime borrowed pointer и потребители transition. Старые hash-pinned contracts/REVIEW не переписываются; актуальная очередь ссылается на это уточнение.

Проверка: `python analysis/client-event-shell/capture.py`, `write_notes.py`, `verify.py`. Проверяются полные raw ranges/REA boundaries, byte mapping отдельной PE реализацией, API slots и native branch destinations, symbolic SSE expression/order и ограниченная интерпретация двух predicates с boundary/NaN fixtures. Это статические доказательства описанных тел, не выполнение игры и не подтверждение runtime equivalence всего оружия.
