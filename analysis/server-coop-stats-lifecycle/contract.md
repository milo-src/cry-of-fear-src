# CCoFCoopStats: создание mapper entity и Spawn

Pass34, baseline2189 REVIEW/6466 pending. Ровно3 новых primary:1008f980,100aa210,1009cad0. Полные saved C/native bodies прочитаны.100a24b0 Use и1009a390 RestartCampaign уже имеют REVIEW и здесь остаются support; ни счётчик, ни прежние карточки не дублируются. Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Только статический анализ, без запуска DLL/игры, без восстановления поведения в игровой сборке.

Offsets/адреса/маски hex, размеры и обычные числа decimal. M=private object, V=[M+4], G=[10223188]. Native RTTI связывает vtable101c9f68 с CCoFCoopStats и базами CPointEntity/CBaseEntity с нулевым смещением. Конкретный export cof_coop_stats ведёт через thunk в factory, затем mapper/engine выбирает virtual2c=Spawn1009cad0. Factory сам Spawn не вызывает. Таблица63 slots сохранена целиком до offsetf8; доказан именно этот concrete dispatch, не все динамические модификации таблиц.

## Карта связей и полей

| Слот concrete vtable | Entry | Роль/основание |
|---|---|---|
|2c|1009cad0|Spawn, новая карточка ниже|
|d0|1000db80|возврат полного EAX0; helper SetOrigin пропускает условную копию M618..620|
|e8|100a24b0|прежний полный Use в server-unlock-callers|
|8|1000e1f0|delay wrapper вызывает virtual4(delay,0)|
|4|10017110|inherited scheduler, отдельный native/support contract|
|38/3c|10018000/10017f30|inherited CBaseEntity Save/Restore|

Native ENTVARS1021aae0 закрепляет origin8, v_angle74, solid10c, effects118, message1d8 и pContainingEntity20c. BASE10211760 описывает inherited fields/callbacks. Собственный allocation size dc не доказывает нулевую инициализацию или отсутствие всех возможных dynamic fields. В concrete Save/Restore нет override CCoFCoopStats, только базовые handlers; данный пакет не изобретает дополнительную save-table.

API slots сверены с native GiveFnptrsToDll100b4aa0 (144 DWORD→10222f48) и закреплённым ABI header:CreateEntity10222f9c, PvAllocEntPrivateData10223044, SetOrigin10222fb8. Сопоставление имен SDK — описание ABI, не восстановленные PDB labels. Ни allocator initialization, ни engine relinking, ни mapper lifetime не наблюдались runtime.

## 0x1008f980 — CCoFCoopStats_GetOrAllocatePrivate

cdecl entvars* E, plainRET, EAX=private pointer на обычном успешном пути. ECX не является входным this. Если E==NULL, вызвать engine CreateEntity() без аргументов; nonNULL edict→E=edict+80h. При NULL edict E остаётсяNULL и следующая инструкция разыменовывает E+20c; безопасный NULL-return здесь отсутствует.

Прочитать edict=E.pContainingEntity. Если edict!=NULL и edict.private(+7c)!=NULL, вернуть этот existing private в EAX. Не проверяются classname, vptr/RTTI, allocation size, E correspondence или тип существующего объекта; эта ветвь не пишет ни vptr, ни pev и не вызывает Spawn. Нельзя заменить её новым allocation или динамическим cast.

Иначе вызвать cdecl PvAllocEntPrivateData(edict,0xdc), где dc=220bytes. Сам edict может бытьNULL, дополнительной проверки перед engine нет. При ненулевом результате P записать только P.vptr=101c9f68 и P.pev=E, вернутьP. Native body не вызывает базовый constructor, memset, Precache, Spawn, stats reset или настройку callback. Что ещё делает движок allocator, остаётся внешним.

При allocationNULL native выполняет XOR EAX,EAX и MOV[EAX+4],ESI, то есть пытается записать E по адресу4; это не штатный возврат NULL. Saved C iRam00000004 отражает реальный плохой failure path, а не повод незаметно добавить guard. Поведение hardware/exception handler за этой точкой не восстановлено. Всего тело92bytes; все branches и caller-cleanup подтверждены сохранённым ASM.

## 0x100aa210 — cof_coop_stats_ExportFactoryThunk

Полное тело5bytes: direct E9→1008f980. Native PE export имеет имя cof_coop_stats, ordinal427, entry100aa210. Thunk не создаёт frame, не переставляет аргументы и не изменяет EAX после factory: сохраняются cdecl entvars* ABI, existing-private reuse и failure hazards предыдущей карточки.

Большой factory-like saved C здесь является развёрнутым decompiler thunk, а не вторым allocator/constructor. Export не является Spawn/Use/RestartCampaign и не отправляет CoopStats/BeatCoop. Внешний mapper выбирает дальнейший lifecycle; один export не доказывает, когда он вызван на конкретной карте.

## 0x1009cad0 — CCoFCoopStats_SpawnHiddenPointEntity

ECX=M, без stack args, plainRET. Сохранить M вESI; получить pointer на исходный V.origin и вызвать cdecl10119fe0(M,&V.origin) с ДВУМЯ аргументами. Saved C потерял оба. Helper сначала вызывает M.virtuald0(), затем при nonzero копирует исходный vector в M618..620, после чего независимо от результата вызывает engine SetOrigin(fresh M.V.edict,исходный vector pointer). В concrete CCoFCoopStats d0→1000db80 возвращает0, поэтому условная копия M618..620 за пределами allocation не выполняется. Engine SetOrigin вызывается даже при неизменной позиции и может выполнять relink; это не безопасный no-op или собственная запись origin.

После helper перечитать M.V и присвоить solid10c=0. Затем снова перечитать M.V и присвоить effects118=80h целым DWORD, БЕЗ OR с прежними effects. Native значение80h совместимо с EF_NODRAW; прежние effects bits при этом стираются. Ни movetype, ни model, ни mins/maxs/size, ни classname/angles этим этапом не назначаются.

Ещё раз загрузить V, затем скопировать raw XY DWORD shared vector10222f34..38 одним MOVQ в V.v_angle74..78; отдельно прочитать shared Z10222f3c и записать в V.v_angle7c. Это native поле v_angle (view-angle Vector), не angular velocity: avelocity имеет другой offset5c. Storage расположен в virtual zero-fill хвосте PE .data: sectionDelta73524, rawSize64512, virtualSize141588. Файл не содержит этих12bytes; ожидаемое loader zero-fill не доказывает текущее runtime значение после чужих writers. Поэтому контракт говорит copy shared vector, а не безусловное обнуление.

Возвращаемый EAX после обычного выполнения — rawDWORD shared Z из последней загрузки, не bool/success и не entity pointer. XY иZ читаются раздельно, атомарный snapshot всех трёх не гарантирован. No health/NULL/serial check; без проверок принимается M/V. Функция не планирует restart, не посылает статистику, не обнуляет playerstats, не устанавливает think или use pointer и не вызывает Precache/SetSize.71 native bytes полностью фиксируют эти собственные эффекты.

## Уже разобранные потребители и границы

[Use100a24b0](../server-unlock-callers/contract.md) назначает M78=1009a390, virtual8 delay30/260 по spawnflag1 и обход ровно player slots1..4. Там сохранён точный порядок повторяемых broadcast BeatCoop/CoopStats, общего writer special48, ratio/role/readSpecial fields и optional totals. Эти эффекты не переносятся в Spawn. [RestartCampaign1009a390](../server-stats-lifecycle/contract.md) выбирает map из message либо literal cof_campaign_01 и в обеих ветках вызывает ChangeLevel(map,NULL); это уже существующая карточка, не новая функция pass34.

В support scheduler10017110 прямой путь выбирает ltime при movetype7, иначе G.time, суммирует float delay и пишет nextthink/M58/M5c; parent/flag20 path вызывает10018090/100c4880. Без раскрытия этих нижних тел здесь не заявляется новый полный scheduler REVIEW. Полные Use/restart C/native сохранены для навигации и ABI; их прежние карточки остаются каноническими. При новом Use callback может быть заменён/перепланирован, Spawn сам это не ограничивает.

На baseline у concrete CCoFCoopStats table Spawn был единственным неразобранным virtual entry; factory и export добавляют отдельные2 pending адреса. Это не доказательство завершения co-op, producers статистики, клиентского UI или всех indirect callers. Raw exact-LE32 scan .rdata/.data и instruction-aligned E8/E9 .text ограничены описанными секциями; отсутствие hits не доказывает отсутствие динамического вызова. Runtime visual/audio/gameplay parity, engine callbacks/lifetime и exception processing не проверены. Воспроизведение capture.py→write_notes.py→verify.py; baseline pending blocks сохраняются при последующих запусках после интеграции каталога.
