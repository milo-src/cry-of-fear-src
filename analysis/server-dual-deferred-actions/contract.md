# Dual weapon: phone, branch and switchblade action scheduling

Pass186. Static original hl.dll only; seven new primary entries, six full support bodies and one bounded right-frame dispatch. W=CDualWeapon, P=[W+160], V=[P+4], R=global102118c0; offsets/addresses hex. Mode is the low byte of one stack DWORD: nonzero is primary W204, zero secondary W200. Native routes in server-dual-frame bind IDs2/6/16 to phone/switchblade/branch respectively; ID6 is not a lantern. All three action entries are thiscall ECX=W, RET4, not cdecl no-argument methods.

The four 15-byte right-hand wrappers below contain no trace/damage implementation: saved Ghidra C expands their jump destinations. Their target CBasePlayer bodies remain pending, independently of these now-reviewed forwarding entries. Exact PE names and ordinals corroborate both sides of each transfer.

## 0x100338b0 — CDualWeapon_PhoneLightAction_DeferredByHand

Запускает animation включения/выключения света телефона и откладывает изменение player state; способ планирования зависит от руки.

Сначала P.V.flags1a8: bit40000 должен отсутствовать,bit200 присутствовать. Далее нет собственной проверки attack deadline, W128/R110, suicide state, pressed input, battery или ID; допуск caller нельзя подменять условием внутри этого body. Mode lowbyte определяет ветку, а P1e98 допускается только exact0/1. Иные значения ничего не запускают.

Mode0: P1e98==1→W.virtual8(floatbits3f28f5c3≈0.66),animation8; state0→W.virtual8(floatbits3e6b851f≈0.23),animation4. После scheduler fresh W78=10033810 (CDualWeapon::MobileFlashToggle), затем fresh W.virtual198(sequence,1,0). Важен порядок scheduler→callback assignment→animation, не assignment-before-schedule. После animation fresh now ADDSS1.0; одни биты сначалаW1d0,затемW1d8. Не пишетW1cc/R118/R11c. Item scheduler1011f680 использует x87(now+floatDelay), сужает один разfloat32 и копирует вW58/WV.nextthink. Сам action не меняетP1e98 немедленно.

Mode!=0: первый IF дляP1e98==1 записывает R118=9 и R11c=float32(double(now)+double0.66), затем10038f10(R,currentP,8). После animation fresh now ADDSS1.0→Rf0=102119b0,затем W1cc. ПОСЛЕ этого новый currentP и отдельный IF P1e98==0: R118=8,R11c=float32(double(now)+double0.23),10038f10(R,currentP,4),fresh now ADDSS1.0→Rf0,W1cc. Это два IF, не immutable if/else: callback mutation может запустить обе animation и заменить первый event вторым. Если первый IF не выполнен, второй проверяет уже сохранённого начального P без промежуточного callback. W78/W1d8/W1d0 здесь не пишутся.

Right frame использует строгий ordered now>R11c и positiveR118; code8 выставляет состояние1,code9 состояние0, затем R118 очищается после действия. Поэтому queued code хранит направление, тогда как main callback10033810 позже ТОГГЛИТ свежее state. Это различное поведение при внешнем изменении P1e98 до выполнения. R.e8 назначается frame, этот launcher его не обновляет; shared global не превращается в per-player queue.

Полный support10033810: если текущее P1e98==0, то приP1f14==0 условно ставит P5d0 bit1 и снимаетbit2, затем независимо отgate P1e98=1. При oldstate!=0 сначала P1e98=0, затем условно снимаетbit1/bit2. Right code8 делает flags→state1,code9 flags→state0; у main-off порядок state0→flags. P1f14 остаётся неизвестным gate, не придуманным именем. Ни launcher,ни callback не отправляют отдельный light message/звук, не расходуют battery и не очищают W78; renderer и cancellation отдельно.

## 0x10035f40 — CDualWeapon_SwitchbladeSwing_SchedulePlayerHit

Проигрывает один из трёх взмахов ножа, звук и планирует CBasePlayer::MeleeHitThinkSwitchblade через Think игрока для обеих рук.

Mode!=0 выбирает W1cc,mode0 W1d0. Сначала COMISS(deadline,now)/JA: ordered future запрещён, equality допускается, unordered не даётJA приmasked FP exception. Затем flags40000 отсутствует/200 присутствует, W128==0, DWORDR110==0. W140/health/stamina/pressed state этот body не проверяет. RandomLong102230b0(0,2) вызывается ровноодинраз:0→sequence8,1→18,2→19. Nonzero mode посылает10038f10(R,currentP,seq),zero вызываетW.virtual198(seq,1,0). В case2 native PUSH EAX после двух SUB передаёт0 третьим аргументом, не исходное RNG2. Неожиданный RNG вне0..2 пропускаетanimation, но продолжает звук/планирование/таймеры.

EmitSound100fc9f0(currentP.edict,channel0,"weapons/switchblade/switchblade_swing.wav",volume1,attenuation0.8,flags0,pitch100); источник player edict, не WV.edict. Затем свежийP.virtual8(floatbits3e23d70a≈0.16); только ПОСЛЕ его возврата свежийP78=100e87d0. Оба mode используют именно player scheduler/Think. Это НЕ постановка R118=2, хотя right-frame dispatcher знает code2 и существует wrapper10038e50. СтарыйPThink может быть перезаписан; при callback изменении owner schedule и assignment могут попасть разным объектам.

Player vtable101a4da8+8→1000e1f0 передаёт(delay,0) вvirtual4→10017110, parent-aware scheduler. Нельзя безусловно заменить его W58/WV.nextthink=G.time+delay: clock/parent policy описана server-queue-b/contract-parent.md. После assignment mode!=0 заново читает W204 и вызывает10031dd0(id), mode0 W200. Helper возвращает float32 interval, расширенныйST0, затем x87 FADD freshnow/FSTP в W1cc либоW1d0. Для неизменного ID6 interval=float32(0.8),но если animation/sound callbacks менялиID, используется свежийID,не жёсткая0.8.

После attackdeadline ещё один now read; float→double +literal1.2→float. Mode!=0 пишет толькоRf0=102119b0,mode0 толькоW1d8. R118/R11c не меняет. Нет непосредственного damage trace, ammo update, swing-state latch или Think clear. Callback target100e87d0 и его damage/effects остаются отдельным pending body; не переносить в этот launcher большой inline-псевдокод из forwarding wrappers.

## 0x10030e90 — CDualWeapon_BranchSwing_ThinkOrRightEvent

Запускает взмах веткой sequence17; основная рука ставит Think игрока, другая ставит глобальное отложенное событие10.

Mode lowbyte выбирает W1cc/W1d0; COMISS(deadline,now)/JA отклоняет толькоorderedfuture. Saved C рисует ordered<=, но native приmaskedunordered не даётJA — это различие сохранено. Затем flags40000 отсутствует,200 присутствует. В отличие от ножа здесь НЕТ W128/R110 gates, W140/stamina/health gates тоже отсутствуют. RandomLong(0,1) обязателен: оба штатных результата ведут к одному и тому же sequence17/schedule; вызов нельзя удалить как якобы лишний, он меняет RNG state. Out-of-range skips только animation/schedule/attackdeadline, затем всё равноsound/idledeadline.

Mode0 при RNG0/1: W.virtual198(17,1,0),freshP.virtual8(floatbits3eae147b≈0.34),послеscheduler freshP78=100e6e90 (CBasePlayer::MeleeHitThinkBranch). Fresh now ADDSS1→W1d0. Mode!=0:10038f10(R,currentP,17),затемfresh now pointer; R118=10,R11c=float32(double(now)+double0.34). Тем жеG pointer,но отдельным load time ADDSS1→W1cc. W78/P78 не назначаются этимmode. Right event delay computed asdouble0.34,player scheduler получаетfloat0.34; это не bit-identical формулы для всех time values.

После обеих ветвей,включаяRNGout-of-range: EmitSound(currentP.edict,channel1,"weapons/branch/branch_swing.wav",1,0.8,0,100). Затемfresh now ADDSS1;mode!=0→Rf0,mode0→W1d8. Cooldown считывает time ДО sound,idle ПОСЛЕ sound. Нет attack-interval lookup: здесь именно1second,даже если10031dd0(16) возвращает1.5. Нет immediate hit/damage или event self-clear. Достигнутый right code10 вызывает player100e6e90 напрямую,а не wrapper10038de0; dispatcher послеcallback очищаетR118 и не проверяетNULLowner на этойветке.

## 0x10038de0 — CDualWeaponRight_MeleeHitThinkBranch_ForwardOwner

Экспортordinal180: при ненулевом R.e8 передаёт управление CBasePlayer::MeleeHitThinkBranch,иначе возвращается.

Ровно15 native bytes: MOV ECX,[ECX+e8];TEST ECX,ECX;JNE100e6e90;RET. Thiscall исходный ECX=R,no stackargs; JNE near branch является tail transfer, неCALL/новым stackframe. Полный EAX/status не определён wrapper. TargetPEexportordinal179,точноеимя ?MeleeHitThinkBranch@CBasePlayer@@QAEXXZ. Нет собственных trace,damage,sound,scheduler,сменыPThink илиочисткиR118. Ghidra inline-псевдокод здесь не отдельнаяреализация ветки. ПриR==NULL само чтение[e8]небезопасно; guard проверяет толькоowner,неRvalidity/alive.

## 0x10038e30 — CDualWeaponRight_MeleeHitThinkSwitchblade2_ForwardOwner

Экспортordinal191: NULLowner пропускается,nonNULLowner получает tail transfer в CBasePlayer::MeleeHitThinkSwitchblade2.

Тот же15-byte pattern,ECX=[R+e8],JNE100e80b0,иначеRET. Targetexportordinal190. Никаких собственных damage multiplier,trace,RNG илиперепланирования нет. Развернутое C описывает downstream,его полнота/числа требуют отдельного native анализа100e80b0; этот target не засчитывается разобранным вместе с wrapper. Right dispatcher code3 имеет прямойCALL targetбезэтогоNULLguard.

## 0x10038e40 — CDualWeaponRight_MeleeHitThinkSwitchblade3_ForwardOwner

Экспортordinal193: загружает R.e8 и условно tail-jumps в player variant3,не реализуя отдельный усиленный удар внутри wrapper.

MOV ECX,[ECX+e8];TEST;JNE100e8440;RET,15bytes. Targetexportordinal192. Появляющиеся в inline C множители и counters принадлежат target body,здесьни одной arithmetic/store/call instruction нет. У wrapper толькоNULLowner gate; exact alive/weapon/stamina conditions не добавлены. Code4 dispatcher напрямуюCALL100e8440 и позднееclearR118,это другой входнойпуть,не вызовwrapper.

## 0x10038e50 — CDualWeaponRight_MeleeHitThinkSwitchblade_ForwardOwner

Экспортordinal195: перенаправляет nonNULLowner на обычный player Switchblade hit,иначе plainRET.

Native15bytes,ECX=[R+e8],conditional nearJNE100e87d0,targetexportordinal194. EAXнеbool,stackargsнет,no ownstores/no effects. Launcher10035f40 использует именноplayerP78=target,а правыйframecode2 делает directCALLtarget; наличиеwrapper не означает,что этипути проходятегоNULLguard. Полный100e87d0 остаётсяpending; одинаковое имя воwrapper иtarget не делаетих дубликатами одного catalog entry.

# Proven dispatch and timing boundaries

Bounded native10038ff8..1003917e and11-entry table1003937c preserve code1..11. Gate: signedcode>0 and orderednow>deadline; equality/NaN skips. Codes2/3/4→playerSwitchblade/2/3,8→phoneon,9→phoneoff,10→Branch. Reached action thenR118=0,evenifcallback changedcode; R11c notreset. One slot only,not queuedlist; newlaunchersoverwrite priorcode. These actions have no own session/player isolation guarantees.

| Action | mode0 | mode!=0 |
|---|---|---|
|phoneoff/state1|W scheduler float0.66→W78 MobileFlashToggle,seq8|R code9,double0.66,seq8|
|phoneon/state0|W scheduler float0.23→W78 MobileFlashToggle,seq4|R code8,double0.23,seq4|
|switchblade|P scheduler float0.16→P78 Switchblade|same player scheduler/Think,not R code2|
|branch|P scheduler float0.34→P78 Branch|R code10,double0.34|

Current queue: full player hit bodies100e6e90/100e80b0/100e8440/100e87d0,concrete firearm attacks,external cancellation/lifetime of shared R queue,phone P1f14 producers and renderer consumers. No new game mechanics were implemented. This packet closes seven local bodies and links their calls; it does not mark the downstream hit algorithms or all weapon behavior complete.
