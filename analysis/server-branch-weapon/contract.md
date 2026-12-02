# CBranch: самостоятельная ветка, lifecycle, атаки и motion-анимации

PASS222. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полные13 сохранённых C и13 native bodies, четыре неизменённых support bodies; ни одна большая функция не считается разобранной по одному фрагменту. Static only: DLL/игра не запускалась, ресурсные модели не менялись. Перенос в собираемые исходники и runtime equivalence не заявляются.

Обозначения: W=this weapon, WP=[W+4], P=[W+160], V=[P+4], G=[10223188], S=[G+98], R=[10222ee4]. Адреса и смещения hex, анимационные номера и секунды decimal. Поля W168=id, W1cc/1d0/1d8=primary/secondary/idle deadlines, W128=native m_iSprintState (в этой state machine также содержит jump5), W12c=motion deadline, W140=suicide state, W1f0=reload state. Названия полей/общих помощников и runtime-границы взяты из зафиксированных соседних контрактов, а их чтения/записи здесь проверены в native.

## Общий ABI длительности и планирования

`Anim(n)` ниже = W.virtual198(n,1,0), текущая таблица CBranch связывает её с1011f5d0. Каждый запрос длительности заново читает **P.pev.weaponanim21c**, заранее PUSH sequence; затем PUSH WP.edict→engine GetModelPtr10223070→ADD ESP,4; PUSH returned model→1000f390(model,sequence)→cleanup8. В C второй аргумент ошибочно прикреплён к GetModelPtr. Получается длительность текущей weapon animation из модели **weapon edict**, не player model и не гарантированно из переданного только что номера n.

Support1000f390 возвращает x87 ST0: NULL model, signed index>=numseq или signed numframes<=1 дают0; иначе float32(signed(numframes−1))/fps через DIVSS. Нет guard index>=0/fps>0/finite. Holster/Primary/Idle складывают ST0 с fresh float now через x87 FADD и сохраняют float32; motion сначала FSTP→float32 d и затем SSE arithmetic. Нельзя считать все сроки равными при callbacks, меняющих модель/sequence/time.

Player.virtual8 по vptr101a4da8 =1000e1f0: wrapper передаёт неизменённые float bits в P.virtual4(delay,0), RET4, сам nextthink не пишет. Player.virtual4 связывается native slot с10017110: parent-aware scheduling, clock globals либо pev.ltime при movetype7, отдельные parent/children/flag20 ветви в server-entity-predicates. Поэтому ниже0.37/0.30 — переданные относительные задержки, не обещание фактического попадания ровно через столько wall-clock секунд. Сначала scheduler callback, затем заново P=[W+160] и запись P78: owner может быть изменён callback.

FP guards описаны при masked exceptions: COMISS(deadline,now)/JA отклоняет только ordered future, equality и unordered проходят. COMISS(now,deadline)/JBE требует строго ordered now>deadline, equality и NaN отклоняются. Декомпилятор часто заменяет первые на <= и теряет unordered поведение. SSE MOVSS в int-поля C — сохранение float bits, не численное float→int преобразование.

## 0x100253f0 — GetClassPtr_CBranch_EnsurePrivateData

Фабрика CBranch,92-byte cdecl(pev). NULL pev→CreateEntity→edict+80 при успехе; уже существующий edict.private7c возвращается без class guard/Spawn. При отсутствии private PvAllocEntPrivateData(edict,0x200), запись vptr101ab174 и W.pev. Native EAX — private pointer, не void из C. Allocation failure заканчивается NULL+4 write, CreateEntity failure — NULL pev dereference: это не безопасные return paths.

RTTI: [101ab170]=COL101f95c0, type1021cbe0, name `.?AVCBranch@@`. Выбранные slots:2c→10025d80 Spawn,30→10025af0 Precache,38→1011ede0 Save,3c→1011e7a0 Restore,13c→10025610 GetItemInfo,144→10025450 Deploy,14c→10025670 Holster,158→100256e0 ItemPostFrame,198→1011f5d0 animation sender,1a4→10025b80 Primary,1a8→10025cc0 Secondary,1c4→10025e50 Idle,1cc→10025d70 returns1,1d4→10025550 auxiliary idle. Shared save/restore привязаны к base weapon, не к отдельным CBranch overrides; полного описания всей наследуемой сериализации здесь нет. Остальные поля allocation локально не инициализируются, zero-fill зависит от engine.

## 0x10025450 — CBranch_Deploy_FirstPickupAndRulesModel

Deploy читает BYTE[P+3f4+W168], без range check id. Если он0: при R==NULL сразу перейти к обычному deploy без pickup voice/message; если R существует и R.virtual20==0, emit100fc9f0(P.edict,channel2,`weapons/branch/branch_first_get.wav`,1,.8,0,100), затем10119810(P,`Думаю, это лучше, чем ничего...`,style0,broadcast0). Если bit уже ненулевой — оба initial callbacks пропустить.

После этого ЗАНОВО R/virtual20: при R!=NULL и результате!=0 DefaultDeploy1011c1a0(W,`models/weapons/branch/v_branch.mdl`,`police/models/weapons/branch/p_branch.mdl`,animation1,`crowbar`,0,0), return. На этом пути pickup byte не устанавливается. Два rules queries не объединять: callbacks могут менять состояние. По ранее закреплённой ABI slot20 — multiplayer predicate; native выбор описан независимо от этого имени.

На обычном пути повторно читает fresh P/id/pickup byte. Если0, пишет1 ДО DefaultDeploy и выбирает animation14; иначе animation1. Остальные параметры: v_branch,`models/null.mdl`,`crowbar`,0,0. Успех helper не проверяется, rollback pickup byte при failure отсутствует; EAX helper сохраняется до RET. Ни W128, ни W140 этот Deploy явно не сбрасывает, в отличие от ряда других оружий. First-pickup звук/text и first animation имеют разные gates: NULL rules пропускает звук/text, но позволяет byte/animation14.

## 0x10025550 — CBranch_AuxiliaryIdleRandomAnimation

Auxiliary callback virtual1d4. Один snapshot now: последовательно W1cc,W1d0,W1d8 через COMISS/JA; ordered future любого запрещает, equality/unordered проходят. Затем W128==0 и W140==0. RandomLong(0,599); только exact50 делает второй RandomLong(0,2). Его exact0→Anim9,1→Anim10,2→Anim11, прочие→без animation. При обычном inclusive uniform RNG шанс первого gate1/600 на вызов, не «раз в600 секунд».

Нет собственных store deadline или cooldown; эффекты Anim принадлежат helper. RNG не вызывается при отказе gates. Вход не проверяет owner/stamina/alive, W1f0 или W1d4. Shared base frame1011d560 вызывает virtual1d4 безусловно в своём ранее описанном порядке; поэтому это не отдельный engine Think и не доказательство конкретной частоты кадров. Plain RET.

## 0x10025610 — CBranch_GetItemInfo

thiscall(out),RET4,полный EAX1. Записывает out.name18=WP.classname+S; ammo1 pointer08=0,maxammo1_0c=−1,ammo2 pointer10=0,maxammo2_14=−1,clip1c=−1,slot00=2,position04=0,id20=16decimal,weight28=1. Структурные названия проверены pinned SDK ItemInfo layout, непосредственные offsets проверены native.

out.flags24 **не записывается**, поэтому нельзя считать его0 без вызывающего initialization. Нет NULL out guard, проверки WP.classname, heap allocation, выдачи ammo или автоматического заполнения остальных полей. Этот ID16 совпадает со Spawn; base arrays/внешние menu consumers остаются за границей локального тела.

## 0x10025670 — CBranch_Holster_AnimationDurationLock

Безусловно Anim2, затем общий native duration ABI: current weaponanim из fresh P, model из W.edict. Сложить returned ST0 с fresh global now через x87 FADD и округлить один раз доfloat32; заново P=[W+160], записать P308. Plain RET: дополнительных stack args не читает и не очищает.

Не ставит фиксированную секунду, не очищает P78/nextthink и не отменяет отложенный удар. Нет локальных reset reload/sprint/suicide, проверки завершения animation или helper success. Callback cancellation при смене предмета — отдельный вопрос callers/base lifecycle, не подразумеваемый эффект Holster.

## 0x100256e0 — CBranch_ItemPostFrame_JumpAndMotionState

Полный native100256e0..10025aea. Сначала cached P=[W160], compute saved speedXY: MULSS(x,x),MULSS(y,y),ADDSS→double→SQRTSD→float32, из V.velocity20/24. Если ordered0>double sum, callCRT1016be90 вместо SQRTSD; NaN идёт SQRTSD. Даже при reload/suicide blocked эта начальная арифметика уже выполнена. Motion блок допускается только W1f0==0,W140==0,W128!=2 и **ordered now>W1cc**. Все пути после него вызывают1011d560(W) exactly once и возвращаются; это CALL перед epilogue, не tail jump.

Jump stage:100f5da0(cached P) возвращает0/1 из BYTE[P3aa] m_bJustJumped без clear. Если nonzero и W128==0, поставить W128=5 перед Anim12; duration округлить в float32 d; W1cc=float32(double(d)*double0.5+double(now)), W12c=float32(d+fresh now). Если getter0 и W128==5: Anim13; d; W1cc=float32(d+now), W128=0, W1d8=float32(d+fresh now). Если getternonzero,но state!=0, ни start, ни exit не исполняется. После этого исполнение продолжается в следующие самостоятельные if; выход из5 может в том же вызове разрешить state1.

Motion entry: saved speedXY должен быть ordered>0, fresh V.flags&0x40000 ненулевой, W128!=5 и!=1. Тогда W128=1 ДО Anim5; d; W1cc=float32(d+now), W12c=float32(d+fresh now). Здесь primary lock использует **полную duration**, а не половину как jump-entry. Нативное имя m_iSprintState не делает бит40000 автоматически стандартным SDK sprint-флагом; pinned SDK называет этот же bit FL_IMMUNE_SLIME, CoF consumption здесь фиксируется по числу без переименования.

Motion loop: заново P/V; flag40000, saved speed ordered>0, state!=5,state==1, strict ordered now>W12c. Только тогда повторно вычисляет speed из свежих V.velocity x/y (та жеfloat sum→double sqrt→float форма). UCOMISS newSpeed,0 /LAHF/TEST44/JNP пропускает Anim6 лишь при **ordered exact zero**; ненулевой И unordered newSpeed идут в Anim6. После Anim6 duration d; W12c=float32(d+fresh now); заново P для следующего stage. Saved initial speed при этом не заменяется новым; поздние decisions используют именно прежний stack snapshot.

Motion exit: отсутствует fresh flag40000 ИЛИ saved initial speed ordered<=0; если flag есть и saved speedNaN, COMISS0,speed/JB пропускает exit. Затем strict ordered now>W12c,state!=5,state==1. Anim7,d; W1cc=float32(d+now),W128=0,W1d8=float32(d+fresh now). В отличие от Glock здесь duration реально используется, нет фиксированных0.33/0.35. Ветка после loop equality skip сохраняет XMM1=0; остальные skip paths явно XORPS XMM1 перед exit, что проверено native.

Порядок jump→entry→loop→exit не взаимоисключающий switch. Shared frame вызывается ПОСЛЕ всех этих mutations даже когда весь motion блок отклонён. Нет локального изменения физической скорости, расхода stamina, player jump latch или primary attack scheduling; это animation state/prepass. Изменения owner/time/model callbacks остаются observable, нельзя кэшировать всё на входе. CRTsqrt exceptional internals, producer flag40000/jump latch и весь shared frame описываются отдельными пакетами/оставшимися связями.

## 0x10025af0 — CBranch_Precache

Порядок helper calls:10116990(v_branch),10116990(w_branch),10116990(null.mdl);10116a30(branch_hit.wav),10116a30(branch_swing.wav); если W16c!=0→10116940(custom view string_t),затем если W170!=0→10116940(custom world string_t);10116a30(branch_first_get.wav). В конце при R!=NULL и R.virtual20!=0 дополнительно10116990(police p_branch). Все пути plain RET.

Не заменяет defaults custom-моделями в precache list: default три precache всегда раньше optional custom. Результаты helpers не используются для ветвления/fallback. Их full contracts в server-resource-precache: строковые модели/звуки имеют проверки существования; тут нет загрузки shader/RTX, изменения ресурсов, allocation viewmodel, проверки ammo. Полные пути строк закреплены evidence.json. Отсутствие police model на ordinary branch — фактический conditional, не утверждение о её отсутствии в ресурсах.

## 0x10025b80 — CBranch_PrimaryAttack_ScheduleBranchHit

Первый guard COMISS(W1cc,now)/JA запрещает ordered future; equality/NaN допускаются. Затем W128==0,W140==0. Нет локальных stamina/alive/ammo/W1f0/secondary deadline/grounded guards. RandomLong(0,1): exact0→Anim3,exact1→Anim4. Оба затем fresh P.virtual8(floatbits3ebd70a4≈0.37), ПОСЛЕ scheduler снова P и P78=100e6e90/CBasePlayer::MeleeHitThinkBranch. После этого current sequence/model duration→x87(now+d)→W1cc.

При out-of-range RNG пропускаются ТОЛЬКО Anim3/4, scheduling/P78 и primary deadline; общий хвост всё равно выполняется. Хвост:100ea240(freshP,`branch_attack`,0) для body animation; emit100fc9f0(freshP.edict,channel1,`weapons/branch/branch_swing.wav`,1,.8,0,100); ещё раз current sequence/model duration→x87(now+d)→W1d8. Второй duration запрос не переиспользует первый: body/sound callbacks могут поменять состояние. Sound всегда после body request.

Полный consumer100e6e90 ранее разобран в server-player-branch-knife:40-unit line/hull/refinement, dynamic sk_cof_branch10226848, damage/impact sounds/shakes. Здесь установлена отсутствовавшая producer связь самостоятельной ветки; двойное оружие имеет отдельный producer с0.34 и другими gates, их нельзя уравнивать. Урон здесь не наносится синхронно и не зависит от boolean return scheduling. P78 не очищается этой функцией; engine/player dispatch, смена owner/предмета и отмена pending Think остаются внешними.

## 0x10025cc0 — CBranch_SecondaryAttack_ScheduleWeaponMelee

Один now snapshot, сначала W1cc иW1d0 через COMISS/JA, затем W128==0,W140==0; equality/unordered проходят time guards. Fresh P.virtual8(floatbits3e99999a≈0.30), после него freshP78=100f9790/CBasePlayer::WeaponMelee. Далее100ea240(freshP,`branch_melee`,0),Anim8, fresh now ADDSS1.0; одинаковые float bits последовательно W1d8,W1d0,W1cc. Не W1d4, не P308, не delay0.37.

Нет local primary RNG/swing audio/branch damage. Consumer100f9790 закреплён server-weapon-melee: active-weapon guard,32-unit trace pipeline, integer-truncated sk_cof_weapon_melee, свой vocal/recoil/swing/impact порядок. Поэтому вторичный удар — общий weapon melee, а не второй вариант40-unit BranchHit. Здесь отсутствуют stamina/health/reload guards; admission иных levels не доказана их отсутствием в этом body. Scheduler не исполняет hit сразу и сам callback назначается после него.

## 0x10025d70 — CBranch_Virtual1cc_ReturnTrue

Полное6-byte body: MOV EAX,1;RET. CBranch.vtable+1cc прямо связывает этот callback, без аргументов/полей/таймеров/engine calls. Старшие биты EAX определены, не только AL. Семантическое имя virtual метода не подтверждено здесь, поэтому не называть его IsMelee/CanDrop/UseDecrement по одному возвращаемому1.

Отдельное восстановление имени требует native callers и соседнего vtable layout. Эта маленькая функция описана точно, но не используется как доказательство способности бросить ветку, unlimited ammo или client prediction. Slot1d4 — другой callback10025550, а поля W1cc/1d4 не являются vtable offsets того же назначения.

## 0x10025d80 — CBranch_Spawn

Сначала WP.classname=`weapon_branch` literal101ab34c−S, затем W.virtual30 Precache. Fresh W170 custom world либо default w_branch→engine SetModel(W.edict,path); после чтения W170 и до выбора custom/default W168=16decimal. W1e4 clip=−1,1011d150(W) FallInit, потом inventory script. Таков порядок: FallInit вызывается ДО установки script110, WP160 и stored world string10c, а не tail после всех полей.

Если W110==0, loop вычисляет literal101ab380 `inventoryitems/weapons/weapon_branch.txt`−freshS и пишетW110; JE назад использует ZF непосредственно от SUB ECX,S, не reread поля. Если difference0, цикл продолжается. Затем ненулевойW174 заменяетW110. Fresh WP160 получает raw DWORD99decimal (не float99); W10c получает **default** w_branch literal101ab35c−freshS, даже если SetModel выбрал customW170. Это различие действующей модели и сохранённой строки нельзя устранять. Нет явных reset W128/W140/Ppickup-byte здесь; shared FallInit может менять своё состояние по отдельному контракту.

## 0x10025e50 — CBranch_WeaponIdle_AnimationDuration

Сначала1011ab20() черезST0→float32 локально. COMISS W1d8 с этим snapshot/JA; затем fresh global now snapshot для W1cc иW1d0 через JA. Ordered future любого отменяет, equality/unordered допускаются. Без W128/W140/W1f0 checks вызываетAnim0, current sequence/model duration, x87 fresh now+d→float32W1d8. Plain RET.

Не задаёт постоянную idle delay и не вызывает RNG. Gates не равны auxiliary virtual1d4: здесь другой источник первого time, нет двух state gates, другая animation и собственное deadline update. Caller может ограничивать доступность отдельно; при прямом входе локальных запретов sprint/suicide нет. Duration0 приводит к now, без минимального frame clamp.

## 0x10025ee0 — weapon_branch_ExportThunk

PE export ordinal813 `weapon_branch`: пять native bytes E9→100253f0. Передаёт исходный entvars factory, не вызывает Spawn сам. Ghidra C разворачивает всё factory body в export, но это единственный tail thunk, не вторая реализация allocation. Связь с CBranch подтверждена factory vptr/RTTI и selected vtable, не только именем строки.

Полная маршрутная карта: export→factory→external Spawn→Precache/SetModel/FallInit/script; Deploy pickup/rules model; Primary→player scheduler≈.37→P78 BranchHit40; Secondary→scheduler≈.30→P78 WeaponMelee32; PostFrame jump/motion prepass→shared frame→virtual auxiliary/attack/idle callbacks. Общие consumers и helpers не считаются новыми карточками. Восстановление точного порядка callbacks важнее унификации с Glock/dual branch.

# Очередь после PASS222

13 локальных полных body снимаются с pending после replay/PE/native/ABI проверок. Исторические пакеты player branch, dual deferred, generic melee, Glock frame и defaults не переписываются; эта новая связь дополняет их. Остаются native имя virtual1cc/все incoming references, aliases/resets pickup3f4 иmotion fields, flag40000/jump-latch producers, owner/Think cancellation при смене/сохранении, весь inherited persistence, map availability и модели/animation assets/runtime parity. Нельзя объявлять все оружия или исходники игры восстановленными по завершению одного класса.
