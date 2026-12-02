# Двойное оружие: очередь VP70, задержки, модели и синхронизация патронов

Pass130: четыре новых REVIEW и полное уточнение прежнего краткого REVIEW 10036620 (архив prior-review.txt). Проверены полные C/native тела пяти primary entry; вспомогательные функции закреплены сохранёнными контрактами и native evidence, не считаются новыми карточками. Оригинальный server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ, без запуска игры, изменения ресурсов и портирования.

Навигация: server-dual-frame → server-dual-item-frame → этот пакет → server-bullet-traces / network/playsfx-server-contract.md. W — CDualWeapon; P=[W+160]; V=[P+4]; WV=[W+4]; G=*10223188; R — global 102118c0. Адреса и offsets hex. Mode M=BYTE W1fc; mode1 маршрутизируется через primary/right animation, но использует P5dc и W204; mode0 — secondary/main animation, P5e0 и W200. Поэтому номера полей не заменены предположением о физической левой/правой руке. Параметры/результаты callbacks могут менять состояние; повторные чтения ниже существенны.

## 0x10035df0 — CDualWeapon_StartVP70Burst

При допустимом новом нажатии запускает очередь VP70; mode сохраняется даже при отказе в выстреле.

ABI ECX=W, один stack DWORD mode, используется low byte, RET4. Первый store W1fc=lowBYTE(mode) происходит до всех gates. Далее W128==0, global R110==0, V.flags1a8 не имеет 40000h и имеет 200h. Последний bit соответствует SDK FL_ONGROUND; смысл 40000h для оригинального CoF здесь не переименован по чужому SDK. NULL owner/pev, alive, active-ID, stamina и счётчик очереди на этом этапе отдельно не проверяются.

M!=0 требует P22b0 bit1 (mask1), затем сравнение COMISS(W1cc,now)/JA отклоняет только ordered future deadline. M==0 требует P22b0 mask800h и аналогично W1d0. Equality и unordered не отклоняются этим deadline branch при masked FP exceptions; это отличается от следующих dry-fire gates. Поле22b0 — входной битовый latch, не непосредственное чтение pev.buttons. Связь с Primary/Secondary route доказана: ID19 выбирает этот target с mode1/0.

При M!=0 и signed P5dc<=0: strict ordered now>global102119ac (R.ec), иначе return; W.virtual190(), затем fresh now расширяется в double, +0.25@101a1e18, сужается в float и сохраняется в global102119ac. При M==0 и signed P5e0<=0 используется ДРУГОЙ путь: strict ordered now>W1b0, virtual190(), затем f32(double(fresh now)+0.8@101a1e68)→W1b0. Он общий с waterlevel3 для обеих modes. Это реальная асимметрия launcher, а не одинаковая пустая обойма0.25 для обеих рук.

Если выбранный ammo>0 и V.waterlevel1c4!=3: DWORD W1f8=0, затем немедленный thiscall10036620(W). При waterlevel3 — тот же W1b0/0.8 dry-fire path. Первый выстрел сам повторяет state/ammo/water gates, но не input/deadline. Failed launcher не очищает уже существующие W78/R118 или burst counter, кроме успешного пути reset непосредственно перед shot. Возврат не определён как success bool.

## 0x10036620 — CDualWeapon_VP70Shoot

Исполняет один выстрел VP70 и при счётчике меньше трёх назначает следующий; восстановлены точные bullet arguments и различия двух способов продолжения очереди.

Экспорт ordinal356 ?VP70Shoot@CDualWeapon@@QAEXXZ подтверждён PE. ABI ECX=W, без входных stack args, plain RET. Проверяет W128==0, global R110==0, отсутствие V.flags mask40000h, наличие200h. Затем M!=0 выбирает signed P5dc>0, M==0 P5e0>0. Для ОБЕИХ modes пустой ammo использует strict now>global102119ac, virtual190 и fresh now+double0.25→global; в отличие от асимметричного launcher. Далее waterlevel3 использует strict now>W1b0, virtual190 и double0.8→W1b0. Equality/unordered не дают dry-fire. Во всех ранних выходах counter/event/Think не очищаются этим body. Input P22b0, W1cc/1d0 deadlines, active item и предельный burst count при входе НЕ проверяются; прямой отдельный вызов не ограничивается «тремя выстрелами за жизнь».

Сначала shell, до MakeVectors текущего выстрела. Используются уже существующие G.forward(+28), G.up(+34), G.right(+40). Shell velocity покомпонентно f32(f32(right*220 + up*200) + forward*40), SSE MULSS/ADDSS. Shell position основана на WV, не на P: f32(f32(WV.view_ofs+WV.origin)+forward*80) затем minus right*20 при M!=0, plus right*20 при M==0. Порядок операций соответствует native; умножения имеют отдельное float rounding, без FMA. Angle — float bits WV.angles.y(+54), modelIndex DWORD W21c, mode1. cdecl1011cf70(position*,velocity*,angle,modelIndex,1), caller ADD ESP14h. Shared helper отправляет TE_MODEL106 в destination4/SVC23 с указанными vectors, angle, SHORT model, BYTE1, BYTE25; серверную shell entity этот call не создаёт. Глобальные vectors обновятся только позже, поэтому нельзя переносить MakeVectors выше shell для «исправления» порядка.

После shell M перечитывается. Только M==0 отправляет Particle: MessageBegin(1,idglobal10226490,0,P.edict); SHORT IndexOfEdict(WV.edict), STRING aurora/gunsmoke.aur, BYTE1, STRING10031f00(W,W200,0), SHORT0, End. Model helper получает ID после предыдущих engine callbacks. В M!=0 ветке этого smoke packet нет. Это клиентская частица, её видимость/ресурсное выполнение статически не проверены.

Затем RandomLong(0,2). Результат0→100f91b0(P,1,1,1),1→(-1,1,1),2→(1,1,-1), другое значение пропускает impulse. Shared helper в MP отправляет viewpunch event с исходным vector; в local mode меняет vuser3 на(-20*x,+20*y,+20*z), не непосредственный punchangle. После него fresh V.flags&4000h выбирает ScreenShake10119de0(origin=&V.origin,amplitude,frequency,duration,radius): bit set=(2,0.1,0.1,2), иначе(5,0.25,0.15,2). Radius2 и порядок frequency/duration подтверждены stack, не переставлены по декомпилятору. Общий helper фильтрует standing recipients/radius; это не только shake владельца.

Далее 100f2a50(P,5), fresh V.effects118 |=2. Вычислить float vector V.v_angle68+V.punchangle74 и вызвать10119320→engine MakeVectors10222f94. Fresh P.virtual228(out source) возвращает muzzle source; native CBasePlayer vtable101a4da8+228→100e01e0, который пишет view_ofs+origin. Затем100dfea0(P,out direction,floatbits3e31d0d4≈0.17364818), RET8. Этот helper игнорирует второй параметр и ECX, копирует уже существующий G.forward: здесь нет скрытой autoaim trace/normalize.

Перед пулей DWORD W19c=floatbits2.0. Вызов10088ca0 — thiscall ECX=fresh P, hidden Vector*out=stack local, count1, source Vector BY VALUE, direction Vector BY VALUE, spread Vector BY VALUE из W18c/190/194, distance8192.0 (46000000), kind3, tracerFrequency2, damage signed DWORD (M!=0 ? W210 : W218), attacker=fresh P.pev, seed=P2288. Все17 DWORD подтверждены native stack setup и callee RET44h. Damage здесь INTEGER, не reinterpret float. Caller не использует возвращённый spread vector. Shared seeded helper игнорирует tracerFrequency, поэтому literal2 не доказывает tracer каждую вторую пулю. Damage0 приkind3 не выбирает fallback50; конкретные TraceAttack/multidamage semantics — server-bullet-traces. Значения W210/W218 определяются отдельными configuration producers; этот call не доказывает конкретное численное здоровье/урон.

После bullet callback M перечитывается: M!=0 →Rf0(global102119b0)=f32(now+2.0f), M==0 →W1d8=f32(now+2.0f). В zero branch global Rf0 вообще не записывается, несмотря на артефакт псевдокода.100f9100(P,3.0f) отправляет ViewKnock destination8 BYTE3. Затем RandomLong(0,10) вызывается, но EAX немедленно затирается player vptr; результат не влияет на sample или pitch. Этот RNG call всё равно расходует состояние engine RNG и должен сохраняться в точной реконструкции.

PlaySFX10116a40 получает восемь DWORD: path weapons_new/vp70/vp70_fire.wav,operation0,byteArg1,Vector XYZ BY VALUE от P.virtual104,source P,sendToAll1. Virtual104 получает hidden out на заранее выделенный12-byte stack; CBasePlayer slot104→1000d5a0, который также даёт view_ofs+origin. Caller ADD ESP20h, видимые три args в C неполны. Shared MP+weapons route заменяет XYZ через source virtual228 и делает personal fanout с recipient index/spatial flag; обычная ветка broadcast. Затем fresh P2298=1, fresh P22a0=f32(double(now)+0.2). Их дальнейшие consumers здесь не переименованы по догадке.

M снова читается; если BYTE P21ea==0, decrement32 выбранного ammo (M!=0 P5dc, иначе P5e0). Guard ammo>0 был до callbacks, повторного clamp/проверки сейчас нет. Если exemption byte nonzero, debit пропускается, но cooldown и queue продолжаются. M!=0:10031dd0(W204)+fresh now через x87 FADD/FSTP float→W1cc; M==0:10031dd0(W200) аналогично→W1d0. Для ID19 table возвращает float0.55; это внешний interval новых нажатий, не внутренний interval0.027. Потом10036540 синхронизирует ОБА ammo counter во все совпавшие inventory weapons.

Animation: свежий M!=0 →10038f10(R,P,4), иначе W.virtual198(4,1,0). Ещё одно чтение M!=0 открывает DualFlash: MessageBegin(1,idglobal10226614,0,P.edict), BYTE0, End. ID определяется registry (DualFlash,size1), не адресом global. M==0 такого packet не отправляет. После animation/network callbacks INC32 W1f8; signed counter>=3→return. Нет reset counter при завершении и нет отмены старого callback внутри body.

Если signed W1f8<3: свежий M==0 →W.virtual8(floatbits3cdd2f1b≈0.027), ПОСЛЕ возврата W78=10036620. Это callback оружия W, не player Think. Точное планирование virtual8/engine остаётся внешним. M!=0 →global R118=11 и R11c=f32(double(now)+double0.027@101ae088). Методы различаются: передаваемый scheduler аргумент уже float, global deadline складывается в double и сужается. При смене M во время предыдущих callbacks могут сочетаться эффекты разных ветвей; mode не snapshot на весь shot.

Связь с полным10038fc0: его case11 вызывает этот shot, затем at10039175 безусловно R118=0. При R==global102118c0 и обычном успешном повторе shot успевает записать новое11, которое frame сразу стирает. Это доказанное перекрытие stores в статическом маршруте; сама эта цепочка не обеспечивает следующий отложенный shot после второго. Не заявляется наблюдавшаяся длина очереди во всех играх: иные callers/writers/каденция/смена active item остаются внешними. Launcher reset+direct shot, global deferred route и weapon Think route нельзя заменять одним идеальным циклом из трёх выстрелов.

## 0x10036540 — CDualWeapon_SynchronizeInventoryClipCounters

Переносит оба счётчика патронов игрока в clip-поля всех соответствующих inventory weapons двумя полными проходами.

ABI ECX=W, stack args нет, plain RET. Первый проход: шесть голов P2514..2528, каждая читается через свежий W160; linked next из original item164. Для каждого item вызывает virtual174(). Если result!=NULL и result168==fresh W204, пишет result1e4=fresh P5dc. Не останавливается после первого совпадения. Возвращённый weapon может отличаться от исходного item; next читается из original item после callback/store.

Второй отдельный проход снова по всем шести головам, проверяет result168==fresh W200 и пишет result1e4=fresh P5e0. При одинаковых IDs/alias results второй проход может перезаписать значение первого. Owner/IDs/ammo не замораживаются на всю функцию; вызываемый virtual174 может изменить lists/owner/fields. Нет NULL guard W160, cycle detection, пределa chain length, проверки freed pointers, min/max clip, ammo refill/debit, save или network messages. Функция синхронизирует копии ammo, а не вычисляет максимальную ёмкость магазина.

## 0x10031dd0 — DualWeapon_GetAttackIntervalById

Возвращает фиксированный интервал атаки по weapon ID через x87 ST0.

Один stack DWORD id, RET4; ECX не читается. DEC id/unsigned bound20, затем remap10031e78→table10031e4c. Вне1..21 и default entries:0.5. Mapping:2→1.0;3→float0.2;5→float1.2;6→float0.8;7→0.25;12/21→float0.9;14→float0.07;16→1.5;19→float0.55. Константы FLD DWORD расширяют сохранённые float32 в ST0, кроме exact FLD1; это не изначальные double decimal literals. Полные table/remap bytes и значения проверены. Отрицательные IDs и0 используют default; state/time/owner/resources не читаются. No stores/calls. Caller VP70 делает x87 FADD now и FSTP float; таблица сама не назначает deadlines.

## 0x10031f00 — CDualWeapon_ResolveViewModelPath

Возвращает override модели из inventory weapon либо literal модели для ID и mode, с models/null.mdl как fallback.

ABI ECX=W, stack(DWORD id,DWORD mode), использует low byte mode, RET8, EAX=char pointer. Сначала100e0310(P,id) без проверки диапазона ID. Если weapon найден и weapon16c string_t!=0, возвратить G.stringBase98+string_t, независимо от mode и built-in table. Lookup — шесть item chains/virtual174 из server-inventory-combine; NULL owner не защищён локально. Возвращается borrowed pointer, без копирования/выделения/проверки файла.

Без override допускаются IDs1..21. Для обеих mode ветвей:3→models/weapons/glock/v_glock.mdl;6→models/weapons/switchblade/v_switchblade.mdl;7→models/weapons/p345/v_p345.mdl;12→models/weapons/nightstick/v_nightstick.mdl;16→models/weapons/branch/v_branch.mdl;19→models/weapons/vp70/v_vp70.mdl;21→models/weapons/revolver/v_revolver.mdl. Только lowBYTE(mode)==0 дополнительно:1→models/weapons/flashlight/v_flashlight.mdl;2→models/weapons/mobile/v_mobile.mdl;10→models/weapons/lantern/v_lantern.mdl;13→models/weapons/flare/v_flare.mdl. Все остальные значения →models/null.mdl, включая mode!=0 для этих четырёх IDs. Tables10031fe8/10032024 и remaps1003200c/10032058 проверены отдельно; nonzero mode не индексирует за пределами таблицы. Ни precache, ни model installation, ни filesystem fallback здесь нет.

## Очередь после этапа

Локальные VP70 launcher/shot, interval/model lookup и clip synchronization закрыты; прежний краткий VP70 REVIEW архивирован, прежние evidence сохранены. Актуальный WORKBOARD/TOPICS больше не помечает полный shot10036620 как ожидающий разбора. Открыты configuration producers W200/W204/W210/W218/R.e4, остальные concrete dual attacks, lifecycle/cancellation и все writers R118/W1fc/W78, scheduler/engine/client и runtime reachability. Ограничения в прежних неизменяемых contract snapshots остаются историческими. REVIEW не означает готовые компилируемые исходники или доказанную игровую эквивалентность.
