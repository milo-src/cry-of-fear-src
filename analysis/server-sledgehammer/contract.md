# CSledgeHammer: lifecycle, кадр движения и запуск удара

PASS121. Оригинальный hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Одиннадцать новых локальных тел прочитаны целиком в saved C и native ASM. Три коротких support тела: IsJustJumped100f5da0, SequenceDuration1000f390, clock1011ab20. Остальные общие обработчики привязаны к прежним контрактам, не засчитываются заново. DLL/игра не запускалась, ресурсные файлы не изменены.

Навигация: server-glock-frame содержит полный shared ItemPostFrame1011d560 и m_bJustJumped; server-glock-deploy содержит полный DefaultDeploy1011c1a0 и animation sender1011f5d0; server-mobile-lifecycle — FallInit1011d150 и поля ITEM. Native vtable101b9818: Spawn2c→100717b0, Precache30→10071640, GetItemInfo13c→100711a0, Deploy144→10071140, Holster14c→10071200, ItemPostFrame158→10071240, SendWeaponAnim198→1011f5d0, PrimaryAttack1a4→100716e0, WeaponIdle1c4→100718a0, ShouldWeaponIdle1cc→100717a0, scheduler8→1011f680. Таблица занимает1d8 bytes до строки weapon_sledgehammer101b99f0.

Обозначения: W=this weapon, WP=*(W+4), P=*(W+160), V=*(P+4), G=*10223188, S=G.stringbase98. Все offsets hex. Native сохранённые descriptors в glock-frame/mobile-lifecycle: W128=m_iSprintState, W12c=m_iNextSprintAnim (native FIELD_TIME несмотря на префикс i), W1cc=m_flNextPrimaryAttack, W1d8=m_flTimeWeaponIdle, P21f0=m_fStamina. W1d0 secondary deadline; W1f0 reload flag; P308 общий player attack deadline. W16c/170/174 — view/world/script overrides, W110 script, W10c strwmodel, W168 weapon id. Поле W15c оставлено числовым: дубликат native descriptor для158 не исправляется предположением.

Граница: существующая карточка CBasePlayer::MeleeHitThinkSledgeHammer100e7da0 имеет среднюю уверенность и неполные native аргументы. Здесь полностью разобран её launcher, но не заявлено закрытие всей hit/damage/sound цепочки. Следующий приоритет — полный native100e7da0, проверка trace/hull/effect ABI и расхода стамины в callback. Model sequence durations, engine scheduler execution и runtime reentrancy остаются внешними зависимостями.

## 0x100710e0 — GetClassPtr_CSledgeHammer

Создаёт private объект кувалды размером1f8 либо возвращает имеющийся; устанавливает vtable101b9818 и pev, без собственного Spawn или установки полей оружия.

cdecl V* одним аргументом, EAX pointer, plain RET. При VNULL вызывает CreateEntity10222f9c и, если edict nonNULL, использует edict+80 как V. NULL engine result оставляет последующее чтение[V+20c] незащищённым. При V.edict nonNULL и edict.private7c nonNULL возвращает существующий pointer без проверки класса/перезаписи vtable. Иначе PvAllocEntPrivateData(edict,1f8); success пишет два DWORD vptr/pev. AllocationNULL ведёт XOR EAX,EAX;MOV[EAX+4],ESI, не безопасный returnNULL. Нулевое заполнение остальных полей не реализовано этими stores, зависит от engine allocator.

## 0x10071940 — weapon_sledgehammer_ExportThunk

PE export weapon_sledgehammer ordinal835 — пятибайтовый tail JMP100710e0. Сохранённый длинный Ghidra C повторяет factory, native второго конструктора нет.

Сохраняет cdecl argument и EAX result; ни Spawn, ни precache, ни отдельные проверки не добавляет. Export name/ordinal/address подтверждены PE directory.

## 0x10071640 — CSledgeHammer_Precache

Precache загружает стандартные модели кувалды, ненулевые overrides, multiplayer player-model и четыре звуковых ресурса. Порядок callbacks сохранён.

ECX=W,noargs RET. Последовательно10116990("models/weapons/sledgehammer/v_sledgehammer.mdl"),10116990("models/weapons/sledgehammer/w_sledgehammer.mdl"),10116990("models/null.mdl"). Если W16c!=0 →10116940(W16c), затем свежий W170!=0→10116940(W170); это string_t helpers, не raw pointers и не замена стандартных precache. Если rules10222ee4 nonNULL и rules.virtual20()!=0 →10116990("police/models/weapons/sledgehammer/p_sledgehammer.mdl"). Guard rulesNULL допускает продолжение sound calls, не аварийный выход.

Всегда четыре10116a30: weapons/sledgehammer/sledgehammer_grab.wav, sledgehammer_swing.wav, sledgehammer_hit.wav, sledgehammer_hitbody.wav (общий directory). Результаты helpers не проверяются и не сохраняются здесь. Нет inventory allocation, таймеров, выбора случайного звука или изменения damage.

## 0x100717b0 — CSledgeHammer_Spawn

Устанавливает classname weapon_sledgehammer, id18, world model/override, clip−1, общую инициализацию подбираемого оружия, inventory script и числовые параметры состояния.

ECX=W,noargs RET. WP.classname=literal101b99f0−S, virtual30 Precache; затем W168=12h. SetModel(W.edict, W170!=0 ? S+W170 : standard w_sledgehammer.mdl). После callback W1e4=−1,1011d150(W) FallInit: общий контракт устанавливает movetype6/solid2, origin/size, Use/условныйTouch и FallThink+schedule, без нового полного разбора здесь. Runtime выполнение падения не доказано самим Spawn.

Если W110==0, записывает literal inventoryitems/weapons/weapon_sledgehammer.txt−freshS, повторяя вычитание/запись пока subtraction result==0. Native JE10071830 использует flags от SUB, MOV flags не меняет; это необычный loop, не один if. При стабильном совпадении S с адресом literal цикл не заканчивается; нормальность такого S не предполагается. W174 nonzero затем перезаписывает W110 даже если default loop уже выполнялся.

Свежий WP.renderfx160=99; W158=5; W15c=29ah(666); W10c=standard world model literal−freshS независимо от W170. Поэтому actual model override и strwmodel могут различаться. Нет локального reset sprint state/owner/stamina, проверки существования script или обработки неудачного SetModel.

## 0x100711a0 — CSledgeHammer_GetItemInfo

Заполняет ItemInfo для slot2/position0/id18 с отсутствующими ammo и maxClip−1, weight1; возвращает1.

thiscall ECX=W, output* stack, RET4. Output18=WP.classname+S; output08=0(pszAmmo1),0c=−1(maxAmmo1),10=0(pszAmmo2),14=−1(maxAmmo2),1c=−1(maxClip),00=2(slot),04=0(position),20=12h(id),28=1(weight). Output24 iFlags вообще не записывается: сохраняется предыдущее содержимое буфера. Нельзя добавлять implied flags0. Нет NULL output guard, имя borrowed string pool pointer; return EAX1 независимо от содержимого entry.

## 0x10071140 — CSledgeHammer_Deploy

Сбрасывает m_iSprintState и передаёт стандартный viewmodel, выбранный player-model и extension crowbar общему Deploy1011c1a0; EAX результата helper сохраняется.

ECX=W,noargs RET. Сначала W128=0. Rules nonNULL и virtual20()!=0 выбирают police/models/weapons/sledgehammer/p_sledgehammer.mdl; иначе models/null.mdl. Оба пути:1011c1a0(W,view="models/weapons/sledgehammer/v_sledgehammer.mdl",playerModel,sequence0,extension="crowbar",arg2=0,arg3=0). Это шесть stack DWORD, helper RET18; ветки возвращают его EAX без собственного forcedtrue.

Общий helper по готовому glock-deploy контракту применяет W16c override, проверяет deploy predicate/owner, синхронизирует custom textures, вызывает animation sender и назначает длительность. Сам wrapper не пишет stamina, attack timers или callback и не гарантирует success только потому, что W128 уже очищен. Здесь нет проверки произвольной игровой модели на наличие sequence0.

## 0x10071200 — CSledgeHammer_Holster

Посылает animation3 с аргументами1,0 и назначает player deadline now+1, не отменяя отложенный hit callback.

thiscall/noargs/plain RET. virtual198(W,3,1,0); fresh G.time+float1 через ADDSS→f32, затем свежий W160 и P308=результат. Нет NULL player guard, reset weapon timers, W128, P78 или очистки собственного Think. Таким образом одного этого тела недостаточно, чтобы утверждать отмену уже запланированного удара при убирании оружия; дальнейшая смена player Think — отдельный lifetime вопрос.

## 0x100716e0 — CSledgeHammer_PrimaryAttack

Запускает удар при достигнутом primary deadline, стамине не ниже8 и sprintState0: задаёт player animation, weapon animation1, player callback через секунду и два weapon deadline now+2.66.

ECX=W,noargs RET. Native COMISS(W1cc,now)/JA отклоняет только ordered W1cc>now; equality и unordered проходят при masked FP exceptions. Затем COMISS(float8,P21f0)/JA отклоняет ordered stamina<8, equality и unordered также проходят. Далее exact DWORD W128==0. Не заменять на strict NaN-reject сравнения. Отдельных reload/alive/ownerNULL checks здесь нет; внешний shared ItemPostFrame имеет собственные guards.

Успешная ветвь10071724: ECX=текущий P,100ea240("sledgehammer_attack",0). Далее W.virtual198(1,1,0). Свежий P.virtual8(float1.0), после scheduler callback повторно W160 и P78=100e7da0 CBasePlayer::MeleeHitThinkSledgeHammer. Порядок scheduler до assignment важен; это player Think, не W.Think. Сам hit/trace в launcher не выполняется.

Два отдельных fresh G.time читаются после callbacks. Каждый расширяется float→double, прибавляется native double2.66@101b9b68, затем округляется f32: первый→W1cc, второй→W1d8. W1d0 и P308 этот launcher сам не пишет. В теле нет вычитания8 из stamina, повторной проверки после callbacks или записи sprintState2; стоимость и повреждение относятся к100e7da0. Предварительная старая карточка hit сообщает расход8, но полный native ABI callback остаётся следующим разбором.

## 0x10071240 — CSledgeHammer_ItemPostFrame

Выполняет последовательные переходы jump/sprint анимаций и таймеров, затем всегда вызывает общий ItemPostFrame1011d560. Проверки не являются взаимоисключающим switch и используют как ранние снимки, так и свежие поля после callbacks.

ECX=W,noargs RET. Сначала сохранить P=W160 в EDI, V=P.pev; speedXY=f32(sqrt(double(f32(f32(Vx²)+f32(Vy²))))). При ordered negative sum — library sqrt1016be90, иначе SQRTSD, включая unordered. Сохранить speed. Если W1f0!=0 либо W128==2 либо не strict ordered now>W1cc, весь derived motion block пропускается, shared frame всё равно выполняется. Нет собственного suicide/iron/phone gate. IsJustJumped100f5da0 вызывается с сохранённым на входе P, возвращает BYTE P3aa!=0.

Jump start: JustJumped!=0 и W128==0 →сначала W128=5, затем anim(4,1,0). Получить duration d через1000f390(GetModelPtr(W.edict),fresh P.V.weaponanim21c), ST0 округлить f32. W1cc=f32(double(d)*double.5+double(now)); W12c=f32(d+freshnow). Если JustJumped!=0, но state!=0, ничего в этой jump branch; jump exit не выполняется. При JustJumped==0 и W128==5: anim(6,1,0), d; W1cc=f32(d+now), затем свежий now, W128=0, W1d8=f32(d+freshnow). В обоих случаях execution продолжается ниже, первоначальный W1cc guard не повторяется.

Sprint start: сохранённый speed ordered>0, свежий player flags1a8&40000, state не5 и не1 →W128=1 прежде callback, anim(4,1,0); d; W1cc=f32(double(d)*.5+double(now)), W12c=f32(d+freshnow). Маска40000 в стандартном SDK именуется FL_IMMUNE_SLIME, но здесь используется motion-логикой CoF; её назначение сохраняется численно, без вывода об иммунитете или переименования в IN_RUN. При jump exit→state0 эта ветвь может запустить вторую анимацию в том же проходе. Условия/семантика flags соответствуют оригиналу, не ожидаемой новой механике.

Sprint loop: свежий P/V, flags40000 установлен, сохранённый speed ordered>0, state==1 (явно исключён5), strict ordered now>W12c. Пересчитать speedXY по текущим V.velocity. Если новая длина orderedzero — skip animation; если nonzero или NaN →anim(5,1,0), новый d, W12c=f32(d+now). После animation/duration заново P=W160; без animation остаётся P снимка перед loop. Этот повторный тест длины — не тот же strict>0, что у первоначального speed. W1cc на loop path не меняется.

Sprint stop: используя P, удержанный предыдущим блоком, если flags40000 отсутствует либо saved speed ordered<=0; затем strict ordered now>W12c, state==1/не5 →anim(6,1,0), d; W128=0, W1cc=f32(d+now). При установленном flag и saved NaN native COMISS(0,speed)/JB пропускает stop; при снятом flag speed вообще не проверяется. W1d8 и W12c на stop path не пишутся. Все блоки могут видеть изменения callbacks, поэтому ни player snapshot всего кадра, ни single-state switch не эквивалентны.

Каждый duration site заранее PUSH current P.V.weaponanim, затем PUSH W.edict; GetModelPtr получает только edict. После ADD ESP,4 старый sequence остаётся на стеке для1000f390(model,sequence). Это не GetModelPtr с двумя аргументами, как выглядит saved C. Helper возвращает0 при NULL model, sequence>=numseq или numframes<=1; отрицательный sequence не отсечён, fps0 не защищён; иначе f32(float(numframes−1)/fps) в ST0. Не добавлять положительный minimum duration: нулевые/NaN сроки проходят дальше по фактическим сравнениям.

В конце CALL1011d560 с ECX=W на всех normal paths, RET. Shared frame уже разобран отдельно; он может обработать attack/reload/idle после mutations derived блока. Поэтому локальный отказ jump/sprint не означает отсутствие выстрела/прочих действий во всём кадре, а success derived блока не отменяет shared logic.

## 0x100717a0 — CSledgeHammer_ShouldWeaponIdle

Native vslot1cc возвращает EAX1 без условий; это разрешение дальнейшей idle-обработки, не сама проигрываемая анимация.

Ровно6 bytes MOV EAX,1;RET, this/stack/memory не читаются. Общий1011d560 использует virtual1cc после action dispatch, но его последующий auto WeaponIdle branch отдельно проверяет weapon id11h. У кувалды id12h, поэтому нельзя из одного true вывести безусловный вызов WeaponIdle на каждом таком пути. Полный внешний порядок вызовов остаётся контрактом shared frame.

## 0x100718a0 — CSledgeHammer_WeaponIdle

Если idle/primary/secondary сроки достигнуты и sprintState0, посылает animation2, затем назначает новый idle срок по длительности текущей последовательности.

ECX=W,noargs RET. Clock1011ab20 возвращает G.time через FLD/ST0, caller FSTP f32. COMISS(W1d8,clock)/JA отвергает только ordered deadline>clock. Затем один fresh now используется для двух COMISS W1cc/now и W1d0/now, каждый JA; equality/NaN проходят при masked FP exceptions. Требуется W128==0. Нет local reload, stamina, ownerNULL или health guard.

Animation virtual198(2,1,0); fresh P.pev.weaponanim21c и GetModelPtr(W.edict)→1000f390(model,sequence). Здесь caller НЕ округляет duration отдельным FSTP перед сложением: x87 ST0 duration + fresh floatnow через FADD, затем FSTP f32 W1d8. Primary/secondary deadlines не переписываются, W128 не меняется. Scheduler/attack callback не отменяются.
