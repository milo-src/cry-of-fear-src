# Объекты сцены: func_asylumlookat и camera_spot_trigger

Статический разбор десяти сохранённых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json): 16 C/16 ASM, две RTTI/vtables, два PE exports, девять ENTVARS descriptors и engine slots. [capture.py](capture.py) воспроизводит исходные байты, [verify.py](verify.py) проверяет их независимым PE mapper. Первичные C и native bodies прочитаны автором. Runtime, отдельный аналитик и восстановленная игра не заявлены.

## Layout и границы

Адреса/смещения hex; E=private object, V=[E+4], S=[[10223188]+98h]. Engine callbacks: CreateEntity10222f9c, PvAllocEntPrivateData10223044, SetModel10222f50. RTTI и allocation подтверждают разные классы:

| Entity | Export → factory | Размер / vtable | Наследование |
|---|---|---|---|
| func_asylumlookat |100124d0 →1000fa40|dc /101a45d4|CAsylumLookAt → CBaseEntity|
| camera_spot_trigger |100124c0 →1000faa0|180 /101a41ec|CCameraSpot → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity|

Все captured base mdisp=0. Не путать camera_spot_trigger с отдельным экспортом camera_spot100279a0. Native ENTVARS descriptors: classname+0 STRING1, angles+50 VECTOR7, model+b8 MODELNAME16, movetype+108/solid+10c INTEGER10, frame+134 FLOAT0, **renderfx+160 INTEGER10**, flags+1a8 FLOAT0, target+1cc STRING1. Все count1; model/target имеют flags1, остальные0. Чтение flags как битовой маски в Spawn не меняет его native save type0.

Vtables: обе наследуют Precache30=1000df90, Thinke0=1000e2a0 и Touche4=1000e2b0. Asylum: Spawn2c=100111e0, KV34=1000dba0, Save38=10018000, Restore3c=10017f30, Caps40=10010900, GetState5c=10010200, Usee8=10012310. Camera: Spawn2c=10011250, KV34=10102480, Save38=10102b20, Restore3c=10102890, Caps40=10010910, Usee8=1000e2e0. Сохранение Camera основано на [CBaseToggle](../server-toggle-persistence/contract.md), а не на особой таблице фототриггера. Parent/brush context: [brush utilities](../server-queue-a/contract.md), [parent scheduling](../server-queue-b/contract-parent.md).

Общий вектор10222f34 читается как QWORD+DWORD, не как три literal zero. Его адрес находится вне file-backed raw bytes, поэтому этот capture не приписывает ему наблюдавшееся runtime значение; остальные writers ещё требуют проверки. Spawn не должен заменяться SDK-шаблоном, меняющим дополнительные поля.

## 0x100124d0 — func_asylumlookat_ExportThunk

PE export func_asylumlookat, ordinal571, выполняет пятибайтовый JMP в factory1000fa40.

Thunk не имеет собственного allocation/Spawn. Ghidra разворачивает factory в псевдокод экспортного файла; native E9 передаёт исходный аргумент pev без изменения stack. Связь classname → factory подтверждена export directory, не только подписью декомпилятора.

## 0x1000fa40 — CAsylumLookAt_Factory

Получает существующий private object либо выделяет dc bytes, записывает vtable101a45d4 и pev, не вызывая Spawn.

Входной pev на stack, plain RET. При NULL вызывает CreateEntity; успешный edict даёт pev=edict+80h. Затем pev+20c → edict; существующий edict+7c возвращается в EAX без проверки класса и без перезаписи+4. Иначе PvAllocEntPrivateData(edict,dch); success пишет vptr и pev. Остальные поля не инициализируются этим native body. NULL CreateEntity оставляет последующее разыменование pev+20c; NULL allocation приводит к XOR EAX,EAX и записи [EAX+4]=pev. Эти пути оригинала не маскируются ложным global iRam00000004 из Ghidra.

## 0x100111e0 — CAsylumLookAt_Spawn

Копирует общий вектор в angles, задаёт BSP brush с MOVETYPE_PUSH/SOLID_BSP и добавляет FL_WORLDBRUSH только при отсутствии parent после SetModel.

Последовательность: V.angles50/54 получают QWORD[10222f34], angles58 — DWORD[10222f3c]; свежие E.pev.movetype108=7 и solid10c=4; SetModel(V.edict20c,S+V.modelb8). После callback проверяет актуальный E+14. При NULL parent выполняет свежий V.flags1a8 |=02000000h. При ненулевом parent ничего не очищает: ранее установленный WORLDBRUSH сохраняется. Остальные flag bits не меняются.

Нет local model guard, base Spawn, EF_NODRAW, renderfx=162, callback registration, Think scheduling или target activation. Название LookAt не означает проверку угла взгляда в Spawn. Именно Use ниже выставляет renderfx. Model callback может изменить parent/pev; их последующие чтения сохраняют native порядок.

## 0x10010200 — CAsylumLookAt_GetStateFromFrame

Возвращает полный EAX2 при ненулевом либо NaN float frame; ordered +0/-0 возвращает EAX0.

35 bytes, thiscall без stack args, RET. Читает V.frame134; UCOMISS с literal +0 по101a1370; LAHF; XOR ECX,ECX; TEST AH,44h; CMOVP ECX,EDX(2); MOV EAX,ECX. Не выполняет integer conversion. Отрицательные и дробные nonzero дают2; NaN также выбирает2 при masked FP exceptions. Поля renderfx, solid, parent и eye direction не читаются. Поэтому Use(renderfx=162) сам по себе не переключает этот GetState: frame остаётся прежним.

## 0x10010900 — CAsylumLookAt_ObjectCaps

Возвращает EAX0 после необязательного вызова parent.virtual40; ответ parent не наследует.

15 native bytes: parent=[E+14]; если ненулевой — virtual+40 с ECX=parent; затем XOR EAX,EAX, RET. Сохраняет side effects callback. Никакой FCAP_DONT_SAVE mask не возвращается. Этот slot не отключает сериализацию CBaseEntity.

## 0x10012310 — CAsylumLookAt_UseSetRenderFx162

При любом Use присваивает pev.renderfx=162; аргументы activator/caller/useType/value игнорируются.

Полное тело16 bytes: MOV EAX,[ECX+4]; MOV DWORD [EAX+160],a2h; RET10h. Четыре stack DWORD удаляет callee, но не читает. Присваивает всё поле, а не OR mask; OFF/ON/TOGGLE/SET проходят одинаково. Не проверяет предыдущий renderfx, не меняет frame/solid/effects/target и не вызывает цели. Поле160 подтверждено native descriptor как renderfx; не путать с private-object offset160 оружия, которое в другом классе может обозначать owner.

Конкретный клиентский visual effect162 и его сетевой путь ещё не закрыты этим пакетом. Это установленный server producer, а не доказательство завершённой механики взгляда или головоломки.

## 0x100124c0 — camera_spot_trigger_ExportThunk

PE export camera_spot_trigger, ordinal406, передаёт выполнение через JMP factory1000faa0.

Пятибайтовый E9, без собственного Spawn или изменений аргументов. Имя export принципиально: это brush helper CCameraSpot; отдельный camera_spot имеет другой экспорт. Не объединять сущности по похожему имени.

## 0x1000faa0 — CCameraSpot_Factory

Выделяет180h bytes для CCameraSpot с vtable101a41ec либо возвращает уже существующий private pointer.

Native92 bytes повторяют проверенный factory ABI: optional CreateEntity→edict+80h, edict из pev+20c, существующий private edict+7c возвращается без изменения. Allocation вызывается даже при NULL edict; success пишет vptr/pev, не вызывает base constructors/Spawn явными calls. Ошибки CreateEntity/allocation сохраняют описанные выше небезопасные NULL paths. RTTI подтверждает CBaseToggle ancestry, несмотря на краткий локальный factory; нельзя уменьшать размер до CBaseEntity или подменять таблицу CAsylumLookAt.

## 0x10011250 — CCameraSpot_SpawnBrush

Копирует общий angles vector, ставит MOVETYPE_PUSH=7 и SOLID_BSP=4, затем SetModel; локально не делает brush невидимым и не превращает его в SOLID_TRIGGER.

87 native bytes. Все записи совпадают с первой частью Asylum Spawn: QWORD+DWORD copy vector, свежие E.pev для movetype/solid, затем SetModel(own edict,S+model). Сразу после callback ADD ESP,8; RET. Отсутствуют parent test, FL_WORLDBRUSH update, EF_NODRAW, Think/Touch callback registration, сообщение клиенту или поиск фотоаппарата. Это сохраняет различие двух brush-классов.

Связь с фотографированием видна в захваченном support10027280: в ветке, доходящей до camera_spot_trigger, поиск101186b0 перечисляет кандидатов вокруг trace endpoint с radius64; class сравнивается case-sensitive с literal101ab918. Совпадение вызывает10101ff0(S+candidate.pev.target,weapon.owner,weapon.owner,USE_TOGGLE3,float0). Native100276a9..100276ca подтверждает все пять аргументов: это вызов целей по target, не candidate.Use и не candidate.Touch. В этом локальном участке нет установки once latch. Полный photo gate, alternate branch и всё оружие10027280 пока без REVIEW; сохранение support не повышает счётчик. Target helper описан в [targets](../server-targets/contract.md).

## 0x10010910 — CCameraSpot_ObjectCaps

Возвращает EAX0, сохраняя необязательный side effect parent.virtual40.

Отдельное15-byte тело байт-в-байт равно10010900, но native vtable связывает его именно с CCameraSpot. Не OR/AND с parent caps и не FCAP_DONT_SAVE. BaseToggle Save/Restore остаются отдельными слотами. Отсутствие capabilities не доказывает отсутствия photo interaction: подтверждённый caller активирует candidate.target напрямую, не через этот метод.
