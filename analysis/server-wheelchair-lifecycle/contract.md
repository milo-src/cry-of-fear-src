# CWheelchair: создание, Spawn и сохранение

Pass35, baseline2202 REVIEW/6453 pending. Ровно7 новых primary. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; static only, без запуска/изменения игры и ресурсов. Полные saved C/native прочитаны; машинные инструкции имеют приоритет над испорченными void declarations и развёрнутыми thunk. Offsets/addresses/masks hex, обычные числа decimal. M=this; V=[M+4]; G=[10223188].

RTTI CWheelchair vtable101a7fdc, все145 slots0..240 закреплены. Нулевая adjustment цепь: CWheelchair→CBaseMonster→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity. Slots2c Spawn10086c90,30 Precache10086ae0,38 Save10086b50,3c Restore10086b10,50 Classify100861e0,13c MonsterInit100c0200,d0 zero1000db80. Это исходная wheelchair entity, не CFlier, не игрок и не физический vehicle abstraction. [Possession/Think/damage/death](../server-wheelchair-possession/contract.md) имеет отдельные primary и не входит в эти7.

## 0x10018800 — CWheelchair_GetOrAllocatePrivate

Получает существующий private object либо выделяет0x388 bytes и связывает CWheelchair vptr с entvars; Spawn не вызывает.

ABI cdecl(entvars* E), plain RET; EAX возвращает private pointer при обычном успешном пути. При E==NULL вызвать engine CreateEntity10222f9c; nonNULL edict→E=edict+80. Если engine вернулNULL, E остаётсяNULL и следующая инструкция читает[E+20c]: безопасного NULLreturn здесь нет. E.edict!=NULL и edict.private7c!=NULL возвращают существующий EAX без проверки класса, vptr, размера, E и без переинициализации.

Иначе PvAllocEntPrivateData10223044(edict,0x388=904 decimal). NonNULL result P: [P]=101a7fdc, [P+4]=E, затем RET. Только эти две записи; нет constructor, memset, установки occupant384/dead368/timers36c..378 или Precache/Spawn. Возможную инициализацию allocator нельзя выдавать за доказанный локальный zero-fill. При allocationNULL исполняется XOR EAX,EAX; MOV[EAX+4],ESI — запись по адресу4, а не безопасный отказ. Эта исходная особенность не исправлялась.

Полный native диапазон10018800..1001885b,92 bytes. Псевдокод ошибочно связывает некоторые failure/reuse ветви с iRam00000004; возврат существующего private на самом деле минует запись+4. Engine allocator/create contracts и lifetime отдельно.

## 0x100876a0 — wheelchair_ExportFactoryThunk

Экспорт wheelchair — точный tail jump в CWheelchair_GetOrAllocatePrivate, без второго тела фабрики.

Полные5 bytes E9→10018800; PE export name wheelchair,ordinal842,name_index841. ECX/stack/return address передаются без локальных изменений, effective cdecl(entvars*) и EAX/failure semantics соответствуют target. Saved C разворачивает factory92bytes, но native здесь только5bytes. Экспорт создаёт private representation; не запускает Spawn, не назначает игрока и не делает Embark.

## 0x10086c90 — CWheelchair_SpawnModelHullTraceAndMonsterInit

Инициализирует sick-player модель, узкий hull, trace endpoint, animation idle и общую monster lifecycle в точном исходном порядке.

ABI ECX=M,no stack args,plain RET, EAX incidental. Сначала fresh virtual30 Precache (concrete10086ae0), затем engine SetModel10222f50(V.edict,"models/player_sick.mdl"). После callback заново V и cdecl10119fe0(M,&V.origin8). Wrapper virtuald0 при nonzero копирует исходный vector вM618..620, затем engine SetOrigin(freshV.edict,исходный vector pointer). Concrete CWheelchair d0→0 поэтому copy ветвь не выполняется; это условие virtual predicate, а не объявление M как player.

Далее fresh V.movetype108=5, fresh V.solid10c=3;1011a030(V,mins(-12,-12,+0),maxs(12,12,72)) вызывает engine SetSize. Нет общего MonsterInit перед этими действиями. Затем текущий V.origin копируется в локальный start. End=origin−G.v_up*1024 покомпонентно MULSS и SUBSS float32. Читаются G+34,+38,+3c, то есть UP; здесь нет MakeVectors, фиксированного world-down или нормализации. Текущий shared basis мог быть установлен внешним кодом: нельзя подменять trace вертикальным ray только по ожидаемому дизайну.

cdecl1011a800(&start,&end,0,V.edict,&TR); wrapper меняет третий аргумент на (arg==1), поэтому тут engine TraceLine flags0. После trace свежий V.origin получает TR.endpos14..1c без проверки fraction/allsolid/startsolid/hit. Запись напрямую в entvars, повторного SetOrigin/SetSize после неё нет. Не обещать relink или успешное размещение на полу. Даже trace miss используется буквально. EAX/параметры engine не проверяются.

Далее V.friction120=1.5f, fresh V.gravity11c=0.8f. Direct10086c10(M,"idle") использует LookupSequence1000e9b0: результат>=0 устанавливает sequence12c; frame134 обнуляется если sequence отличается либо Mfc m_fSequenceLoops==0; затем1000e9e0 ResetSequenceInfo. При отрицательном результате AlertMessage2 с исходным format "%s has no sequence named:%f\n" (несоответствие %f/pointer сохраняется), sequence12c=0, без ResetSequenceInfo. Sequence lookup/model metadata отдельно; existence idle не доказано чтением DLL.

Support1000e9e0 вызывает GetModelPtr и sequence info, Mfc=sequenceFlags&1, V.animtime138=G.time, V.framerate13c=1.0, Mf8=0, Mf4=G.time. Полные C/native этого support закреплены; внутренний model parser остаётся в [animation contract](../server-animation-state/contract.md). Нельзя обещать frame reset при каждом Spawn вызове: он условный в10086c10.

После helper M80=10087640 WheelchairUse; M224 m_MonsterState=0; M304 m_afCapability=0x340; V.health164=100.0. Затем fresh virtual13c→100c0200 MonsterInit. В обычной ветви MonsterInit очищает effects, задаёт takedamage2, копирует angles.y→ideal_yaw и health164→max_health1b4, deadflag0, idealstate/activity и базовые flags, route/enemy setup, M78=100c0420 MonsterInitThink и relative schedule0.1. Особенно важно: после schedule он ПЕРЕЗАПИСЫВАЕТ M80=100c0740 MonsterUse. Нельзя описывать WheelchairUse как гарантированный финальный callback после Spawn. При gamerules virtualf0==0 MonsterInit только OR flags40000000 и return; тогда предыдущие Spawn writes сохраняются, дальнейшие base writes не выполняются. Callback side effects читаются по native порядку.

После любого обычного возврата MonsterInit Spawn записывает M31c bloodColor=247 и возвращает. Это последняя локальная запись; никаких own dead368/occupant384/timers36c..378 zeroing нет. Поздние Think/Embark/dispatch принадлежат отдельному possession contract, не допридуманы как продолжение Spawn.

## 0x10086ae0 — CWheelchair_PrecacheModelAndMoveSounds

Запрашивает одну модель и три звука движения коляски, без выбора случайного звука и без установки состояния объекта.

ABI no stack args,plain RET; ECX не используется. По порядку10116990("models/player_sick.mdl"),10116a30("player/wheelchair/wheelchair_move1.wav"), затем move2.wav и move3.wav. Native четыре push/call и единый ADD ESP16: старые args остаются ниже, это всё равно четыре одноаргументных cdecl вызова. Return EAX последнего запроса incidental; результаты не проверяются, не записываются как model/sound indices.

Model wrapper10116990 отвергаетNULL/empty с warning, '*' возвращает0; для обычного имени engine LoadFileForMe(name,NULL), nonNULL→FreeFile затем PrecacheModel; при load failure0. Это не гарантия наличия ресурсов, а поведение wrapper. Sound wrapper10116a30 — prologue/epilogue и tail engine PrecacheSound10222f4c; дополнительной файловой проверки нет. Всё содержимое модели/звуков и фактический playback вне static DLL. Ресурсы не менялись.

## 0x10086b50 — CWheelchair_SaveOwnTimersAndDeadFlag

После успешной inherited Save пишет собственный CWheelchair block из четырёх времён и dead flag.

ABI ECX=M,stack(writer W),RET4, полный EAX наружу. Сначала direct100c1ec0(M,W) CBaseMonster Save. Если EAX==0 вернуть этот0 без собственного writer. Иначе свежие V/G.stringbase, ownerLabel=stringbase+V.targetname1d0 при ненулевом targetname, иначе stringbase+V.classname0. Это targetname, не globalname. Затем ECX=W,1011adc0(ownerLabel,"CWheelchair",M,102130e0,5), return точный EAX writer. Native writer обычно возвращает1 после своей обработки; это не подтверждение успешной записи на диск каждого вложенного вызова.

Native table102130e0 содержит ровно5 descriptors, все count1/flags0: wheelchairtime1 M36c,type15; wheelchairtime2 M370,type15; wheelchairtime3 M374,type15; wheelchairtime4 M378,type15; m_bDead M368,type12. Порядок четырёх времён перед dead flag не заменяется сортировкой offsets. FIELD_TIME15 обрабатывает helper1011b3c0: size=count*4, каждая float32 копия при nonNULL save-data вычитает save-data+550 через SUBSS; исходный object time не меняет. Это не raw абсолютные часы и не преобразование INT, несмотря на повреждённую Ghidra декларацию count какfloat.

Native type-size1021b140 даётtype12=4,type15=4. Dead flag сериализуется DWORD368..36b через1011b190, а не одним байтом по префиксу m_b или BYTE operational accesses. Верхние3 bytes не объявляются инициализированными Spawn. Own table не содержит M37c/M380/occupant384; это отсутствие именно в собственном descriptor layer, не доказательство отсутствия всех внешних writers или восстановления ссылок.

Inherited CBaseMonster block49fields идёт после Toggle20/Animating5/Delay3/Base22+ENTVARS102 chain, как закреплено в [toggle persistence](../server-toggle-persistence/contract.md) и [monster I/O](../server-follower-schedule-io/contract.md). Никакого local snapshot/rollback/Spawn/Embark или повторного player lookup этот wrapper не добавляет. Lower serializers остаются самостоятельными contracts.

## 0x10086b10 — CWheelchair_RestoreOwnTimersAndDeadFlag

Восстанавливает собственный CWheelchair block только после ненулевого результата inherited Monster Restore.

ABI ECX=M,stack(reader R),RET4, полный EAX сохранён. Direct100c19a0(M,R), при0 немедленно return0. Иначе ECX=R,10117010("CWheelchair",M,102130e0,5); результат reader возвращается без изменения. Общая таблица и порядок time15/dead12 те же, что Save. Нет нового Spawn/Precache/SetOrigin, назначения occupant384, re-Embark, обнуления отсутствующих fields либо проверки m_bDead в этом локальном теле.

Inherited100c19a0 сначала10102890; после чтения MONSTER блока сохраняет status и независимо от него очищает route100c1a70, M230/M22c/M214, а при invalid enemy EHANDLE184 очищает conditions180. Поэтому failure верхнего Restore не означает отсутствие уже выполненных изменений. Own generic reader при совпадении block token очищает перечисленные storage согласно size table (всеflags0), затем читает fields; missing block возвращает0. Time rebase/read semantics находятся в [serializer](../server-serializer/contract.md); wrapper не делает float arithmetic сам и не подтверждает runtime save roundtrip.

## 0x100861e0 — CWheelchair_ClassifyOverrideOrEleven

Возвращает nonzero m_iClass override, иначе исходный class code11.

ABI ECX=M,no stack args,plain RET,полный signed/raw32 EAX. MOV ECX,[M+350];MOV EAX,11;TEST ECX,ECX;CMOVNE EAX,ECX. MONSTER descriptor350=m_iClass/type10/count1. Любое ненулевое значение, включая отрицательное, возвращается без bounds check, нормализации или enum validation. Нулевой override→11. Нет чтения occupant/deadflag/health и нет зависимости от того, сидит ли игрок в коляске. Имя standard SDK class11 не подменяет доказанный native numeric contract.

## Границы и воспроизведение

Capture удерживает25 full saved C/native ranges, PE RTTI/all145 vslots,206 descriptors including own5, API binding, export, original field sizes и literal float operands. support10086c10/MonsterInit/serializer помогают объяснить семь primary, но сами не получают новые REVIEW. Полный runtime callgraph, movement/possession, model animation resources, engine relink и save roundtrip не доказаны этим пакетом. No old hash-pinned contracts/catalog/game edits.

`python capture.py`→`python write_notes.py`→`python verify.py`; verifier отображает PE sections независимо от capture/index_evidence. Исходные pending blocks сохраняются при дальнейшей интеграции каталога, поэтому replay не зависит от будущего REVIEW статуса. Direct E8/E9 scan и raw LE32 refs ограничены static PE, не доказывают отсутствие computed callers.
