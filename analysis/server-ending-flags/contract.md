# cof_ending: сценарные флаги, выбор выхода и связь с титрами

Статический оригинальный server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Четыре новых полных C/native entry; два helper — support без повторного REVIEW. Три установленных BSP прочитаны как данные. Игра не запускалась, ресурсы и реализация порта не менялись. REVIEW означает разбор указанного тела, не восстановление всей игры.

`capture.py` закрепляет byte ranges, RTTI, concrete vtable prefix, EAT export, пять native field descriptors и шесть selected map records. `verify.py` независимо проверяет PE mapping, каждый byte row, ABI/control-flow anchors, hashes BSP и оригинальные records. Адреса и offsets hexadecimal; indices, selectors и числа концовок десятичные.

## Входы и поля

Export cof_ending ordinal439→100aa2b0→factory1008fbc0, allocationDCh, vptr101c8bc0. RTTI CCoFEnding: COL101fe7a0/type1021e95c. Concrete slots2c=1009cdb0 Spawn,e8=100a3c80 Use,34=1000dba0,38=10018000,3c=10017f30,40=1000df40. Собственного derived Save/Restore в этих slots нет.

| Entity pev.iuser1 | Запись в каждом найденном player | Native имя поля |
|---|---|---|
|0|BYTE P+4cd=1|m_b_Ending_RoofBossKilled|
|1|BYTE P+4ce=1|m_b_Ending_GivenP345|
|2|BYTE P+4cf=1|m_b_Ending_DeliveredPackage|
|любое другое|нет записи|нет fallback/clamp|

Эти selector values не являются номерами финальных концовок. Player descriptors имеют type12/count1/flags0; native Use пишет ровно один BYTE. Тип serializer не переопределяется по ширине этой инструкции. ENTVARS подтверждает iuser1+248 и v_angle+74.

## 0x1008fbc0 — CCoFEnding_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX private object; выделяетDCh bytes и пишет concrete vptr101c8bc0 и object.pev+4. Существующий edict.private7c возвращается без проверки класса и без повторной инициализации.

NULL V вызывает CreateEntity10222f9c; при успехе V=edict+80h. Затем V.edict20c/private7c и, если private отсутствует, AllocEntPrivateData10223044(edict,DCh). Никакого собственного zero-fill, Spawn, очистки player ending flags или настройки selector нет. Failure CreateEntity оставляет NULL V для dereference; failure allocation делает XOR EAX,EAX и запись [0+4]=V. Это native unsafe paths, не безопасные NULL returns. Decompiler iRam00000004 не подменяет нормальный return existing-private path.

## 0x1009cdb0 — CCoFEnding_SpawnHiddenPoint

Thiscall(E), plain RET; concrete Spawn2c. Сначала cdecl10119fe0(E,&E.pev.origin8), затем с повторными pev reads V.solid10c=0 и V.effects118=80h целиком.

Свежий V.v_angle74..7c получает raw12 bytes runtime reference vector10222f34..3c: MOVQ первых8 и DWORD третьего компонента. Это не доказанная постоянная нулевая константа. Нет собственных Precache/SetModel/Think, изменения movetype/iuser1, player flags или вызова Use. Spawn только размещает/настраивает point entity; не выбирает концовку автоматически. Результат SetOrigin не проверяется.

## 0x100a3c80 — CCoFEnding_UseSetFlagForPresentPlayers

Thiscall(E,activator*,caller*,useType,float value), RET10h. Читает только первый stack argument: NULL activator возвращает, любой nonNULL служит gate и не разыменовывается. Caller/useType/value игнорируются; даже Use OFF не означает очистку флага.

Устанавливает signed index=1; если current G.maxClients90<1, завершает вызов. Для каждого индекса вызывает10119680(index). При nonNULL object вызывает100125e0(object.pev), снова требует nonNULL. После обоих helper заново читает E.pev.iuser1 и по точному значению0/1/2 записывает соответствующий BYTE P4cd/4ce/4cf=1. Другие значения ничего не меняют. Здесь нет проверки virtuald0/IsAlive, связи player с activator, режима single/multiplayer, team, состояния камеры, здоровья или предыдущего значения флага.

После каждого slot заново читает G, увеличивает index и сравнивает signed index<=G.maxClients. Верхняя граница не фиксируется на весь вызов. Selector также не является общим snapshot: callback mutation между игроками может изменить, какой флаг получает следующий player. NULL slot/private только пропускает запись и не прерывает остальных. Результат не является нормализованным bool.

Support10119680 повторно проверяет index>0 и index<=maxClients, вызывает PEntityOfEntIndex(index), требует nonNULL edict/free==0 и возвращает edict.private7c. Он не проверяет alive/classname.100125e0 разрешает существующий private или выделяет player281Ch/vptr101a4da8, но не валидирует тип существующего private; unsafe allocation failure остаётся возможным до caller NULL guard. Эти helper уже имеют REVIEW и здесь не считаются новыми функциями.

Обработчик не обнуляет другие два флага, не переключает boolean, не удаляет entity, не вызывает FireTargets/ChangeLevel/Credits и не пишет scriptsettings.dat. Повторный Use снова проходит игроков и пишет1. Игрок, отсутствующий в момент вызова, не получает здесь отдельной отложенной записи; late join, reset и persistence определяются другими путями.

## 0x100aa2b0 — Export_cof_ending_PrivateFactory

PE export cof_ending ordinal439: native E9 tail jump1008fbc0. Передаёт cdecl entvars pointer и полный EAX factory вызывающему.

Не вызывает Spawn отдельно и не меняет stack ABI. Раскрытый decompiler factory body не означает второе native выполнение. EAT, relative branch и concrete RTTI-владелец закреплены независимо.

## Authored map links: три карты, шесть records

Evidence сохраняет hashes полного BSP и entity lump, raw selected record, offsets и ordered key/value pairs. Scope — три указанных файла установленной копии. Selected records имеют простую quoted key/value грамматику; parser и исполнение всех карт этим не объявляются восстановленными.

| Map / zero-based record | Объект | Подтверждённые поля |
|---|---|---|
|c_asylum1 /771|cof_ending, targetname endingtrigger|iuser1=1|
|c_asylum1 /395|multi_manager, targetname multits4|endingtrigger=0 и thisisp345=0; остальные outputs сохранены raw|
|c_hamn3 /307|cof_ending, targetname endingtrigger|iuser1=2|
|c_hamn3 /308|multi_manager, targetname multiposten|endingtrigger=0|
|c_roofs2 /329|cof_ending, targetname endingtrigger|iuser1 отсутствует в record|
|c_roofs2 /275|multi_manager, targetname multikill|endingtrigger=0, fadein=0, multikill2=0.5|

Вc_asylum1 один authored manager содержит и endingtrigger, и thisisp345. Второй target связан с cof_doctorweaponset/iuser1=1 в предыдущем [Doctor selection](../server-doctor-weapon-selection/contract.md). Это объясняет две отдельные записи: ending flag GivenP345 и player weapon selector5b0. Одно поле не заменяет другое.

Для c_roofs2 отсутствующий iuser1 нельзя выдавать за явный raw field0: путь selector0 установлен кодом, но фактическое default/reset значение задаёт engine/entity initialization. Значения0 в manager records — строки настройки outputs; runtime dispatch, activator propagation, ordering и достижимость manager от события остаются отдельными проверками. Наличие authored links не доказывает, что они уже исполнились.

## Связь с уже разобранными consumers

[InterDoor EndSequence10048070](../server-interdoor-use-chain/contract.md) для exact target `endingcheck` использует BYTE RoofBossKilled/GivenP345: (0,0)→ending_exit1, (0,1)→ending_exit2, (1,0)→ending_exit3, (1,1)→ending_exit4. Значения вне0/1 сохраняют исходное endingcheck. После этого DeliveredPackage==1 переопределяет выбор наending_exit5. Другие ненулевые значения третьего byte не равны1. Выбранный targetname разрешается отдельно; это destination routing, не запуск Credits непосредственно.

[CCoFCredits::Use100a2710](../server-unlock-callers/contract.md) тоже читает эти три поля, вычисляя ending/reward output вместе с дополнительными gates/playerstats и settings. Его полный прежний контракт остаётся authoritative; этот новый packet не упрощает его до одного boolean и не пересчитывает повторно REVIEW. Writer100a3c80 сам не делает reward file write или сетевую отправку.

Закрыт конкретный setter и его lifecycle, native имена трёх сюжетных fields и связь с существующими consumers. Открыты остальные alias/bulk/reset/save writers, гарантии default zero и late join, весь путь map event→manager→Use, serializer semantics type12 для соседних offsets, клиентский Credits flow и runtime parity. Бинарная логика описана, игровая реализация не менялась.
