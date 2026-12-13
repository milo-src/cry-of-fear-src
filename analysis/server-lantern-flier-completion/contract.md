# PASS278 — Керосиновая лампа CLantern и оставшиеся helpers CFlier

Статический разбор 18 существующих записей: 3425 байт / 893 инструкции / 18 native ranges. Все сохранённые C и соответствующие полные native тела прочитаны; каждое семейство имеет независимую проверку. Исходная DLL не запускалась. Это документированный контракт поведения для будущего восстановления оригинала, а не готовые компилируемые исходники.

## Навигация и принадлежность

- CLantern: factory/export, item identity, Deploy/Fidget/Holster/Precache/Spawn/Idle, motion-state frame и melee. Native RTTI, 118 slots класса и 118 slots родителя, 11 overrides и 53 inherited save descriptors закреплены в `audit-identity.json`. Inherited PrimaryAttack/Reload не подменены поведением Flashlight.
- CFlier (экспорт `monster_nerd`): пять direct helpers звука, скорости и выбора анимации. Все 145 slots существующей vtable и шесть direct consumers служат support; новые REVIEW только для пяти helpers.
- Полные авторские разборы: `audit-identity.md`, `audit-lifecycle.md`, `audit-frame.md`, `audit-nerd.md`; независимые рецензии — соответствующие `review-*.md`.
- `capture.py` закрепляет исходный PE и saved C; `verify.py` независимо проверяет байты, fresh REA boundaries, таблицы и интерпретационные fixtures. `write_notes.py` строит 18 карточек для общего справочника.

## Обозначения

Смещения полей и адреса — hexadecimal, числовые коэффициенты — decimal. W=this weapon, P=W160, V=[object+4], G=[10223188], now=[G], S=[G+98]. Для CFlier M=this monster. f32 обозначает округление отдельной операции до float32; x87-результат отмечен отдельно. Предлагаемые имена описывают доказанное поведение, а не найденные debug symbols.

## 0x10040460 — CFlier_AttackSound

Выбирает один из двух звуков атаки и передаёт свежий edict в общую звуковую обёртку. Это полный thiscall без stack arguments, plain RET, с сохранением ESI; собственного bool результата нет.

Сначала engine RandomLong через [102230b0] получает ровно `(95,105)`. Полный EAX сохраняется как pitch без добавления 95. Подготовка trailing sound arguments на стеке предшествует второму RandomLong, которому передаются **только `(0,1)`**. Аргументы громкости и pitch, ошибочно слитые декомпилятором с RNG, не являются его входами.

Полный результат второго RNG индексирует mutable DWORD table 102122f4: исходно `flygare/flygare_attack1.wav` и `flygare/flygare_attack2.wav`. Проверки индекса нет. После второго callback перечитываются V и V.edict20c. Вызов cdecl 100fc9f0 имеет семь аргументов `(edict,2,sample,1.0f,0.8f,0,pitch)`, затем cleanup1c. Условий health, cooldown или единственного проигрывания здесь нет. EAX после wrapper не нормализуется; реально слышимая громкость зависит от уже разобранной общей wrapper/engine policy.

Доказанный caller: HandleAnimationEvent10040a40, CALL10040b49 в событии 2, после расчёта шумового направления и до создания spit. Caller не превращает этот helper в virtual override.

## 0x100407d0 — CFlier_CalculateFlightSpeedDelta

Вычисляет ограниченное изменение скорости из свежего M.f0 и направления. Thiscall имеет три stack DWORD `(ignoredSpeed,desiredSpeed,direction*)`, RET0c и float результат в ST0. Первый аргумент вообще не читается; saved C теряет часть ABI.

Сначала `d=f32(desiredSpeed−M.f0)` через SUBSS; d записывается поверх второго caller argument. Если d строго положителен, читается direction.z: при z<0 **или unordered/NaN** коэффициент 60, иначе 100. Затем `cap=f32(f32(z*k)+100)`. Cap записывается поверх третьего аргумента, заменяя direction pointer. Возвращается d только при ordered cap>d; иначе cap, включая равенство и NaN cap. Обе ветви FLD читают уже округлённый float32 из caller slots.

Если d не положителен, второй COMISS(0,d)/JBE возвращает **FLDZ, положительный ноль**, когда d равен ±0 либо NaN. Direction при этом не разыменовывается и его stack slot не перезаписывается. Только ordered d<0 доходит до `cap=f32(f32(z*50)−150)`, также записываемого вместо указателя. При d<=cap или unordered cap возвращается cap; иначе d. Это не симметричный clamp, не умножение на frameTime и не гарантия положительной итоговой скорости. NULL direction не защищён в ветвях, где требуется z.

EAX не является результатом, внешних вызовов нет. Доказанный consumer100411a0 вызывает helper по100416f3: передаёт старое значение скорости первым аргументом, но callee всё равно вычитает непосредственно M.f0. Сам caller прибавляет ST0 к ранее сохранённой скорости и округляет итог отдельным FSTP32; эти действия не находятся внутри данного helper.

## 0x10040870 — CFlier_CalculateDesiredFlightSpeed

Возвращает целевую скорость по расстоянию и вертикальной компоненте направления. Два stack аргумента `(distance,direction*)`, RET8, результат ST0; ECX не читается. Из одного тела нельзя различить исходное объявление static/stdcall и thiscall с неиспользуемым this.

Сравнение COMISS(128,distance)/JBE выбирает короткую ветвь только для ordered distance<128: FLD float32 100 и возврат без чтения direction. Равенство 128, большие значения, +Inf и NaN distance выбирают дальнюю ветвь. Там z=direction.z переписывает первый caller argument и загружается FLD. Для z<0 либо NaN выбирается коэффициент 600, для остальных z — 100. Результат — **x87 `400−z*k`**, через FMUL DWORD и FSUBR DWORD. Финального FSTP32 внутри helper нет; нельзя заменить его SSE формулой с обязательным промежуточным округлением.

При z=±0 получается 400, при большом положительном z возможна отрицательная скорость; clamping и finite checks отсутствуют. NaN distance сам по себе не становится результатом: он только направляет выполнение к чтению z. NaN z даёт NaN результат. Pointer не проверяется. Доказанный consumer100411a0 вызывает helper по100416d8, затем уже у себя округляет ST0 до float32 для передачи следующему helper100407d0.

## 0x10040f50 — CFlier_LookupFlightDirectionSequence

Выбирает имя анимационной последовательности по проекциям собственного вектора движения на текущие basis vectors и возвращает полный индекс LookupSequence через EAX. Thiscall без stack arguments, plain RET, сохранение ESI. Saved C ошибочно представляет return как void.

Сначала cdecl10119240 получает `&V.angles50`. Его существующий контракт копирует angles, инвертирует только sign bit pitch и вызывает engine MakeVectors. После этого callback заново читаются G и собственный вектор `(M.3ac,M.3b0,M.3b4)`. Это не V.velocity. В G forward расположен28..30, **up34..3c, right40..48**. Для каждого dot произведения округляются MULSS отдельно, затем порядок сложения точно `f32(f32(y*basis.y+x*basis.x)+z*basis.z)`. Нельзя переставлять слагаемые или подменять FMA. Модуль получается битовой маской7fffffff из101a1f80.

Forward выбирается только когда |F| строго ordered больше и |R|, и |U|. Тогда F>0 даёт `forward`, иначе `backward`. Если forward не выбран, right выбирается только при ordered |R|>|U|; R>0 даёт `right`, иначе `left`. Все равенства и unordered сравнения идут по JBE дальше: равные F/R при меньшем U выбирают right, равные R/U доходят до вертикального пути. На вертикальном пути U>0 даёт `up`; иначе перечитывается V.deadflag174: ненулевое значение выбирает **`fall`**, ноль — **`down`**. Нулевой вектор поэтому не означает idle. NaN не нормализуется; точный маршрут определяется последовательностью ordered сравнений.

Каждая ветвь вызывает thiscall1000e9b0(M,literal) с RET4 у callee. Полный EAX, в том числе0,−1 либо иной индекс, возвращается без изменения. Тело само не устанавливает sequence/frame/activity, не нормализует направление и не перемещает entity. Известные direct calls:1004173a внутри MoveExecute10041710 и10041c43 внутри SetActivity10041c20; именно внешние consumers интерпретируют индекс и изменяют анимацию.

## 0x100410a0 — CFlier_PlayHitgroup8ImpactSound

Выбирает один из четырёх звуков удара и запрашивает его воспроизведение на канале3. Thiscall без stack arguments, plain RET, сохраняет ESI. Связь с hitgroup8 подтверждена caller, а не угадана по названию WAV.

Первый engine RandomLong получает `(0,3)`. Native unsigned CMP EAX,3 / JA пропускает весь sound path для любого результата вне0..3, включая отрицательные signed значения. Таблица из четырёх DWORD по10041188 ведёт на100410c0/100410ef/1004111b/10041147. Она расположена после тела и отдельно pinned как данные.

Каждая ветвь запрашивает второй RandomLong `(0,10)`, прибавляет95 modulo2^32 и использует соответственно `faster/faster_headhit1.wav` .. `faster/faster_headhit4.wav`. После RNG заново читается V.edict20c. Семь аргументов 100fc9f0: `(edict,3,literal,1.0f,0.8f,0,pitch)`, cleanup1c. Нет cooldown, записи damage/state, защиты NULL и проверки результата sound wrapper. EAX не превращается в bool: ранняя ветвь оставляет значение первого RNG, обычная — результат внешнего вызова.

Доказанный caller TraceAttack100424c0 при trace.hitgroup==8 сначала вызывает spark helper1011a290, затем CALL100424e6 на этот sound helper и продолжает существующий damage path. Название `headhit` само по себе не доказывает анатомическое назначение hitgroup8. Реальное воспроизведение, uniform RNG и наличие ресурсов не проверялись.

## 0x10050050 — CLantern_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет Lantern размером0x1f8 и записывает native vptr и pev.

Cdecl(entvars*),92B35instructions,[10050050,100500ac),plain RET/full EAX pointer,сохраняетESI/EBP. P cached вESI. NULL P вызывает CreateEntity через10222f9c; при nonNULL result P=edict+80. Затем current [P+20c] и, если edict nonNULL, private+7c; ненулевой private возвращается без RTTI/size/vptr checks и без новых writes объекту. Caller argument slot переиспользуется под P, затем allocation; это не output pointer.

Иначе PvAllocEntPrivateData через10223044(edict,1f8),cdecl cleanup8. При успехе только [object]=101b2024 и [object+4]=cached P. Нет constructor,memset,Spawn,моделей,света,таймеров или owner initialization. EAX целиком остаётся указателем. При CreateEntity NULL следующая native read[P+20c] выполняется сP0; приNULL edict allocator всё равно вызывается. При allocationNULL EAX=0, затем инструкция100500a6 пишет [EAX+4]=ESI. Это небезопасная запись по4, не гарантированный безопасныйNULL return. Ghidra void/iRam00000004 не меняет native ABI. В fixture target не исполнялся; возможный trap зависит от реальной доступности памяти.

## 0x100500b0 — CLantern_Deploy

Сбрасывает sprint state и разворачивает lantern viewmodel через общий Deploy.

Thiscall W, no stack args, plain RET. Сначала помещает шесть аргументов, пишет W128=0, затем1011c1a0(W,`models/weapons/lantern/v_lantern.mdl`,`models/null.mdl`,0,`crowbar`,0,0), callee RET18h. Полный EAX helper сохраняется. Нет сброса W140, установки Think, scheduling или самостоятельного включения света: это существенные отличия от Flashlight Deploy. Custom models, owner validation и дальнейшие effects принадлежат уже REVIEW helper. Отказ helper не откатывает W128.

## 0x100500e0 — CLantern_TryIdleFidget

При допустимых таймерах и спокойном состоянии случайно выбирает одну из трёх fidget-анимаций.

Thiscall(),RET. Один snapshot G/time, далее ordered-greater COMISS/JA gates по W1cc,W1d0,W1d8; равенство и NaN проходят, а не соответствуют буквальному ordered<= из C. После них DWORD W128==0 и W140==0. RandomLong(0,599) должен вернуть ровно50; тогда второй RandomLong(0,2). Только результаты0,1,2 вызывают fresh virtual198(8,1,0), (9,1,0), (10,1,0). Другие значения ничего не отправляют. Selector2 получает третий argument0 из EAX после двух SUB. RNG callbacks не приводят к повторному чтению таймеров или state gates; vptr для animation читается после RNG. Никакой deadline не обновляется, отдельного bool результата нет. В отличие от Flashlight используются animations8/9/10, не7/8/9.

## 0x100501a0 — CLantern_GetItemInfo

Заполняет ItemInfo без ammo types и magazine, устанавливает weapon id10 и weight5.

Thiscall(out*),RET4, полный EAX1. Сначала snapshot V.classname+S modulo32 и out+18=name. Далее точный порядок: out+08=NULL, +0c=-1, +10=NULL,+14=-1,+1c=-1,+00=4,+04=0,+24=80h; W168=10; out+20=10,+28=5. Это одиннадцать DWORD стандартного ItemInfo: slot4,position0,оба ammo pointersNULL,maxAmmo1/2=-1,maxClip=-1,id10,flags80h,weight5. Native flags80h здесь не заменён выдуманным именем. Нет guard для NULL out, classname0 или bounds; нулевой handle даёт S, не NULL. Aliasing out с объектом сохраняет буквальный store order, включая более позднюю W168 write.

## 0x10050220 — CLantern_Holster

Отправляет анимацию убирания и задерживает следующее действие текущего владельца на секунду.

Thiscall(),plain RET. Fresh virtual198(4,1,0), затем свежие G/time и P=[W+160]. P308 получает float32(now+1.0f) через ADDSS. ESI восстанавливается перед последним store; EAX сохраняет freshly loaded P. Нет owner NULL guard или clamp NaN/Inf. Animation callback может заменить владельца/время до чтения. Тело не пишет W78, не вызывает scheduler/TurnOff и не очищает световые flags; не переносить сюда поведение Flashlight Holster.

## 0x10050260 — CLantern_ItemPostFrame

Обновляет jump/motion состояние и анимации керосиновой лампы, предварительно снимая состояние 2 после завершённого reload, затем всегда вызывает общий weapon frame. Это отдельный алгоритм с отличиями от фонаря, а не переименованный clone.

Полный диапазон [10050260,10050693),1075 байт. Entry сохраняет W128 в EDI. Если snapshot==2 и W1f0==0, записывает W128=0 и EDI=0 **до скорости, таймера и любых callbacks**. Поэтому сброс происходит и при закрытом primary deadline. Если reload!=0, state2 сохраняется. Затем исходный P фиксируется в EBX. Его velocityXY20/24 даёт saved speed=f32(sqrt(f64(f32(f32(x*x)+f32(y*y))))). Квадраты/сумма SSE float32; ordered negative sum идёт в CRT1016be90, остальные включая NaN — SQRTSD и CVTSD2SS. Native negative fallback сохранён, но не ожидается из обычной суммы квадратов. Local speed остаётся entry snapshot.

Custom prepass пропускается при fresh W1f0!=0, saved EDIstate==2 либо отсутствии strict ordered now>W1cc: COMISS(now,deadline)/JBE отклоняет equality и unordered. **Проверки W140 здесь нет**. В отличие от Flashlight suicide state не блокирует собственные motion/jump действия. Состояние для guard является EDI snapshot после возможного reset, а не новым чтением W128 после sqrt. Common frame вызывается и при закрытом prepass.

JustJumped100f5da0 вызывается с ECX=entry P в EBX; existing helper читает BYTEP3aa. Затем W128 читается fresh. При return!=0 и state0: write state5 ДО virtual198(W,11,1,0). После callback fresh P.V.weaponanim21c сохраняется на стеке; fresh W.V.edict20c передаётся engine GetModelPtr10223070 **одним аргументом**. ADD ESP4 снимает edict, оставляет sequence; push EAXmodel→cdecl1000f390(model,sequence). Это native2DWORD duration ABI, не Ghidra одноаргументный call. Duration ST0 округляется через FSTP32 в d. Primary W1cc=f32(f64(d)*double0.5+f64(fresh now)); затем повторно прочитать G и W12c=f32(d+now2). Return!=0 и state!=0 пропускает обе jump смены. Return0 и state5: animation12; fresh model/sequence/duration d; W1cc=f32(d+now1), затем fresh now2, write state0, W1d8=f32(d+now2). Jump exit не меняет W12c.

Motion start — следующий последовательный блок: saved speed ordered>0, fresh P.V.flags1a8&0x40000, currentstate не 5/1. Write W128=1 ДО virtual198(W,5,1,0). Fresh sequence/model/duration d=f32(ST0). **W1cc=f32(f64(d)*0.5+f64(now1))**, затем W12c=f32(d+fresh now2). В Flashlight аналогичный motion start имел anim4 и ПОЛНУЮ duration для primary; здесь half-duration доказана MULSD100504b0. Saved speed reload100504c3 происходит перед primary store. Flag сохраняется числом, не подменяется стандартным SDK именем.

Motion loop заново читает P в ECX/EDI и V: flag0x40000, saved speed ordered>0, currentstate!=5 и==1, strict ordered now>W12c. Только тогда пересчитывается fresh XY speed тем же числовым путём. UCOMISS(speed,0); LAHF; TESTAH44; JNP пропускает animation1 только для ordered zero. Nonzero и NaN разрешают animation1. После animation fresh sequence/model/duration; fresh G и fresh P в EDI; d=f32(ST0); W12c=f32(d+now). Primary/idle/state здесь не меняются. Пересчитанная скорость не заменяет saved speed для stop.

Stop использует P snapshot из начала loop либо P, перечитанный после loop animation/duration. Свежий P.V.flags: при установленном 0x40000 COMISS(0,saved speed)/JB подавляет stop для positive И unordered. Следовательно продолжение возможно при снятом flag либо ordered saved speed<=0. Затем strict ordered now>W12c, currentstate!=5 и==1. Animation6; fresh sequence/model/duration d; W1cc=f32(d+now1); fresh now2, write state0, W1d8=f32(d+now2). W12c остаётся прежним.

Все блоки последовательны, не switch: negative duration или callback mutation может в одном входе дать jump exit12→motion start5→loop1. После любого нормального пути CALL1011d560(W), затем popEDI/ESI/EBX, restoreEBP и RET; EAX sharedframe проходит без bool-нормализации. Нет собственного NULL/alive/stamina guard, нет TurnOn/TurnOff/emitter вызова. Actual model helper1000f390 уже выдаёт float32 через FLD, но caller ещё явно narrow-ST0; exact model contents/scheduling/renderer за границей этой карточки.

## 0x100506a0 — CLantern_Precache

Загружает default модели, звук получения и оба ненулевых custom model handles.

Thiscall(),plain RET. Последовательность cdecl10116990(view lantern),10116990(world lantern),10116990(`models/null.mdl`),10116a30(`weapons/item_get.wav`). Все четыре pending arguments остаются до ADD ESP,10h после последнего callback и чтения W16c. Sound helper — существующий tail adapter к engine PrecacheSound10222f4c; это не PlaySound. Затем если freshly read W16c!=0 —10116940(handle),cleanup4; после него свежий W170 и такой же optional helper. Defaults не заменяются custom precache, обрабатываются дополнительно. Sound callback может изменить первый handle; первый custom callback может изменить второй.

10116940 — уже REVIEW pool adapter: argument slot превращается в S+handle modulo32 перед tail10116990. Поэтому последний POP ECX может получить преобразованный pointer. На выходе EAX — последний helper result при ненулевом170, иначе загруженный0; это не нормализованный success. Отрицательные/wrap handles не фильтруются, отсутствует error rollback.

## 0x10050700 — CLantern_MeleeAttack

Запускает отложенный удар игрока, выбирает preview-анимацию попадания/промаха, устанавливает weapon deadlines, затем сразу даёт view impulse и звук взмаха независимо от результата попадания.

Диапазон [10050700,10050936),566 байт. Один entry time snapshot для двух gates: COMISS(W1cc,now)/JA, затем COMISS(W1d0,now)/JA. Только ordered future возвращает; equality и unordered проходят. Затем current W128==0 и W140==0, иначе RET. Собственного idle/reload/ammo/stamina guard нет. Это отличается от frame: melee suicide guard действительно есть.

Current P.virtual8(float0.3,bits3e99999a) вызывается до назначения callbacks. После него fresh W160→P.Think78=100f9790(CBasePlayer::WeaponMelee); затем ещё раз fresh P становится receiver100ea240("pistol_melee",0), RET8. Fresh P.V.v_angle74→MakeVectors10119320, затем fresh P.virtual228(&start). На concrete player known implementation пишет origin+view_ofs. После virtual callback fresh G.forward28/2c/30 даёт end_i=f32(f32(forward_i*32.0)+start_i). Constant32 по 101a9728. Векторы фиксируются для обоих previewtraces; последующее изменение forward не пересчитывает end.

TraceLine1011a800(&start,&end,0,current P.V.edict,&trace) имеет 5 DWORD cdecl args. Local TraceResult (56 байт) по EBP-50 заранее не обнуляется; fraction+10,pHit+30. COMISS(fraction,1)/JB пропускает hull при fraction<1 И unordered NaN. Иначе TraceHull1011a7e0(&start,&end,0,3,fresh P.V.edict,&sameTrace),6 DWORD. После hull COMISS(1,fraction)/JBE отклоняет>=1/NaN; ordered hit устанавливает BL=1. Повторный ordered hit gate перед resolve так же отклоняет NaN. Поэтому line NaN сразу fallback anim7 без hull.

Для ordered hit resolve pHit: ненулевой edict используется прямо; NULL→PEntityOfEntOffset(0) через engine1022305c. Если result edict и private+7c ненулевые — animation3. Иначе fallback выбирает 3 при BL1,7 при BL0. Hull hit даёт 3 даже без private/edict; line hit без private даёт 7. На hull hit resolve всё равно исполняется, даже когда результат не меняет 3. Нет FindHullIntersection/startsolid/allsolid checks. Virtual198(W,3 или 7,1,0). Эти trace только preview: здесь нет damage, а delayed100f9790 заново смотрит activeweapon/aim и выполняет свой trace.

После animation fresh G читается в EAX; выделяются 12 stack bytes и fresh W160 фиксируется в ECX для будущего impulse. Теперь time→ADDSS1.0; stack args=(1.0,1.0,8.0), затем один float deadline пишется **W1d8→W1d0→W1cc**. CALL100f91b0(Player_ApplyViewImpulse) получает уже готовые 3 DWORD и cached ECX=P, RET0c. Он вызывается и при preview miss. Existing contract: singleplayer branch vuser3 получает(-20,+20,+160) через SSE; multiplayer branch отсылает event with(1,1,8). Это не прямая запись punchangle в данном wrapper и не новое доказательство клиентского рендера.

После impulse заново читается W160, его V и edict; sound wrapper100fc9f0 получает 7 cdecl DWORD: (fresh PlayerEdict,channel0,"weapons/mobile/punch_swing.wav"101a8b30,1.0,0.8bits3f4ccccd,flags0,pitch100). Caller ADDESP1c, popEBX/ESI, restoreEBP,RET. Не cached прежний player emitter, не channel1. Viewimpulse callbacks могут менять owner/time; sound использует fresh owner, deadlines при этом уже установлены и повторно не пересчитываются. Wrapper emitter может преобразовывать effective volume по своему known contract; здесь доказаны его input args. EAX не оформлен как успех.

В сравнении с Flashlight имеются не только animation3/7 вместо 10/11, но и ДВА дополнительных side effects после timer stores: impulse и swing sound. Они не обусловлены успехом trace/private. Делать эти body общим clone без этих различий нельзя.

## 0x10050940 — CLantern_ShouldWeaponIdle_True

Предикат slot1cc всегда возвращает полный DWORD1 без побочных эффектов.

[10050940,10050946),MOV EAX,1;RET. ECX/stack arguments/память не читаются, flags иST0 не меняются, результат не ограниченAL. Native parent имеет другой адрес1001ec60; имя роли подтверждено существующим generic frame consumer1011d560 и разобранным аналогичным Flare predicate1001ec70.

Bounded caller1011da74..1011da95 после virtual1cc делает TEST EAX,EAX, затем отдельно сравнивает W168 с11h и только при совпадении вызывает virtual1c4. Lantern Spawn/ItemInfo задают id10decimal=0ah. Поэтому постоянноеtrue само по себе НЕ гарантирует обычный Lantern Idle из этого action tail. Здесь нет изменения таймеров, прямого вызова Idle или полного доказательства всех callers. Предыдущий разбор generic frame/Flare predicate остаётся support-only.

## 0x10050950 — CLantern_Spawn

Присваивает classname, модели и inventory descriptor, затем хвостовым переходом запускает общий FallInit предмета.

Thiscall(),plain-return ABI через tail helper. До Precache: вычисляет `weapon_lantern`101b21fc−S modulo32, пишет в fresh V.classname, вызывает virtual30. После callback свежий W170: если0 выбрать literal world lantern101b220c; иначе fresh S+handle modulo32. SetModel10222f50 получает current V.edict и selected pointer. После SetModel перечитывает V; пишет W168=10 и cached fresh V+1a8=80h.

Сравнивает W110 с0 ДО следующих двух stores W158=666/W15c=666; MOV не меняет flags. Если исходный descriptor ненулевой — пропустить default loop. Иначе loop100509e0 перечитывает G/S, вычисляет `inventoryitems/weapons/weapon_lantern.txt`101b2234−S, пишет W110 и JE по флагу этого SUB повторяет, пока результат0. Это реальная backedge, не ошибочный while Ghidra. При стабильном S==literal получаем непродвигающийся цикл; nonzero custom W174 ещё не помогает, потому что его читают только ПОСЛЕ выхода из loop. Не заменять на безопасный однократный assignment.

После gate/loop ненулевой W174 заменяет W110. Затем fresh V+160=raw DWORDf5h; это буквальная запись245, не float245.0. Заново G/S, W10c=`models/weapons/lantern/w_lantern.mdl`−S modulo32 независимо от выбранной custom worldmodel в SetModel. Имена W110=script, W174=custom_script, W10c=strwmodel опираются на уже закреплённые native Item/Weapon descriptors; не смешивать numerically equal offsets объекта и pev.

Последним ECX=W, POP ESI, E9 JMP1011d150. FallInit получает исходный caller return address, не дополнительный CALL frame; его EAX становится итоговым. Существующий helper задаёт падающий item/нулевые bounds/Use/условныйTouch/Think schedule. Это support, не новое первичное тело. Сам Spawn не исполняет эти операции заранее и не гарантирует безопасность callbacks или lifetime.

## 0x10050a40 — CLantern_WeaponIdle

Отправляет idle-анимацию и назначает следующий idle по длительности фактической sequence модели.

Thiscall(),plain RET. Один snapshot now: ordered-greater JA по W1d8, затем W1cc, затем DWORD W128==0. Равенство и unordered NaN проходят. W1d0 и W140 не проверяются. При разрешении fresh virtual198(2,1,0). После callback свежие P/P.pev, sequence DWORD из P.pev+21c помещается на стек; затем fresh W.pev.edict помещается поверх него.

Engine10223070 — GetModelPtr с ОДНИМ cdecl argument edict. Sequence уже staged ниже; ADD ESP,4 после engine снимает только edict. PUSH returned model создаёт два аргумента для1000f390(model,stagedSequence). Sequence не перечитывается после GetModelPtr. Это важное отличие от неверной двухаргументной сигнатуры engine в saved C. Duration helper уже REVIEW: возвращает float через ST0, NULL/high-index/short sequence могут дать0, invalid fps могут дать NaN/Inf/negative; здесь нет дополнительного guard.

После duration свежий G; ADD ESP,8 чистит model+sequence. X87 FADD DWORD[G] прибавляет fresh now к ST0 без промежуточного FSTP32, затем один FSTP DWORD W1d8. Итог может быть now, прошлым временем, NaN или Inf. Это не фиксированный интервал, не обязательно duration конкретной sequence2 (animation callback мог изменить player weaponanim), и не просто float32 addition после предварительного округления суммы. Current model pointer, фактическое содержимое модели, исполнение анимации и renderer остаются внешними.

## 0x10050ac0 — CLantern_InventorySlot_One

Возвращает индекс1 для выбора цепочки inventory.

[10050ac0,10050ac6),MOV EAX,1;RET. Native slot180, полныйEAX1, ignored receiver/arguments, flags/ST0/memory неизменны. Название не CanDrop/CanDeploy: уже разобранный caller100e2410 после virtual180 использует полныйEAX в[player+eax*4+2514], WeaponBox consumers используют ту же роль. Getter сам не вставляет предмет, не обходит список и не задаёт HUD position; bounds/owner/NULL проверки отсутствуют, поскольку receiver не читается. Число1 не означает произвольную bool normalization в callers.

## 0x10050ad0 — weapon_lantern_ExportFactoryThunk

Экспорт weapon_lantern передаёт исходный кадр вызова фабрике CLantern.

[10050ad0,10050ad5),единственнаяJMP10050050,5B. Original PE export ordinal824 подтверждёнname/ordinal/function-RVA cells. Это не второй allocation body: развёрнутый Ghidra C повторяет фабрику, но native thunk сохраняет cdecl argument/return frame и будущий полныйEAX фабрики. Нет дополнительногоCALL/RET,Spawn,включенияэффектов или проверкиallocationfailures. Factory и thunk — две исходные записи каталога, не две независимые реализации.

# Проверки и незакрытые границы

Три bounded instruction suites: lifecycle 3755 cases / 77329 steps / 208 из 208 инструкций; frame 596 / 39192 / 401 из 403; CFlier 1528 / 42069 / 242 из 242. Итого 5879 cases / 158590 steps, 851 из 853 инструкций 14 тел с fixtures. Два CRT negative-sqrt calls (100502bf,1005055f) прочитаны статически. Четыре identity/export тела (109 байт / 40 инструкций) имеют полный static audit и peer review, но не заявлены как fixture-covered.

Внешние вызовы заменены явными ABI mocks. Не доказаны полная аппаратная FP equivalence, реальные engine callbacks, модельные данные, звук/renderer/scheduler, runtime parity либо процент восстановленных собираемых исходников. Старые contracts и зависимости используются без повторного REVIEW кредита; никаких изменений игры, ресурсов или RTX.
