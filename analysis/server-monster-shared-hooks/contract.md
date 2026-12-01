# Общие virtual hooks монстров: точные ABI, геометрия и состояние

Pass41: ровно17 новых primary, baseline2305 REVIEW /6350 pending. Все17 полных saved C/native тел и8 полных поддерживающих тел прочитаны. Binary hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это static reverse; никаких игровых исходников, runtime или ресурсов пакет не меняет.

M=this/ECX, V=*(M+4). Адреса, offsets, masks и значения state/slot в тексте hex; количества, размеры в bytes и float literals decimal. f32 обозначает округление отдельной SSE scalar операции при действующем MXCSR. RET n — очистка n байт stack arguments сверх return address, а не количество аргументов. Bare RET и RET0 сохраняют EAX, если тело его не записало; это не автоматический return0.

RTTI подтверждает concrete CGenericMonster101ce36c и CBasePlayer101a4da8, их hierarchy и нулевые смещения баз. Снимки144/152 slots — явно выбранные диапазоны, не доказательство конца каждой vtable. Все17 встречаются в CGenericMonster; часть также в CBasePlayer. `concrete_primary_bindings` в evidence.json перечисляет точные sampled совпадения. Многочисленные остальные LE32 refs не объявляются проверенными владельцами. Эти shared тела не эксклюзивная собственность CGenericMonster; имена ниже описывают локальную работу, а не восстановленные debug symbols.

Навигация: [состояние/решения](../server-monster-decisions/contract.md), [targeting/aim](../server-monster-attack-policy/contract.md), [melee geometry](../server-monster-melee-geometry/contract.md), [generic lifecycle](../server-generic-monster-lifecycle/contract.md), [Flier schedule lookup](../server-flier-combat/contract.md), [follower lookup](../server-follower-schedule-io/contract.md). Старые pinned contract/notes не редактировались.

Native descriptors подтверждают V.owner19c, flags1a8, spawnflags1a4, velocity20, movetype108, deadflag174, absminc4, absmaxd0, view_ofs178; M.IdealMonsterState228, bloodColor31c, failSchedule320 и concrete Generic.m_iszGibModel374. M2b8 здесь сырой DWORD predicate (в прежних route contracts — movementGoal); в сохранённой MONSTER таблице отдельного descriptor2b8 нет, не путать с vector m_vecMoveGoal2c4.

## 0x10012910 — Monster_GetBloodColor

Возвращает исходный DWORD m_bloodColor без преобразования.

Native10012910..10012916,7 bytes,thiscall noargs,bareRET. Единственный MOV EAX,[M+31c]. Concrete Generic иPlayer slot70. Descriptor MONSTER m_bloodColor31c связывает поле; ни signedness conversion, ни clamp, ни вычисления цвета/particle здесь нет. M обязан быть доступен; NULL guard отсутствует. Остальные регистры/flags не меняются этим MOV/RET.

## 0x10012920 — Monster_GetEyeCenterMidpoint

Возвращает в заданный buffer среднее двух virtual точек с отдельными float умножениями.

Native10012920..100129c4,165 bytes,thiscall с ДВУМЯ stack DWORD: первый out*, второй локально не читается; RET8, EAX=out. Generic slot108. Не принимать одноаргументную void декларацию Ghidra за ABI. Сначала originalM.virtual100(&localA); указатель, возвращённый вEAX, читается XYZ и сохраняется в три float locals ДО второго вызова. Затем fresh M.vptr.virtualfc(&localB), с тем же originalM. Ни один returned pointer не проверяется наNULL.

Для каждой оси out_i=f32(f32(B_i*0.5f)+f32(A_i*0.5f)), где0.5 raw101a1dd8. Это не f32((A+B)*0.5): иной overflow/rounding/NaN propagation. Порядок ADDSS Bhalf плюс Ahalf; Ahalf вычисляется перед Bhalf. Xstore предшествует загрузке B.y, Ystore предшествует B.z; поэтому возможное aliasing out и возвращённого B нельзя заменять предварительной копией всего B. Локальный A уже скопирован полностью. Нет trace/LOS/enemy/distance/normalization.

Для concrete Generic virtual100=1000d5f0 даёт f32(view_ofs+origin) поосно, virtualfc=1000d4a0 даёт f32(f32(absmax+absmin)*0.5). Полные helper native прочитаны: каждый возвращает свой out вEAX, RET4, V кэширован вначале, stores поосно. Иные dynamic overrides могут возвращать другие точки/указатели; аргумент2 не получает придуманной роли.

## 0x10013280 — Monster_ForwardVirtualBC_IgnoreArg

Перенаправляет virtualbc с тем же this и игнорирует один входной DWORD.

Native10013280..1001328a,11 bytes. MOV EAX,[ECX];CALL[EAX+bc];RET4. Перед callback ничего не push-ится, ECX сохраняется как incomingM. Один stack DWORD очищается на выходе, но не читается/не передаётся callback. EAX после callback остаётся его полным результатом; нет XOR/SETcc/нормализации. Other volatile registers/flags — последствия callback.

Generic иPlayer slot19c. Для Generic bc=10013550, которое возвращает fullEAX(V.deadflag174!=2); это точная проверка неравенства, не health>0 и не только deadflag0. Локальное тело hook не гарантирует этот результат для иных vtable и не выполняет действие смерти/оживления. Descriptor и concrete binding поддерживают смысл проверки, но название неизвестного slot19c не домысливается.

## 0x10013290 — Monster_Virtual1D8_NoOp

Пустой hook slot1d8 возвращается без изменения EAX.

Native10013290..10013292 ровно3 bytes C2 00 00,RET0. Generic иPlayer slot1d8. Не читает this/stack/memory, не пишет состояние, flags или return register. Это не return0 и не alias другого адреса10014b20, хотя bytes совпадают. Возможные аргументы caller не используются и не очищаются; локально можно доказать только pop0 ABI, а не C++ prototype из отладочных символов.

## 0x100132b0 — Monster_Virtual1D0_Float784

Возвращает constant784.0 через x87 ST0.

Native100132b0..100132b6,7 bytes: FLD DWORD PTR[101a5e20];RET. Raw bytes00004444 — float32=784.0, точно представимый при расширении вx87. Generic иPlayer slot1d0. Нет чтенияM/stack, нет записиEAX, нет умножения наframe time/velocity либо caller-defined units. FLD меняет x87 stack/status; не заменять return channel наXMM0/EAX. Назначение и единицы constant не выводятся из похожихSDK методов.

## 0x10013480 — Monster_Virtual1CC_ReturnTrue_IgnoreArg

Возвращает fullEAX1 и очищает один неиспользованный stack DWORD.

Native10013480..10013487,8 bytes: MOV EAX,1;RET4. Generic иPlayer slot1cc. Не читает this/аргумент/мир, не меняет memory/flags. Значение не зависит от переданногоDWORD. ABI отличается от10013510 с bareRET; не объединять два тела под один prototype. Никакого доказанного permission/action смысла по одному constant-return здесь нет.

## 0x10013510 — Monster_Virtual168_ReturnTrue

Возвращает fullEAX1 без очистки stack аргументов.

Native10013510..10013515,6 bytes: MOV EAX,1;RET. Generic иPlayer slot168. Не читает this или stack, не пишет memory/flags; никакой анимации, выбора activity или состояния сам не выполняет. В отличие от10013480 pop0, поэтому произвольная подмена одним RET4 wrapper неверна. Constant1 и calling convention закреплены независимо от предположений о symbolic роли virtual168.

## 0x10013590 — Monster_HasMovementGoalDWORD

Возвращает fullEAX boolean наличия ненулевого DWORD M2b8.

Native10013590..1001359b,12 bytes,thiscall noargs,bareRET. XOR EAX,EAX;CMP[M+2b8],EAX;SETNE AL. Результат строго0/1 по всем32битам поля; любой отрицательный/nonstandard DWORD тожеtrue. Нет проверки скорости, длины route, флага grounded, состояния2c4 vector или validity конкретного enum. Generic иPlayer slot9c; terminology movementGoal взята из связанных route contracts, не из отсутствующего descriptor2b8. Flags послеCMP сохраняются, посколькуSETNE иRET их не меняют.

## 0x10014b20 — Monster_Virtual194_NoOp

Пустой hook slot194 сохраняет incomingEAX и состояние.

Native10014b20..10014b22,3 bytes C2 00 00,RET0. Generic иPlayer slot194. Никаких loads/stores/calls; это отдельный адрес с bytes, совпадающими с10013290. Не возвращает явно0, не очищает caller parameters и не подтверждает универсальный noargs C++ signature. Реальные higher-level действия производных overrides вне этого тела.

## 0x1008cd60 — Monster_FindGenericScheduleByName

Ищет имя через общий lookup в сорока native generic schedules.

Native1008cd60..1008cd73,20 bytes,thiscall(M,name*),RET4,EAX borrowed pointer либо0. Передаёт name, table10213130,count0x28=40decimal в1008cd80 с исходнымECX. Не выбирает schedule type, не назначает currentSchedule и не вызывает tasks. Generic иPlayer slot180; четыре aligned directcalls найдены в10041c0e,1005902e,100c32fe,1010586e. Иные indirect callers не исчерпываются этим списком.

Полный support1008cd80 прочитан: thiscall(name,table,count),RET0c. NULLname вызывает AlertMessage1 с classname и возвращает0. Signed count<=0 возвращает0. Иначе возрастающийindex: dereference table[i] безNULL guard; name изschedule+10. NULLname у строки диагностируется и цикл продолжается. NonNULLname сравнивается CRT__stricmp1017bcbb; первое равенство возвращает повторно прочитанный table[i], не кэшированный descriptor. Не найдя,return0. Diagnostics/CRT могут иметь побочные эффекты; table pointer/count/name input кэшируются по native, но указатель строки reload на успешном tail сохраняется. CRT locale/case behavior остаётся границей, не заменяется ASCII-only lowercasing.

Evidence generic_schedule_table сохраняет все40 pointers, headers, точные имена и171 raw task rows. Индекс0 IdleStand,27 Barnacle Chomp102137dc,39 TeleportToScript; таблица не сортируется. Полный порядок и raw payload каждого task находятся в evidence.json. Декодирование task data bits не означает восстановление всех handlers. 1008cd80 — support-only, новой18-й REVIEW нет.

## 0x100b0690 — GenericMonster_GetGibModelStringId

Возвращает raw string_t m_iszGibModel изM374.

Native100b0690..100b0696,7 bytes,thiscall noargs. MOV EAX,[M+374];RET. Concrete CGenericMonster slot214 и собственный save descriptor m_iszGibModel374 type1 подтверждают поле. Нет преобразованияstring_t вchar*, string-base addition, model precache/validation или default model. Не объявляется общим для всехmonsters только из-за соседства с shared hooks: в выбранной Player таблице этого binding нет; exact LE32 data scan даёт один static reference. Dynamic callers и загрузка runtime model остаются отдельно.

## 0x100bc790 — Monster_SelectSchedule27_IgnoreArg

Запрашивает virtual schedule type0x27 и при ненулевом результате меняет schedule.

Native100bc790..100bc7ac,29 bytes,thiscall с одним игнорируемым stack DWORD,RET4. Сохраняет originalM вESI; originalM.virtual18c(0x27)→EAX. ЕслиNULL — безChangeSchedule; еслиnonNULL —1000aa50(originalM,EAX). ReturnEAX не нормализуется, зависит от ветки/support. Никакой incomingDWORD не передаётся resolver. Не заменять на GetScheduleOfType(input), это константа0x27.

Generic slot1f8. Concrete virtual18c1008ca70 через native42-entry jump table1008cc9c для0x27 идёт1008cc3b→102137dc, имя Barnacle Chomp. Raw descriptor содержит4tasks, маски закрепленыevidence. Выбор вэтом concrete пути nonNULL, но generic hook оставляетNULL ветку для других overrides. Ни проверка enemy, ни player control, ни trace самим hook не выполняется; неизвестный входной параметр не получает имени damage/activator.

Полный ChangeSchedule1000aa50 support сначала записывает M230=schedule, затем обнуляет M234,M22c,M180,M320; только после этого сверяет schedule condition mask20000 иsoundmask, выдавая предупреждения при несоответствии. Нет rollback, task execution или NULL guard вsupport. Сохраняется originalM послеresolver, новый vptr дляChangeSchedule не используется: вызов прямой. Остальные ветки1008ca70 прочитаны как контекст; его полный ранее REVIEW контракт не заменяется этим hook.

## 0x100bc7b0 — Monster_ResetIdealStateAndMovementType

Устанавливает ideal state1, копирует shared vector вvelocity и задаётmovetype4.

Native100bc7b0..100bc7df,48 bytes,thiscall noargs,bareRET. Вначале кэшируетV вEDX, затем M228=1. Читает текущие8bytes10222f34 вXMM0 и пишетV.velocity20/24, затем DWORD10222f3c→V.velocity28. После этого freshV=*(M+4),movetype108=4. Не очищает current MonsterState224, route, flags или Enemy. ВозвращаемыйEAX incidental=freshV; не явный boolean.

Generic slot1fc. 10222f34..3f — mutable shared vector, runtime значение не наблюдалось. Нельзя заменить копию universal zero vector только по BSS initialization. Два раздельных чтения XY/Z и свежийpev передmovetype сохранены, хотя между ними нет explicitcallback. Float арифметики/normalize нет: rawcopy, включаяNaN/signedzero. State1 иmovetype4 закреплены числами без догадки о complete cinematic recovery.

## 0x100bda10 — Monster_SetIdealState5_ClearFlag200

Снимает flag0x200 при наличии и выставляет ideal state5, возвращая1.

Native100bda10..100bda3a,43 bytes,thiscall noargs,bareRET. V кэшируется, flags1a8 читается одинраз. TEST flags,0x200; приnonzero ADD EAX,0xfffffe00 и записьcachedV.flags. Это subtract0x200 modulo32, для установленногоbit эквивалентно очистке, но native операция/flags сохранены. Прибит0 вообще нет записиflags. Затем MOV EAX,1;M228=5;RET. Никаких health/deadflag/currentState writes, callbacks или checks поenemy.

Generic slotf8. ПолеM228 подтверждено descriptor m_IdealMonsterState; не M224. Return1 безусловный при доступном объекте; он не доказывает успешный cinematic transition всехсистем. Не путать maskflags1a8 сspawnflags1a4, хотя другая функция использует тотжеbit200.

## 0x100bda40 — Monster_Virtual1E4_ReturnFalse

Возвращает fullEAX0 для virtual1e4.

Native100bda40..100bda42,3 bytes XOR EAX,EAX;RET. Generic иPlayer slot1e4. В отличие отRET0 stubs, явно очищаетEAX и устанавливает arithmetic flags черезXOR. Не читает this/stack, не пишет memory. Concrete support1008ca70 case1: только RandomLong(0,14decimal)==0 вызываетvirtual1e4; при данномfalse fallback102131e4 IdleStand, а alternate102133d4 Active Idle недостижим черезэтотbinding. Не утверждается, что RNGskip либо idle animation вообще невозможны у иныхoverride.

## 0x100c1f20 — Monster_EmitNullVoiceSample

Отправляет common/null.wav на канале2 через общий sound wrapper.

Native100c1f20..100c1f4e,47 bytes,thiscall noargs,bareRET. БерётV.edict20c и вызывает100fc9f0(edict,2,"common/null.wav"101a4068,1.0f,2.0f,0,100decimal). СемьDWORD, callerADD ESP,0x1c. Это EmitSound cflags0; SND_STOP flag не выставлен. Не доказывает остановку всехголосов/looping samples, акустическийрезультат определяется engine иресурсом. EAX послеcall incidental; нетявногоstatus.

Generic иPlayer slot1a8. Полный100fc9f0 прочитан: если BYTE10226489!=0 и pointer literal не равен101a8e8c morphine literal, volume расширяетсяfloat→double, умножаетсяdouble0.25(101a1e18), округляетсяобратноfloat. Дляданногоliteral результат0.25 вместо1.0. Сравнение pointer, не strcmp. common/null.wav не начинается'!', поэтому обычная ветка engineEmitSound10222fbc, без sentence lookup100fe300 идополнительного1011a220. Channel/attenuation/flags/pitch сохраняются; глобальнаяполитика runtime неизвестна.

## 0x100c23b0 — Monster_HasSpawnFlag200OrOwner

Возвращает1 при spawnflag0x200 либо ненулевом engine EntOffset владельца.

Native100c23b0..100c23df,48 bytes,thiscall noargs,bareRET. CachedV.spawnflags1a4&200 nonzero→MOV EAX,1;RET безчтенияowner/callback. Иначе V.owner19c→EAX;NULL→XOR EAX,EAX;RET. NonNULLowner передаётсяengineEntOffsetOfPEntity10223060. Любой nonzero returnedDWORD даёт1;0даёт0. НеIndexOfEdict10223064 и не private pointervalidation. Stale/non-edict owner не проверяется локально, runtimeenginebehavior за границей.

Generic slot12c, native ENTVARS owner descriptor19c иAPI binding подтверждены. Нет чтения owner.classname/team/health, проверки видимости или worldownership; уretvalfalse нет иных локальныхside effects кроме enginecallback вnonNULLветке. Поодномуpredicate не присваивается invented classname IsPlayer/IsMonster/IsControlled. Все returnpaths fullEAX0/1.

## Границы и воспроизводимость

Семнадцать bodycards закрывают локальную семантику и наблюдаемый ABI, а не всю AI/cinematic систему. Exact LE32 scan ограничен .rdata/.data иaligned E8/E9 scan — static .text. Только1008cd60 имеет4 прямыхsites вэтойгруппе; остальные достигаются concrete vtablebindings, отсутствиеdirectcalls не означаетdeadcode. Ни наличие vtable, ни rawtasktable не доказывают runtime map instances.

capture.py повторяетснимок C/native, RTTI, descriptors, tables, APIиstrings беззапускацели; verify.py независимо map-ит PEчерезstruct и проверяетполныеbyte ranges, rawrecords, fieldnames, callbacks инижеописанныеABI. write_notes.py переносит точныепараграфы в17 canonicalcards. Savedpendingchecks сохраняютbaseline даже послебудущейintegration. Replay иold-document proof отдельно фиксируют фактическиеbefore/afterhashes. CRT,engine,subordinate taskhandlers иdynamic overrideварианты остаются явными внешнимиграницами; historicalcontracts не переписываются.
