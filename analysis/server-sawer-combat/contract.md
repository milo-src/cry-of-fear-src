# Sawer: открытие глаза, обработка попаданий, урон и lifecycle

Статический pass154 оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 18 новых полных C/native тел, три повторно проверенных helper и три ограниченных участка skill refresh. Это не исполнение игры и не готовые исходники. Original DLL/model только прочитаны.

B — CChainsawBoss, V=[B+4], G=[10223188]. Смещения и маски hex. RTTI: vtable101aba74/COL101f9678/type1021cc10 `.?AVCChainsawBoss@@`; allocation380h. Связанный attack event10027b60, voice10027ac0 и CThirdPersonInteraction уже разобраны в `server-thirdperson-interaction`; не считаются новыми здесь.

Native descriptors подтверждают V.skin110, body114, yaw_speedb0, health164, takedamage170, view_ofs178; B.m_iClass350, m_flFieldOfView208, m_Activity214, m_IdealActivity218, m_LastHitGroup21c, m_MonsterState224, m_IdealMonsterState228, m_afConditions180, m_afMemory2ec, m_afCapability304, m_bWaitingToDie1fc. Производные поля оставлены по offsets: BYTE368 — latch отложенной смены body; float36c — её deadline; float378 — cooldown маски условий; signedDWORD37c — накопитель попаданий. Имена для них не извлечены из native save table. Save/Restore slots38/3c прямо указывают CBaseMonster100c1ec0/100c19a0, own extra fields в захваченной MONSTER table отсутствуют; полная persistence этим не доказывается.

## 0x100279c0 — CChainsawBoss_Factory

Возвращает существующий private object либо выделяет380h байт и записывает vtable101aba74/entvars. Не вызывает Spawn и не обнуляет производное состояние.

cdecl(V*), RET, EAX pointer. V==NULL→engine CreateEntity, при успехе V=edict+80. Далее V.edict20c без NULL guard; existing private7c возвращается без проверки класса. Иначе AllocEntPrivateData(edict,380h). При успехе два stores vptr/+4. Failure CreateEntity оставляет NULL dereference, failure allocator пишет V по адресу4 после XOR EAX. Это не безопасная NULL-return factory; начальные значения зависят от allocator/dispatch.

## 0x10027a80 — CChainsawBoss_EmitChainsawLoop

Запрашивает loop-звук пилы на канале0; предварительный RNG вызывается, хотя его результат не используется.

ECX=B, noargs RET, slot230. RandomLong(0,9), затем100fc9f0(current V.edict,0,"boss/sawer/chainsaw_loop.wav",1.0,0.8,0,100). Не удалять RNG как «лишний»: он меняет дальнейшую случайную последовательность движка. Нет timer/death gate и изменения pitch по результату RNG.

## 0x10027b20 — CChainsawBoss_CheckRangeAttack1_Disabled

Всегда возвращает полный EAX0; ranged attack1 запрещена этим конкретным predicate.

Native XOR EAX,EAX; RET8, два входных DWORD не читаются. Slot170. Нельзя заменять noargs RET из декомпиляции: callee снимает два stack slots. Это не отключает melee, script damage или другие attacks.

## 0x10027b30 — CChainsawBoss_CheckRangeAttack2_Disabled

Всегда возвращает полный EAX0 для второго ranged predicate.

Slot174, XOR EAX,EAX; RET8. Два stack аргумента игнорируются, side effects нет. Отдельный адрес и ABI сохранены; не смешивается с predicate170.

## 0x10027b40 — CChainsawBoss_Classify

Возвращает m_iClass350, если он ненулевой, иначе7.

ECX=B, noargs RET, slot50. MOV/TEST/CMOVNE сохраняют любое ненулевое signed или unsigned значение override без range clamp. Именование class enum7 не выводится только из числа.

## 0x10027cc0 — CChainsawBoss_IgnoreConditions

Дополняет базовую маску условий cooldown во время activity1eh и обновляет deadline во время activity1ah.

ECX=B, noargs RET, полный DWORD EAX, slot1dc. Сначала100bf880(B), сохранить result. После него fresh activity214. При activity1eh загрузить deadline378 и fresh time; только ordered deadline>=time добавить mask300h. COMISS/JB при unordered пропускает добавление; equality добавляет. При activity1ah только ordered time>deadline пишет float32 ADDSS(time,2.0)→378 и возвращает прежнюю base mask. Equality/NaN здесь deadline не обновляют. Другие activity ничего не добавляют. Нет очистки условий, окончания атаки или сброса37c в этом теле. Body state и FP exceptions не нормализуются; unmasked invalid может прервать путь.

## 0x10027d30 — CChainsawBoss_Killed

Первый вход учитывает убийство, останавливает loop пилы, уведомляет owner и задаёт состояние смерти. Повторный вход определяется битом памяти80h, а не только HP/deadflag.

ECX=B, stack(attacker entvars*,gibPolicy), RET8. Если BYTE B2ec&80h уже установлен, вызвать1008ac70(gibPolicy) и при его0 немедленно выйти. В данном бинарнике helper всегда0; ветка10087940 недостижима без изменения бинарника, и этот второй helper сам пустой. Поэтому повторный Killed не выполняет stats/sounds/owner уведомление.

Первый вход читает attacker.edict20c без NULL attacker guard; NULL edict→PEntityOfEntOffset(0) через1022305c. Если получен nonNULL private и его virtuald0()!=0: B200&04000000h выбирает INC player670, иначе INC player674; затем100befc0(B,stringBase+current classname,player). Эти counters оставлены по offsets, без приписывания отсутствующих native имён. No player-factory conversion и alive guard. Бит памяти ещё не установлен во время этих callback, поэтому это не защита от любого reentrant Killed.

Затем100fc9f0(B.edict,channel0,"boss/sawer/chainsaw_loop.wav",volume0,attenuation0,flags20h,pitch100); после callback B2ec OR80h. Послать100fc9f0(current B.edict,channel1,"common/null.wav",1.0,0.8,0,100). Далее B180 OR100h, B228=8. Fresh V.owner19c edict либо PEntityOfEntOffset(0); при private!=NULL вызвать owner.virtual54(B.currentV). Этот callback может менять B/V, результаты не проверяются.

Снова1008ac70(gibPolicy) всегда0. При fresh V.flags1a8&20h очистить B.touch+7c=0 и вызвать B.virtual144() (concrete100876d0 BecomeDead), затем перечитать V. Только ordered health<-99.0 записать health=+0.0; equality, положительные значения и NaN при masked COMISS не меняются. Записать B228=8 ещё раз и RET8. Нет собственного удаления B, вызова CBaseMonster_Killed или обычного выбора gib: реально используется постоянный false helper. Результат EAX не нормализуется в status.

## 0x10027ec0 — CChainsawBoss_MonsterThink

Перед базовым MonsterThink управляет delayed body, skin уязвимости и yaw speed.

ECX=B, noargs, tail JMP100c0430. Если BYTE368==0 и ordered time>float36c, записать V.body114=1, BYTE368=1. Equality/NaN не включают latch. Если activity214!=19h и V.skin110==1, сбросить skin0. При skin1 и yaw_speed не ordered equal ±0 записать+0.0, включая unordered. Затем при fresh skin0 и yaw_speed не ordered equal120.0 записать120.0, включая NaN. Другие skin значения не получают ни0, ни120. Всё это ДО inherited think, чьи события могут затем изменить skin/activity/yaw. Не считать final yaw неизменным после callbacks.

## 0x10027f70 — CChainsawBoss_PainSound_NoOp

Пустой pain callback: RET0, без записи EAX или изменения состояния.

Slot238 вызывается TakeDamage, но сам не проигрывает звук. Реальные pain samples вызываются из TraceAttack при отдельном gate. Не возвращает гарантированный0/bool.

## 0x10027f80 — CChainsawBoss_Precache

Кэширует модель босса, модель постановочной смерти и все перечисленные звуки, включая chainsawed_player для ранее разобранной сцены.

ECX=B, noargs RET. Model: V.model!=0→fresh stringBase+ID, иначе"models/chainsawguy.mdl", helper10116990. Затем10116a30 по pointer arrays в порядке:1021202c три zombie/claw_strike1..3.wav;10212038 один boss/sawer/chainsaw_attack.wav;10212010 два sawer_attack1..2.wav;10212018 три sawer_alert10/20/30.wav;10212024 два sawer_pain1..2.wav. После массивов: sound"boss/sawer/chainsawed_player.wav", model"models/chainsawguy2.mdl", sound"boss/sawer/chainsaw_loop.wav", sound"boss/sawer/eye_open.wav". Даже custom boss model не отменяет fixed scene model и звуки. Проверок результатов нет; этот контракт подтверждает вызовы precache, не успешную загрузку ресурса.

## 0x10028070 — CChainsawBoss_SetYawSpeed

Берёт cof_monsterhumanyawspeed, обрезает до signed integer и записывает обратно как float yaw_speed.

ECX=B, noargs RET, slot1c0. Engine CVarGetFloat1022302c, ST0→FSTP float32, CVTTSS2SI, MOVD/CVTDQ2PS→fresh V.b0. Не простой float copy: дробная часть отбрасывается к нулю. Masked invalid/overflow даёт integer80000000h, затем float−2147483648; unmasked exception может остановить путь. Отдельный MonsterThink позже принудительно задаёт0/120 в зависимости от skin.

## 0x100280b0 — CChainsawBoss_Spawn

Настраивает геометрию, HP и базовый monster state; сбрасывает накопитель попаданий и назначает двухсекундный delayed body.

ECX=B, noargs RET. Virtual30 Precache, затем SetModel с custom V.model либо"models/chainsawguy.mdl".1011a030(V,mins(-16,-16,0),maxs(16,16,100)); fresh solid10c=3, movetype108=4, B31c bloodcolor247. Только ordered V.health==±0 заменяется float global10226734. NaN и nonzero health сохраняются. Skill refresh bound100afbd1..be1 доказывает writer GetSkillCvar("sk_chainsawboss_health")→FSTP10226734, а не константу HP.

View_ofs=(0,0,28), B208=.5, B224=0, B304=7c0h; затем virtual13c (concrete100c0200 MonsterInit). После callback B37c=0, snapshot fresh time+2.0 ADDSS, BYTE368=0, float36c=deadline. Нет явной инициализации378, skin, body или всех remaining extra fields здесь; нельзя подставлять0 вместо allocator/engine state. Старт обычного think и inherited initialization — separate base contract.

## 0x10028210 — CChainsawBoss_TakeDamage

Для exact damageBits2 добавляет импульс и снижает damage до30%; другие типы допускает только при skin1. Затем выполняет предсмертный переход activity и передаёт modified damage в базовый TakeDamage.

ECX=B, stack(inflictor V*,attacker V*,damage float32,bits DWORD), RET10h, возвращается EAX1008bc50. Сравнение bits==2 точное, не bits&2. Для exact2: delta=B.V.origin−0.5*(inflictor.absmax+absmin), по каждой компоненте float ADDSS/MULSS/SUBSS. Длина: float32(y²+x²+z²), double sqrt, округлить float32. Ordered zero length→direction(0,0,1); nonzero/NaN идут reciprocal/normalize. Не используется attacker origin или trace direction; NULL inflictor не защищён.

DamageForce10087da0(B,ORIGINAL damage) возвращает ST0, округлённый FSTP float32; добавить normalized direction*force к текущей V.velocityXYZ. Force использует size volume и cap1000 по своему контракту. После вычисления velocity effectiveDamage=float32(double(originalDamage)*double0.3), константа101a1378. Не float32 MULSS0.3, и force вычисляется до уменьшения damage. Для bits!=2 effectiveDamage=originalDamage только при skin110==1, иначе+0.0. В этой ветке нет своего импульса, хотя базовый TakeDamage может иметь эффекты.

Если B.virtualbc()!=0 и BYTE B1fc(m_bWaitingToDie)==0, вызвать virtual238(), concrete no-op10027f70. Затем ordered effectiveDamage>=fresh health: virtual16c(),100c1a70 ClearRoute,virtual1b0(activity1ah). COMISS/JB при unordered пропускает эту подготовку; equality включает. Virtual16c — установка ideal activity через stopped-activity callback, не прямое обнуление velocity. Потом1008bc50(B,original inflictor,original attacker,effectiveDamage,original bits), его результат сохраняется. Own HP не вычитается второй раз. Предварительные velocity/activity изменения происходят до base takedamage/freeze/death gates и не откатываются при его отказе.

## 0x10028440 — CChainsawBoss_TraceAttack_EyeVulnerability

Обрабатывает hitgroup, накапливает попадания до открытия глаза, выбирает эффективный damage и отправляет его в AddMultiDamage только для разрешённых типов/группы9. Не вычитает HP непосредственно.

ECX=B, семь DWORD stack: attacker V*,damage, directionXYZ по значению, TraceResult*,bits; RET1ch. Initial attacker.edict20c без NULL guard; при NULL edict PEntityOfEntOffset(0), затем private7c либоNULL. При bits&04000000h удвоить входной damage через ADDSS до остальных gates. Если attacker private!=NULL и его virtuald0()!=0, MakeVectors по B.currentV.angles; нормализовать XY attacker.origin−B.origin. Ordered zero длины→(0,0), иначе division, включая NaN. Dot=f32(forward.y*dir.y+forward.x*dir.x). Если ordered dot<0, B.activity==19h и mask04000000h ненулевой, ПЕРЕПИСАТЬ trace.hitgroup34=9. Это возможно до проверки takedamage; actual hitpoint не переносится. Формулировка «удар сзади» относится к этой XY геометрии, не общей проверке угла камеры.

Если V.takedamage170 ordered==±0, немедленный возврат после возможной правки trace. NaN допускает дальнейший путь. Скопировать fresh trace.group в B21c, затем повторно читать group для switch. Таблицы100288e8/100288dc:0..7 и10..19→общая ветвь;8→zero;9→special. Unsigned group>19, в том числе отрицательный DWORD, минует switch и сохраняет предварительный effective damage. Нельзя превращать default в общий hitgroup0.

Общая ветвь: если B.activity!=19h, накопить B37c=CVTTSS2SI(float32(float32(signed B37c)+adjustedInputDamage)). Это integer counter с truncation на каждом попадании, не float сумма; negative/NaN не clamp-ятся (masked invalid→80000000h). Затем запросить кровь1011f900(trace.endPos by value,B.virtual70() bloodcolor,2.0,current velocity by value), effectiveDamage=0. Вызов BloodColor не принимает size2.0 — аргумент уже подготовлен на stack для следующего helper. Group8 просто effectiveDamage0 без этого первого запроса крови и без накопления.

Group9: если activity!=19h, идти к накоплению и общей blood/zero ветви. Если activity==19h, но skin!=1, перейти прямо к общей blood/zero без накопления. Только activity19h И skin1: RandomLong(0,9)+95 вычисляет pitch; затем RandomLong(0,3), signed result<2 включает третий RNG(0,1), выбор sawer_pain1/2 и EmitSound(channel2,1.0,0.8,0,pitch). Независимо от pain gate effectiveDamage становится fresh float[10226884], а НЕ inputDamage*multiplier. Skill writers100afdc7/100afe7a связывают global со sk_monster_head. Затем1011f900(endPos,color195,size=это значение,velocity). Здесь нет0.3: оно возникает позже только при exact bits2 в TakeDamage.

После hitgroup ветвей посмотреть fresh global difficulty10222efc. Для1 порог signed B37c>=50, для2>=70, для3/4>=120. Другие значения ничего не открывают. Дополнительный gate activity!=19h. При проходе V.skin=1, virtual16c(),100c1a70(),virtual1b0(19h), звук eye_open.wav(channel2,1.0,0.8,0,100). На difficulty1/2 B37c=0 ДО звука; на3/4 — ПОСЛЕ звука, так что callback/reentrancy порядок различается. Нет отдельного положительного damage gate: старый counter может сработать на очередном group8/unknown попадании. Модель связывает activity19h с hurt, не с sequence index19.

Далее exact bits2 сохраняет текущий effectiveDamage независимо от skin; при bits!=2 и fresh skin!=1 effectiveDamage=0. Запросить кровь1011f900(endPos,B.virtual70(),float32(effectiveDamage*3.0),fresh velocity), затем fresh B.virtual74(effectiveDamage,original directionXYZ,trace,bits), concrete TraceBleed1008c7e0 с RET18h. Даже zero damage передаётся обоим helpers; их gates отдельны. Наконец если exact bits2 ИЛИ ПЕРЕЧИТАННЫЙ ПОСЛЕ callback trace.group==9, вызвать cdecl1011b640(original attacker V*,B,effectiveDamage,original bits). EAX не нормализуется. При прочих groups/bits AddMultiDamage отсутствует, даже если global/skin дали ненулевое значение. ApplyMultiDamage и base TakeDamage идут позже, здесь HP не изменяется напрямую.

## 0x10028910 — Export_monster_bosschainsaw

PE export monster_bosschainsaw, ordinal671, — один JMP100279c0 с сохранением factory ABI.

Native5 байт; развёрнутая saved C factory не является вторым телом поведения. Engine dispatch, Spawn и attack selection не исполняются самим export thunk.

## 0x10087940 — Monster_GibAction_NoOp

Пустой direct helper, на который ссылается gib branch CChainsawBoss_Killed.

Native RET0 без чтения аргументов и без записи EAX. Никаких gib particles, removal или sound в этом теле нет. Имя описывает роль call site, не найденный PDB symbol. В обычной ветви данного Killed helper не достигается, потому что его gate1008ac70 всегда0.

## 0x1008ac70 — Monster_GibDecision_AlwaysFalse

Всегда возвращает EAX0 и снимает один stack DWORD, независимо от переданного gib policy.

Native XOR EAX,EAX; RET4. В Killed вызывается и при первом, и при повторном входе. Это точное свойство исследованного бинарника, не перенос типичной Half-Life ShouldGib логики и не утверждение о других версиях CoF.

## 0x1011f900 — BloodParticle_FromValueVectors

Преобразует blood size float в integer и передаёт origin/velocity в существующий particle helper. Сам не гарантирует эффект или количество частиц.

cdecl, восемь DWORD: originXYZ по значению, color DWORD, size float, velocityXYZ по значению; RET без снятия32 bytes. CVTTSS2SI(size), затем10117770(&stack origin,&runtimeVector10222f28,color,integerSize,velocityXYZ). Lower helper имеет собственный gate и игнорирует direction/count в ранее разобранной реализации. NaN/overflow при masked conversion→80000000h, без clamp; unmasked exception может остановить путь. Native не принимает Vector* первым аргументом. Никаких trace, AddMultiDamage или HP updates здесь нет.

## Оригинальная модель и установленные связи

`models/chainsawguy.mdl` hash `c561ed38050f476dca8a383a48fa0e742474ba055246b266ba2cac247561a6c0`, размер1313068, IDST/version10. Захвачены10 sequence records и23 hitboxes. Модельные groups включают8 (bone22) и9 (bone23); отсутствие стандартного headgroup1 для слабой точки нельзя исправлять предположением из SDK.

| Sequence | Activity | FPS / frames / loop | Существенные события |
|---|---:|---|---|
| idle |1|30 /101 /1|нет|
| turnleft / turnright |15 /16|36 /21 /0; 28 /21 /0|нет|
| flinch |26=1ah|36 /21 /0|нет|
| attack1 / attack2 / attack3 |30=1eh|30 /51 /0;38 /61 /0;34 /51 /0|event1 на frames25/26/28 соответственно|
| walk / run |3 /3|45 /41 /1;55 /31 /1|event1004 common/npc_step1.wav на10/30 и7/22|
| hurt |25=19h|30 /181 /0|frame179,event1021,options="0"|

У всех records weight1. Event1 связан с ранее разобранным boss attack handler и созданием сцены смерти. Event1021 уходит через его fallback в CBaseMonster_HandleAnimationEvent100bf310 и пишет skin=atoi(options), здесь0: это отдельное закрытие уязвимости в конце hurt, помимо раннего сброса skin при смене activity в Think.1004 имеет base sound gates. Реальное пересечение event intervals и scheduling не исполнялись; sequence frames не превращаются в гарантированные wall-clock deadlines.

## Оставшиеся границы

Собственные local bodies закрыты для этой версии; остаются reachability через inherited schedule/task и выбор активности, все writers/reset extras368..37c и их save/restore поведение, настройка difficulty/cvars на конкретной карте, callback lifetime/FP exceptions и runtime parity. Нельзя считать весь Sawer AI/игру восстановленными по этому пакету. Ранний open precache вопрос сцены из pass153 закрыт для установленного boss path; альтернативные creators/ресурсы отдельно. Дальнейший разбор других monsters, обычного PlayerDeathThink и клиентских систем остаётся в очереди.
