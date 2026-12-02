# Player role bridge and MP5/ammunition restrictions

Статический разбор оригинальных hl.dll и client.dll; точные SHA-256, файлы C, диапазоны машинного кода, импорты, RTTI и exports сохранены в evidence.json. Шесть новых server REVIEW из существующей очереди. Клиентские native helper и ограниченные фрагменты startup/CreateMove служат дополнительным доказательством и не увеличивают число разобранных C. Игра не запускалась, переносов в порт нет.

A — CMP5Ammo, W — CMp5, P — переданный объект игрока, V=[object+4]. Имена классов взяты из RTTI, имена методов предложены по поведению. В обоих классах virtual+118 — проверка роли; это не AddAmmo (у CMP5Ammo AddAmmo расположен по+11c). Пока не присваиваем этому общему virtual исходное имя, не доказанное символами.

### Установленная цепочка роли

Клиентский DWORD1054333c → CL_CreateMove1007a880: DWORD usercmd+34 → server CmdStart1001dad0: DWORD P+c4 → UpdateClientData1001ed60: DWORD clientdata+1dc. Последнее копирование и сохранение в HUD_TxferPredictionData1004de00 подтверждены предыдущим [clientdata](../server-clientdata/contract.md). Там смысл+c4 оставался открытым; нынешняя цепочка связывает его с ранее разобранными [server predicates](../server-multiplayer-flow/contract.md). Это не DevDonator tag: wire tag0/1/2 вычисляется отдельно из predicates и записывается в pev.vuser1.y.

CreateMove: ESI — второй аргумент cmd (ebp+c); обе сохранённые конечные ветви1007acaa и1007accb загружают global и пишут cmd+34. Полный C ранее разобран; в этом пакете native scope — argument binding и эти две записи. CmdStart: E=arg1, сначала E+28c (containing edict), приNULL PEntityOfEntOffset(0), затем private+7c; при отсутствии private выходит. При валидном P копирует arg2.cmd+34 без локального clamp/проверки роли/Steam вызова. Это вывод о callback, не доказательство отсутствия проверок во всём engine transport. Остальные CmdStart effects (forward>0, group trace, random seed) сохраняют прежний [контракт](../server-fullpack/contract.md).

Клиентский callback1006e210 зарегистрирован через AddCommand101b264c как exact `donatorcheck` (registration1006d402..1006d412). В начале обнуляет1054333c, вызывает1006f110, нормализует ненулевой EAX в bool M; затем1006f090 даёт D. Таблица результатов до override:

| D: group29d6ca | M: group46ae0a | DWORD1054333c |
|---|---|---|
| 0 | 0 | 0 |
| 1 | 0 | 1 |
| 1 | 1 | 2 |
| 0 | 1 | 3 |

1006f090 и1006f110 имеют одинаковый native алгоритм с разными literal low DWORD. Через импорт SteamFriends(IAT1013a318) проверяют первый полученный pointer наNULL. Затем дважды заново вызывают SteamFriends и virtual+2c: первый count сохраняют в EDI, второй только проверяют на signed>0. Первый тоже должен быть signed>0. Для i=0..firstCount-1 каждый раз свежий SteamFriends, virtual+30(hidden out8bytes,i); совпадение требует `(highDWORD & 0x00f00000)==0x00700000` и lowDWORD равен соответственно0x0029d6ca или0x0046ae0a. Успех возвращает EAX1, отсутствие совпадений/ранний отказ — EAX0. После первого вызова NULL не перепроверяется; second count не заменяет loop bound; весь highDWORD не сравнивается. Внешняя версия Steam interface и фактический runtime список остаются зависимостями. D соответствует donor-группе по server100e4d60 и startup благодарности; M соответствует mapper-допуску по MP5 gating и сообщению "This is for mappers only." Это смысл, восстановленный по потребителям, не исходные enum symbols.

Далее1006e210 вызывает SteamUser(IAT1013a314), при ненулевом первом результате получает свежий pointer, вызывает virtual+8 с локальным8-byte output. Передаёт low/high DWORD в ECX/EDX helper100b5090. Ordered equality результата XMM0 с double268893370.0 или268992206.0 устанавливает роль4. UCOMISD/LAHF/TEST44/JP пропускает store при unordered; сравнения не трактуются как обычное integer SteamID равенство. Helper conversion и версия Steam ABI не получают нового полного контракта здесь. Ветки developer predicate server100e4c30 принимают P+c4==4, а также отдельно проверяют auth strings; поэтому роль4 — локальный override developer-допуска, но не полный список developer-путей.

Startup10079a60 формирует ту же таблицу: SteamAPI_Init, role=0, M1006f110, D1006f090, затем результаты0/1/2/3 и такой же override4. В donor path между вычислением предикатов и записью роли есть благодарность/маркерdonatormsg.txt, описанные прежним REVIEW. В этом пакете сохранены native gates и result block; промежуточный IO/MessageBox не объявляется заново полностью разобранным. Startup и donatorcheck могут пересчитывать роль; постоянство этого поля на всю сессию не предполагается.

### Общие зависимости и границы

Rules global10222ee4, helper100af7e0 — прежний CGameRules_ReadSingleplayerByteDC: checked dynamic_cast к CHalfLifeRules, AL0 при неуспехе, иначе сырой BYTE rules+dc. Не заменять это условие на IsMultiplayer: AddAmmo использует иной virtual+20. UTILITY10119900 — прежний removal helper; вызов отмечает/обрабатывает удаление, не доказывает синхронное освобождение памяти. Create10017950, ammo base Spawn1011f7d0, sound100fc9f0 и GiveAmmo virtual94 имеют отдельные контракты. Статический анализ этих методов не доказывает идентичность порта в игре.

## 0x1005a2c0 — CMP5Ammo_GetOrCreatePrivateInstance

Фабрика CMP5Ammo: cdecl(V), EAX=private pointer; export ammo_mp5 ordinal383 по1005c3a0 tail-jump на этот вход. Запрашивает0xe0 байт private data, устанавливает vptr101b4614 и private+4=V. Полный native body объясняет ошибочную глобальную запись в C декомпилятора.

При V==NULL вызывает engine CreateEntity10222f9c; если результат ненулевой, V=edict+80. Если engine вернулNULL, native далее всё равно читает[V+20c]: отдельного выхода нет. Затем edict=V+20c; ненулевой edict с ненулевым private+7c возвращает существующий private без RTTI-проверки и без изменения+4. Если edictNULL илиprivateNULL, вызывает PvAllocEntPrivateData10223044(edict,0xe0). Успех: [EAX]=vptr, [EAX+4]=V, return. Неуспех: XOR EAX,EAX и запись[EAX+4]=V, то есть native NULL+4 write, а не корректный безопасный returnNULL. Не воспроизводить Ghidra iRam00000004 как настоящий глобальный объект.

RTTI vptr[-1]=101fb0e4, type descriptor1021d638 содержит .?AVCMP5Ammo@@. Slots2c→1005bdf0,30→1005b2c0,118→1005bd30,11c→1005a380. Только vptr/+4 writes; локального memset/общего конструктора/инициализации caps нет. Что обнуляет engine allocator, здесь не установлено.

## 0x1005a380 — CMP5Ammo_AddThirtyMP5Rounds

Thiscall ECX=A, один stack P, RET4; возвращает EAX0/1. Вызывает P.virtual94(30,"mp5",maxCarry,0); maxCarry90 только при rules!=NULL и rules.virtual20()!=0, иначе300. При результате ровно−1 выдача считается неудачной; все остальные значения, включая0, дают успех.

Успешная ветка вызывает100fc9f0(A.V.edict,3,"weapons/item_get.wav",float1.0,float0.8,0,100), затем возвращает1; при−1 возвращает0 без звука. Звук относится к ammo edict, не player edict. Нет проверкиNULL P, нет role-check и нет прямой записи счётчика патронов/удаления ammo: фактическая выдача и последующая судьба pickup — обязанности GiveAmmo и базового Touch/Use. Сопоставление virtual11c с AddAmmo подтверждается прежним [ammo lifecycle](../server-ammo-lifecycle/contract.md).

## 0x1005b2c0 — CMP5Ammo_PrecacheModelAndPickupSound

Безаргументный метод по CMP5Ammo.virtual30: сначала10116990("models/ammo/ammo_mp5.mdl"), затем10116a30("weapons/item_get.wav"), plain RET. Последовательность двух запросов сохранена.

Оба аргумента — указатели на оригинальные literal, не новые ресурсы. ECX не используется, поля объекта не меняются, локального условного выхода нет. Wrapper implementations и engine загрузка — отдельные зависимости; успех загрузки не доказывается этим вызовом.

## 0x1005bd30 — CMP5Ammo_ReplaceWithGlockAmmoForRole

Thiscall ECX=A, stack P, RET4, без смыслового return value. CMP5Ammo.virtual118. Для P!=NULL с DWORD P+c4 вне{2,3,4} пытается заменить этот pickup на ammo_glock; после успешного Create удаляет исходный A.

Сначала computes denied=false приPNULL илиrole2/3/4, иначеtrue (включая отрицательные и иные значения). Затем, даже приdenied=false, если rules!=NULL, вызывает100af7e0(rules); ненулевой AL немедленно завершает метод. При отсутствующих rules либоAL0 иdenied=true вызывает10017950("ammo_glock",&A.V.origin(+8),&A.V.angles(+50),NULL). Create==NULL оставляет исходныйA; Create!=NULL вызывает10119900(A), именно сохранённыйESI, не newlyCreated EAX. Порядок creation-before-removal важен; позиции/углы берутся у исходногоammo, ownerNULL.

Нет local donor/developer predicate calls, player auth validation, изменения роли или сообщения. Разрешённые значения2/3/4 — точное сравнение DWORD, не bitmask. PNULL не вызываетreplacement, но ruleshelper всё ещё может вызываться; этим отличается от weapon-метода ниже.

## 0x1005bda0 — CMp5_RemoveForDisallowedRole

Thiscall ECX=W, stack P, RET4; CMp5.virtual118. При PNULL сразу выходит. При P!=NULL иrole вне{2,3,4}, если rulesNULL либо100af7e0(rules) вернулAL0, вызывает10119900(W) без создания замены.

Роль читается доruleshelper. Для P!=NULL с разрешённой ролью ruleshelper всё равно вызывается приrules!=NULL, после чего denied=false предотвращает удаление. НенулевойAL сохраняетMP5 независимо от роли. ESI сохраняет именноthisW. Нет Create, ammo grant, предупреждения или независимой auth check. RTTI .?AVCMp5@@ через vptr101b4288→COL101fb088→type1021d624; slot118 указывает на1005bda0. Bounded factory1005a320 устанавливает этотvptr, а export weapon_mp5 ordinal8271005c3b0 ведёт вfactory. Полныйfactory здесь support, новыйREVIEW ему не присваивается.

## 0x1005bdf0 — CMP5Ammo_SpawnModelThenBasePickup

Thiscall ECX=A, CMP5Ammo.virtual2c. Сначала A.virtual30, затем engine SetModel10222f50(A.V.edict,"models/ammo/ammo_mp5.mdl"), затем tail JMP1011f7d0 с восстановленнымECX=A. Это ammo base Spawn, не самостоятельный вызов безthis.

Native1005be12 — opcodeE9, несмотря на формулировку Ghidra о terminal call. Передtail снимается сохранённыйESI; стекreturn остаётся исходногоcaller. Полныйдиапазон1005bdf0..1005be17exclusive покрываетвсе инструкции. Дальнейшие bounds/movetype/solid/callback/caps эффекты — прежний [CBasePlayerAmmo_SpawnPickupBoundsAndCallbacks](../server-ammo-lifecycle/contract.md). Role replacement не вызывается прямо внутри этогоSpawn; scheduler/call-sites virtual118 остаются отдельной задачей.

## Что остаётся

Подтверждена связь role producer→cmd→server private→clientdata и точные локальныеMP5 последствия. Не закрыты полный engine usercmd/clientdata transport, инициализация/прочие writersP+c4, Steam interface/runtime behavior, helper100b5090, расписание virtual118 (в native найдены calls10094130 и100f29d4; полныйконтекст ещё требуется), весь CMp5 firing/reload, weapon_m16 BYTE200 ипрочиеclientdata consumers. Native-onlyclienthelpers не выдаются за сохранённые восстановленныеC. Историческиеhash-pinnedконтракты остаются неизменными; текущиеуточнения идутвWORKBOARD.
