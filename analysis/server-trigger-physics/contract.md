# PASS217 — friction, monsterjump, push

Статический оригинальный server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 20 прежних pending C-записей прочитаны полностью и сопоставлены с полными native bodies. Семь прежних dependency C и native numeric wrapper приложены отдельно. Игра не запускалась, ресурсы и реализация игры не изменялись. Это восстановление контрактов из REA/Ghidra и DLL, не исходники автора и не runtime parity.

## 0x10109d10 — CFrictionModifier_ChangeFriction_ExcludeBounceTypes

Export ChangeFriction ordinal50; thiscall(H,T), RET4,41 байт10109d10..10109d38. Берёт V=T.pev; если V.movetype108 равен11 (BOUNCEMISSILE) или10 (BOUNCE), возвращает; иначе копирует DWORD H.m_frictionFraction+dc в V.friction120. Копирование битовое, без clamp/scale/умножения на прежнее значение.

Не ограничен игроком: нет IsPlayer/FL_CLIENT, solid, Master, CanTouch, netname, проверки здоровья/NULL, времени или spawnflags. Допущены все остальные movetype, в том числе0/7/8/12; не переносить ограничения trigger_push сюда. В этом теле нет запоминания старого friction или exit-reset; восстановление friction в movement/engine и конкурирующие writers — отдельная задача. Отрицательные/NaN/нулевые значения не фильтруются локально.

## 0x10110710 — CFrictionModifier_Spawn_BrushThenTouch

thiscall(H), RET,76 байт10110710..1011075b. Порядок: свежий H.pev.solid10c=1; engine SetModel(H.pev.edict,stringbase+H.pev.modelb8); свежий H.pev.movetype108=0; H.Touch7c=10109d10. Slot2c vtable101e0224.

Это собственная настройка кисти: InitTrigger1010ba80 не вызывается, showtriggers/EF_NODRAW здесь не читаются/не записываются, movedir из angles не вычисляется. Не делает Precache, не задаёт default m_frictionFraction и не вызывает SetOrigin после SetModel. Не выдавать это за подтверждение конкретной видимости кисти: engine/model/render filtering остаются внешними.

## 0x1010c380 — CFrictionModifier_KeyValue_PercentToFraction

thiscall(H,K), RET4,109 байт1010c380..1010c3ec. Точный регистрозависимый narrow byte key `modifier` → numeric wrapper1016f5ec(K.value) → x87 FDIV double100.0 по101a4710 → FSTP float32 H+dc → K.handled=1. Другие ключи передаёт CBaseEntity_KeyValueExtensions1000dba0(H,K).

Порядок точности существенен: **нет промежуточного округления parser result до float32 перед делением**. Это x87 division затем единственный FSTP32, не `(float)atof(value)/100.0f`. Не использовать misleading wchar_t prototype Ghidra: K.key сравнивается по BYTE, narrow numeric wrapper уже разобран в PASS215 и calculation-resolvers. Нет clamp к0..1, особого default для0 или проверки полного разбора строки; полный CRT grammar/locale не доказывается этим wrapper. Неизвестный key обрабатывает базовый extension-parser, не полный engine entvars parser.

## 0x1010faf0 — CFrictionModifier_Save_OneFractionField

thiscall(H,writer), RET4,95 байт1010faf0..1010fb4e, возвращает полный EAX, хотя C показывает void. Сначала CBaseEntity_Save10018000(H,writer); при EAX0 вернуть0. Иначе writer.WriteFields1011adc0(label,"CFrictionModifier",H,1021a570,1), вернуть EAX без нормализации.

Label после базового вызова: свежий H.pev.targetname1d0 ненулевой string_t → stringbase+targetname, иначе stringbase+classname0. Это диагностический owner label, не отдельное сохраняемое поле. Собственный native descriptor1021a570: `m_frictionFraction`, offsetdc,type0(FLOAT),count1,flags0. База здесь Entity, не Delay/Toggle: private+dc нельзя ошибочно назвать m_flDelay. Нет локального rollback или проверки, что serializer полностью записал payload; внешний контракт server-serializer сохраняет свои ограничения result semantics.

## 0x1010f470 — CFrictionModifier_Restore_OneFractionField

thiscall(H,reader), RET4,49 байт1010f470..1010f4a0. CBaseEntity_Restore10017f30(H,reader); EAX0 сразу возвращается. При успехе ECX=reader, ReadFields10117010("CFrictionModifier",H,1021a570,1), полный EAX передаётся наружу.

Не вызывает Spawn, не нормализует fraction, не переустанавливает Touch и не отменяет побочные эффекты базового Restore при отказе собственного блока. Descriptor тот же, что Save. Reader result не является гарантией полной корректности payload: общий serializer разобран отдельно. Кисть/коллизии/сохранённые callbacks восстанавливает inherited цепь.

## 0x1010e980 — CFrictionModifier_ObjectCaps_ParentCallThenZero

thiscall(H), RET,15 байт1010e980..1010e98e. Если H.parent14 ненулевой, вызывает parent.virtual40(); после этого ВСЕГДА возвращает полный EAX0. Если parent==NULL, сразу EAX0.

Результат parent не объединяется с flags и не передаётся наружу. При восстановлении сохранять сам вызов ради возможных effects, не заменять всё тело на return0. Нет проверки цикла parent-chain или ограничения глубины; этот wrapper не доказывает отсутствия циклов в других частях игры.

## 0x101078f0 — CFrictionModifier_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта101078f0..1010794b. Фабричная схема CreateEntity/reuse/PvAllocEntPrivateData описана ниже; size=e0, vptr101e0224, RTTI .?AVCFrictionModifier@@. На успехе пишет только vptr и pev+4, Spawn не вызывает.

Vslots:4=10017110,8=1000e1f0,2c=10110710,30=1000df90,34=1010c380,38=1010faf0,3c=1010f470,40=1010e980,e0=1000e2a0,e4=1000e2b0. Think/Touch используют generic dispatch; ChangeFriction установлен в private7c при Spawn. Custom fielddc относится к FrictionModifier, не CBaseToggle.

## 0x10115cd0 — Export_func_friction_FactoryTail

Export func_friction,ordinal579, ровно5 байт E9→101078f0. Передаёт фабрике исходный argument/return address.

Ghidra разворачивает factory-like C, но native — только tail thunk, не вторая реализация friction и не второй allocation. Отдельная C-запись учитывается как запись корпуса.

## 0x10110ed0 — CTriggerMonsterJump_Spawn_ForcedSpeedHeight

thiscall(H), RET,101 байт10110ed0..10110f34. SetMovedir10102b80(H.pev) → InitTrigger1010ba80(H) → CancelThink10017ad0(H) → **безусловно** H.pev.speed1fc=200.0 и H.m_flHeight150=150.0. Если свежий H.pev.targetname1d0 ненулевой, solid=0 → SetOrigin(H,&H.pev.origin) → H.Use80=ToggleUse10112f60. При targetname0 этих трёх действий нет.

200/150 не defaults под условием0: заданные ранее значения overwrites. SetMovedir вычисляет movedir из angles, затем копирует writable shared vector в angles; InitTrigger при ordered equality с этим shared vector обычно не вычисляет направление повторно. CancelThink сбрасывает H58; при отсутствии parent14 и child1c также pev.nextthink104 иH5c, но не H78. Native виртуальные Thinke0/Touchе4 переопределены, поэтому отсутствие записи H78/7c не означает отсутствующих handlers.

ToggleUse не учитывает входной USE_TYPE: solid0→1 плюс global force_retouch+1, иначе solid0, обе ветки relink SetOrigin; полный прежний PASS214 контракт приложен. Именованный monsterjump стартует выключенным; неназванный получает solid1 от InitTrigger. Master/filter не вызываются Spawn/Touch этой группы. Остальная inherited KeyValue/Save/Restore цепь связывается vtable, не приписывается этому Spawn.

## 0x101132e0 — CTriggerMonsterJump_Touch_SetLaunchVelocityAndSchedule

thiscall(H,T), RET4,152 байта101132e0..10113377, прямой virtual Touch slotе4 таблицы101e1a00. Если сохранённый T.pev.flags не содержит FL_MONSTER20, ничего не делает. Иначе origin.z+=1.0 напрямую, если был FL_ONGROUND200 — очистить бит, затем velocity=movedir(H)*H.speed по всем трём компонентам и velocity.z+=H.m_flHeight150. После записей вызывает H.virtual8(0.0).

Нет проверки ONGROUND как условия прыжка: уже летящий monster тоже получает перезаписанную скорость. Это overwrite velocity, не добавление импульса к старой; basevelocity не меняется. Origin.z меняется без вызова SetOrigin/relink для T. Нет проверок movetype, solid, IsPlayer, alive, master, CanTouch, H.targetname/solid или паузы; engine должен решить, когда доставить Touch. FLOAT операции MULSS и ADDSS сохраняют порядок, ограничения конечности/диапазона отсутствуют.

H.virtual8=1000e1f0 передаёт delay0 и correctionMode0 в virtual4=10017110. Scheduler использует ltime для movetype7, иначе globals.time, и отдельный parent/child/monster assist путь. Это scheduling на выбранное время, **не синхронный вызов Think и не доказательство ровно следующего кадра**. До доставки Think другие контакты не запрещены этим Touch.

## 0x10112970 — CTriggerMonsterJump_Think_DisableBrushAndClearCallback

thiscall(H), RET,41 байт10112970..10112998, прямой virtual Thinke0 CTriggerMonsterJump. H.pev.solid=0 → SetOrigin(H,&свежий H.pev.origin) → H.Think78=0.

Не вызывает CancelThink, не сбрасывает H58/H5c/pev.nextthink локально, не удаляет сущность и не очищает Use80/Touch7c. Virtual Think остаётся10112970 независимо от обнулённого callback78: нельзя восстановить это как generic dispatch с отсутствующим callback. Relink происходит до очистки78; в дальнейшем ToggleUse может снова включить brush у именованного объекта. Engine/scheduler delivery и lifetime отдельны.

## 0x10108550 — CTriggerMonsterJump_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10108550..101085ab; size180, vptr101e1a00, RTTI .?AVCTriggerMonsterJump@@; shared factory behavior ниже. Spawn не вызывается из factory.

Vslots4/8=10017110/1000e1f0;2c=10110ed0;30=1000df90;34=10102480;38/3c=10102b20/10102890;40=1010e940;e0=10112970;e4=101132e0. m_flHeight150 сохраняется inherited TOGGLE descriptor type0/count1/flags0; speed1fc — inherited ENTVARS float. Это прямые virtual Think/Touch, в отличие от CFrictionModifier callback7c.

## 0x10115f00 — Export_trigger_monsterjump_FactoryTail

Export trigger_monsterjump,ordinal786, ровно5 байт E9→10108550. ABI исходного вызова фабрики сохраняется.

Не имеет отдельного поведения прыжка; native экспорт только связывает classname с фабрикой. Развёрнутое C не подтверждает дублированную реализацию.

## 0x10113380 — CTriggerPush_Touch_ExpressionImpulseOrBaseVelocity

thiscall(H,T), RET4,482 байта10113380..10113561, прямой virtual Touche4 таблицы101e2d00. Сохраняет V=T.pev. Отбрасывает movetype0(NONE),7(PUSH),8(NOCLIP),12(FOLLOW). Если H.spawnflags&4, допускает только V.flags&FL_MONSTER20. Затем вычисляет вектор/множитель, читает свежую H.speed, только ПОСЛЕ вычислений отбрасывает V.solid0/4. Flag1 выбирает одноразовый импульс в velocity и Remove(H); иначе пишет/накапливает basevelocity и ставит FL_BASEVELOCITY400000.

Switch использует unsigned CMP eax,0xc/JA: любые значения вне0..12, включая отрицательные signed, идут в default обработку. Byte table1011356c из13 элементов [0,1,1,1,1,1,1,0,0,1,1,1,0], indirect targets10113564=[10113559(return),101133aa(process)]. Эти data сохранены raw отдельно от ASM. Нет дополнительного master/netname/CanTouch, проверки здоровья/времени, родителя или FL_KILLME; spawnflags4 — **monster-only**, не запрет monsters.

Направление: при H.m_iszPushVel180==0 копирует H.pev.movedir44..4c; иначе CalcVelocity100b8240(out,H,T,stringbase+H180). Native четыре cdecl аргумента, потерянные C, подтверждены101133da..101133e1. H — diagnostic owner, T — expression context. Helper принимает numeric vector если первый BYTE digit/`-`, иначе ищет сущность по expression/context и вызывает virtual1c; missing lookup даёт shared reference vector после diagnostic. Нет normalization, взгляда игрока или frametime scaling.

Множитель: при H.m_iszPushSpeed184!=0 вызвать CalcRatio100b81e0(T,stringbase+H184), ST0 округлить FSTP32 в локальный stack slot исходного param_1 (T уже сохранён в EBX), затем умножить компоненты направления через MULSS. При field0 этот этап пропущен. После expression callback перечитать H.pev.speed1fc; только exact ordered±0 заменяется100.0f по101a1f1c, NaN/negative сохраняются. Умножить все компоненты ещё раз на speed. Следовательно PushSpeed-expression — множитель, а не замена pev.speed. Нет локального short-circuit при multiplier0. Generic calc helper имеет собственный zero fallback для missing scalar, поэтому эффект expressions не тождественен только числовому literal.

Только после вычислений читается **исходный V**. solid0 или4(BSP) возвращает; effects expression callback уже могли произойти. Иные solid, включая1(TRIGGER), локально допускаются. Свежий H.pev.spawnflags&1: V.velocity += calculatedVector, каждый компонент ADDSS; если результирующий V.velocity.z ordered>0, очистить FL_ONGROUND200, иначе оставить его (NaN/±0 не очищают при продолжающемся FP execution). После этого UTIL_Remove10119900(H), возврат. Удаляется H, не T; helper делает cleanup/FL_KILLME40000000/targetname0 и возможную BossBar очистку, физическое освобождение engine позднее. Нельзя считать, что subsequent Touch невозможен до engine deletion: локального guard нет.

При flag1==0: прочитать V.flags. Если FL_BASEVELOCITY400000 уже установлен, calculatedVector=V.basevelocity+calculatedVector по всем компонентам; иначе прежний V.basevelocity игнорируется. Записать новый V.basevelocity2c..34 и V.flags|400000. Обычная velocity и ONGROUND здесь не меняются, одноразового Remove нет. Несколько контактов с действующим флагом суммируют вклад, но перенос basevelocity в movement, сброс флага, длительность и реакция на frametime находятся в engine/pmove и этим телом не закрыты.

Callbacks expression могут изменять H/T; native продолжает использовать сохранённый V для итоговых записей, а H.pev.speed/spawnflags перечитывает позже. Не кэшировать весь entvars вместо этих конкретных чтений при реконструкции. Отсутствуют локальные bounds/NaN clamps, проверка overlap в пределах brush, engine input null guards, FireTargets, звук или damage.

## 0x101110b0 — CTriggerPush_Spawn_DirectionAndStartOff

thiscall(H), RET,124 байта101110b0..1011112b. Если все три H.pev.angles ordered equal writable shared10222f34/38/3c, пишет yaw360.0 (43b40000); затем InitTrigger1010ba80. Если H.spawnflags&2, solid=0. Всегда устанавливает H.Use80=ToggleUse10112f60, затем SetOrigin(H,&свежий H.pev.origin).

Yaw360 — способ заставить InitTrigger вычислить направление при обычных исходных нулевых углах; это не автоматическое преобразование всех углов к диапазону0..360. NaN считается несовпадением. Нет Spawn-записи speed100: default100 находится в Touch и не сохраняется обратно в entvars. Touch7c не устанавливается, потому что virtuale4 напрямую указывает10113380. Generic Thinke0 сохранён. Start-off2 действует на brush solid, но не добавляет отдельной проверки H.solid в Touch. Use всегда настоящий toggle независимо от passed USE_TYPE.

## 0x1010d5a0 — CTriggerPush_KeyValue_PooledVelocityAndSpeedExpressions

thiscall(H,K), RET4,187 байт1010d5a0..1010d65a. Точные case-sensitive byte keys: `m_iszPushSpeed`→AllocString(K.value)→H184; `m_iszPushVel`→AllocString(K.value)→H180; оба ставят K.handled1. Другой key→CBaseToggle_KeyValue10102480(H,K).

Сохраняются pooled string_t, а не заранее распарсенные float/vector: вычисление отложено до каждого Touch и имеет context касающейся сущности. Порядок сравнения speed затем vel; AllocString slot67/10223054, результат0 не проверяется. Нет aliases/case folding/локального trim или проверки выражения при загрузке. Родительский parser и engine entvars speed — отдельные пути.

## 0x101100f0 — CTriggerPush_Save_TwoExpressionStrings

thiscall(H,writer), RET4,95 байт101100f0..1011014e. CBaseToggle_Save10102b20; при0 вернуть0. Затем writer.WriteFields1011adc0(label,"CTriggerPush",H,1021a250,2), вернуть полный EAX. Label — свежий targetname1d0 если string_t!=0, иначе classname0, с текущим stringbase.

Native descriptors в порядке: m_iszPushVel180,type1; m_iszPushSpeed184,type1; count1/flags0 у обоих. Это string remapping общего serializer, не raw указатели на expression. Base chain ENTVARS/BASE→DELAY→ANIMATING→TOGGLE сохраняется прежде двух собственных полей. Нет локального rollback или отдельной проверки payload полноты.

## 0x1010f870 — CTriggerPush_Restore_TwoExpressionStrings

thiscall(H,reader), RET4,49 байт1010f870..1010f8a0. CBaseToggle_Restore10102890; при0 сразу вернуть0. Иначе ReadFields10117010("CTriggerPush",H,1021a250,2) с ECX=reader, передать полный EAX наружу.

Нет Spawn/SetMovedir, expression evaluation, сброса basevelocity, clamping speed или установки Use после восстановления. Поля восстановлены shared reader согласно string descriptors; result/частичная mutation зависят от server-serializer. Не воспроизводить Ghidra void — реальные callers могут использовать EAX.

## 0x10108790 — CTriggerPush_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10108790..101087eb; size188, vptr101e2d00, RTTI .?AVCTriggerPush@@, общая factory схема ниже. Дополнительные8 байт соответствуют expression string_t180/184, но фабрика их явно не инициализирует.

Vslots4/8=10017110/1000e1f0;2c=101110b0;30=1000df90;34=1010d5a0;38/3c=101100f0/1010f870;40=1010e940;e0=1000e2a0;e4=10113380. Прямой Touche4 минует generic callback7c, Use80 применяется inherited dispatcher. Factory не запускает Spawn/Precache и сохраняет существующий private unchanged при reuse.

## 0x10115f80 — Export_trigger_push_FactoryTail

Export trigger_push,ordinal794, ровно5 байт E9→10108790. Аргумент/return address исходной фабрики сохраняются.

Это export thunk, не отдельная реализация толчка. Три5-байтных экспорта и три однотипные фабрики входят в20 записей корпуса, но не выдаются за шесть разных сложных механик.

# Общие фабрики, доказательства и очередь

Все три фабрики: NULL pev→engine CreateEntity; при успешном edict берётся pev=edict+80. Далее V.edict20c, если ненулевой и private7c ненулевой — возврат existing pointer EAX без записи vptr/pev. Иначе PvAllocEntPrivateData(edict,size), при успехе только [private]=vptr и [private+4]=V. При failed CreateEntity далее читается NULL+20c; failed allocation приводит к store[0+4], а не к безопасному возврату. Варианты отличаются immediate size/vptr, все остальные байты тела совпадают. Инициализация allocation memory и engine linkage — внешний контракт.

Нативные таблицы закрепляют поля: V.origin8,velocity20,basevelocity2c,movedir44,movetype108,solid10c,friction120,spawnflags1a4,flags1a8,targetname1d0,speed1fc; H.m_fNextThink58,TOGGLE.m_flHeight150; собственный FRICTION.m_frictionFractiondc и PUSH.m_iszPushVel180/m_iszPushSpeed184. Native flags metadata type0(FLOAT) сохранён без исправления. Class descriptors count1/flags0; targetname ENTVARS flags1. Сохранены RTTI/30 vtable slots/PE exports/literals/constants и raw switch data. Verifier сверяет PE независимо от capture mapper и проверяет ABI/ветви/checkpoints.

Различать три способа диспетчеризации: Friction generic Touche4→callback7c; MonsterJump прямые Thinke0/Touchе4; Push прямой Touche4 и generic Thinke0. Это объясняет отсутствующие SetTouch/SetThink записи в Spawn, а не «недоделанный декомпил». Общие dispatchers уже разобраны в server-alias-state, schedule/assist — server-queue-b/contract-parent; per-frame engine collision delivery остаётся внешним.

Очередь PASS216 по этим20 телам закрыта. Осталось: восстановление/потребление friction и basevelocity в engine/pmove, реальная последовательность повторных Touch и deletion/Think, отдельные CTriggerCofTeleport/CCofTeleport/CCofEntTeleport, secret enemy producer, остальные trigger классы, прежние player/weapon/client очереди и runtime parity. Нельзя считать количество REVIEW мерой полноты всех функций DLL: отсутствующие captures отдельно не подсчитаны.
