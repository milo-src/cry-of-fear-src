# PASS219 — жизненный цикл CBrowningWheelchair

Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полностью прочитаны13 сохранённых C REA/Ghidra12.1.4 и соответствующие native bodies; семь полных support bodies приложены. Статический анализ, не запуск, не новые оригинальные исходники, не runtime parity. Предыдущий разбор выстрела10026180 и Reload10026880 в analysis/weapons/ranged.json сохраняется без изменения; этот пакет связывает остальные lifecycle endpoints.

W=this оружия, V=W.pev, P=W+160 (m_pPlayer), G=globalvars10223188, S=G+98. Все offsets hex. Native player-item/weapon descriptor names подтверждены прежним server-spread-callers contract; новые собственные descriptors декодированы напрямую. Названия функций здесь предлагаемые; неизвестные поля не получают вымышленных имён.

## 0x100269b0 — CBrowningWheelchair_Spawn_DefaultsAndFallInit

thiscall(W), native279 байт100269b0..10026ac6, tail→1011d150. V.classname получает string_t literal `weapon_browning_wheelchair`101ab4a0−S, затем вызывается W.virtual30 (Precache100260f0). После callback выбирается world model: W+170 ненулевой→S+170, иначе `models/null.mdl`; pfnSetModel(V.edict,model). Затем W.id168=20, DWORD158=0 и15c=0. Два последних смещения не объединять: в родительской save table две записи с именем m_iSprintIdleAnim1 обе ссылаются на158, но Spawn явно обнуляет и15c.

После SetModel сохраняется EDX=W.pev. Из EDX+168 читается float, сравнивается COMISS с +0. Ordered positive→CVTTSS2SI в signedDWORD (усечение; при out-of-range при продолжающемся FP execution integer-indefinite). При nonpositive **или unordered** переход в default branch: только ordered equality с−2.0 через UCOMISS/LAHF/TEST44/JP устанавливает W.clip1e4=−666; затем EAX=13. Поэтому NaN не попадает в CVTTSS2SI и не включает sentinel, а даёт default13 при маскированных исключениях. Результат пишется W+1f4 (default ammo). Положительная дробь0<x<1 даёт0; sentinel clip сохраняется иначе без локального обнуления.

W.byte107 (m_bCanDualWield)=0. Если исходный W.script110==0, цикл10026a70 вычисляет literal `inventoryitems/weapons/weapon_browning_wheelchair.txt`101ab4bc−S и пишет110. JЕ10026a86 использует флаги **SUB ECX,[G+98]**, не повторный CMP поля: если полученный string_t==0, цикл повторяет вычисление. Не заменять на гарантированно однократное присваивание. Если W+174!=0, он затем заменяет script110. Сохранённый EDX.pev+160 получает integer99 (не свежий W.pev после цикла); W.byte13c (m_bCanSuicide)=0; W.strwmodel10c=`models/null.mdl`−свежий S. Последний JMP1011d150 запускает общий FallInit; его engine placement/Touch последствия относятся к прежнему item lifecycle, не новому локальному алгоритму.

Spawn не инициализирует собственные1f8/200/20c, shell index или Accuracy118 отдельно от Precache/других вызываемых зависимостей. Не подменять отсутствие явной записи гарантией нуля allocator. Model selection для pfnSetModel по170 и strwmodel10c=null после него — разные действия.

## 0x100260f0 — CBrowningWheelchair_Precache_ModelsSoundsShellIndex

thiscall(W), RET,135 байт100260f0..10026176. Последовательность model helper10116990: `models/weapons/browning/v_wheelchair_browning.mdl`, `models/null.mdl`, **повторно** `models/null.mdl`; затем при W+16c!=0 и W+170!=0 отдельно helper10116940(string_t), в этом порядке. Наконец model helper(`models/shell.mdl`) и его полный EAX записать W+1fc.

Следом четыре sound helper10116a30: `weapons/item_get.wav`, `weapons/browning/browning_fire.wav`, `weapons/browning/browning_magin.wav`, `weapons/browning/browning_magout.wav`. Нет проверки успешности/rollback или локальной загрузки script110/174. Двойной null-model call сохраняется, даже если engine кэширует ресурс. Helper10116940 добавляет S к string_t и хвостом передаёт10116990; model helper отвергает NULL/пустое/*-имя, проверяет наличие файла и только затем вызывает engine PrecacheModel; при отказе возвращает0. Shell index записывается и при нуле. Sound helper — tail engine PrecacheSound. Ресурсы только прочитаны как литералы, не изменены.

## 0x10025f40 — CBrowningWheelchair_GetItemInfo

thiscall(W,out), RET4,113 байт10025f40..10025fb0, полный EAX1. Заполняет11 DWORD ItemInfo: out+0=4(slot),+4=2(position),+8=pointer101ab5c4 (`пистолета Браунинг`, cp1251 ammo name),+c=130(maxAmmo1),+10=NULL(ammo2),+14=−1(maxAmmo2),+18=S+V.classname(name),+1c=13(maxClip),+20=20(id),+24=0(flags),+28=5(weight). Дополнительно W.id168=20.

РегистрECX остаётся W, out читается со стека; никаких NULL guards. Имя оружия берётся из текущего V.classname, не фиксированного литерала Spawn. Ammo name — исходная локализованная строка, не восстановленный ASCII alias из более позднего порта. Параметры фиксированы и не читают runtime skill/ammo cvars. ItemInfo layout связан с уже описанными weapon consumers, не выводится из сходства цифр.

## 0x10025ef0 — CBrowningWheelchair_Deploy_ResetStatesAndDelegate

thiscall(W), RET,69 байт10025ef0..10025f34. Сначала CMP W.clip1e4,−666; затем обнулить W.sprintState128 и suicideState140 (MOV не меняют флаги); только при исходном sentinel clip=0. Вызвать DefaultDeploy1011c1a0(W, viewmodel=`models/weapons/browning/v_wheelchair_browning.mdl`, playermodel=`models/null.mdl`, anim0, extension=`onehanded`,0,0).

После CALL сразу RET: полный EAX helper сохраняется. Ghidra void не доказывает отсутствия результата. Обнуления происходят даже если общий Deploy позже откажет; rollback здесь нет. Не очищает W.waiting1f8, accuracy118, reserve ammo или owner flags локально. Общая логика доступности, custom models, animation extension и deadline описана в server-glock-deploy; этот wrapper её не дублирует.

## 0x10025fc0 — CBrowningWheelchair_Holster_AnimationAndPlayerDeadline

thiscall(W), RET без очистки stack args,50 байт10025fc0..10025ff1. Virtual198(W,3,1,0) передаёт hide animation. После callback читает свежий G.time, ADDSS1.0, свежий W.player160 и пишет P+308=float32(time+1). Owner на NULL не проверяется.

Никакого таймера weapon1d8/1cc или флага1f8 этот wrapper не меняет. Сигнатуру Holster в исходном SDK нельзя механически переносить как RET4: native здесь C3, дополнительные caller args не установлены этим локальным телом. Actual vslot198=1011f5d0 из server-weapon-animation; callback влияет на player weaponanim и сетевое сообщение, не только модель.

## 0x10026000 — CBrowningWheelchair_ItemPostFrame_RedeployAccuracyThenBase

thiscall(W),234 байта10026000..100260e9, tail→общий ItemPostFrame1011d560. Если **BYTE** W+1f8 (m_bWaitingToRedeploy)!=0 и **DWORD** W+1f0==0, virtual198(0,1,0). После callback deadline=float32(свежий G.time+1.0) через ADDSS; byte1f8=0; SHUFPS/MOVUPS пишет те же биты deadline сразу в1cc/1d0/1d4/1d8. Это four-float store, не `(int)` преобразования Ghidra. Указатель P берётся после callback и до этих stores; pfn-like sound wrapper100fc9f0(P.pev.edict,channel1,`weapons/browning/browning_magin.wav`,float1,float0.8,flags0,pitch100). Нет reload ammo transfer прямо в этой ветке.

После неё независимо перечитать time. COMISS time,W+100; JBE пропускает recovery при time<=deadline **или unordered**, то есть восстановление accuracy только при ordered time>W+100. При W.m_Accuracy118 ordered>0: расширить float32 до double, SUBSD double0.25, сузить в float32 и записать118. Затем если результат ordered<0, записать positive0; исходное отрицательное значение тоже обнуляется. NaN остаётся NaN при продолжающемся FP execution: оба JBE пропускают subtraction/clamp. Если timer gate прошёл, W+100=round_float32(double(свежий G.time)+double0.1), даже когда accuracy уже0/NaN. Это не ADDSS0.1f и не арифметика целых.

Наконец безусловный JMP1011d560(W). Общий frame обрабатывает rage/ammo/refill/input/derived callbacks и может иметь дальнейшие эффекты; local prepass не заменяет весь base frame. Нет NULL-owner guard для redeploy sound. Полный цикл refill и producer1f8/1f0 за пределами этих store не считаются закрытыми только этим wrapper; сохранённая первичная Reload карточка — отдельная исходная связь.

## 0x10026ae0 — CBrowningWheelchair_WeaponIdle_SequenceDuration

thiscall(W), RET,153 байта10026ae0..10026b78. **До любых idle gates** вызвать100dfea0 с ECX=W.player160, out=локальные12 байт и вторымDWORD3db27eb6. Helper фактически не использует receiver/delta, копирует G.forward28/2c/30 и делает RET8; local результат здесь не читается. Не приписывать этому вызову новый луч/autoaim или удалять его из точного порядка вызовов.

COMISS W.idleTime1d8,G.time; только JA возвращает. При unordered эта проверка пропускает дальше, в отличие от C вида `idle<=time` — при маскированных исключениях это существенное отличие. Далее byte waiting1f8==0, DWORD sprintState128==0, DWORD suicideState140==0, иначе возврат. Virtual198(1,1,0). После callback взять свежий P.pev.weaponanim21c, положить на стек sequence; затем свежий W.pev.edict передать engine slot74/pfnGetModelPtr10223070. ADD ESP4 снимает только edict; оставшийся sequence становится вторым аргументом duration1000f390(modelptr,sequence), когда на стек добавлен EAX modelptr. Это не двухаргументный GetModelPtr и не одноаргументная duration, как можно ошибочно прочитать отдельный Ghidra call.

Duration возвращает float через ST0: при modelptr!=NULL и signed sequence<numseq, frames>1 вычисляет float32(frames−1)/fps, иначе0; отрицательный sequence и zero fps не фильтруются локально helper (см. server-studio-events). После helper FADD свежий G.time в x87, FSTP float32 W+1d8. Нет idle randomization, clamp duration, резервной задержки, reset empty-sound latch или проверки clip/ammo в этом теле. Model pointer берётся по оружию, а sequence — по owner player; не подменять парой из одного объекта.

## 0x100269a0 — CBrowningWheelchair_SecondaryAttack_Empty

Полный native body3 байта `C2 00 00` (RET0), vslot1a8 таблицы101a79e0. Никаких stores/calls, состояние и EAX не определяются заново. Это отдельный пустой override secondary attack, не return0 и не вызов primary.

Не означает отсутствия всех альтернативных действий у игрока: base frame и другие slots могут работать отдельно. Нельзя считать эту трёхбайтную функцию сложной восстановленной механикой.

## 0x10026ad0 — CBrowningWheelchair_Slot1ac_Empty

Полный native body3 байта `C2 00 00` (RET0), vslot1ac таблицы101a79e0. Нет локальных эффектов, EAX не задаётся. Slot1ac оставлен номером: исходное имя этого hook по одной таблице не доказано.

Это не Reload10026880: тот подключён через1c0. У пустых neighboring overrides могут совпадать инструкции, но это отдельные адресные записи, а не повод назначать им одинаковое semantic name.

## 0x1011ee40 — CBrowningWheelchair_Save_ThreeOwnDescriptors

thiscall(W,save), RET4,95 байт1011ee40..1011ee9e. Сначала base1011ede0(W,save). Если полный EAX==0, вернуть этот0; иначе ReadFields-подобного чтения нет: вызвать writer1011adc0 с ECX=save и аргументами label,`CBrowningWheelchair`,W,table1021b5e0,count3. Label=S+свежий W.pev.targetname1d0 при ненулевом targetname, иначе S+classname0. После writer возвращается его полный EAX без bool normalization.

Таблица ровно3 descriptors: m_bWaitingToRedeploy offset1f8/type12/count1/flags0; m_vAimingVector200/type7/count1/flags0; m_vEndVector20c/type7/count1/flags0. Native type12 serializer имеет размер4, хотя callbacks читают/пишут только младший byte1f8; не сокращать generic serialized field до одного байта по префиксу m_b. Vectors type7 сохраняются как VECTOR, не POSITION_VECTOR8. Shell model index1fc сюда не включён; wrapper не пытается его сериализовать отдельно. Родительская цепочка PlayerItem/Weapon и их поля сохраняются перед собственным блоком.

## 0x1011e7e0 — CBrowningWheelchair_Restore_ThreeOwnDescriptors

thiscall(W,restore), RET4,49 байт1011e7e0..1011e810. Base1011e7a0(W,restore), ненулевой полный EAX нужен для reader10117010 с ECX=restore, block`CBrowningWheelchair`,W,table1021b5e0,count3. При отказе parent вернуть0; иначе полный EAX reader сохраняется.

Нет PostRestore/Precache/Deploy, пересчёта shell index1fc, нормализации waiting byte или установки default aiming vectors после чтения. Точно восстанавливаются descriptors собственного блока плюс parent chain; это не подтверждает полноту engine resource rebinding после загрузки. Дополнительные consumers aiming200/end20c и их lifetime остаются отдельным исследованием; прежний bullet contract уже связывает end20c с особым endpoint path.

## 0x10018500 — CBrowningWheelchair_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10018500..1001855b. При NULL pev вызывает CreateEntity, при успехе V=edict+80. Если V.edict20c существует и private7c ненулевой, возвращает его EAX без проверки класса/переинициализации. Иначе PvAllocEntPrivateData(edict,218), запись vptr101a79e0 и private+4=pev; Spawn не вызывается. RTTI .?AVCBrowningWheelchair@@, COL101f8ff4,type1021c9fc.

CreateEntity failure оставляет NULL V с дальнейшим разыменованием20c; allocation NULL ведёт к [0+4]=pev, не безопасному NULL return. Ghidra iRam00000004 не является записью на успешном reuse. В bullet helper этот же ensure-private wrapper не проверяет runtime type; vtable CBrowningWheelchair ставится только на allocation path. Исходная фабрика не доказывает, что произвольный переданный activeItem действительно Browning.

## 0x10026b80 — Export_weapon_browning_wheelchair_FactoryTail

PE export weapon_browning_wheelchair ordinal814. Полный native5 байт E9→10018500, tail без собственного allocation/Spawn/выстрела. Развёрнутое C фабрики Ghidra не является вторым экземпляром логики.

Сохраняет caller аргумент/return address фабрики; отдельная запись корпуса, не дополнительное оружие. Связка export→factory→RTTI→vslots подтверждена оригинальными байтами.

# Dispatch, проверка и оставшиеся границы

Vtable101a79e0 связывает slots2c/30/38/3c=100269b0/100260f0/1011ee40/1011e7e0;13c/144/14c/158=10025f40/10025ef0/10025fc0/10026000;198=1011f5d0;1a4/1a8/1ac=10026180/100269a0/10026ad0;1c0/1c4=10026880/10026ae0. Базовые unused/default hooks за этими выбранными slots не объявлены новыми разобранными функциями. У экземпляра218 байт; собственный range1f8..217 включает waiting, shell index и два vec3, но только три названных descriptors сериализуются этим классом.

Остаются: полный producer/consumer audit aiming200/end20c и waiting1f8, подтверждение caller ABI Holster вне этого тела, engine GetModelPtr/model resource rebinding и scheduler/input delivery. Предыдущие PrimaryAttack/Reload контракты не переписывались; нужно отдельно сверять их полную связность с особым scripted endpoint и save/load. Полное восстановление оружия и игры этим статическим пакетом не заявляется.

Повторить `capture.py`, `write_notes.py`, `verify.py` в этой папке: capture читает оригинальный DLL, независимый verifier проверяет PE bytes/hashes/ranges, native branches/calls/ABI, RTTI/vslots/exports/fields/constants. Это авторская семантическая проверка с отдельной реализацией PE reader, не второй аналитик и не runtime тест. Общий catalog PASS219 проверяет сохранность прежних REVIEW, пересчёт процентов и очистку pending адресов.
