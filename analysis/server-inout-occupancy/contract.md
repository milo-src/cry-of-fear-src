# CTriggerInOut и CInOutRegister: учёт входа и выхода

PASS269. Статический разбор17 полных native-тел оригинального server DLL,1413 байт, с сопоставлением canonical C/index. Это контракты поведения и связей, не готовые собираемые исходники или проверка игры. Оригинальные DLL, игра и ресурсы не исполнялись и не изменялись. Адреса/смещения hex; количества байт/ordinal decimal, если не сказано иначе.

M=this, V=[M+4], G=[10223188], S=[G+98]. CTriggerInOut: factory10108490, размер18c, vptr101e2124, COL10201964, TypeDescriptor1021faa4, CHD10201978/BCA10201988 count6. Базы CBaseTrigger→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity. Все72 слота сравнены с CBaseTrigger101e1640: собственные Spawn+2c, KeyValue+34, Save+38, Restore+3c, GetState+5c, Think+e0, Touch+e4. Slot11c100102d0 inherited; boundary+120101e2244 — строка CInOutRegister. Нет own Use/caps.

CInOutRegister: factory10107a70, размерec, vptr101e2004, COL102019c0, type1021fac0, CHD102019d4/BCA102019e4 count3, база CPointEntity→CBaseEntity. Из71 слота относительно CPointEntity101a249c отличаются только Save+38/Restore+3c. Boundary+11c101e2120 — следующий COL10201964. Register — отдельная entity с inherited lifecycle, а не только heap-структура.

Native save descriptors: Register1021a190 содержит m_pField@dc/type3, m_pNext@e0/type3, m_hValue@e4/type4; Trigger1021a1c0 содержит m_iszAltTarget@180/type1, m_iszBothTarget@184/type1, m_pRegister@188/type3. Все count1/flags0. Type1 сериализует string_t, type3 private-object reference, type4 EHANDLE; его native extent8 байт, хотя generic width и wireID равны4. Эти имена/типы установлены native metadata; восстановление ссылок зависит от общего serializer.

## 0x10107a70 — CInOutRegister_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CInOutRegister размеромec и привязывает его к entvars.

cdecl(entvars*V), plain RET/fullEAX;92 байта10107a70..10107acc exclusive. ESI сохраняетV. При NULLV CreateEntity10222f9c(), nonNULLedict даётV=edict+80. Затем edict=[V+20c]; существующий nonNULLedict.private7c возвращается без проверки класса, vptr или переинициализации. Иначе PvAllocEntPrivateData10223044(edict,ec), два cdecl аргумента/cleanup8, допускается NULLedict. Success пишет vptr101e2004 и object+4=savedV; caller slot переиспользуется.

CreateEntityNULL приводит к чтению[20c] на10107a91; allocationNULL — к записи savedV в[4] на10107ac6. Existing-private path обходит эту ошибочную запись. Нет constructor/zero-fill/EHANDLE setter, classname write, Spawn, sentinel или register-field initialization. Ghidra void/iRam00000004 не отражает полный EAX и точные ветви.

## 0x10108490 — CTriggerInOut_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerInOut размером18c и записывает vptr/pev.

cdecl(entvars*V), plain RET/fullEAX;92 байта10108490..101084ec exclusive. NULLV→CreateEntity10222f9c()→nonNULLedict+80; edict=[V+20c], готовыйprivate7c возвращается как есть. Иначе PvAllocEntPrivateData10223044(edict,18c),cleanup8; success пишет101e2124 и savedV. Нет Spawn, создания регистра, установки target strings или гарантированного обнуления.

CreateEntityNULL read[20c] на101084b1; allocationNULL write[4] на101084e6. Нельзя заменить их безопасным return0 или распространить Ghidra merged global write на existing-private branch. Allocation attachment/lifetime остаются engine dependency.

## 0x10108d80 — CInOutRegister_AddOccupant

Находит уже учтённый объект либо создаёт перед конечным пустым узлом новый register node и вызывает обработчик входа.

thiscall(node,entity), RET4;140 байт10108d80..10108e0c exclusive. EDI сохраняетnode, EBX сохраняетentity. Resolve10017790(node+e4) сравнивается с entity указателем. Равенство сразу возвращает node, без проверкиnext или повторного Enter. При несовпадении nonNULLnode.nexte0 вызывает рекурсивно AddOccupant(next,entity), записывает полный возвращённый pointer в исходныйnode.next и возвращает исходныйnode.

Если nextNULL: factory10107a70(NULL), cdecl cleanup4; ESI=new. SetHandle10017740(new+e4,entity), затем new.next=oldnode, new.field=fresholdnode.fielddc. Classname записывается в new.pev как literal101e2254 `inout_register` минус freshS, modulo32, без AllocString. Затем receiver снова fresholdnode.field вызывает Enter1010ae40(savedentity), после чего возвращается сохранённыйnew, а не callback EAX. Между двумя чтениями oldnode.field внешних вызовов нет. New.next/field/classname устанавливаются до Enter; caller публикует returned pointer позже, поэтому Enter callback может видеть прежний head. Нет allocationNULL guard, cycle guard, cleanup при ошибке, повторной проверки дубликата или транзакции. NULLentity может совпасть с пустым/невалидным handle и считаться уже существующей записью.

## 0x1010ae40 — CTriggerInOut_FireEnterTargets

При разрешении master вызывает общий target с ON, затем основной target с TOGGLE для вошедшего объекта.

thiscall(M,activator), RET4;113 байт1010ae40..1010aeb1 exclusive. ESI=M, EDI=activator. IsMasterTriggered10119060(M+17c,activator), два cdecl аргумента/cleanup8; fullEAX0 прекращает оба dispatch. Nonzero: FireTargets10101ff0(S+M.both184,activator,M,1,rawfloat0), затем freshM.pev.target1cc и freshG/S → FireTargets(name,activator,M,3,rawfloat0).

Каждый FireTargets имеет ровно пять cdecl аргументов. После первого cleanup10h оставляет последний DWORDfloat0 на стеке для повторного использования; после второго cleanup14h. Первый callback может изменить target/pev/S, второй использует свежие значения. Между dispatch нет повторного master gate; результаты игнорируются. Raw string handle0 тоже преобразуется какS+0; wrapper не проверяет пустое имя. Сам метод не добавляет/удаляет nodes и не проверяет player status. Ghidra двухаргументные calls теряют caller/useType/value. Общий target вызывается для каждого разрешённого входа, а не только первого посетителя; запрет master подавляет события, но не отменяет добавление в register list.

## 0x1010aec0 — CTriggerInOut_FireLeaveTargets

При разрешении master вызывает общий target с OFF, затем alternate target с TOGGLE для вышедшего объекта.

thiscall(M,activator), RET4;110 байт1010aec0..1010af2e exclusive. СохраненыM/activator; IsMasterTriggered10119060(M+17c,activator) fullEAX0 прекращает оба вызова. Nonzero: FireTargets10101ff0(S+M.both184,activator,M,0,rawfloat0), затем freshG/S и freshM.alt180 → FireTargets(name,activator,M,3,rawfloat0). Второй target не берётся из pev.target.

Пять аргументов каждого dispatch, partialcleanup10h/reusedfloatDWORD/cleanup14h как Enter. First callback changes влияют на второй name; повторного master gate нет. Результаты callback игнорируются, пустые handles не фильтруются, сам метод не изменяет list membership. Общий target вызывается для каждого разрешённого выхода, не только последнего посетителя. Master block не отменяет внешнее удаление node, которое caller может выполнить независимо.

## 0x1010b5e0 — CTriggerInOut_GetState

Возвращает2, если у текущего register head есть следующий узел, иначе0.

thiscall/noargs, plain RET;20 байт1010b5e0..1010b5f4 exclusive. Read head=[M+188], next=[head+e0], NEG/SBB/AND2 формируют полный EAX0/2. Это не число посетителей и не проверка валидности EHANDLE/геометрии. HeadNULL не обработан; pending-invalid nodes до prune могут давать2. Saved C byte-return не ограничивает native результат одним AL.

## 0x1010d190 — CTriggerInOut_KeyValue

Распознаёт точные ключи m_iszAltTarget и m_iszBothTarget, интернирует значение и сохраняет соответствующий string_t.

thiscall(M,KVD*), RET4;187 байт1010d190..1010d24b exclusive. EBX=M, EDI=KVD. Два native case-sensitive сравнения с literals101e0058/101dfda0, включаяNUL; исходныйkey=[KVD+4]. Успех вызывает AllocString10223054([KVD+8]), один cdecl DWORD/cleanup4, сохраняет полныйEAX вM+180 либо184, затем KVD+0c=1. Нулевой результат тоже сохраняется и считается handled. Savedreceiver/KVD переживают callback.

Неизвестный key передаётся originalM/originalKVD в inherited CBaseToggle_KeyValue10102480; handled не сбрасывается заранее, результат не нормализуется. Нет class-name check, trimming, alias keys, NULL pointers guard или локальной default initialization. В keyvalue используется буквальное имя native поля, не сокращённое altTarget/bothTarget.

## 0x1010f070 — CInOutRegister_PruneDepartedOccupants

Удаляет из возвращаемой цепочки невалидные или вышедшие записи, назначая удаляемым entity отложенный SUB_Remove, и сохраняет конечный пустой узел.

thiscall/noargs, plain RET/fullEAX node;134 байта1010f070..1010f0f6 exclusive. ESI=currentnode. IsHandleValid10017780(node+e4) fullEAX0: если nextNULL, вернутьnode; иначе перейти к удалению без Leave. Nonzero: Resolve10017790(node+e4), затем Intersects10017d80(receiver=freshnode.fielddc, resolvedentity). Nonzero intersect рекурсивно Prune(next), затем current.next=returnedpointer и returncurrent; nextNULL здесь не защищён.

При nonintersection resolve handle повторяется, receiver fielddc перечитывается, Leave1010aec0(receiver,resolvedentity) вызывается даже если второй resolve ужеNULL. После Leave либо invalid/nonterminal path: прочитать freshnode.vptr, записать node+78=101028e0 SUB_Remove, вызвать virtual8(node,rawfloat3dcccccd≈0.1), затем прочитать freshnode.nexte0 и продолжить loop с ним. Scheduling предшествует next read. Сам метод не вызывает RemoveEntity синхронно и не освобождает память; old links не зануляются. First valid kept node сохраняется как результат, prefix удаляемых nodes пропускается черезloop, interior nodes черезрекурсию.

Все callback результаты, кроме validity/intersection/recursivepointer, игнорируются. Нет cycle/depth/NULL guards, master-denial rollback или повторной проверки геометрии после Leave. Existing handle/intersection/scheduler contracts определяют нижнюю семантику; поля читаются свежими в указанном порядке, а не одним snapshot. Сохранённый пустой sentinel нужен для безопасного завершения нормальной цепочки, но wrapper сам не валидирует этот инвариант.

Inherited Intersects10017d80 проверяет inclusive absolute AABB: касание гранью/ребром/точкой считается пересечением, engine trace не вызывается. При masked FP exceptions NaN не удовлетворяет ordered COMISS/JA separation; если остальные сравнения тоже не разъединяют объекты, node остаётся. IsHandleValid проверяет edict/serial, не гарантирует ненулевой private pointer; subsequent Intersects может разыменовать NULL private data. Изменение touch filter или master само по себе не удаляет уже учтённых участников: prune ориентируется на handle validity/AABB.

## 0x1010f530 — CInOutRegister_Restore

После успешного базового Restore восстанавливает три own поля регистра и возвращает полный результат ReadFields.

thiscall(M,reader), RET4;49 байт1010f530..1010f561 exclusive. ESI=originalM; parent10017f30(M,originalReader), EAX0 earlyreturn, любойnonzero продолжает. Reader перечитывается из[EBP+8] вECX после parent. ReadFields10117010(block101e2244 CInOutRegister,originalM,table1021a190,3),calleecleanup16; полныйEAXout.

Fields m_pFielddc/type3, m_pNexte0/type3, m_hValuee4/type4 count1flags0. Нет list rebuilding, sentinel/default initialization, handle/cycle validation, Spawn/Think/targets или rollback. Parent/reader могут уже изменить state до отказа. Generic type4 read/set использует8-byte EHANDLE; generic clear width4 не доказывает полное обнуление serial. Restoredreferences зависят от serializer identity table.

## 0x1010f7f0 — CTriggerInOut_Restore

После успешного inherited Toggle Restore восстанавливает два own target string_t и ссылку на register head.

thiscall(M,reader), RET4;49 байт1010f7f0..1010f821 exclusive. OriginalM вESI; parent10102890(M,originalReader), fullEAX0 short-circuit. Наnonzero freshreader[EBP+8] становитсяECX; ReadFields10117010(block101e2264 CTriggerInOut,originalM,table1021a1c0,3),cleanup16. Полныйрезультат безbool normalization.

Descriptors180 m_iszAltTarget/type1,184 m_iszBothTarget/type1,188 m_pRegister/type3. Нет Spawn, replacement sentinel, prune/scheduling restart, cycle validation или target events. Wrapper восстанавливает ссылки через общийreader, не inline-содержимое списка и не атомарный roundtrip. Ошибки не отменяют parent/reader side effects.

## 0x1010fc10 — CInOutRegister_Save

После успешного CBaseEntity Save сериализует field-owner pointer, next pointer и EHANDLE регистра.

thiscall(M,writer), RET4;95 байт1010fc10..1010fc6f exclusive. ESI=originalM, EDI=cachedoriginalwriter до parent10018000. EAX0 earlyreturn; любойnonzero продолжает. FreshM.pev/G/S/targetname1d0: nonzero rawhandle выбираетS+targetname, zero→S+classname0. Это диагностический owner label, не имя блока; арифметикаmodulo32 без content/range check.

ECX=cachedEDI, WriteFields1011adc0(label,block101e2244,originalM,table1021a190,3),cleanup20, полныйEAXout. Parent mutation caller slot не заменяетwriter. Нет ownlist traversal, pointer validity proof, NUL/stringfixup, cleanup илиrollback. Native serializer пишет entity identities, а не raw live object addresses. Его обычныйEAX1 не гарантирует отсутствия предупреждений/overflow или сохранения корректной цепочки.

## 0x10110030 — CTriggerInOut_Save

После успешного inherited Toggle Save сериализует alternate/both target strings и ссылку на register head.

thiscall(M,writer), RET4;95 байт10110030..1011008f exclusive. OriginalM вESI, originalwriter вEDI до parent10102b20. FullEAX0 прекращает derivedwrite; nonzero→freshM.pev/G/S и ownerLabel по rawtargetname1d0 иначеclassname0. ECX=cachedwriter; WriteFields1011adc0(label,block101e2264,originalM,table1021a1c0,3),cleanup20, полныйEAXout.

Поля180/184/type1 и188/type3 не заменяют inherited entvars/timer/base serialization. Wrapper не обходит list, не гарантирует сохранение всех node entities и не проверяет результатwriter отдельно. Label handle может бытьнулевым/некорректным, pointeraddition32-bit; success≠durability. Нет rollback или targetsdispatch.

## 0x10110e70 — CTriggerInOut_SpawnCreateRegisterSentinel

Инициализирует trigger через inherited helper и создаёт пустой terminal register node, принадлежащий ему.

thiscall/noargs, plain RET;94 байта10110e70..10110ece exclusive. ESI=M; InitTrigger1010ba80(M), затем factory10107a70(NULL),cdeclcleanup4; M+188=returnedhead. SetHandle10017740(head+e4,NULL), затем freshM.head.next=0, ещё freshM.head.field=M. Classname freshhead.pev=literal101e2254 `inout_register` минусfreshS, modulo32, безAllocString.

Повторные чтения head после setter подтверждены native. Fixture с явно подменённым helper меняет head и проверяет, что дальнейшие назначения используют новое значение; это adversarial mock, а не поведение оригинального10017740, который выполняет чтения/записи без callbacks. Нет проверок factory/head/pevNULL, очистки прежней цепочки или повторного Spawn guard. Сам метод не назначает Think и не вызывает Enter/Leave; helper initialization/allocator lifetime остаются отдельными контрактами. Не следует приписывать фабрике эту sentinel initialization.

## 0x10112930 — CTriggerInOut_ThinkPruneRegister

Обновляет register head после pruning; при пустойцепочке отменяет собственныйThink, иначе назначает следующую проверку через0.1.

thiscall/noargs, plain RET либоtailJMP;54 байта10112930..10112966 exclusive. ESI=M; Prune1010f070([M+188]); M+188=EAX. Проверяет returnedhead.nexte0, а не повторнопрочитанныйM.head. Zero→ECX=M, восстановитьESI иtailJMP10017ad0 CancelThink. Nonzero→freshM.vptr virtual8(M,rawfloat3dcccccd), затемRET.

Нет NULLhead guard, собственнойгеометрии илиtargetdispatch. Parent-aware scheduler1000e1f0→virtual4 не доказывает точное wallclock timing. Returnedhead записан до scheduler/cancel callback; никакойpostcallbackкоррекции нет. CancelThink очищает BASE m_fNextThink58; pev.nextthink104 и cachedM5c очищаются только при отсутствии parent14 и children1c. Он не удаляет trigger и не очищает Think callback. Decorated export ordinal325 `?Think@CTriggerInOut@@UAEXXZ` — то же тело, не дополнительныйREVIEW.

## 0x10113290 — CTriggerInOut_TouchRegisterOccupant

После inherited touch filter добавляет объект в register list и при отсутствии активного таймера запускает проверку выхода.

thiscall(M,other),RET4;79 байт10113290..101132df exclusive. ESI=M/EDI=other; filter10109c40(M,other.pev),fullEAX0skip. НетotherNULLguard. Наnonzero AddOccupant10108d80(freshM.head,savedother), затем M.head=fullEAX. COMISS(+0,[M+58])/JB исключает positive таймер **иunorderedNaN**; ordered≤0 включаяsignedzero/−Inf допускаетпроверку returnedhead.nexte0. ПриnonNULLnext вызватьfreshM.virtual8(M,rawfloat3dcccccd≈0.1).

Сначала membership/event callbacks, затем timer gate. Изменение M.head внутри Add/Enter callback перезаписывается returnedEAX до gate; между этой записью и чтением returnedHead.next внешних вызовов нет. Timer читается после Add. Нет scheduling для пустой цепочки, NULLhead guard или postcallback rewrite. BASE m_fNextThink58 сравнивается с нулём, не с globals.time: положительный просроченный deadline тоже пропускает scheduling здесь. Positive/NaN gate может избежать чтения NULL returnedHead.next, но NULL head уже записан вM. Filter/actualscheduler — отдельные контракты; не заменять filter generic IsPlayer. Decorated export ordinal336 `?Touch@CTriggerInOut@@UAEXPAVCBaseEntity@@@Z` относится к этому же телу.

Existing filter10109c40 сначала отвергает own pev.iuser1!=0; nonzero netname допускает точное совпадение candidate classname/targetname, обходя category flags. Иначе приоритет CLIENT8/MONSTER20/func_pushable/other возвращает соответственно (~(spawnflags>>1))&1, spawnflags&1, spawnflags&4, spawnflags&8. Master, AABB, alive/team/visibility не проверяются этим filter. Любой полный ненулевой EAX допускается Touch; успешный результат не обязан равняться1.

## 0x10115d30 — inout_register_ExportFactoryThunk

Экспорт inout_register передаёт создание entity фабрике CInOutRegister.

Originalordinal637 decimal, name1020f330;пятьбайт10115d30..10115d35 exclusive `e93b1dffff`, tailJMP10107a70. Cdeclinput/EAXresult/callercleanup наследуются; нетсобственногоRET/Spawn/sentinel initialization. ExpandedC — factorypseudocode, nativebody одинпереход.

## 0x10115ef0 — trigger_inout_ExportFactoryThunk

Экспорт trigger_inout передаёт создание entity фабрике CTriggerInOut.

Originalordinal784 decimal, name1020fc70;пятьбайт10115ef0..10115ef5 exclusive `e99b25ffff`, tailJMP10108490. Cdeclentvarsinput/EAX/callercleanup безпреобразования. НетSpawn/Add/targets/отдельногоRET; другойC-файлнеозначаетповторныйnativefactoryalgorithm.

# Доказательства и границы

Полные17 C/native ranges, PE exports/RTTI/vtable comparisons, save descriptors и literals закрепляются original-byte capture. Inherited entity/point/trigger/Toggle lifecycle, EHANDLEhelpers, intersection/filter/master/FireTargets, scheduler иserializer используются какотдельныезависимости, анепересчитываются вновыйREVIEW. Критическийинвариант — цепочка заканчивается пустымsentinel, но код незащищаетпроизвольныециклы/NULL/повторныйSpawn. Callbackorder, поздниезаписивlist иrawstringpool subtraction сохранены какворигинале.

Original-instruction control fixtures:213 cases /6456 steps /148 из148 инструкций пяти тел Spawn/KeyValue/GetState/Think/Touch,434 байта. Проверены full-width state/filter, native RET4 и Think E9 tail, точные key strings, AllocString0/highbit, head freshness/overwrite, signedzero/infinities/NaN gate и raw0.1 scheduler argument. External helpers — явные mocks; E9 завершается на входе CancelThink с проверкой исходного frame/receiver, его внутренние инструкции не исполняются. DLL, target commands, game и desktop input не используются. Реальная recursion/intersection/events, allocation failure, invalid-pointer faults, timer delivery и lifetime этими fixtures не проверены. Coverage148/148 относится только к пяти control wrappers; lifecycle/list bodies проверены статически, не объявлены исполненными fixtures.

Разбор не объявляет complete saved-list roundtrip, реальную геометрическую точность во всех картах, engine allocation safety или полное игровое соответствие. Процент REVIEW измеряет охват декомпилята, не готовность собираемых исходников.
