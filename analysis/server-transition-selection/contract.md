# Transition selection: list, landmark, volume and save flags

Статический разбор оригинального hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Семь новых primary, 18 сохранённых C и полных native ranges. Не выполняет DLL, не меняет порт или ресурсы. Имена предложены по native поведению, RTTI и совместимому SDK; совпадение с SDK не доказывает тождество исходников. capture.py и независимый PE reader verify.py фиксируют raw evidence.

Поток: BuildChangeList thunk10109a10 →10109f30 → classname enumeration → CChangeLevel factory10107770 → FindLandmark1010ada0 → AddTransition10108e10. Затем engine PVS → ObjectCaps/globalname/dormancy → InTransitionVolume1010b9c0 → serializer entity ordinal10116550 → OR flags10116450. Это выбор/пометка, а не само переключение карты или полная сериализация состояния.

Native ENTVARS1021aae0 связывает classname0, globalname4, origin8, absmin c4, absmax d0, movetype108, chain18c, aiment198, flags1a8. DWORD flags имеет native descriptor type0, несмотря на integer consumers. CChangeLevel table1021a1f0: m_szMapName180 и m_szLandmarkName1a0 — CHARACTER14 по32; m_changeTarget1c0 STRING1; m_changeTargetDelay1c4 FLOAT0; flags всех четырёх0. Поддерживающие Save1010f9d0/Restore1010f3b0 используют эту таблицу; полные собственные lifecycle/KeyValue здесь не получают REVIEW.

32-битный SDK ABI плюс native arithmetic: LEVELLIST stride50h = mapName[32], landmarkName[32], edict+40, origin+44..4c. SAVERESTOREDATA.tableCount+20, pTable+28; ENTITYTABLE stride18h, flags+10. G+9c pSaveData, G+98 stringbase, edict.private+7c, edict.entvars+80. Поэтому edict+20c в PVS traversal есть entvars.chain+18c; это НЕ entvars.pContainingEntity+20c, который при edict-base находится+28c. Это различие адресных баз обязательно сохранить.

## 0x10107770 — CChangeLevel_Factory_ReuseOrAllocate1C8

cdecl(entvars*) возвращает existing private pointer либо создаёт объект размера1c8 с vptr101e2664 и pev+4. RTTI подтверждает CChangeLevel; argc убирает caller, plain RET.

NULL V вызывает pfnCreateEntity slot21; ненулевой edict преобразуется в V=edict+80. D=[V+20c]; если D и D.private+7c ненулевые, возвращает existing EAX без проверки класса. Иначе pfnPvAllocEntPrivateData slot63(D,1c8), при успехе только vptr/pev stores. Нет Spawn, classname setter или очистки map/landmark buffers.

Отказ CreateEntity не защищает последующее чтение NULL+20c. Отказ private allocation ведёт к XOR EAX,EAX и записи V в EAX+4. Декомпиляция void/iRam00000004 — артефакт этого native failure path, не контракт безопасного NULL-return. Этот resolver в BuildChangeList способен выделять private data, его нельзя заменить чистым cast при реконструкции.

## 0x10108e10 — CChangeLevel_AddTransitionToList

cdecl(list,count,mapName,landmarkName,landmarkEdict), plain RET; EAX0 при NULL list/map/landmarkName/edict или дубликате, иначе1 после записи одной записи list[count]. Не меняет внешний count самостоятельно.

При signed count>0 проходит существующие записи с шагом50h. Дубликат — одновременно тот же landmark edict pointer и exact case-sensitive map string. Landmark name не сравнивается; одинаковые имена с разными edict не совпадают. Сравнение читает до NUL без локального ограничения32.

Новая запись по list+wrap32(count*50h): побайтно копирует map с NUL в+0 и landmark name с NUL в+20, затем пишет edict в+40 и raw origin из edict+88..90 в+44..4c. Нет bounds для строк/числа записей, truncation или validation origin. Пустые строки разрешены, отрицательный count пропускает duplicate loop и адресует память перед list. SDK объявляет32-byte buffers, но native copy не обеспечивает этот предел. Источник origin — edict.entvars.origin, не origin самого changelevel trigger.

## 0x10109a10 — BuildChangeList_ForwardingThunk

Девятибайтный адаптер: PUSH EBP; MOV EBP,ESP; POP EBP; JMP10109f30. Сохраняет оба входных stack arguments и передаёт возвращаемый EAX из BuildChangeList.

У псевдокода void(void) потеряна ABI-информация: здесь нет CALL с нулём аргументов или удаления входных параметров. Точное имя внешнего владельца/регистрация этого thunk не доказаны и не выдаются за найденный export; установлен непосредственно переход к общей реализации.

## 0x10109f30 — CChangeLevel_BuildChangeListAndMarkSaveEntities

cdecl(LEVELLIST* list,int maxList), plain RET, полный EAX — число добавленных переходов, включая0 при отсутствии первого trigger_changelevel. Собирает список, затем при доступной save table ставит transition flags. Псевдокод void не отражает native результат.

Перебирает entities через10118460(previous,"trigger_changelevel"). Для каждой получает CChangeLevel через10107770(V), ищет landmark по object+1a0 через1010ada0, затем10108e10(list,count,object+180,object+1a0,edict). Только ненулевой результат увеличивает count. Проверка signed count>=maxList выполняется ПОСЛЕ успешной записи: maxList<=0 не защищает от первой записи. Нет локального clamp к SDK MAX_LEVEL_CONNECTIONS16. Нет upfront NULL list gate; AddTransition сам откажет NULL list.

Если первый finder вернул0, EAX0 сохраняется до выхода. Иначе после перечисления G.pSaveData и data.pTable должны быть ненулевыми, чтобы перейти к маркировке; без них возвращается count. Для маркировки создаёт stack serializer через10116020(data), для каждой записи использует pfnEntitiesInPVS(landmarkEdict), engine slot18. Пока edict ненулевой И pfnEntOffsetOfPEntity(edict), slot70, возвращает ненулевое значение, берёт edict.private+7c. Offset0 прекращает весь текущий PVS traversal, а не пропускает один объект. Следующее звено — edict+20c (chain); структуры цепочки создаёт engine, здесь cycle guard отсутствует.

Private NULL пропускается. Для ненулевого P вызывает ObjectCaps virtual40; полный EAX bit31 (FCAP_DONT_SAVE) пропускает P. Иначе flags=(caps&2)<<28, то есть FENTTABLE_MOVEABLE20000000. Если P.V.globalname!=0 и IsDormant10017e10(P)==0, добавляет GLOBAL10000000. Ненулевые flags записываются с P во временные arrays. Dormant не подавляет уже установленный MOVEABLE; FORCE_TRANSITION80 сам по себе не создаёт flags и не отменяет DONT_SAVE на этой стадии.

Два stack arrays имеют по512 DWORD: flags [EBP-1010h], private pointers [EBP-810h]. Сначала пишет по текущему count, затем увеличивает его; только при count>512 вызывает AlertMessage(4,"Too many entities across a transition!"). После предупреждения продолжает обход. Значит запись513-го кандидата (index512) уже вне массивов до сообщения: flags перекрывает первый pointer, pointer перекрывает cookie по EBP-10h. Это отсутствие локального ограничения, не доказательство конкретного игрового сценария или безопасного усечения списка. Нормальное дальнейшее исполнение при такой порче не гарантируется.

После PVS проходит накопленные candidates. При flags!=0 и1010b9c0(P,record.landmarkName)!=0 получает save ordinal через stackSerializer.10116550(P), затем BTS flags,transitionIndex и10116450(ordinal,flags). BTS register использует index mod32; отдельного clamp16/32 здесь нет. Возвращаемый результат SetEntityFlags игнорируется. Existing table flags OR-ятся, не очищаются; кандидат может получить несколько transition bits в разных проходах. InTransitionVolume проверяет ObjectCaps повторно, поэтому нельзя считать первый результат постоянным при callback side effects.

После всех записей10116080 — пустой cleanup. В нормальном выходе EAX=count, восстановление SEH/cookie не меняет EAX при успешной проверке1013dbb3; при cookie mismatch вызывается failure handler, нормального возврата не обещается. Stack probe1013dbd0/SEH unwind сохранены как support; обработка исключений не является доказанным rollback game state. Engine changelevel, фактическое сохранение и загрузка в другую карту здесь не выполняются.

## 0x1010ada0 — CChangeLevel_FindLandmarkEdictByName

cdecl(name), plain RET; возвращает edict первого найденного объекта с точным classname info_landmark, иначе AlertMessage(4,"Can't find landmark %s\n",name) и EAX0.

Начинает10118590(NULL,name), далее10118590(previous,name). Этот helper сначала custom resolver10118980, лишь при его0 engine targetname finder; поэтому нельзя описывать перечисление исключительно как raw targetname search. Для каждого результата берёт V и сравнивает stringbase+V.classname case-sensitive с info_landmark. При совпадении возвращает V.pContainingEntity+20c; не factory result и не private pointer.

Не проверяет supplied name на NULL, не проверяет найденный edict на ненулевость отдельно, не изменяет сущность или её origin. Runtime search order, custom aliases и engine enumeration остаются контрактами вызванных helpers; без подтверждения нельзя утверждать уникальность landmark по имени.

## 0x1010b9c0 — CChangeLevel_InTransitionVolume

cdecl(entity,landmarkName), plain RET, полный EAX0/1. Возвращает1 сразу при bit80 в младшем байте ObjectCaps; затем проверяет пересечение с любым подходящим trigger_transition. Если подходящих volume вообще нет, возвращает1.

Первый virtual40 получает this=entity. Native TEST AL,AL / JS смотрит bit7, не sign bit31 полного EAX: это FCAP_FORCE_TRANSITION80, отличный от DONT_SAVE80000000 в BuildChangeList. Проверка до чтения movetype. Для V.movetype==12 (FOLLOW) и V.aiment!=NULL заменяет проверяемый entity на aiment.private+7c; не перепроверяет ObjectCaps нового объекта, не проверяет private pointer на NULL, не проходит рекурсивно цепь following.

Инициализирует defaultResult=1, перечисляет10118590(previous,landmarkName). Только exact case-sensitive classname trigger_transition рассматривается как volume. С this=volume вызывает10017d80(проверяемый entity), то есть пересечение абсолютных AABB. Первое пересечение немедленно даёт1. Каждый подходящий непересекающийся volume устанавливает defaultResult=0; объекты иных классов его не меняют. По окончании возвращает defaultResult: несколько volumes объединены логическим ИЛИ, отсутствие volumes разрешает переход.

Нет NULL guard исходного entity, engine trace, brush-hull test, проверки видимости/solid/dead или собственного PVS. Использует AABB touch-inclusive native comparison, включая установленное в server-entity-use-bounds поведение NaN при masked invalid. NULL aiment.private может остаться неразыменованным, если подходящих volumes нет; при вызове Intersects он опасен. Не подменять отсутствие volume запретом или точным mesh collision.

## 0x10116450 — CSaveRestore_SetEntityFlagsInclusiveIndex

thiscall ECX=serializer, stack(index,mask), RET8. При data!=NULL и signed 0<=index<=data.tableCount OR-ит mask в data.pTable[index].flags, затем возвращает свежепрочитанный полный DWORD flags. Иначе EAX0.

Верхняя граница включительная: native CMP index,[data+20] / JG, а не JGE. Индекс ровно tableCount допускается, хотя обычный массив имеет элементы0..count-1. Нет отдельного NULL pTable guard, проверки allocated length или нормализации mask. Index=-1 из entity ordinal helper отвергается. Адрес вычисляется через index*3 затем scale8, stride18h; flags+10. После OR заново читает serializer.data и data.pTable перед return. Старые биты сохраняются, отказ не очищает их.

Эта функция не записывает payload сущности и не проверяет её физическое присутствие в transition volume. Связь со всей процедурой сохранения ограничена описанным consumer10109f30; никакой runtime test перехода не заявляется.
