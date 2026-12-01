# CWheelchair: управление, события анимации и размер sequence

Pass36: полный статический разбор ровно семи primary по saved C и native bytes оригинальной hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Baseline 2218 REVIEW / 6437 pending. Это контракты поведения, не оригинальные исходники и не проверка запущенной игры.

## Навигация и общие обозначения

[Посадка, выход, Think и урон](../server-wheelchair-possession/contract.md), [factory/lifecycle/save](../server-wheelchair-lifecycle/contract.md). Старые документы не изменены: их локальные формулировки pending относятся к прежнему проходу; текущие семь тел закрываются здесь. Exit-search и marker Spawn разбираются соседним пакетом, не входят в эти семь.

M — private CWheelchair, V=*(M+4), P=*(M+384), G=*(10223188). Все offsets hex. Native descriptors: BYTE-access M368=m_bDead (сериализация FIELD_BOOLEAN DWORD), M374/378=wheelchairtime3/4 FIELD_TIME; V20=velocity, V5c=avelocity, V50=angles, V74=v_angle, V248/24c=iuser1/2, V258/25c/260/264=fuser1..4. Embark загружает туда maxspeed/maxturnspeed/speedreduction/turnspeed. Mfc=m_fSequenceLoops. Поле W1f0 остаётся raw DWORD gate: его название здесь не доказывается.

Полные C/native supports закреплены отдельно и не получают новые REVIEW. ClientCommand10018d60 закреплён как source navigation, но прочитаны только четыре полных native dispatch blocks1001bfc4..1001c14f: wheelchairup→100869a0, wheelchairdown→10086860, wheelchairleft→100870b0, wheelchairright→10087210. В каждом после совпадения строки: player resolver100125e0, nonnull check, проверка EHANDLE P390 через10017780, повторный resolve100177a0, wheelchair resolver10018800, затем control. Эти resolver могут выделять private object и имеют небезопасный allocation-failure store; это не простые безопасные casts. Полный ClientCommand не объявлен новым review.

## Общий gate и арифметика управления

Четыре control noargs __thiscall ECX=M, RET, не обещают определённый EAX. После собственных ранних проверок: если P!=NULL и P252c!=NULL, вызывается10018440(activeItem.V). Если DWORD возвращённого W+1f0!=0, немедленный выход. При NULL passenger либо NULL activeItem управление НЕ блокируется. W resolver возвращает существующий edict.private либо выделяет1f8 с CBasePlayerWeapon vtable101a7804; его NULL result не проверяется caller. Положительные и отрицательные значения W1f0 одинаково блокируют. Кнопки/frametime/ground state здесь не проверяются.

Для длины s=f32(f32(f32(x*x)+f32(y*y))+f32(z*z)), затем double(s): при ordered s<0 вызов1016be90 libm boundary, иначе SQRTSD; результат округляется в float32 L. Clamp выполняется только ordered L>cap (COMISS/JBE); equality/NaN пропускаются. Для inline turn-normalize ordered L==0 даёт unit(0,0,1), иначе inv=f32(1/L), unit_i=f32(component_i*inv). Итог f32(unit_i*cap) записывает все три компонента. Отрицательный cap, бесконечности и NaN не исправляются; L=0 при negative cap может дать(0,0,cap), XY образуются из +0*cap; исходные знаки компонент не сохраняются. Sqrt fallback описан как native library boundary, не как переписанная библиотека.

## 0x100866d0 CWheelchair_HandleAnimEvent

События0x682/0x683 прибавляют или вычитают импульс по forward и проигрывают случайный wheelchair_move звук.

ECX=M, один stack pointer event, RET4. При BYTE M368!=0 тело не разыменовывает event и выходит. Иначе читает только первый DWORD event. Значение0x682 выбирает положительный импульс80.5f;0x683 — отрицательный50.5f; остальные выходят без base callback. Ненулевой event pointer не проверяется. Нет проверки пассажира, iuser1, скорости или поверхности.

Обе ветки10119320(&currentV.angles) напрямую передают angles в engine MakeVectors без инверсии pitch. После callback читаются свежие G и V; три компонента G.forward28/2c/30 умножаются на80.5 либо50.5 через MULSS. Положительная ветка ADDSS product+velocity, отрицательная SUBSS velocity-product. XY записываются MOVQ, затем Z DWORD. Нет умножения на frametime, normalize, cap или collision trace. Поэтому событие может временно превысить cap, который применяют отдельные control/Think тела.

Только после записи velocity вызывается engine RandomLong(0,2). Результаты0/1/2 выбирают соответственно player/wheelchair/wheelchair_move1.wav, move2.wav, move3.wav; любое иное значение выходит без звука, не откатывая импульс. Для допустимого результата свежий V.edict передаётся100fc9f0 с channel4, volume1.0f, attenuation0.8f (bits3f4ccccd), flags0, pitch100. Нет pitch randomization или отдельного cooldown.

Sound wrapper для этих обычных non-sentence путей непосредственно вызывает engine EmitSound; если BYTE10226489!=0, указатель sample не равен исключению player/morphine_dream.wav и volume становится f32(double(1)*0.25)=0.25. Это pointer comparison, не сравнение текста; данная тройка строк не совпадает с исключением. Поэтому1.0 — аргумент caller, не безусловная итоговая громкость. Движение остаётся даже если звук подавлен/не слышен downstream.


## 0x10086860 CWheelchair_MoveBackward

Команда wheelchairdown выбирает back и state2, продлевает timer3 на0.2 секунды, но сама не создаёт толчок.

Сначала проверяет currentV.iuser1!=1, затем BYTE M368==0; state1 немедленно блокирует команду ещё до проверки смерти/weapon gate. Далее общий optional-weapon gate. При блокировке нет clamp, sequence, timer или state записи.

При открытом gate cached V используется для полного3D velocity length и сравнения с его V258. Если L>cap,10017e70(ECX=&cachedV.velocity,hiddenOutput=&localVector) повторно вычисляет длину исходного vector; ordered zero даёт(0,0,1), иначе деление и умножения float32. После helper cap заново читается из cachedV, локальный unit умножается на cap; XY MOVQ/Z DWORD. После выполненного clamp V читается заново, без clamp сохраняется прежний pointer. Это ограничение уже имеющейся скорости; линейный импульс здесь не добавляется.

Если рабочий V.iuser1!=2,10086c10(M,"back"), после него свежий V; если уже2, lookup/reset sequence пропускается даже при другой текущей sequence. Затем M374=f32(double(freshG.time)+double(0.2)), после чего рабочий V.iuser1=2. Timer обновляется при каждой разрешённой команде, включая ужеstate2. Нет обновления M370/M378 или nextthink. Sequence helper error не отменяет timer/state запись; строгая блокировка противоположного state не превращается в автоматический тормоз.


## 0x100869a0 CWheelchair_MoveForward

Команда wheelchairup выбирает forward и state1, продлевает timer3 на0.5 секунды; импульс приходит от события анимации.

Порядок gates: currentV.iuser1!=2, BYTE M368==0, optional-weapon W1f0==0. State2 блокирует сразу. Ненулевой passenger не обязателен. Возврат без действий при любом закрытом gate.

При открытом gate cached V используется для полного3D velocity length и сравнения с его V258. Если L>cap,10017e70(ECX=&cachedV.velocity,hiddenOutput=&localVector) повторно вычисляет длину исходного vector; ordered zero даёт(0,0,1), иначе деление и умножения float32. После helper cap заново читается из cachedV, локальный unit умножается на cap; XY MOVQ/Z DWORD. После выполненного clamp V читается заново, без clamp сохраняется прежний pointer. Это ограничение уже имеющейся скорости; линейный импульс здесь не добавляется.

Если рабочий V.iuser1!=1,10086c10(M,"forward") и свежий V; при state1 helper пропускается независимо от sequence. Затем M374=f32(double(freshG.time)+double(0.5)), рабочий V.iuser1=1. Порядок timer→state сохраняется; задержка намеренно отличается от backward0.2. Нет нормализации этих двух сроков до одного, записи nextthink, чтения buttons или линейного acceleration здесь.


## 0x100870b0 CWheelchair_TurnLeft

Команда wheelchairleft прибавляет turnspeed к avelocity.y, ограничивает полный angular vector и назначает state1 с сохранением state5.

После BYTE M368==0 и общего optional-weapon gate вызывает MakeVectors(&freshV.angles), хотя сам forward/right не использует; это реальный side effect shared G vectors. Затем свежий V используется для изменения yaw angular velocity. После записи заново берётся V, и полный avelocity5c/60/64 ограничивается V25c описанной inline арифметикой. При clamp V перечитывается; без clamp cached V остаётся. M378=f32(double(freshG.time)+double(0.2)) записывается независимо от того, изменится ли iuser2. Нет scaling по frametime, изменения M374, sequence helper или nextthink.

Yaw операция: f32(V264+V60), ADDSS в таком порядке. После clamp/timer читает рабочий V.iuser2: при1 или5 оставляет значение; иначе пишет1. State5 не блокирует прибавление угловой скорости или обновление timer — сохраняется только само значение state. Не проверяет противоположный state2 или iuser1; повторные разрешённые вызовы каждый раз добавляют V264. Negative turnspeed разворачивает знак без исправления; это yaw velocity, не мгновенная запись angle.


## 0x10087210 CWheelchair_TurnRight

Команда wheelchairright вычитает turnspeed из avelocity.y, ограничивает полный angular vector и назначает state2 с сохранением state5.

После BYTE M368==0 и общего optional-weapon gate вызывает MakeVectors(&freshV.angles), хотя сам forward/right не использует; это реальный side effect shared G vectors. Затем свежий V используется для изменения yaw angular velocity. После записи заново берётся V, и полный avelocity5c/60/64 ограничивается V25c описанной inline арифметикой. При clamp V перечитывается; без clamp cached V остаётся. M378=f32(double(freshG.time)+double(0.2)) записывается независимо от того, изменится ли iuser2. Нет scaling по frametime, изменения M374, sequence helper или nextthink.

Yaw операция f32(V60-V264), SUBSS; это не сложение заранее нормализованного знака. После clamp/timer при iuser2==2 либо5 значение остаётся, иначе пишет2. State5 продолжает пропускать сам поворот; state1 не блокирует. Negative cap и zero-vector fallback сохраняются как в левом повороте. Никаких проверок available stamina, HP или player input в этом теле нет.


## 0x10086c10 CWheelchair_SetSequenceByName

Выбирает sequence по имени, условно сбрасывает frame и обновляет animation state; error path сохраняет оригинальный неверный формат сообщения.

ECX=M, stack name pointer, RET4.1000e9b0(M,name) вызывает GetModelPtr(M.edict)→1000f530(model,name). NULL model возвращает0; ненулевой model перебирает numseq по шагу0xb0 и stricmp label/name, первый match возвращает index, иначе-1. Name pointer не проверяется, пустая строка не отсекается. Внешний stricmp остаётся library boundary.

Если signed EAX>=0: freshV.sequence сравнивается с result. Frame=raw0 пишется если sequence отличается ИЛИ DWORD Mfc==0; при same sequence и Mfc!=0 frame сохраняется. Затем sequence=result и1000e9e0 ResetSequenceInfo вызывается ВСЕГДА в этой успешной ветке. Даже same looping sequence обновляет animation state, хотя frame не сбрасывается.

ResetSequenceInfo получает model ещё раз,1000f290(model,V,&Mec,&Mf0) обновляет frameRate/groundSpeed в пределах своего контракта, затем1000e8b0→1000f250 flags и Mfc=flags&1. Далее freshV.animtime=freshG.time, freshV.framerate=1.0f, Mf8=0, Mf4=freshG.time. NULL model в1000f290 оставляет прежние Mec/Mf0, flags helper возвращает0; index>=numseq пишет rates0, отрицательный index отдельно не проверяется. Важный порядок helper calls и повторных чтений сохранён.

Если signed result<0: AlertMessage(type2,"%s has no sequence named:%f\n",classnamePtr,namePtr), затем freshV.sequence=raw0. Native передаёт namePtr одним DWORD к %f, не double; форматная ошибка не исправляется до %s и имя не превращается в число. В error path нет reset frame, ResetSequenceInfo или timers. Return register не специфицирован как bool/index. SetSequence не вызывает SetSequenceBox10086bb0.


## 0x10086bb0 CWheelchair_SetSequenceBox

Передаёт bbox текущего studio sequence в engine SetSize; без model сообщает ошибку, bounds sequence не проверяет.

ECX=M,noargs RET. Первый GetModelPtr(currentV.edict) сохраняет model pointer. При NULL: AlertMessage(type1,"Unable to fetch model pointer!\n") и return; SetSize не вызывается. При ненулевом model заново читается V, index=DWORD V12c (sequence). Native IMUL index*0xb0 и ADD model.seqindex(+a8) вычисляют32-битное смещение без проверки знака/overflow/numseq.

mins=model+offset+0x60; maxs=model+offset+0x6c, указатели передаются1011a030(V,mins,maxs). Helper вызывает engine SetSize(V.edict,mins,maxs), порядок min/max закреплён push max, push min, push V. Layout совпадает с закреплённым studio.h: studiohdr numseq+a4/seqindex+a8, mstudioseqdesc strideb0, bbmin60/bbmax6c. Нет padding/margin, rotate bbox, rescale, trace, отбрасывания отрицательного sequence или собственной записи origin. Фактическое engine linking/size update остаётся API boundary.

Полное тело разобрано, но достижимость не объявляется доказанной: aligned direct E8/E9 scan .text и exact LE32 .rdata/.data refs не нашли входящих ссылок10086bb0. Это не доказательство dead code и не разрешение удалять helper; indirect/dynamic/address-derived callers вне такого поиска. Имя SetSequenceBox является восстановленным по поведению, не найденным оригинальным символом.

## Проверки и оставшиеся границы

capture.py закрепляет source/native ranges, PE descriptors/RTTI, API table, constants/strings и ограниченные caller edges. verify.py независимо сопоставляет bytes с PE через struct, проверяет descriptors, raw reads, ABI anchors, отдельные command calls и cards. Initial pending evidence сохраняется при replay после интеграции. Сохранены original timing, full3D caps, zero/NaN особенности и faulty error format. Ни новая физика, ни обновление игры не выполнялись.

Открыты отдельные внешние callers, полное клиентское управление/анимационная доставка и engine implementation; это не обещание завершённости всей игры или runtime-equivalence. Все семь перечисленных локальных тел разобраны целиком. Старые hash-pinned contracts/notes оставлены byte-identical; новые связи находятся здесь и в центральном каталоге после интеграции root.
