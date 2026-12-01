# CFlier: attack eligibility, выбор schedule и task-поворот

Pass32 original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; baseline2150 REVIEW/6505 pending. Все9 первичных saved C/native тел прочитаны полностью. Только статический анализ, без исполнения игры. M=private CFlier,V=[M+4],G=[10223188]. Смещения и condition masks hex. Float edge cases описаны для masked FP exceptions; поведение engine/CRT/runtime отдельно.

RTTI CFlier101afb7c:170→100406c0,178→10040600,17c→10040670,180→10041bf0,188→10041a90,18c→10040960,190→100408d0,1c0→10041cb0,234→10040e80. Own save field m_flNextSpitTime3bc/type15; m_hEnemy184,m_vecEnemyLKP2f4,m_afConditions180,m_MonsterState224 подтверждены descriptors. MovementGoal2b8 — runtime field по existing movement/navigation contract. Произвольные overrides не считаются concrete CFlier.

## 0x10040600 — CFlier_CheckMeleeAttack1

ECX=M, два stack DWORD(dot,distance), RET8, полный EAX0/1. Dot вообще не читается. Вычислить float32 dz=V.origin.z−M.LKP.z, очистить sign через ANDPS mask101a1f80. COMISS(absDz,32)/JA отвергает только ordered >32; equality и unordered NaN проходят этот первый gate (при masked FP exceptions). Затем COMISS(64,distance)/JB отвергает distance>64 И NaN. Отрицательная дистанция не ограничена снизу.

При допуске Valid(M184)10017780: edict!=NULL и serial совпал. При0 вернуть0. Затем отдельный Resolve100177a0 перечитывает handle; возвращённый private не проверяется перед V=[private+4]. Нужен DWORD V.flags1a8&200h, иначе0. При bit200 вернуть1. Не вызывает health/alive/visibility/trace или melee damage; не меняет cooldown/state. EnemyLKP и resolved enemy могут описывать разные снимки; Valid не гарантирует nonNULL private.

## 0x10040670 — CFlier_CheckMeleeAttack2

ECX=M, два stack DWORD(dot,distance), RET8, EAX0/1. Dot не читается. dz=f32(V.origin.z−M2fc), без ABS. Требуется ordered dz>=32, ordered dz<96, ordered distance<=48; COMISS/JB и COMISS/JBE отвергают NaN во всех этих проверках. Граница32 включена,96 исключена,48 включена; negative distance допустима.

Не читает enemy handle, grounded flag, alive/health или current target position; не вызывает callbacks и ничего не пишет. Условия этого второго melee не равны первому: NaN height там может пройти первый gate, здесь не может; диапазон знаковый.

## 0x100406c0 — CFlier_CheckRangeAttack1AndReserveSpitTime

ECX=M, stack float dot,distance, RET8, EAX0/1. Сначала virtual9c без args. Concrete CFlier→10013590 возвращает full bool(M2b8!=0), то есть наличие movementGoal, а не физическую velocity. При nonzero первом ответе ordered distance>=512 отвергается через JAE. NaN distance проходит именно этот early gate, но затем отвергается. Если первый ответ0, ограничение512 не применяется.

Дальнейшие последовательные gates: ordered dot>0.5; ordered distance>256; ordered distance<=2048; ordered G.time>=M3bc. Equality0.5/256 отказывает,2048/deadline допускает. NaN каждого dot/distance/time/deadline даёт отказ соответствующим JBE/JB. Отказ возвращает0 без локальной записи nextSpitTime, но effects первого virtual9c не откатываются.

После всех gates снова вызвать fresh virtual9c, затем перечитать G и его time. Второй nonzero ответ выбирает ADDSS(time,5.0), zero выбирает ADDSS(time,2.0); float32 результат пишется M3bc=m_flNextSpitTime (FIELD_TIME), return1. Второй ответ не обязан совпадать с первым; после второго callback readiness не перепроверяется. Сама проверка резервирует cooldown до фактического projectile/animation event. Она не создаёт снаряд, не расходует ammo и не проверяет enemy handle/health/visibility.

## 0x100408d0 — CFlier_GetSchedule

ECX=M, без stack args, RET либо tail JMP base1000abf0; EAX schedule pointer, не void. Требуется exact M224==2. Если M180&110000h nonzero, немедленный tail JMP1000abf0 с исходным M. Иначе нужен clear lowBYTE mask30h. Прочие initial states/conditions идут на общий tail fallback, без полного reset условий.

Далее fresh virtual150(&M2f4), concrete10088180: горизонтальный view-cone test точки LKP, со своими MakeVectors effects. При0 fallback. После callback перечитать M180 и требовать20000h. Затем virtual1ec() concrete100c1400 возвращает pointer выбранного audible sound record; NULL→fallback. Native helper использует chain и ближайший audible sample, его полный sound-world/lifetime контракт внешний.

При nonNULL скопировать первые3 DWORD record на stack как Vector по значению и вызвать100c00f0(M,xyz). Затем fresh virtual1c0() SetYawSpeed и fresh virtual18c(5); вернуть EAX последнего callback, дажеNULL, без fallback после него. MakeIdealYaw helper имеет свои classname/flag/movement-activity guards и может не записать ideal_yaw; текущая функция не проверяет результат. Sound origin snapshot не перечитывается после первого callback. Здесь не назначается schedule field и не запускаются tasks: возвращается выбор caller.

## 0x10040960 — CFlier_GetScheduleOfType

ECX=M, один int scheduleType, RET4; полный EAX pointer. Native range map: type0ch→10212314 ControllerChaseEnemy,16h→102123a0 Controller Melee Attack1,17h→102123ec Controller Melee Attack2. Они возвращаются напрямую, без conditions/callbacks. Literal names Controller сохранены несмотря на RTTI CFlier; это не доказательство другого owner.

Для type29h: сначала Valid(M184), затем отдельно Resolve100177a0 и enemy.virtualbc() без NULL private guard. При nonzero alive и clear fresh M180 lowBYTE20h вызвать fresh M.virtual18c(18h), вернуть его EAX. В конкретной таблице это recursive dispatch снова в текущую функцию, где18h идёт base1008ca70; произвольный override внешний. Любой failed guard и все другие types вызывают direct1008ca70(M,исходный type), возвращают результат. Ghidra case table сверена с30-byte map и5-pointer jump table.

Native schedule10212314:8 tasks, interrupt40012c00h,sound0;102123a0 и102123ec:по7 tasks,interrupt110020h,sound0. Все22 пары taskID/raw-float-data сохранены в evidence и таблице ниже. Выбор schedule не выполняет tasks, не обнуляет nextSpitTime и не гарантирует достижимость animation event.

## 0x10041a90 — CFlier_RunTask

ECX=M, stack task*, RET4. Только task.id DWORD==5ch включает собственную ветку. Нужен Valid(M184), затем Resolve100177a0→enemy.virtualbc()!=0. Resolve private не проверяется отдельно, task=NULL тоже небезопасен. При допуске текущие12 bytes M2f4..2fc копируются на stack и вызывается100c00f0(M,Vector). Затем fresh virtual1c0(), конкретно10041cb0 SetYawSpeed.

После этого перечитать M.pev и V.yaw_speed+b0, CVTTSS2SI преобразует float32 в signed int с усечением к0; native это integer argument, не raw float. При NaN/overflow masked conversion даёт80000000h. Вызвать fresh virtual130(integer), конкретно100bcdc0 ChangeYaw; native FSTP ST(0) удаляет возвращённое x87 значение. ChangeYaw сам конвертирует integer обратно в float и использует frametime. Порядок yaw-speed callback→чтение поля→integer conversion сохранён.

Во всех нормальных путях, включая неподходящий task/dead enemy/invalid handle и после собственного поворота, вызвать direct1000b2f0(M,исходный task*) ровно один раз. Не считать собственную ветку заменой base task. EAX после base не нормализован; local entry не ставит TaskComplete/TaskFail сам. Deeper base task scheduler, external callbacks и FP exceptions остаются границами.

## 0x10041bf0 — CFlier_ScheduleFromName

ECX=M, один char* name, RET4, EAX pointer/NULL. Сначала1008cd80(M,name,102122e8,3), где указатели по порядку10212314,102123a0,102123ec. При nonzero вернуть как есть. При0 вызвать1008cd60(M,тот же name), wrapper к1008cd80 с base table10213130,count40decimal. Не вызывает GetScheduleOfType и не меняет текущий schedule.

Lookup helper сравнивает строки с ненулевыми указателями на имена через native CRT __stricmp1017bcbb, первый equal возвращает descriptor. NULL input сообщает unnamed schedule и возвращает0; caller тогда всё равно вызывает base wrapper, поэтому возможны два сообщения. NULL descriptor-name вызывает warning и продолжение. Внутренние NULL descriptor pointers не защищены. Сравнение case-insensitive по CRT, конкретная locale/encoding policy внешняя; не обещается Unicode case folding. Display names и таблицы сохранены raw, включая пробелы.

## 0x10041cb0 — CFlier_SetYawSpeed

ECX=M, без stack args, RET. Fresh virtual9c(), concrete10013590 full bool(M2b8!=0). Native NEG/SBB/ANDffffff88/ADDb4 вычисляет60decimal при любом nonzero result,180 при0. CVTDQ2PS преобразует signed integer в float32, затем свежий V получает yaw_speed+b0. Не берёт velocity, frametime, activity, pitch/roll или skill cvar.

Повторного вызова9c нет; side effects callback сохраняются и V перечитывается после него. Это установка скорости, не изменение angles/ideal_yaw и не выполнение ChangeYaw. EAX на возврате — текущий V pointer, не bool; исходное void-подобное API не должно опираться на него.

## 0x10040e80 — CFlier_PlayIdleAttackSample

ECX=M, без stack args, RET. Сначала RandomLong(95,105) pitch, затем RandomLong(0,0) index. Native каждому RNG передаёт ровно2 stack arguments; уже подготовленные volume1.0f/attenuation0.8f/flags0/pitch остаются trailing arguments следующего EmitSound wrapper, а не RNG.

По raw index читать mutable102122fc[index], исходно flygare/flygare_attack1.wav. Потом свежий V.edict и100fc9f0(edict,2,sample,1.0f,0.8f,0,pitch). Таблица содержит1 entry, но caller не clamp неожиданного RNG ответа. Нет enemy/health/activity/cooldown check или damage/projectile creation. Slot234 подтверждён CFlier table; имя sample attack1 само по себе не доказывает, что callback наносит удар. EAX не является status; аудио не запускалось.

## Native schedule data

Все task IDs ниже decimal; data представлена raw DWORD и float32. Таблица описывает данные, а не выполнение всех task consumers.

0x10212314 — ControllerChaseEnemy, interrupt=0x40012c00, sound=0x0

| # | Task ID | Data bits | Float32 |
|---|---:|---|---:|
| 0 | 61 | 0x41c00000 | 24.0 |
| 1 | 9 | 0x0 | 0.0 |
| 2 | 57 | 0x3e4ccccd | 0.20000000298023224 |
| 3 | 21 | 0x0 | 0.0 |
| 4 | 92 | 0x0 | 0.0 |
| 5 | 87 | 0x0 | 0.0 |
| 6 | 59 | 0x3f800000 | 1.0 |
| 7 | 32 | 0x0 | 0.0 |

0x102123a0 — Controller Melee Attack1, interrupt=0x110020, sound=0x0

| # | Task ID | Data bits | Float32 |
|---|---:|---|---:|
| 0 | 87 | 0x0 | 0.0 |
| 1 | 59 | 0x3f800000 | 1.0 |
| 2 | 57 | 0x3e4ccccd | 0.20000000298023224 |
| 3 | 32 | 0x0 | 0.0 |
| 4 | 63 | 0x41f00000 | 30.0 |
| 5 | 59 | 0x3f800000 | 1.0 |
| 6 | 60 | 0x41900000 | 18.0 |

0x102123ec — Controller Melee Attack2, interrupt=0x110020, sound=0x0

| # | Task ID | Data bits | Float32 |
|---|---:|---|---:|
| 0 | 87 | 0x0 | 0.0 |
| 1 | 59 | 0x3f800000 | 1.0 |
| 2 | 57 | 0x3e4ccccd | 0.20000000298023224 |
| 3 | 32 | 0x0 | 0.0 |
| 4 | 63 | 0x41f80000 | 31.0 |
| 5 | 59 | 0x3f800000 | 1.0 |
| 6 | 60 | 0x41900000 | 18.0 |

## Связи и оставшиеся границы

Полные9 entry bodies дополняют [lifecycle](../server-flier-lifecycle/contract.md) и [base scheduler](../server-monster-scheduler/contract.md). Сохраняются [state](../server-monster-state/contract.md), [navigation](../server-monster-navigation/contract.md), [sight](../server-monster-sight/contract.md) и [handles](../server-handles/contract.md). Range eligibility обновляет cooldown ещё до animation event; механизмы нужно соединять с этим порядком, а не переносить запись на успешный projectile spawn.

Продолжение pass33: [animation events и CAcidSpit projectile lifecycle](../server-flier-projectile/contract.md) закрывает10040a40,10041ce0,100402d0,10042540,10041da0,100403e0,10042390,10041a00,10041b30. [StartTask и movement](../server-flier-tasks-movement/contract.md) закрывает10041fd0,100404b0,100411a0,10041710,10041d80,10041c20. Death/damage wrappers остаются отдельной pending областью; эти9 projectile и6 task тел не закрывают их автоматически. Base task bodies, sound-world globals, произвольные virtual callbacks, actual engine RNG/physics/FP exceptions и runtime parity не закрываются автоматически. Support не получает новых REVIEW. Пакет сохраняет оригинальные NaN-ветви, signed/int conversions и NULL hazards; игровая реализация не менялась.
