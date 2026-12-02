# Топор: lifecycle, запуск удара и переходы анимаций

Pass123. Двенадцать новых локальных REVIEW, полный retained C и native каждого primary прочитаны. Исходный server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ, без запуска игры, изменения ресурсов и портирования. Hit callback100e6bc0 имеет прежний частичный REVIEW и не считается закрытым этим пакетом. Draw hint10021730 уже разобран раньше, не входит в новые карточки.

W=weapon private; WP=[W+4], P=[W+160], V=[P+4], G=*10223188, S=[G+98]. Адреса/смещения/маски hex, ID и обычные числа decimal. Native descriptors из server-glock-deploy/mobile-lifecycle: W128=m_iSprintState, W12c=m_iNextSprintAnim (TIME), W140=m_iSuicideState, W168=m_iId, W1cc/1d0/1d8 primary/secondary/idle deadlines, W1e4 clip, W1f0 reload, W110 script,W10c strwmodel. W16c/170/174 — локально установленные view/world/script overrides. P308 — attack deadline, V21c — weaponanim. Не переносить одинаковые смещения между объектами.

Factory задаёт vtable101aa13c; slots2c→10021790,30→100215b0,13c→100210d0,144→10021050,14c→10021130,158→100211a0,198→1011f5d0,1a4→10021620,1c4→10021860,1cc→10021780,1d4→10021070. Названия методов аналитические по закреплённому dispatch, не восстановленный исходный заголовок. Shared DefaultDeploy/ItemPostFrame/animation/duration/FallInit разобраны в предыдущих связанных пакетах и здесь не объявляются новыми.

## 0x10020ff0 — CAxe_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет объект топора с vtable и pev.

ABI cdecl(entvars*), EAX pointer, plain RET. При NULL входе engine CreateEntity10222f9c; если результат ненулевой, использовать edict+80 как pev, иначе pev остаётся NULL. Затем без NULL guard читается pev20c. При edict!=NULL и private[edict+7c]!=NULL вернуть этот pointer без проверки class/vtable. Иначе PvAllocEntPrivateData(edict,1f8) через10223044; успех пишет лишь vptr101aa13c и object4=pev. Нет собственного zero-fill, constructor chain, Spawn или инициализации timers/state.

При allocator NULL native XOR EAX,EAX; MOV[EAX+4],ESI — небезопасная запись по4, не корректный fallback NULL. CreateEntity failure также приводит к незащищённому read. Saved C ошибочно отображает часть existing-object пути как глобальную запись; native branch10021020→10021049 возвращает существующий EAX без такой записи. Начальное содержимое остальной allocation зависит от внешнего allocator.

## 0x10021050 — CAxe_Deploy

Передаёт показ топора общему DefaultDeploy с viewmodel топора и пустой player model.

ECX=W, без входных stack args. Шесть аргументов1011c1a0: ("models/weapons/axe/v_axe.mdl","models/null.mdl",0,"crowbar",0,0), callee RET18; EAX сохраняется до plain RET. Сам wrapper не пишет W128, не проверяет rules и не выбирает police model. Нельзя копировать предварительный reset state из Deploy кувалды. Общий helper самостоятельно проверяет CanDeploy/owner, применяет ненулевой view override, синхронизирует player/view/animations/timers и возвращает результат; полный контракт server-glock-deploy. Это не безусловный success только по void saved C.

## 0x10021070 — CAxe_RandomIdleGateConsumeRng

При разрешённых таймерах и состояниях потребляет RandomLong(0,599), не запускает анимацию и не записывает таймеры.

ECX=W, без stack args, plain RET. Один snapshot now=G.time используется для трёх COMISS(deadline,now)/JA: W1cc,W1d0,W1d8. Ordered future deadline возвращает, equality/unordered проходят при masked FP exceptions. Затем W128==0 и W140==0. При успехе engine RandomLong102230b0 получает(0,599); результат не сравнивается и не используется для анимации/store, хотя остаётся остаточным EAX. Не описывать это как шанс анимации1/600 или bool-result. Calls других helpers здесь отсутствуют.

Slot1d4 вызывается в начале shared1011d560 ItemPostFrame. Поэтому RNG consumption может влиять на последующие engine RNG результаты даже без видимого эффекта, но частота зависит от внешнего кадра/callers. Конкретное значение RNG и его алгоритм не исследовались этим телом.

## 0x100210d0 — CAxe_GetItemInfo

Заполняет ItemInfo топора: ID24, slot2, position0, без ammo/clip, weight1.

Thiscall W, output pointer на стеке, RET4, EAX=1. output offsets00=2,04=0,08=NULL,0c=-1,10=NULL,14=-1,18=WP.classname+S,1c=-1,20=18h (24 decimal),28=1. Поле24 iFlags остаётся нетронутым, весь output заранее не обнуляется. Нет NULL guard или проверки classname. Это описание inventory, не установка actual damage/range/attack timing.

## 0x10021130 — CAxe_Holster

Запускает анимацию убирания3 и блокирует владельцу атаку на её длительность.

Без входных stack args, ECX=W. Сначала W.virtual198(3,1,0). Далее push current P.V.weaponanim, push W.edict, engine GetModelPtr10223070(edict); caller снимает только последний arg, затем push model и1000f390(model,sequence). Поэтому сохранённый sequence принадлежит duration helper, не второму аргументу GetModelPtr. Duration возвращается ST0; fresh now добавляется x87 FADD до округления результата в float32. Свежий P читается после duration callback, P308 получает результат; не фиксированная пауза1.

Нет отмены P78 pending hit, очистки weapon state, stamina debit или записи W1cc/1d0/1d8. Это не доказательство отсутствия отмены у всех остальных callers. Helper duration даёт0 при NULL model, signed sequence>=numseq или frames<=1; negative index/fps0 здесь не защищены. В обычной ветви duration=float32(float(frames-1)/fps), ST0; дополнительные frame caller округления ниже описаны отдельно.

## 0x100211a0 — CAxe_ItemPostFrame

Обновляет jump/motion анимации топора и затем всегда передаёт управление общему weapon frame.

Без stack args, ECX=W. Сохранить исходного P в EDI и speedXY=float32(sqrt(double(float32(float32(vx*vx)+float32(vy*vy))))). V20/24, ordered sum<0 вызывает1016be90, иначе SQRTSD (включая NaN); сохранённый speed используется позже, не пересчитывается после каждого callback. Расчёт выполняется даже при последующем gate. Custom motion целиком пропускается при W1f0!=0, W140!=0, W128==2 или отсутствии strict ordered now>W1cc (COMISS now,deadline/JBE). В любом случае в конце100215a0 вызывается1011d560(W), единственный RET100215aa. Нет whole-frame NULL/alive/stamina guard.

JustJumped100f5da0 вызывается на первоначальном сохранённом P и читает BYTE P3aa. Если true и W128==0: записать state5 ДО animation(4,1,0); duration d округлить ST0→f32; W1cc=f32(double(d)*0.5+double(now)), W12c=f32(d+fresh now). Если JustJumped true, но state!=0, обе jump смены пропускаются. Если false и state5: animation(6,1,0), d=f32duration; W1cc=f32(d+now), затем fresh now, state0, W1d8=f32(d+fresh now). W12c при выходе из jump не переписывается.

Следующий последовательный блок: сохранённый speed ordered>0, fresh V.flags&0x40000, state не5 и не1 → записать state1 ДО animation(4,1,0). Duration d=f32; W1cc=f32(d+now), W12c=f32(d+fresh now). Здесь primary delay равен ПОЛНОЙ duration, а не половине из jump start или motion start кувалды. Числовой flag0x40000 не переименовывается в FL_DUCKING; точная внешняя политика input/flags остаётся отдельной связью. Jump exit state0 может немедленно перейти в этот блок в том же вызове.

Motion loop: заново получить P/V, проверить flag0x40000, saved speed ordered>0, state!=5 и state==1, strict ordered now>W12c. Пересчитать fresh speedXY тем же способом. UCOMISS(speed,0); LAHF; TEST AH,44; JNP пропускает animation только для ordered zero; nonzero и NaN проходят. Animation(5,1,0), fresh duration d=f32, W12c=f32(d+now). После callbacks заново получить P для дальнейшего stop test; если animation не было, используется P snapshot перед loop. W1cc/W1d8 в loop не меняются.

Stop block: на указанном P проверить flag; отсутствие flag либо saved speed ordered<=0 разрешает продолжение. При установленном flag и saved NaN JB отклоняет stop. Затем strict ordered now>W12c и state==1 (предварительная state!=5 проверка). Animation(6,1,0), d=f32duration, W1cc=f32(d+now); fresh now, state0, W1d8=f32(d+fresh now). W12c не переписывается. Это ещё одно отличие от кувалды, где stop не обновлял idle deadline. Все блоки последовательны, общий frame может дальше менять состояние; нельзя заменить их mutually exclusive switch.

Во всех duration calls engine GetModelPtr получает W.edict, а sequence берётся из свежего P.V.weaponanim после animation callback. Отдельные callbacks могут менять P/model/time/state; только явно сохранённые значения остаются snapshots. Shared frame1011d560 уже разобран в server-glock-frame: input/reload/dispatch и virtual1d4 не дублируются в новых REVIEW. Runtime order/engine scheduling и model sequence content не доказаны статическим телом.

## 0x100215b0 — CAxe_Precache

Регистрирует модели топора, ненулевые overrides и три звука оружия.

ECX=W, без stack args, plain RET. Последовательные10116990("models/weapons/axe/v_axe.mdl"),10116990("models/weapons/axe/w_axe.mdl"),10116990("models/null.mdl"). Затем если W16c!=0,10116940(W16c), если W170!=0,10116940(W170); это string_t helper, не сырой char* override. Звуки через10116a30: "weapons/axe/axe_swing.wav", "weapons/axe/axe_hit.wav", "weapons/axe/axe_hitbody.wav". Возвращаемые индексы не сохраняются. Нет police model/rules branch или звука grab в этом теле; actual resource contents не изменялись.

## 0x10021620 — CAxe_PrimaryAttack

Запускает удар топором, назначает отложенное попадание через float32(0.26) и вычисляет паузы из анимации.

ECX=W, без stack args, plain RET. COMISS(W1cc,now)/JA отклоняет только ordered future deadline, equality/unordered проходят при masked FP exceptions. Затем требуются W128==0 и W140==0. В этом теле нет stamina threshold/debit, reload/owner/alive/phone guards и проверки secondary/idle deadlines. Нельзя перенести gate8 от кувалды. Сначала W.virtual198(2,1,0), затем fresh P.virtual8(floatbits3e851eb8≈0.26), ПОСЛЕ scheduler callback fresh P78=100e6bc0 CBasePlayer::MeleeHitThinkAxe. Это player Think, не W.Think.

После assignment свежий P.V.weaponanim и W.edict→GetModelPtr→duration1000f390. К ST0 добавить fresh now x87 FADD, FSTP непосредственно W1cc float32; нет дополнительного caller округления duration перед суммой. Затем emitter100fc9f0(current ownEdict,channel1,"weapons/axe/axe_swing.wav",1.0f,float32(0.8),0,100). После звука заново прочитать P/sequence/W.edict, ПОВТОРНО получить model и duration, снова fresh now x87 FADD→FSTP W1d8. Эти два deadlines не обязаны быть идентичны при изменениях callbacks; нельзя вычислять один и копировать в другой.

W1d0 и P308 launcher сам не пишет, state2 не устанавливает, direct player animation-name request100ea240 не вызывает. Звук относится к запуску независимо от будущего попадания; shared emitter может изменить volume. Сам hit callback100e6bc0 пока имеет прежний частичный REVIEW: его native trace/damage/effects требует отдельного полного уточнения. Здесь не заявлено завершение всех ударов топора.

## 0x10021780 — CAxe_ShouldWeaponIdle

Возвращает1 через отдельный virtual1cc.

Ровно6 bytes MOV EAX,1;RET. ECX/stack не читаются, нет собственного проигрывания idle. Shared frame использует return как разрешение, но дальнейший tail содержит проверку ID11h; штатный axe ID18h сам по себе не доказывает unconditional WeaponIdle каждый frame. Остальные callers отдельно.

## 0x10021790 — CAxe_Spawn

Инициализирует world entity топора, ID24, модель и inventory script.

ECX=W, без stack args. WP.classname="weapon_axe"-S, затем virtual30 Precache. W168=18h (24), SetModel(W.edict,W170?S+W170:"models/weapons/axe/w_axe.mdl"). W1e4=-1,1011d150(W) FallInit. Shared FallInit уже разобран, не новая карточка. Если W110==0, цикл: fresh S, W110="inventoryitems/weapons/weapon_axe.txt"-S; повтор при нулевом результате SUB, поскольку MOV не меняет flags. Это literal-minus-string-base, не allocator и не fixed single assignment.

После цикла nonzero W174 заменяет W110. WP.renderfx160=99; W10c="models/weapons/axe/w_axe.mdl"-fresh S даже при world override. Нет own W158/W15c values, reset state/owner/timers или установки stamina. Внешние KeyValue/allocator/FallInit могут задавать другие поля; локальный body не обещает их нулевыми.

## 0x10021860 — CAxe_WeaponIdle

При истёкших primary/secondary/idle deadlines запускает idle sequence1 и обновляет её deadline.

Без stack args. Сначала1011ab20 возвращает G.time в ST0, caller сужает f32. COMISS(W1d8,clock)/JA, затем один fresh now для COMISS(W1cc,now)/JA и COMISS(W1d0,now)/JA. Ordered future возвращает, equality/unordered проходят. Нет own W128/W140/reload guard, в отличие от random idle и других weapons. Animation(1,1,0); fresh P.V.weaponanim и W.edict→GetModelPtr→duration1000f390; x87 FADD fresh now и FSTP W1d8. Не сбрасывает state и не меняет primary/secondary deadline.

## 0x100218f0 — weapon_axe_ExportThunk

Экспорт weapon_axe передаёт управление фабрике без дополнительной логики.

Native export ordinal810,5 bytes E9 fb f6 ff ff → JMP10020ff0. ABI/результат/ошибочные NULL ветви принадлежат factory. Развёрнутое allocation тело в saved C этого export — артефакт decompiler; не второй constructor/Spawn. Полная цепочка export→factory/vptr→lifecycle/primary/frame подтверждена raw PE; runtime equivalence и восстановленный компилируемый исходник этим не заявляются.
