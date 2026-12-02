# Taller: удар, добивание, выбор анимации и lifecycle

Статический pass155 оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 19 новых полных C/native тел: 17 функций Taller и две engine wrappers. Повторно прочитаны Player_ApplyViewImpulse и две ранее разобранные engine wrappers; skill refresh захвачен только двумя writer blocks. Игра не запускалась, оригинальные DLL/model не изменены. Это описание бинарного поведения, не готовые исходники.

T — CTaller, V=[T+4], P — player private, G=[10223188]. Смещения и адреса hex, обычные числовые параметры decimal. RTTI: vtable101bbf74, COL101fc17c, type1021dbc0 `.?AVCTaller@@`, allocation36ch. Virtual slots:2c Spawn,30 Precache,50 Classify,64 TakeDamage,6c Killed,11c events,170/174 range predicates,1b0 SetActivity,1c0 yaw,1dc IgnoreConditions,22c death sound,230 alert sound,238 pain. Think134→100c0430, Init13c→100c0200, TraceAttack60→1008c4d0, Save/Restore38/3c→100c1ec0/100c19a0 наследуются. Этот пакет не заменяет inherited AI своими предположениями.

Native descriptors подтверждают origin8, velocity20, angles50, punchangle68, yaw_speedb0, sizef4, health164, view_ofs178, fuser3=260, vuser3=280; monster m_hEnemy184, m_iClass350, m_Activity214, m_IdealActivity218, условия180, память2ec, capabilities304, waitingToDie1fc; player m_iDeathBits5b4 и m_bWaitingToFall50c. Имена player3a8,4f4,500 не найдены в захваченном PLAYER save table и не придуманы. Отсутствие имён в этой таблице не доказывает отсутствия любой persistence.

## 0x1007b7b0 — CTaller_Factory

Возвращает существующий private либо выделяет36ch байт, записывает CTaller vtable и entvars; Spawn не вызывается.

cdecl(entvars*), RET, EAX pointer. NULL V вызывает CreateEntity10222f9c; только при успехе V=edict+80h. Затем V.edict20c читается без NULL guard. NonNULL existing private7c возвращается без проверки класса. Иначе AllocEntPrivateData(edict,36ch); при успехе vptr101bbf74 и +4=V. Failure CreateEntity оставляет NULL dereference, failure allocator пишет V по адресу4 после XOR EAX. Производные поля здесь не инициализируются; это не безопасный allocator-wrapper с гарантированным NULL-return.

## 0x1007b810 — CTaller_AlertSound

Запрашивает taller_alert.wav на канале2 с pitch95..104 и сохраняет оба вызова RNG.

ECX=T, noargs RET, slot230. RandomLong(0,9)+95 задаёт pitch, затем RandomLong(0,0) индексирует однозаписный table10212ef8. EmitSound100fc9f0(current V.edict,2,sample,1.0,0.8,0,pitch). Второй RNG нельзя удалить как «бесполезный»: он принадлежит исходной последовательности вызовов. Нет alive/timer gate, результат EAX не bool.

## 0x1007b870 — CTaller_AttackVoice

После обычного удара может вызываться отдельный голос: фактический ресурс называется taller_pain.wav.

ECX=T, noargs RET. RandomLong(-5,5)+100, затем RandomLong(0,0) по table10212ef4; EmitSound(channel2,1.0,0.8,0,pitch). Название AttackVoice описывает установленный direct caller1007b970, не восстановленный PDB symbol. Этот вызов не тот же pain callback1007bf90: там дополнительный случайный gate и другой pointer slot, хотя ресурс совпадает.

## 0x1007b8d0 — CTaller_CheckRangeAttack1_Disabled

Первый ranged predicate всегда возвращает EAX0 и не читает два аргумента.

Slot170, native XOR EAX,EAX; RET8. Два DWORD снимаются callee; нельзя восстановить noargs ABI только по C. Это не запрет melee или внешнего урона.

## 0x1007b8e0 — CTaller_CheckRangeAttack2_Disabled

Второй ranged predicate всегда возвращает EAX0 с тем же двухслотовым ABI.

Slot174, XOR EAX,EAX; RET8. Состояние не меняется. Адрес отдельный от predicate170.

## 0x1007b8f0 — CTaller_Classify

Возвращает ненулевой m_iClass350; при нуле возвращает7.

ECX=T, noargs RET, slot50. MOV/TEST/CMOVNE не ограничивают диапазон override. Значение7 здесь оставлено числом без догадки о названии enum.

## 0x1007b910 — CTaller_DeathSound

Проигрывает taller_die.wav через channel2 с pitch95..105.

ECX=T, noargs RET, slot22c. RandomLong(-5,5)+100; RandomLong(0,0) индексирует table10212f0c; EmitSound(current V.edict,2,sample,1.0,0.8,0,pitch). Сам Killed1007be20 не вызывает этот callback непосредственно: достижимость звука при анимации зависит от inherited code. Не приписывать Killed отсутствующий вызов.

## 0x1007b970 — CTaller_HandleAnimationEvent

Обрабатывает обычный удар(event1), добивание(event2) и шаг(event3); остальные события передаёт базовому обработчику.

ECX=T, stack(event*), RET4. Первый DWORD event — code. Нет NULL event guard. Default100bf310(T,event), возврат без иных собственных действий. Event3 сразу EmitSound(current V.edict,channel4,"taller/taller_step.wav",1.0,0.8,0,100); не вызывает удар, trace или RNG.

Event1: CVTTSS2SI(float[102267c0])→signed integer damage; вызвать10087950(T,90.0,integerDamage,80h,1,0). Skill writer100afa6e..7e связывает global с sk_taller_dmg_punch. Это пять stack DWORD и playerOnly=1, а не float damage ABI. Helper делает hull trace на половине высоты, возможный multiplayer TraceModel loop и только при positive integer damage virtual TakeDamage; возвращает hit private даже если damage отказан. Все эти эффекты предшествуют следующей обработке. При NULL hit пропускается только hit section, swing/voice gate всё равно выполняются.

При nonNULL hit H: H.virtuald0()!=0 и factory100125e0(H.V)!=NULL допускают player reaction; factory возвращает existing private без повторной валидации. После original MakeVectors10119320(&T.currentV.angles) записать P.V.punchangle.x=5.0 (остальные компоненты не трогать), P.V.origin.z=f32(old+2). Затем для каждой оси P.V.velocity=f32(f32(f32(G.forward*250)+oldVelocity)+f32(G.right*200)). Это forward и RIGHT, не вертикальный up; G28/2c/30 и34/38/3c. Порядок float32 операций сохранён. Локального relink/SetOrigin или нового alive gate после нанесения урона нет. Установить BYTE P50c=1 (m_bWaitingToFall);100f91b0(P,-10,20,20); затем fresh time→P4f4, BYTE P500=0. В local ветке view impulse даёт vuser3 приращения(+200,+400,+400), а в multiplayer передаются исходные(-10,20,20) через viewpunch event; downstream camera equivalence не доказана здесь.

Далее классифицируется первоначальный H, не результат factory: первый H.virtual50()==0 →wall sound; иначе второй отдельный H.virtual50()==1 →wall sound; иначе player-punch sample. Два callback могут дать разные результаты, поэтому не заменять одним snapshot. Обе ветви RandomLong(-5,5)+100, затем RandomLong(0,0) по10212f04(wall) либо10212f00(player); EmitSound channel0,1.0,0.8,flags0. На неизменном helper playerOnly обычно отсекает nonplayer, но native classification ветви сохраняются и не упрощаются.

Event1 завершение независимо от hit: RandomLong(-5,5)+100, RandomLong(0,0), table10212f08 taller_swing.wav, EmitSound channel1,1.0,0.8,0. Затем RandomLong(0,1); ненулевой результат вызывает1007b870. Callback lifetime не перевалидируется; hit/player могли измениться при damage/sound/event callbacks.

Event2: inverted-pitch MakeVectors10119240(&T.V.angles). Start=(origin.x,origin.y,f32(f64(size.z)*0.25+f64(origin.z))); четверть высоты считается через MULSD/ADDSD с одним итоговым float32 rounding. End.axis=f32(f32(G.forward.axis*90)+Start.axis). Вызов1011a7e0(Start,End,0,3,T.currentV.edict,&baseTrace). TraceResult56 bytes на стеке не очищен заранее. Hull3 и pHit+30 подтверждены wrapper/API evidence; fraction/allsolid/startsolid не используются этим caller.

Если rules10222ee4!=NULL и virtual20()!=0: signed index1..fresh G.maxClients. Для каждого10119680(index)!=NULL и private.virtualbc()!=0 вызвать1011a860(Start,End,3,fresh client.V.edict,&modelTrace). NonNULL modelTrace.pHit заменяет ТОЛЬКО baseTrace.pHit; остальные поля не копируются. Нет nearest-fraction comparison, occlusion comparison или раннего break. Итог — последний nonNULL hit в возрастающем порядке индексов, включая возможность заменить начальный hull hit. Same-entity exclusion здесь отсутствует; конкретная engine collision остаётся внешней границей. Start/End фиксированы, maxClients перечитывается после callbacks.

Итоговый pHit==NULL →немедленный возврат без звука. Иначе читать pHit.private7c и сразу virtuald0 без NULL-private guard. Если virtuald0()!=0 и factory100125e0(H.V)!=NULL: одним OR DWORD P5b4 |=6 (bits2|4), BYTE P3a8=1, health=0, P.virtual6c(P.currentV,1). Attacker — СОБСТВЕННЫЕ entvars игрока, не Taller; прямой Killed минует TakeDamage/TraceAttack/armor. Здесь нет ещё одного alive check, а базовый hull hit может быть не из фильтрованного client loop. После Killed RandomLong(-5,5)+100, EmitSound(T.currentV.edict,channel1,"taller/taller_stamp.wav",1.0,0.8,0,pitch). Player flag3a8 не назван и его все consumers остаются отдельным вопросом.

Если final hit не player либо factory далNULL: RandomLong(-5,5)+100, RandomLong(0,0) по wall sample10212f04, EmitSound channel0 с той же громкостью/attenuation. Нет swing/voice для event2. Локальный handler не сбрасывает death bits, waitingToFall или player3a8; соответствующие downstream/reset пути не объявляются восстановленными этим пакетом.

## 0x1007be10 — CTaller_IgnoreConditions

Возвращает базовую маску IgnoreConditions, всегда дополненную300h.

ECX=T,noargs RET. CALL100bf880, OR EAX,300h, RET. Нет activity, time или cooldown gate как у Sawer; не переносить оттуда условия. Само поле m_afConditions не записывается.

## 0x1007be20 — CTaller_Killed

Обрабатывает смерть с memory80 latch, статистикой и owner callback; gib gate исследованного бинарника всегда false.

Thiscall(attackerV*,gibPolicy), RET8. При BYTE T2ec&80h уже установлен →1008ac70(gibPolicy)→0→return. Helper10087940 в предусмотренной true ветви сам RET0, но при исходном always-false gate не достигается. Первый вход читает attacker.edict20c без NULL attacker guard; NULL edict заменяется PEntityOfEntOffset(0). При nonNULL private и virtuald0()!=0: T200&04000000h выбирает INC player670, иначе INC674; затем100befc0(T,stringBase+current classname,player). Имена counters не придуманы. Latch ещё не установлен во время stats callback.

Затем T2ec OR80h; EmitSound(current V.edict,channel1,"common/null.wav",1.0,0.8,0,100). В отличие от Sawer, дополнительного stop chainsaw loop нет. T180 OR100h, T228=8. Fresh V.owner19c (NULL→PEntityOfEntOffset(0)); при nonNULL private вызвать owner.virtual54(T.currentV). Затем1008ac70(gibPolicy) снова0. Если fresh V.flags1a8&20h: T.touch7c=0, virtual144 BecomeDead100876d0, перечитать V. Только ordered health<-99 записать0; равенство и NaN пропускаются (COMISS/JBE). T228=8 ещё раз. Нет собственного remove, base Killed или прямого DeathSound callback; EAX не нормализуется как status.

## 0x1007bf90 — CTaller_PainSound

Условно запрашивает taller_pain.wav, предварительно потребляя RNG для pitch и gate.

ECX=T,noargs RET,slot238. RandomLong(0,9)+95 сохранить pitch; затем RandomLong(0,5). Только signed result<2 вызывает третий RNG(0,0), table10212efc, EmitSound(channel2,1.0,0.8,0,pitch). При result>=2 звука нет, но два RNG уже выполнены. Не заменять другим распределением или gate до pitch RNG. Внешние time/alive gates отсутствуют в этом теле.

## 0x1007c000 — CTaller_Precache

Запрашивает модель Taller и десять sound precache вызовов, включая повтор ресурса pain через два разных pointer slots.

ECX=T,noargs RET. Model helper10116990: current V.model!=0→fresh stringBase+ID, иначе"models/taller.mdl". Потом10116a30 в порядке10212f00 player_punch,10212f04 wall_punch,10212f08 swing,10212ef4 pain,10212ef8 alert,10212efc pain,10212f0c die. Далее literal taller_stamp.wav, taller_player_impact.wav, taller_step.wav. Общая папка всех samples taller/. Результаты не проверяются; precache player_impact не доказывает, что рассмотренный event handler его проигрывает (такого вызова там нет).

## 0x1007c0a0 — CTaller_SetActivity

Для двух melee activities выбирает обычную атаку или stamp по состоянию enemy, но сохраняет в m_Activity первоначально запрошенное значение.

Thiscall(requestedActivity), RET4. Сначала engine GetModelPtr10223070(current V.edict), результат не используется. Если requested не1eh/1fh, lookupActivity=requested. Иначе проверяет EHANDLE T184 через10017780, затем fresh private100177a0 и virtuald0. Для player снова resolve, читать V.fuser3(260): nonzero ИЛИ NaN включает stamp; только ordered ±0 требует ещё одного resolve и V.flags1a8&4000h. При успехе выбирается1fh, иначе1eh. Нет самостоятельного alive/health gate. Повторные EHANDLE resolves не заменены одним snapshot; invalidation между ними может дать NULL dereference. При stamp ещё rules!=NULL/virtual20()!=0 вызывает100177a0 с неиспользуемым результатом; это не дополнительный selector и не player store.

Lookup1000e950(T,selectedActivity), затем T214=requestedActivity независимо от результата и выбранной animation activity. T218 ideal activity здесь не записывается. Поэтому requested30 может храниться как30 при sequence stamp(activity31), и наоборот при fallback. Если signed sequence<0: AlertMessage(1,"%s has no sequence for act:%d\n",classname,requested), fresh V.sequence12c=0; без frame reset/ResetSequenceInfo/yaw в error ветви. Иначе если sequence отличается либо Tfc==0, V.frame134=0; записать sequence,1000e9e0 ResetSequenceInfo,virtual1c0 SetYawSpeed. Не форсировать reset при неизменной looping sequence.

## 0x1007c1f0 — CTaller_SetYawSpeed

Читает cof_monsterhumanyawspeed, обрезает float к signed integer и записывает обратно как float yaw_speed.

ECX=T,noargs RET,slot1c0. CVarGetFloat1022302c ST0→FSTP float32→CVTTSS2SI→CVTDQ2PS→fresh Vb0. Не прямое float copy. Masked invalid/overflow даёт integer80000000h, затем float−2147483648; unmasked FP exception здесь не перехватывается.

## 0x1007c230 — CTaller_Spawn

Настраивает модель, увеличенную collision box, HP и monster state, затем вызывает inherited MonsterInit.

ECX=T,noargs RET. Virtual30 Precache; SetModel custom V.model/stringBase либо models/taller.mdl. CVarGetFloat("cof_monsterhumanscale")→ST0→float32→CVTTSS2SI signed q. EAX+=EAX с32-bit wrap; maxXY=float32(signed wrapped 2*q), minXY=float32(signed wrapped NEG(2*q)). SetSize1011a030(V,(minXY,minXY,0),(maxXY,maxXY,168)). Это удвоенная целочисленная ширина, не float scale модели или всего bbox. Нет positive/range validation; masked invalid conversion→80000000h, удвоение wraps0 и даёт нулевую XY ширину.

После SetSize: solid3,movetype4,bloodcolor T31c=247. Только ordered health==±0 заменяется float[102267bc]; nonzero/NaN сохраняются. Writer100afa5e..6e связывает global со sk_taller_health. View_ofs=(0,0,28), T208=.5,T224=0,T304=340h; затемvirtual13c MonsterInit. No derived extra init, собственный think или hardcoded HP здесь не доказаны; смысл наследуемых capabilities определяется базовыми consumers.

## 0x1007c380 — CTaller_TakeDamage

До базового TakeDamage условно вызывает pain callback и передаёт исходные аргументы без масштабирования урона.

Thiscall(inflictorV*,attackerV*,float damage,DWORD bits), RET10h. Если virtualbc()!=0 и BYTE T1fc==0, virtual238→1007bf90. Для конкретного Taller bc→10013550 проверяет deadflag!=2, не health>0. Далее1008bc50(T,исходные четыре аргумента), EAX сохраняется как результат. Нет локального skin/type gate, force или30% как у Sawer. Pain/RNG могут произойти до отказа base damage; не переносить их после него.

## 0x1007c3d0 — Export_monster_taller

PE export monster_taller ordinal708 — один JMP1007b7b0, сохраняющий factory ABI.

Пять native bytes. Развёрнутая Ghidra C factory в export-файле не является вторым телом поведения. Сам thunk не делает Spawn или AI scheduling.

## 0x10119240 — Engine_MakeVectors_InvertedPitch

Копирует angles и инвертирует только sign bit pitch перед engine MakeVectors.

cdecl(const float* angles), RET. Стековая копия12 bytes: yaw/roll без изменений, pitch XOR80000000h через XORPS constant101a13e0. Это bitwise sign flip включая ±0/NaN sign, не вычитание с clamp. Engine10222f94 получает указатель на временную копию; исходный angles не записывается. NULL input не защищён. GS cookie проверяется helper1013dbb3; разбор всего security runtime не заявлен. Применяется Taller stamp и generic monster melee; no retained output vector — engine обновляет свои globals.

## Поддержка 0x10119320 — Engine_MakeVectors_Forwarder

Передаёт исходный аргумент engine MakeVectors без копирования и инверсии pitch.

Native JMP DWORD PTR[10222f94],6 bytes, cdecl float pointer ABI наследуется от engine. У wrapper нет собственного RET, NULL guard или local writes. Runtime function pointer не прочитан исполнением; идентификация слота следует из закреплённого engine API binding/eiface layout, а не из live address.

## Поддержка 0x1011a7e0 — Engine_TraceHull_NormalizeNoMonsters

Нормализует третий аргумент в полный DWORD0/1 по точному сравнению с1 и tail-calls engine TraceHull.

cdecl(start*,end*,int noMonsters,int hull,edict* skip,TraceResult*), caller очищает24 bytes. XOR EAX; CMP[EBP+10],1; SETE AL; запись полного EAX обратно в argument slot; затем JMP[10222fd0]. Любое значение кроме1, включая2 и отрицательные, становится0. Остальные аргументы не меняются. Wrapper не очищает TraceResult, не проверяет pointers/hull/fraction; реальное collision поведение принадлежит движку.

## 0x1011a860 — Engine_TraceModel_Forwarder

Прямой tail-call engine TraceModel с пятью исходными аргументами.

Native JMP DWORD PTR[10222fd4],6 bytes. cdecl(start*,end*,int hull,edict* model,TraceResult*), caller очищает20 bytes. В отличие от TraceHull wrapper, нет noMonsters аргумента/нормализации или skip-policy. Не выполняет собственную nearest-hit или visibility проверку; выбор последнего pHit делает caller.

## Оригинальная модель и оставшиеся границы

`models/taller.mdl`: SHA256 `dbbbf958ef055a55054359882750b2ea3dfadf945e349f54c6b0d5344f6bfb05`,515280 bytes,IDST/version10. Захвачены8 sequence records,5 events,21 hitboxes. Idle:activity1,weight4,30fps/61frames,loop. Attack:activity30,weight1,30fps/51frames,event1 frame10. Stamp:activity31,30fps/61frames,event2 frame32. Walk:activity3,40fps/61frames,loop,event3 frames1/30. Turnleft/right:activities15/16,30fps/31frames; death:activity36,30fps/31frames,event2001 frame20; flinch:activity26,30fps/31frames. Остальные weights1, nonloop, options events пустые. Death event2001 передаётся base handler; его runtime доставка и итоговое отображение не проверены. Event frame не равен гарантированному wall-clock deadline.

Закрыт прежний pending writer1007b970 для death bits и связь выбора stamp с original model. Сохраняются вопросы: downstream/reset P3a8/4f4/500/m_bWaitingToFall и всего death mode, полное PlayerDeathThink, inherited schedule/task/attack eligibility, динамическое состояние EHANDLE и callbacks, live cvar values, save/restore и runtime parity. Наличие описания всех локальных тел Taller не означает восстановление всей игры или всех вызываемых функций.
