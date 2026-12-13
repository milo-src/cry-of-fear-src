# CM16 — оригинальные управление, жизненный цикл и действия

PASS279. Полностью прочитаны 21 ранее неразобранное сохранённое C-тело и соответствующие оригинальные машинные инструкции: 21 диапазон, 7781 байт, 1879 инструкций. Это статический анализ исходного серверного DLL; предлагаемые имена функций не являются восстановленными debug symbols. Оригинальный DLL не загружался и не исполнялся.

## Навигация и метод

- `audit-identity.md/json`, `review-identity.md`: фабрика CM16, оба экспорта, idle, inventory index, RTTI, 236 vtable slots, 54 save descriptors и три поля Player. Полные 111 байт/40 инструкций проверены статически; отдельных instruction fixtures для этих пяти тел нет.
- `audit-lifecycle.md/json`, `review-lifecycle.md`, `fixtures_lifecycle.py/md`: восемь тел, 2769 байт/689 инструкций; создание, ресурсы, deploy/holster, idle fidget и оба направления прицеливания.
- `audit-frame.md/json`, `review-frame.md`, `fixtures_frame.py/md`: три тела, 2218 байт/517 инструкций; последовательные кадровые состояния, переключение прицеливания и очередей.
- `audit-actions.md/json`, `review-actions.md`, `fixtures_actions.py/md`: пять тел, 2683 байт/633 инструкции; выстрел, отложенный melee и игровые scripted callbacks.
- `rea/`: 21 свежий запрос Ghidra procedure_info к исходному бинарнику; `evidence.json`, адресные `.asm`, `capture.py`, `verify.py` связывают диапазоны, байты и хеши зависимостей. `notes.json` используется центральным каталогом.

W=this, P=[W+160], V=[object+4], G=[10223188], now=float[G], S=[G+98]. Адреса и смещения hexadecimal, обычные численные значения формул decimal. Особые случаи floating point описаны для masked exceptions. Предлагаемые имена полей отделены от подтверждённых native save descriptors в identity audit.

## Учёт и ограничения

21 новый REVIEW добавляется только после проверки пакета. Уже разобранные CM16 Primary10051d50 и Reload10051ed0 остаются без изменений и не учитываются повторно. Save1011f2c0/Restore1011eae0 прочитаны для связи descriptor и section как support; их самостоятельные карточки остаются pending. Другие зависимости, родительские методы и повторные ссылки не увеличивают счётчик.

Три bounded instruction fixtures: 6773 случаев, 536412 модельных шагов, 1837 из 1839 инструкций 16 тел (7670 байт). Не исполнены моделью только CRT call sites 10051826 и 10051b22; оба прочитаны статически. Все внешние engine/helper вызовы моделируются явно. Это не исполнение DLL, не полноценное игровое тестирование и не доказательство hardware FP/runtime parity. Пять identity bodies подтверждены статическим чтением и независимым review. Процент восстановленных компилируемых исходников пока не оценён; REVIEW coverage относится только к сохранённому корпусу адресных записей.

## Существенные связи для восстановления

CM16 factory обслуживает и weapon_m16, и weapon_mp5k: alias сам по себе не создаёт другой класс. Native gameplay обращается к b_BurstMode через BYTE, отдельно от descriptor type12/count1; ширина serializer из этого не выводится. IronSights и CameraZoom отправляются раздельно, а сервер пишет zoom в player pev.vuser2.x (274h), не в стандартное поле fov. Внутренние callback могут изменять владельца/время/поля: сохранённые снимки и повторные чтения описаны в каждой карточке и должны сохраняться при будущей реконструкции.

## 0x10050ae0 — CM16_GetOrCreatePrivateData

Возвращает existing private object либо выделяет CM16 размером0x204 и записывает native vptr/pev. Не создаёт отдельный MP5K-класс при вызове через соответствующий alias export.

Полный диапазон [10050ae0,10050b3c),92байта/35инструкций; cdecl(entvars*),plain RET, полный EAX pointer,сохранениеESI/EBP. P cached вESI. NULL P вызывает CreateEntity через10222f9c; nonNULL edict→P=edict+80. Затем [P+20c]→edict; nonNULL edict/private+7c возвращает существующий private без RTTI/size/vptr checks и без записи объекту. Caller argument slot переиспользуется под P/allocator result.

Иначе PvAllocEntPrivateData10223044(edict,204),cdecl cleanup8. При успехе только [object]=101b2264,[object+4]=cachedP. Нет constructor,memset,Spawn,ammo/burst/default state initialization или модели. При CreateEntityNULL native затем читает[P+20c] с P0. NULL edict не запрещает allocator call. При allocatorNULL инструкция10050b36 пишет [EAX+4]=ESI после XOR EAX,EAX: это небезопасная запись по4, не безопасный NULL-return. Реальный trap зависит от доступности памяти; оригинальный target не запускался. Ghidra void/iRam00000004 — не доказательство void ABI.

## 0x10050c20 — CM16_Deploy

Нормализует служебные состояния, показывает подсказку и выбирает модель/анимацию разворачивания с учётом режима очереди и game rules.

Thiscall(), plain RET, полный EAX общего Deploy1011c1a0. Сначала сравнивает clip W1e4 с -666; пишет W128=0 и W1f8=0, сохраняя CMP flags, и только при совпадении обнуляет clip. W140 становится DWORD(oldW140==666), а не безусловным нулём. Затем ShowHint100f3d90(fresh P, `weaponfunctionm16`−fresh S,0), callee RET8. Подсказка вызывается без локального gating; подавление внутри helper не является отсутствием вызова.

После подсказки заново читает rules[10222ee4]. NULL означает обычную модель; иначе virtual20, любой ненулевой полный EAX выбирает police model. После callback читается fresh BYTE W200: sequence7 для ненулевого,0 для нулевого. Общий Deploy получает шесть аргументов: `models/weapons/m16/v_m16.mdl`, police `police/models/weapons/m16/p_m16.mdl` либо `models/null.mdl`, sequence, `mp5`,0,0; callee RET18h. Отказ helper не откатывает записи/подсказку. Самостоятельного сброса iron sights, owner guard или scheduling здесь нет.

## 0x10050d10 — CM16_TryIdleFidget

При допустимых таймерах и состояниях случайно отправляет одну из трёх анимаций для текущего режима очереди.

Thiscall(), RET. Один snapshot времени; COMISS/JA проверяет W1cc,W1d0,W1d8: ordered greater отклоняется, equality и NaN проходят. Затем требуются DWORD W128==0 и W140==0. RandomLong(0,599) должен вернуть ровно50; лишь после этого читается fresh BYTE W178, который должен быть нулём. Далее fresh BYTE W200 выбирает семейство перед вторым RandomLong(0,2). Оба семейства передают реальные аргументы0,2, даже где saved C теряет их.

Результаты0/1/2 вызывают virtual198(sequence,1,0): sequences26/27/28 при нулевом burst byte и29/30/31 при ненулевом. Прочие результаты не отправляют анимацию. Vptr читается после RNG, но старые gates не пересчитываются; после второго RNG iron/burst повторно не читаются. Таймеры здесь не записываются; отдельного boolean return contract нет.

## 0x10050e40 — CM16_GetItemInfo

Заполняет характеристики M16 и записывает его weapon ID в объект.

Thiscall(out), RET4, EAX=1; NULL guards отсутствуют. Все11 DWORD out в порядке layout: `[4,0,ptr("m16"),200,0,-1,S+classname,20,9,0,5]`. String handle0 означает сам S; сложение32-bit с wrap. Фактический порядок записей: out18 name, out08 ammo1, out0c max1, out10 ammo2, out14 max2, out1c clip, out00 slot, out04 position, out24 flags, W168=9, out20 ID, out28 weight. Для aliasing порядок нельзя заменять атомарным заполнением структуры. `m16` находится101b256c.

## 0x10050ec0 — CM16_Holster

При активном служебном состоянии очищает callback/флаги и отправляет серый fade, затем проигрывает holster-анимацию и задерживает следующую атаку игрока.

Thiscall(), RET. Если DWORD W140 ненулевой, сначала W78=0, W148=0,W140=0; затем cdecl10119c00(current P,&RGB(128f,128f,128f),.5f,0f,255,0), шесть аргументов, caller cleanup18h. W144 и существующий deadline не очищаются; это не вызов CancelThink. После fade fresh BYTE W200 выбирает sequence12 либо5; virtual198(sequence,1,0). После animation заново читает G/time и P. P308 получает f32(double(now)+double.5), константа101a1e48. ESI восстанавливается до double add; EAX остаётся последним P. Собственные weapon deadlines и BYTE iron state здесь не меняются.

## 0x10050f80 — CM16_ExitIronSights

Повторно читает настройки iron sights, отправляет сброс прицеливания и обновляет анимацию/таймеры.

Thiscall(), RET. Префикс разбирает четыре ключа в порядке `ironsight_forward`→W17c, `ironsight_right`→W180, `ironsight_up`→W184, `ironsight_zoom`→W188. Для каждого fresh P/S/W110 подаются в100dff70(key,S+script), RET8. Возвращённая строка полностью сканируется побайтно до NUL; ограничения длины/NULL guard нет. Пустая строка сохраняет прежнее поле. Непустая вызывает второй lookup того же ключа с fresh owner/pool/script; именно второй pointer конвертируется без повторной проверки пустоты. Первые три используют cdecl1016f5ec, результат ST0 записывается FSTP32; zoom использует cdecl1016b55e, полный EAX без clamp. Выход также перечитывает настройки, несмотря на нулевой сетевой payload. Saved C `wchar_t`/потерянные FP return не являются native контрактом.

Первое сообщение: MessageBegin(1,id[10226668]=IronSights,NULL,current P.edict), три WriteCoord(0), WriteByte(0), WriteByte(0), End. Второе: fresh recipient/id[102265cc]=CameraZoom, WriteCoord(350f), Byte0,Byte0,End. Pointer/ID каждого Begin читаются в момент его подготовки. Caller сохраняет/reuses аргументные stack words: первый Begin cleanup0c оставляет word для coord, второй Begin cleanup18, затем cleanup0c перед последним End. Это нельзя интерпретировать как дополнительные аргументы движка.

После сообщений fresh P.pev+274 получает90f до virtual198(20,1,0); BYTE W178=0 пишется после animation. Fresh G/time и P читаются после callback. f32(double(now)+double.3@101a1378) последовательно записывается W1d4,W1d0,W1cc. Из сохранённого P берётся pev.weaponanim+21c и заранее ставится на стек; затем fresh W.pev.edict передаётся GetModelPtr10223070 одним аргументом. Cleanup4 оставляет staged sequence. Результат model и staged sequence — два аргумента1000f390. Его ST0 duration складывается x87 с вновь прочитанным G/time и одним FSTP32 сохраняется W1d8. Animation mutation после staging не меняет уже переданный sequence. Здесь нет fixed duration, gates по старому iron state либо owner validity.

## 0x10051250 — CM16_EnterIronSights

Загружает текущие параметры прицеливания, передаёт их клиенту и включает iron state с отдельной анимацией.

Thiscall(), RET. Полный двухэтапный parsing/scan/conversion prefix идентичен описанному для Exit и прочитан отдельно в этом native теле. IronSights packet передаёт fresh W17c,W180,W184 по одному после каждого предыдущего engine callback, затем полный DWORD W188 в WriteByte и Byte1. Сужение zoom до байта выполняется engine boundary, локального mask нет. CameraZoom packet по-прежнему содержит350f,0,0, а не текущий zoom.

После второго End fresh W188 конвертируется как signed32 через MOVD/CVTDQ2PS в float32 и записывается fresh P.pev+274 (`vuser2.x`) до virtual198(18,1,0). Значение может быть отрицательным/большим; clamp отсутствует. Callback между сетевой записью zoom и этим чтением может дать различные значения payload и vuser2.x. BYTE W178=1 пишется только после animation. Три deadlines, staged weapon sequence, одноаргументный GetModelPtr, двухаргументный1000f390 и fresh-time x87 idle deadline имеют тот же точный порядок, что у Exit.

## 0x10051540 — CM16_ItemPostFrame

Обрабатывает отложенную перезарядку, выход из прицеливания, последовательность самоубийства и анимации движения/прыжка, после чего всегда передаёт управление общему обработчику оружия. Порядок блоков существенен: изменения раннего callback видны последующим блокам того же кадра.

**Начальный сброс и pending reload.** Сначала читается W128. Если он равен 2 и DWORD W1f0 равен 0, поле и локальный ECX обнуляются до остальных проверок. Затем при BYTE W1a4!=0 берётся текущий P. Требуется BYTE P1ee8==0 (phone-call latch), а P1ee4 и три weapon deadlines сравниваются с одним снимком now. Четыре COMISS(deadline,now)/JA отклоняют только ordered future: равенство и NaN проходят при маскированных FP exceptions. Требуются сохранённый ECX==0 и W140==0. При BYTE W178!=0 сначала W178=0, затем virtual130 (CM16 aim exit); W1a4 остаётся установленным. Иначе W1a4=0 перед virtual1c0 (reload). После aim exit этот блок не делает повторную попытку reload. Следующие блоки перечитывают состояние.

**W140==2: fade, кнопки, shake, завершение.** Вызов 10119c00 имеет шесть DWORD: (текущий P, &локальный zeroRGB, 0.5f, 0.5f, 0x80, 0), cleanup 24. После него P перечитывается. Если DWORD P22b0&0x801 ненулевой, INC W148 выполняется с wrap32. Два RandomLong(5,9) дают сначала frequency, затем amplitude; каждый signed EAX преобразуется CVTDQ2PS в float32. Вызов 10119de0 получает (свежий P.V.origin, второй результат, первый результат, 0.15f, 2.0f). Duration/radius заранее лежат на стеке через оба RNG вызова; промежуточный ADD ESP,4 оставляет второй RNG-аргумент под замену результатом. После shake его пять DWORD ещё на стеке: RandomLong(0,2) добавляет свои два, и ADD ESP,0x1c снимает все семь. Только результат ровно 2 вызывает RandomLong(0,15), после чего pitch=result+90 (wrap32). Звук 100fc9f0: (свежий P.V.edict, channel 0, "weapons/mobile/punch_swing.wav", 1.0f, 0.8f, flags 0, pitch), cleanup 28. Никакой дополнительной проверки диапазона результата RNG нет.

Независимо от наличия нажатия, свежий W148 сравнивается signed с W144; W148>=W144 вызывает virtual17c. Счётчик не saturating. Поэтому signed overflow, отрицательный порог и callback mutation влияют на завершение. Ни fade, ни звук не означают выхода из метода. Свежий W140 далее может попасть в следующий блок.

**W140==1: подготовка.** Берётся снимок W128. Если он ненулевой и strict ordered now>W12c, готовится animation(16,1,0); W1cc получает f32(f64(now1)+double 0.33), W1d8 получает f32(f64(now2)+double 0.35), затем W128=0 и W12c=f32(f64(now3)+double 0.33), после чего вызывается virtual198. Все три now читаются отдельно; W1d0 не изменяется. Если первая ветка не выполнена, now перечитывается, и при strict ordered now>W12c и сохранённом W128==0 устанавливается W140=2 ДО virtual178. Новое состояние 2 не возвращает выполнение в предыдущий блок fade этого кадра. COMISS(now,deadline)/JBE исключает и равенство, и NaN.

**Общий motion gate и скорость.** После suicide-блоков свежий P сохраняется в EDI, из его V.velocity x/y вычисляется f32(sqrt(f64(f32(x*x+y*y)))). Квадраты и сумма — float32. Только ordered negative сумма вызывает CRT1016be90; обычная ветка SQRTSD принимает также NaN, затем CVTSD2SS. Скорость сохраняется в локальном слоте до gates. Требуются W1f0==0, W140==0, W128!=2 и strict ordered now>W1cc. Затем 100f5da0 JustJumped вызывается на сохранённом EDI, а дальнейшие callbacks могут менять текущий P.

**Jump start/exit.** Start eligible означает JustJumped!=0, BYTE W178==0 и strict ordered now>W1d4. Только при W128==0 записывается W128=5 перед animation(14,1,0). Если start eligible, но W128 уже ненулевой, jump exit не выполняется. Если start не eligible по любой из трёх причин и W128==5, выполняется animation(16,1,0). Значит aim либо закрытый/NaN tertiary deadline способны отправить состояние 5 в exit даже при ненулевом JustJumped.

После каждого из пяти motion animation вызовов sequence берётся из свежего P.V.weaponanim21c и заранее PUSH на стек. Затем GetModelPtr10223070 получает только свежий W.V.edict; ADD ESP,4 оставляет sequence. Возвращённая модель добавляется первым аргументом cdecl1000f390(model,sequence). Полученный ST0 явно сохраняется в float32 d; сам известный helper тоже возвращает float32 через FLD. Callback GetModelPtr может менять поле sequence, но уже помещённый аргумент остаётся прежним. Cleanup duration — 8 байт.

Для jump start W1cc=f32(f64(d)*double 0.5+f64(now1)); W12c=f32(d+now2). Для jump exit W1cc=f32(d+now1), затем W128=0 и W1d8=f32(d+now2). Jump exit не пишет W12c; ни одна jump ветка не пишет W1d0. Следующие motion блоки выполняются последовательно, без возврата после jump.

**Motion start.** Сохранённая скорость должна быть ordered >0; свежий P.V.flags должен содержать 0x40000, а W128 не равен 5 или 1. До animation(14,1,0) записывается W128=1. После d вычисляется half=f32(f64(d)*double 0.5+f64(now1)); он пишется сначала в W1d0, затем W1cc. W12c=f32(d+now2). Для W1d8 отдельно вычисляется f32(f32(d*float 0.5)+now3): это другая цепочка округления, чем double half для двух атак. Три clock reads отдельные. Здесь нет повторной проверки aim/tertiary, так что они ограничивают jump, но не эту ветку.

**Motion loop.** Снова сохраняется свежий P в EDI. Нужны flag0x40000, сохранённая скорость ordered >0, W128==1 (отдельно исключён 5), strict ordered now>W12c. Затем скорость перечитывается из текущего V и вычисляется заново. UCOMISS(speed,0)/LAHF/TEST AH,0x44/JNP пропускает animation только для ordered zero; ненулевая скорость и NaN вызывают animation(15,1,0). После duration W12c=f32(d+now), EDI обновляется текущим P. Второй расчёт скорости не заменяет исходный локальный speed.

**Motion stop.** Используется EDI из начала loop либо обновлённый после duration. Если flag0x40000 отсутствует, speed не ограничивает stop; иначе требуется ordered исходная speed<=0 (положительная и NaN исключены COMISS(0,speed)/JB). Далее strict ordered now>W12c, W128!=5 и W128==1. Выполняется animation(16,1,0), duration; сумма f32(d+now1) пишется сначала W1d0, затем W1cc. После fresh now2 W128=0 и W1d8=f32(d+now2). W12c сохраняется. Отрицательные durations либо изменения callback могут открыть несколько последовательных блоков за один вход; generic mutually-exclusive state machine неэквивалентна.

На всех нормальных путях последним вызывается 1011d560(W). Его EAX проходит через эпилог без подмены. Нет NULL guard для W/P/V, rollback, явной проверки конечности, ограничения длительности или общего early return после собственных действий. Два CRT sites статически прочитаны, но не исполнены в ограниченных fixtures.

## 0x10051c70 — CM16_Precache

Кеширует обязательные и пользовательские модели, звуки оружия и при необходимости police player model.

Thiscall(), RET. Порядок: view `models/weapons/m16/v_m16.mdl`, world `models/weapons/m16/w_m16.mdl`, `models/null.mdl`. Первые три pending arguments очищаются12 bytes после чтения fresh W16c. Ненулевой custom W16c обрабатывается10116940; затем fresh W170 таким же адаптером. Каждый adapter имеет caller cleanup4. Далее `models/556shell.mdl`; полный EAX сохраняется W1fc до следующего model callback (`models/w_9mmclip.mdl`). Звуки идут `weapons/item_get.wav`, `weapons/m16/m16_cock.wav`, `weapons/m16/m16_magin.wav`, `weapons/m16/m16_magout.wav`. Шесть pending arguments очищаются24 bytes.

Только после этих sounds читается fresh rules pointer; перед virtual20 ESI уже восстановлен. Ненулевой rules и ненулевой полный результат требуют precache `police/models/weapons/m16/p_m16.mdl`. Последним всегда идёт `weapons/m16/m16_fire.wav`. Финальный POP ECX извлекает literal argument, EAX остаётся sound helper result, а не boolean. Custom model presence не отменяет обязательные defaults.

## 0x10052050 — CM16_StartDelayedMeleePushback

Проверяет доступность толчка, назначает отложенный Player.MeleePushBack и запускает анимации, затем выставляет одинаковые weapon deadlines. Диапазон [10052050,1005211a),202 байта.

Один snapshot now сравнивается сначала с W1cc, затем W1d0: COMISS(deadline,now)/JA отклоняет только ordered future. Равенство и NaN разрешены. Далее нужны W128==0, W140==0, **BYTE**W178==0. COMISS(0,P21f0)/JAE отклоняет ordered stamina<=0; **NaN stamina проходит**, несмотря на C условие0<stamina. Нет требования stamina>=стоимости и немедленного debit.

Текущий P.virtual8 получает float bits3e6b851f (около0.23). После scheduler заново читается P, записывается P.Think78=100e8b40, затем W.virtual198(22,1,0). Ещё раз свежий P получает100ea240("m16_melee",0), RET8. После animation callback fresh now+float1 через ADDSS копируется в порядке W1d8→W1d0→W1cc. Не пересчитывать каждый deadline отдельным clock read. Нет trace, sound или damage непосредственно в launcher: полный ранее REVIEW100e8b40 выполняет позднюю собственную stamina проверку, debit и sphere damage. Смена owner во внешнем scheduler учитывается свежим чтением; результата callback никто не проверяет.

## 0x10052120 — CM16_Shoot

Полная реализация одиночного действия выстрела и очереди: dry/reload ветви, гильза, Particle/Event, анимации, recoil, seeded bullet request, звук и повторный Think. Диапазон [10052120,100527d8),1720 байт. Экспорт CM16::Shoot подтверждён canonical export; никаких новых primary/secondary timer checks в loaded path нет.

**Ранние ветви.** W128!=0 или W140!=0 возвращают сразу. Далее текущий P.V.waterlevel1c4==3 направляет в dry path независимо от clip. Только если waterlevel!=3 проверяется signed W1e4: >0 разрешает loaded path, <=0 при W1b8==0 вызывает W.virtual1c0() и сразу возвращает, игнорируя результат. При W1b8!=0 также dry. Dry требует strict ordered now>W1b0 через COMISS(now,deadline)/JBE; equality и unordered запрещены. Animation: BYTEW178!=0→25; иначе BYTEW200!=0→24, иначе23. Затем fresh W.virtual190(), fresh now расширяется double, прибавляется double0.25, сужается float32→W1b0. Clip/primary/secondary deadline в dry path не меняются самим телом.

**Гильза до обновления basis.** Loaded path использует существующие G.forward28/up34/right40 без предварительного MakeVectors. Для каждой координаты с отдельными MULSS/ADDSS: velocity=f32(f32(right*220+up*200)+forward*40); origin=f32(f32(f32(W.V.view_ofs+W.V.origin)+forward*80)+right*20). Векторы сохраняются локально. Cdecl1011cf70 получает `(origin*,velocity*,W.V.angles.y,W1fc,1)`. Источник позиции именно weapon V, а не player V. Helper сериализует TEMPENTITY; server shell entity здесь не создаётся. Native оставляет его пять args на стеке для позднего общего cleanup.

**Particle и clip.** После shell callback MessageBegin(1,[10226490],NULL,fresh P.V.edict). Далее fresh W.V.edict→IndexOfEdict10223064→WriteShort; WriteString("aurora/gunsmoke.aur"), WriteByte(1), WriteString("models/weapons/m16/v_m16.mdl"), WriteShort(0). ADDESP3c снимает все накопленные cdecl аргументы, включая shell; только после cleanup вызывается MessageEnd. Затем fresh P: если BYTEP21ea==0, DEC32 текущего W1e4; никаких повторных clip>0 checks после callbacks. Ненулевой byte сохраняет clip. Из того же P snapshot сохранить ESI=(DWORDP2814!=1), затем MakeVectors10119320(&P.V.v_angle74).

**PlaybackEvent ABI.** После MakeVectors fresh P.virtual228(&localSource). Затем свежие G.right дают localEventVector=f32(localSource+right*32). Engine10223134 получает **12 DWORD**: `(savedESI,fresh P.V.edict,zeroExtended WORD[10231f50],float0,&P.V.origin,&localEventVector,float0,float0,W168,0,0,0)`. Второй pointer — вычисленный vector, хотя формальный engine parameter обычно называется angles. Нельзя заменить его нулевым angles по предполагаемому смыслу event. Origin pointer и edict берутся из одного свежего P.V, ESI остаётся snapshot до предыдущих callbacks. Cleanup30.

**Реакции игрока.** Fresh P получает named animation("m16_shoot",0), затем RNG(0,2). Только результаты0/1/2 вызывают100f91b0 с float tuples соответственно `(1,1,1)`, `(-1,1,1)`, `(1,1,-1)`; остальные значения пропускают impulse, но продолжают выстрел. Fresh P.V.flags&4000 выбирает ScreenShake(&origin,2,.1,.1,2), иначе (&origin,5,.25,.15,2), с точными pinned float32 literals. Затем W.virtual198: BYTEW178!=0→21, иначе BYTEW200!=0→9, иначе2; остальные args1,0. Свежий P получает100f2a50(5), RET4 (его формальный DWORD не читается). После callback fresh P.V.effects118 |=2.

**Направление и ballistics.** Заново P.V; localAngles=f32(V.punchangle68+V.v_angle74) покомпонентно, MakeVectors10119320(&localAngles). Fresh P.virtual228(&source); fresh P→100dfea0(&direction,raw3e31d0d4), RET8. Этот helper игнорирует delta и ECX и копирует G.forward; здесь нет дополнительного autoaim trace. Затем W19c=f32(W198+W19c); fresh now+double0.35 сужается float32→W1a0.

Bullet10088ca0 получает ECX=**снова fresh P**, 17 stack DWORD: `(&localAngles,1,source.x,source.y,source.z,direction.x,direction.y,direction.z,W18c,W190,W194,float8192,3,2,CVTTSS2SI([10226854]),cached P.V,cached P2288)`. Attacker/seed P snapshot загружен ещё перед записью W1a0 и остаётся тем же до pushes; этот snapshot обычно равен receiver, но native receiver перечитывается непосредственно перед CALL. Damage truncates float32 к signed32; masked NaN/overflow даёт80000000, не clamp0. Spread передан тремя raw DWORD; helper output перезаписывает localAngles, но caller его больше не читает и EAX результата игнорирует. RET44h снимает все68 байт. Player immunity, трассы, damage и статистика принадлежат существующему bullet contract.

**Звук, latch и очередь.** После bullets fresh P→100f9100(float3), RET4. Затем fresh P фиксируется на стеке для PlaySFX; P.virtual104 получает hidden pointer на12-byte output. Sender10116a40 получает8 DWORD `(path="weapons_new/m16/m16_fire.wav",0,1,output.x,output.y,output.z,saved P,1)`, cleanup20. Это не трёхаргументный вызов из C. После sender fresh P2298=1; ещё fresh now+double0.2→fresh P22a0. Если BYTEW200!=0, INC32 W1f8; signed comparison с3 допускает повтор только при результате<3, включая отрицательные значения после overflow. W.virtual8(float bits3d4ccccd≈0.05) вызывается до W.Think78=10052120. При count>=3, BYTEW200==0 или ранних ветвях тело не очищает старый Think и не обнуляет burst counter. Локально не записываются W1cc/W1d0/W1d8 в loaded path; другие методы и callbacks имеют отдельные timers.

## 0x100527e0 — CM16_Spawn

Инициализирует M16, модели, burst mode, количество патронов и inventory script, затем передаёт управление общему FallInit.

Thiscall(), tail JMP1011d150. `weapon_m16`−fresh S записывается fresh W.pev.classname; вызывается virtual30 Precache. Fresh W170 выбирает default world либо S+custom handle для SetModel(current W.pev.edict,...). После SetModel V кешируется в EDX и удерживается до поздней записи V160; дальнейшего fresh W.pev для этой записи нет. W168=9,W158=15,W15c=666,BYTE W200=1 (старшие bytes сохраняются),W198=.75f.

Frags из cached V168 сравнивается COMISS с+0. JBE охватывает nonpositive и NaN. Ordered positive идёт в CVTTSS2SI: дробная часть отбрасывается, положительное<1 даёт0; masked infinity/out-of-range даёт80000000. Для остальных default ammo20; только ordered exact -2 через UCOMISS/LAHF/TESTAH44 дополнительно пишет clip W1e4=-666. NaN не равен -2. W1f4 — native m_iDefaultAmmo; это не общий clip assignment.

Если W110==0, цикл заново читает G/S и записывает `inventoryitems/weapons/weapon_m16.txt`−S. Нулевой результат повторяет цикл до проверки override, поэтому совпадение S с literal не спасает даже ненулевой W174. После выхода ненулевой W174 заменяет W110. Затем cached V160 получает raw DWORD99 (не float99), BYTE W13c=1, fresh S используется для W10c=default world−S независимо от custom model. POP ESI и tail FallInit. В промежутке между cache V и V160 нет external calls, но точный порядок памяти сохранён, а не заменён fresh accessor.

## 0x10052940 — CM16_StartScriptedSuicideSequence

Назначает игровой weapon callback через4 секунды, запускает sequence17, параметры отмены, screen effects и реплику. Диапазон [10052940,10052ab9),377 байт. В теле нет собственных guards clip/owner/state/deadline.

W.virtual8(float4) сначала, затем W.Think78=10052bc0 до W.virtual198(17,1,0). После animation W148=0; RandomLong(10,15), полный EAX→W144 без clamp. Fresh P.V.origin передаётся ScreenShake(origin,12,100,2,1000). Два ранее pushed RNG arguments переиспользуются под shake duration/radius; это не лишние RNG параметры. После shake cdecl ScreenFade(fresh P,&localColor(255,0,0),2,0,125,0), cleanup18.

Далее fresh P.V.fuser3(260)=float10. Из fresh S формируется32-bit string_t `literal101aeab4("suicide")−S` с wrapping, fresh P→100f3d90(offset,0), RET8. Hint helper может отказаться/локализовать; caller не проверяет результат. RNG(0,2) выбирает panic1/2/3 по точным literals `player/Vocal/Suicide/suicide_panicN.wav`; любой иной result завершает тело после уже сделанных state/effects. Это последовательные SUB EAX,0/1/1; ранний EAX не является исходным RNG на всех ветвях.

При выбранной реплике свежий P.V.edict→EmitSound100fc9f0(edict,2,path,1,.8,0,100), cleanup1c. Сам Start не ставит W140, не уменьшает clip/HP и не списывает stamina; вызывающий контекст и поздний callback остаются отдельными этапами. Уже выполненные effects не откатываются при любом внешнем отказе.

## 0x10052ac0 — CM16_CancelScriptedSuicideSequence

Снимает weapon Think и собственное состояние scripted sequence, восстанавливает анимацию и выставляет cooldown игрока/оружия. Диапазон [10052ac0,10052bb6),246 байт; собственных guards нет.

Сначала локальный цвет(128,128,128); recipient P помещается на stack. Затем записи W78=0, W148=0, W140=0 **до** ScreenFade(saved P,&color,.5,0,255,0). W144 не сбрасывается, engine nextthink не отменяется отдельным scheduler. После fade fresh BYTEW200 выбирает animation7 при nonzero либо0 при zero, W.virtual198(seq,1,0).

После animation fresh P и его V: UCOMISS(V.fuser3,10), LAHF/TESTAH44/JP пропускает очистку для неравенства и NaN. Только **ordered exact10** записывает float+0 в тот же V.fuser3 и затем перечитывает P. В иных ветвях P остаётся snapshot после animation. Fresh now+float1 через ADDSS→P308. Затем G/time читаются отдельно ещё раз; новое f32(now+1) копируется W1d8→W1d0→W1cc. Равенство player и weapon deadline не предполагается при изменяемом времени. Не чистятся burst count/W200, health и hint slots; поля не приводятся к расширенному состоянию по аналогии с другими оружиями.

## 0x10052bc0 — CM16_SuicideShotOrEmptyCancel

Игровой callback выбирает death/sound branch при любом ненулевом clip; при нуле вызывает empty sound и tail-вызов Cancel. Диапазон [10052bc0,10052c4a),138 байт, CM16::SuicideShot.

Проверка — DWORDW1e4!=0, а не signed>0. В loaded branch fresh P.V.health164=0; затем fresh P.virtual6c(P.V,1), два DWORD. После death callback заново P; его pointer сохраняется на stack, virtual104(&localOutput) отдаёт vector. PlaySFX10116a40 имеет восемь DWORD `(weapons_new/m16/m16_fire.wav,0,1,x,y,z,saved P,1)` и cleanup20, затем plain RET. Clip не уменьшается, обычный bullet helper не вызывается, output берётся после death. Внешний death handler и PlaySFX policy не подменяются прямой гарантией визуального результата.

Empty branch вызывает W.virtual190(), затем fresh now+double0.25→W1b0. Восстанавливает ESI и **JMP через свежую W.vtable+17c**, сохраняя исходный return address и ECX=W. Это tail transfer в Cancel, а не CALL с дополнительным RET. Virtual table берётся до arithmetic/store; её target используется после store. No own suicide-state/health/time guard, no cleanup rollback.

## 0x10052c50 — CM16_SecondaryAttackIronToggle

Переключает байт прицеливания по кнопке и cvar, затем вызывает собственный aim enter/exit. Сам метод не устанавливает длительности анимаций или таймеры.

С одним entry now проверяются W1cc,W1d0,W1d4 через COMISS(deadline,now)/JA: только ordered future отклоняется. W128 и W140 должны быть 0. У текущего P проверяется именно BYTE P22b0&0x40; старшие байты не читаются. CVarGetFloat1022302c получает единственный cdecl аргумент "ironsights_toggle" (101aec8c); ST0 сужается до float32. UCOMISS(value,0), LAHF, TEST AH,0x44, JP допускают toggle при ненулевом значении ИЛИ NaN. При ordered ±0 включение допускается, только если текущий BYTE W178==0; выключение этим путём блокируется.

После cvar callback W178 читается заново. SETE создаёт 1, если прежний байт нулевой, иначе 0; это не XOR1 для произвольного байта. Записывается только BYTE, старшие три байта сохраняются. Запись предшествует fresh vptr и вызову virtual12c для старого нуля, virtual130 для старого ненуля. По root identity CM16 это 10051250 aim enter и 10050f80 aim exit. Gate clock/state/button после cvar callback не проверяется повторно. Нет собственной проверки reload, ammo, alive или установки deadlines. EAX на выходе не документирован как bool: для закрытых gates и разных callback он побочный.

## 0x10052d10 — CM16_WeaponIdle_NoOp

Собственный virtual1c4 обработчик idle немедленно возвращает, не меняя weapon,анимации и таймеры.

Полный диапазон [10052d10,10052d13),одна инструкция C2 00 00: RET0. Она снимает только return address; ноль дополнительных DWORD аргументов. Данные объекта и явные аргументы не читаются; ECX/flags/ST0/EAX не меняются. RET читает адрес возврата со стека и меняет ESP/EIP. EAX не задаётся как0/false или1/true. Slot1d4 Fidget10050d10 — другое тело, поэтому пустой Idle не означает отсутствия всех idle/fidget animations. От parent1c4 по1001f060 таблица отличается явно.

## 0x10052d20 — CM16_ToggleBurstMode

Выбирает анимацию переключения burst mode по двум байтам, меняет только b_BurstMode и блокирует primary/secondary/idle на одну секунду по заново прочитанным часам.

Два JA-guard сравнивают W1cc/W1d0 с одним now; равенство и NaN проходят. Требуются W128==0 и W140==0. Tertiary, кнопка, cvar и reload здесь не проверяются. До callback сохраняется старый BYTE W200 и выбирается virtual198 из текущего vptr. Три аргумента animation — (sequence,1,0). Sequence: при W178==0 старый burst 0→6, ненулевой→13; при W178!=0 старый burst 0→32, ненулевой→33.

После animation записывается BYTE W200=1 для старого нуля, иначе 0. Изменение W200 внутри callback перезаписывается по старому снимку; остальные байты сохраняются. Затем свежий now1+float1 вычисляется ADDSS и пишется сначала W1d0, затем W1cc. Второй свежий now2+float1 пишется W1d8. W1d4 сохраняется. Это не полное переключение всей стрельбы: здесь восстановлены выбор анимации, latch и deadlines; применение burst mode в attack находится в других методах CM16.

## 0x10052df0 — CM16_InventorySlot_One

Возвращает полный DWORD1 как индекс inventory chain, через virtual180.

[10052df0,10052df6),MOV EAX,1;RET. Ignored receiver/arguments; flags,ST0,память неизменны. Назначение подтверждено существующим player caller100e2410: virtual180 result используется как полный индекс[player+EAX*4+2514]. Getter сам ничего не вставляет и не обходит; отсутствие bounds/owner проверки обусловлено тем, что receiver вообще не читается. Это не bool CanDeploy/CanDrop и не HUD position из ItemInfo.

## 0x10052e10 — weapon_m16_ExportFactoryThunk

Экспорт weapon_m16 передаёт неизменённый кадр вызова фабрике CM16.

[10052e10,10052e15),единственный E9 JMP10050ae0,5байт. Native export ordinal825 подтверждён name/ordinal/function-RVA cells. Нет дополнительного CALL/RET,Spawn,смены модели/режима или проверкиNULL. Возврат/аргументы целиком определяются фабрикой. Развёрнутый Ghidra C не является вторым native allocation implementation.

## 0x10052e20 — weapon_mp5k_ExportAliasToCM16Factory

Экспорт weapon_mp5k является вторым прямым alias к той же фабрике CM16.

[10052e20,10052e25),единственный E9 JMP10050ae0,5байт; native export ordinal828. Byte-level target идентичен weapon_m16, allocation/vptr те же204/101b2264. Сам alias не устанавливает MP5K модели,другой itemid,урон,темп или burst state и не меняет caller argument. Возможные различия последующих map/entity configuration задаются за пределами этого thunk; из экспортного имени нельзя выдумать отдельный runtime class.
