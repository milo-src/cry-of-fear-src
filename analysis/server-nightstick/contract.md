# Дубинка и alias молотка: lifecycle, атака и анимации

Pass125. Тринадцать новых REVIEW: все primary C/native прочитаны, bytes сверены с original server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ; игра, ресурсы и исходная реализация не менялись. Hit100e7140 и остальные NightStick hit callbacks имеют отдельную очередь: этот пакет устанавливает caller и timing, не заявляет полный расчёт damage.

W=weapon,WP=[W+4],P=[W+160],V=[P+4],G=*10223188,S=[G+98]. Смещения/адреса hex, обычные числа decimal. Native descriptors (server-glock-deploy/mobile-lifecycle): W128=m_iSprintState,W12c=m_iNextSprintAnim(TIME),W140=m_iSuicideState,W168=id,W1cc/1d0/1d8 attack/secondary/idle TIME,W1e4 clip,W1f0 reload,W110 script,W10c strwmodel. W16c/170/174 — view/world/script overrides, P308 attack deadline,V21c weaponanim. Shared DefaultDeploy/FallInit/ItemPostFrame/animation/duration имеют прежние полные контракты; не новые REVIEW.

Factory задаёт vtable101b4b78:2c→1005d330,30→1005d170,13c→1005ccc0,144→1005cba0,14c→1005cd20,158→1005cd60,198→1011f5d0,1a4→1005d210,1c4→1005d400,1cc→1005d320,1d4→1005cc00. Имена ролей аналитические, не найденный исходный C++ заголовок. Весь motion body дополнительно сравнен с axe100211a0 после нормализации внутренних branch адресов: отличаются лишь пять sequence immediates, внешние call targets те же. Это byte-backed сравнение, не перенос логики по похожему C.

## 0x1005cb40 — CNightstick_GetOrCreatePrivateData

Общая фабрика private object для экспортов weapon_hammer и weapon_nightstick.

ABI cdecl(entvars*), EAX pointer, plain RET. При NULL pev engine CreateEntity10222f9c; если edict ненулевой, pev=edict+80. Далее без NULL guard pev20c→edict; существующий private[edict+7c] возвращается неизменным без class check. Иначе PvAllocEntPrivateData(edict,1f8) через10223044. При успехе единственные own stores: vptr101b4b78 и object4=pev; без constructor chain/zero-fill/Spawn/timer reset. При CreateEntity failure остаётся unsafe NULL dereference; при allocator failure XOR EAX,EAX затем MOV[EAX+4],ESI, а не безопасный returnNULL. Saved C incorrectly folds existing-object path into global store; native1005cb70→1005cb99 возвращает EAX без такого store.

## 0x1005cba0 — CNightstick_Deploy

Выбирает player model по rules и вызывает общий DefaultDeploy с sequence1.

ECX=W, без входных stack args. Если global rules10222ee4!=NULL и его virtual20 возвращает full EAX!=0, pmodel="police/models/weapons/nightstick/p_nightstick.mdl"; иначе "models/null.mdl". DefaultDeploy1011c1a0(W,"models/weapons/nightstick/v_nightstick.mdl",pmodel,1,"crowbar",0,0), шесть stack args/RET18, EAX возвращается без принудительного success. W128 локально не сбрасывается. Shared helper применяет override W16c и собственные CanDeploy/owner gates, model/player sync/timers; его полный контракт server-glock-deploy. Callback rules может иметь side effects до дальнейшего чтения W.

## 0x1005cc00 — CNightstick_RandomIdleAnimation

При разрешённых состояниях выбирает редкую idle анимацию6,7 или9.

ECX=W, без stack args. Один snapshot now для трёх COMISS(deadline,now)/JA:W1cc,W1d0,W1d8. Ordered future отвергается, equality/unordered проходят при masked FP exceptions. Затем W128==0 и W140==0. RandomLong(0,599); лишь результат ровно50 запускает второй RandomLong(0,2). Его0→animation(6,1,0),1→(7,1,0),2→(9,1,0), другое→без animation. Нет duration lookup, reschedule или own writes deadlines/state. В ветви2 первый PUSH EAX уже равен0 после последовательных SUB; это третий argument0, не random2.

Slot1d4 вызывается shared ItemPostFrame. Вероятность/частота зависят от engine RNG и cadence, числа599/50 не задают секундный таймер. EAX не является определённым bool, pointer/model/state после внешних calls не перепроверяются. В отличие от axe random idle, здесь выбранное значение действительно приводит к SendWeaponAnim.

## 0x1005ccc0 — CNightstick_GetItemInfo

Заполняет ItemInfo ID12, slot2, position0, без ammo/clip, weight1.

ECX=W, output* stack, RET4,EAX1. output00=2,04=0,08=NULL,0c=-1,10=NULL,14=-1,18=WP.classname+S,1c=-1,20=0ch(12),28=1. output24 iFlags остаётся caller-owned, весь output не обнуляется. Нет NULL/classname guard. Hammer alias после общего Spawn также получает этот ID, отдельного hammer ID эта фабрика не создаёт.

## 0x1005cd20 — CNightstick_Holster

Запускает sequence2 и блокирует владельцу атаку на0.5 секунды.

ECX=W, без stack args, plain RET. W.virtual198(2,1,0), затем fresh G.time и P. Native float now→double, ADDSD exact0.5@101a1e48, narrow f32→P308. Нет model-duration lookup, отмены P78, reset state или own weapon deadline/stamina stores. Не заменять на длительность модели как у топора. Отсутствие собственной отмены не доказывает полноту остальных cancellation writers.

## 0x1005cd60 — CNightstick_ItemPostFrame

Обновляет jump/motion последовательности13/14/10/11/12 и затем всегда вызывает общий weapon frame.

ECX=W, без stack args. Сначала сохранить P и speedXY=f32(sqrt(double(f32(f32(vx²)+f32(vy²))))), V20/24. Ordered sum<0 идёт CRT1016be90, иначе SQRTSD включая NaN. Motion блок пропускается при W1f0!=0, W140!=0, W128==2 либо отсутствии strict ordered now>W1cc. Этот gate COMISS(now,deadline)/JBE отклоняет equality и unordered; snapshot speed считается до gate. Пропуск не return: общий1011d560 вызывается1005d160, единственный RET1005d16a. Нет whole-frame owner/alive/stamina guard.

JustJumped100f5da0 вызывается с исходным сохранённым P, читает BYTE3aa. При true,state0: сначала state5, animation(13,1,0); duration d=f32(ST0), W1cc=f32(double(d)*0.5+double(now)), W12c=f32(d+fresh now). При true,state!=0 jump changes пропускаются. При false,state5: animation(14,1,0),d=f32duration,W1cc=f32(d+now), затем fresh now,state0,W1d8=f32(d+fresh now); W12c не меняется. Jump exit может в том же вызове пройти в motion start.

Motion start: saved speed ordered>0,fresh V.flags&0x40000,state!=5&&state!=1. Сначала state1, animation(10,1,0), d=f32duration; W1cc=f32(d+now),W12c=f32(d+fresh now). Для primary используется полная duration, не половина. Числовой flag0x40000 не объявляется FL_DUCKING; внешние writers/input meanings отдельно.

Motion loop: заново P/V; flag0x40000,saved speed ordered>0,state1,strict ordered now>W12c. Пересчитать fresh speedXY. UCOMISS(speed,0);LAHF;TEST AH,44;JNP пропускает animation при ordered zero, но nonzero и NaN проходят. Animation(11,1,0),duration d=f32,W12c=f32(d+now). После callbacks P перечитывается для stop; без animation остаётся P snapshot перед loop. Primary/idle deadlines в loop не пишутся.

Stop: flag отсутствует либо saved speed ordered<=0; установленный flag с saved NaN отклоняется JB. Затем strict ordered now>W12c и state1. Animation(12,1,0),d=f32duration,W1cc=f32(d+now),fresh now,state0,W1d8=f32(d+fresh now);W12c не меняется. Блоки выполняются последовательно, не mutually exclusive switch. Shared frame может менять состояние после них.

Каждый duration call после animation берёт fresh P.V.weaponanim, W.edict→engine GetModelPtr, затем1000f390(model,sequence). GetModelPtr имеет один arg; sequence заранее лежит на стеке для следующего helper. d в motion сужается f32 до арифметики. Native comparison с axe100211a0 показывает те же gates, instructions и external calls, кроме sequence mapping4→13,6→14,4→10,5→11,6→12 в пяти конкретных местах. Полный reference contract server-axe закреплён SHA вместе с ASM; второй независимый game implementation не предполагается. Engine frame cadence, model contents и generic dispatch dependencies остаются внешними.

## 0x1005d170 — CNightstick_Precache

Регистрирует модели дубинки, пять звуков, ненулевые overrides и условную police model.

ECX=W, без stack args, plain RET.10116990 для "models/weapons/nightstick/v_nightstick.mdl", "models/weapons/nightstick/w_nightstick.mdl", "models/null.mdl". Затем10116a30 для weapons/nightstick/nightstick_hitwall1.wav,hitwall2.wav,hitbody1.wav,hitbody2.wav,nightstick_swing.wav (полные строки в evidence). После этих восьми calls очистка stack32; это отдельные одноаргументные calls, не один многопараметрический precache.

Ненулевые W16c,W170 по порядку проходят10116940(string_t). Затем свежий rules10222ee4: nonNULL&&virtual20()!=0 →10116990("police/models/weapons/nightstick/p_nightstick.mdl"). Индексы возврата не сохраняются. Регистрировать sound не значит проигрывать его; Primary ниже не содержит собственного EmitSound.

## 0x1005d210 — CNightstick_PrimaryAttack

Выбирает одну из трёх анимаций, но назначает один и тот же player hit callback с задержкойfloat32(0.31).

ECX=W, без stack args, plain RET. Единственный начальный gate COMISS(W1cc,now)/JA: ordered future возвращает, equality/unordered проходят при masked exceptions. Нет собственного W128/W140/stamina/reload/phone/alive/owner gate. Это не означает, что весь input pipeline игнорирует эти состояния: внешний shared frame имеет свои ограничения. После gate current P→100ea240("nightstick_attack",0), затем RandomLong(0,2), один результат выбирает ветвь.

RNG0: animation(3,1,0), RNG1: animation(4,1,0). Обе затем fresh P.virtual8(floatbits3e9eb852≈0.31), ПОСЛЕ scheduler callback fresh P78=100e7140 CBasePlayer::MeleeHitThinkNightStick2. Далее fresh now+float1 ADDSS→W1cc, ещё fresh now+тот же float1→W1d8. Имена NightStick/NightStick3 других exported callbacks не означают, что эти варианты их выбирают: два native stores буквально содержат100e7140.

RNG2 имеет другой порядок: сначала fresh P.virtual8(0.31f), затем fresh P78=100e7140, fresh now+float1→W1cc, ПОСЛЕ этого animation(5,1,0), затем fresh now+float1→W1d8. Различие важно для наблюдаемых reentrant callbacks и времени. Нельзя унифицировать все ветви в animation-before-schedule. Если engine вопреки ожидаемому диапазону вернёт другое int, player animation-name request и RNG уже произошли, weapon animation/scheduler/primary update пропускаются, но idle deadline всё равно становится fresh now+1.

Нет local model-duration lookup, EmitSound, прямого TraceAttack, stamina debit, W1d0/P308 writes или state2 store. Hit callback100e7140 здесь только связан с launcher; полный trace/damage/effects требует отдельного уточнения. Способ проигрывания precached swing sound через другие пути/model events не доказан этим body. Callback itself/scheduler/cancellation/save остаются открытой цепочкой.

## 0x1005d320 — CNightstick_ShouldWeaponIdle

Возвращает1 через отдельный virtual1cc.

6 bytes MOV EAX,1;RET, без чтения ECX/stack и без animation. Shared frame имеет отдельный ID11h gate перед соответствующим idle tail; nightstick ID0ch не доказывает unconditional вызов WeaponIdle каждый frame. Сам возвращаемый bool не заменяет эти downstream gates.

## 0x1005d330 — CNightstick_Spawn

Инициализирует world entity как weapon_nightstick, ID12, независимо от имени export hammer/nightstick.

WP.classname="weapon_nightstick"-S,virtual30 Precache,W168=0ch. SetModel(W.edict,W170?S+W170:"models/weapons/nightstick/w_nightstick.mdl"),W1e4=-1,1011d150 FallInit. Если W110==0, цикл fresh S→W110="inventoryitems/weapons/weapon_nightstick.txt"-S до ненулевого результата SUB; MOV не меняет flags. Nonzero W174 затем заменяет W110. WP.renderfx160=99,W10c=стандартная world model-S даже приoverride. Нет own W158/W15c/state/owner/deadline reset. Никакой проверки исходного classname weapon_hammer или отдельной hammer model в этом Spawn нет; возможные map KeyValue overrides отдельно.

## 0x1005d400 — CNightstick_WeaponIdle

При истёкших primary/secondary/idle deadlines запускает sequence0 и назначает длительность idle.

1011ab20 clockST0→f32, COMISS(W1d8,clock)/JA. Затем один fresh now для COMISS(W1cc,now)/JA и COMISS(W1d0,now)/JA. Future ordered возвращает; equality/unordered проходят. Нет own W128/W140/reload guard. Animation(0,1,0), fresh P.V.weaponanim,W.edict→GetModelPtr→duration1000f390. К ST0 добавить fresh now x87 FADD и сразу FSTP W1d8, без caller промежуточного округления duration. Другие deadlines и state не меняются; no args/plain RET.

## 0x1005d490 — weapon_hammer_ExportAliasNightstick

Экспорт weapon_hammer ведёт в ту же фабрику CNightstick.

Native export ordinal822,5 bytes E9 ab f6 ff ff→JMP1005cb40. Ни отдельного hammer allocation body, ни Spawn, ни изменения аргумента/return ABI у thunk нет. Saved C inline allocation относится к общей фабрике. Ресурсные overrides и map instances не объявляются одинаковыми во всех возможных конфигурациях только из alias; установлен именно native factory dispatch.

## 0x1005d4a0 — weapon_nightstick_ExportThunk

Экспорт weapon_nightstick без дополнительной логики передаёт управление общей фабрике.

Ordinal829,5 bytes E9 9b f6 ff ff→JMP1005cb40. ABI/result/failure ветви наследуются от фабрики. Оба export names отдельно закреплены в native EAT; это две точки входа, но один class lifecycle. Локальные13 функций разобраны, игра в целом и runtime equivalence не завершены; дальнейшие приоритеты — полный100e7140, остальные hit callers и связанные scheduler/engine/derived dependencies.
