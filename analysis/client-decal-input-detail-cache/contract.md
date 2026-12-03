# PASS255 — customdecal input, pastedecal trace and detail texture cache

Static original client.dll analysis. SHA256: e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360.

Five new complete native bodies and unchanged full REA/Ghidra C captures are retained. The known cache constructor is reused, not counted again. No DLL was loaded/executed, no game implementation or resources changed. Instruction fixtures use explicit external-call mocks; these are not gameplay, GL or hardware verification.

## 0x10059450 — CustomDecal_MessageReadPoseFlagName

Обрабатывает зарегистрированное PASS254 сообщение customdecal: читает позицию, нормаль, flags и имя, затем передаёт их в10057da0. Cdecl(name,size,buffer), callback name не используется; plain RET, EAX=1 после обычного завершения независимо от результата consumer. Полное тело [10059450,100594f5),165 bytes.

Порядок:10080850(buffer,size); шесть вызовов10080910 с сохранением каждого x87 результата через FSTP float32; первые три — position XYZ, следующие три — normal XYZ;100808b0 unsigned-byte flags;10080a60 name. Flags немедленно PUSH EAX до ReadString, чтобы сохранить его через следующий вызов. Итоговый cdecl10057da0 получает ровно8DWORD: positionXYZ,normalXYZ,namePointer,flags; ADD ESP20h. Нормаль здесь не нормализуется, имя не копируется в собственный buffer. Ghidra ошибочно приписывает сохранённый flags ReadString и показывает consumer лишь с7аргументами; исходный C сохранён без правки, восстановление ABI основано на native stack.

Из ранее подтверждённых reader contracts: координаты — signed16/8, корректный диапазон−4096..4095.875; ошибка signed-short становится−0.125. Byte недоступен→FFFFFFFF без продвижения, доступныйFF→255. ReadString использует общий2048-byte scratch с cap2047; FF завершает строку как signed−1. Body не проверяет bad-read, размер, нормаль или name и всегда делегирует. Поэтому malformed input тоже доходит до consumer с результатами readers; это не утверждение о допустимом сетевом пакете или поведении всей игры. Отправитель на сервере и packet limits остаются отдельной задачей.

## 0x10059500 — CustomDecal_PasteCommandForwardTrace

Команда pastedecal принимает argv1 как имя декали и строит трассу от глобальной позиции по направлению глобальных углов на1024единицы. Cdecl(void), meaningful integer return не установлен. Полное тело [10059500,100595ea),234 bytes. Связь с registration10058f50 доказана PASS254.

Engine Cmd_Argc по101b26a0: signed argc<=1 вызывает Con_Printf101b26a8 с "usage: pastedecal <decal name>\n" и выходит. Иначе pfnAngleVectors101b2668(105595f0,&localForward,NULL,NULL); каждый компонент forward умножается SSE float32 на literal1024.0 по1014c530. Затем Cmd_Argv101b26a4(1). Уже до Argv на stack лежит будущийflags0: Ghidra ошибочно показывает его вторым аргументом Argv; ADD ESP4 снимает только index.

Origin105595cc/d0/d4 читается ПОСЛЕ Argv: endpoint=origin+scaledForward с float32 округлением, затем start заново копируется из тех же globals. Это важно при callback side effects; направление рассчитано ранее.100584f0 получает8DWORD(startXYZ,endXYZ,namePointer,0), ADD ESP20h. Нет local nonNULL-name guard, нормализации, проверки числа лишних аргументов или customdecals cvar. Геометрические ограничения находятся ниже в цепочке. Происхождение view globals и точные моменты их обновления остаются отдельной задачей.

## 0x100584f0 — CustomDecal_TraceHull2ThenApply

Трассирует от start до end и делегирует результат существующему trace gate10057d40. Cdecl(startXYZ,endXYZ,namePointer,flags),8DWORD, plain RET; meaningful integer return не установлен. Полное тело [100584f0,10058532),66 bytes. Ghidra ошибочно объявляет функцию void(void), но stack адреса и forwarded name/flags доказывают8входныхDWORD.

Из pEventAPI101b2758 берёт +38h EV_SetTraceHull и вызывает(2). Затем ПЕРЕЧИТЫВАЕТ pEventAPI и вызывает+3Ch EV_PlayerTrace(&startStack,&endStack,0,-1,&localTrace). LocalTrace занимает68bytes. После этого10057d40(&trace,name,flags). Все вызовы cdecl; аргументы1+5+3DWORD оставлены на stack до единственного ADD ESP24h. Event table может смениться во время SetTraceHull, и PlayerTrace берётся из новой таблицы. Wrapper не инициализирует localTrace, рассчитывая на engine output.

Сам wrapper не фильтрует trace и не восстанавливает hull/PM state. Из уже разобранного10057d40: consumer требует trace.ent==0,allsolid==0,fraction не ordered-equal1; дальше передаёт endpos/plane.normal в10057da0. Значения NaN и>1 не запрещены сравнением consumer, но fixtures этого пакета проверяют forwarding через mock, а не физику trace или повторно весь consumer. SDK engine/event slots сверены статически.

## 0x10069ef0 — NamedMaterialOwner_FindExact

Ищет первую точную NUL-terminated строку в owner list с head104e114c и next+28h. Cdecl(namePointer), EAX=node либо0, plain RET. Полное тело [10069ef0,10069f42),82 bytes. Это тот же список, чей constructor10069250 и recursive cleanup100692b0 разобраны PASS254.

Сравнение побайтовое, case-sensitive, развернуто по два байта за итерацию; совпадение обоих NUL завершает поиск. Нет case folding, prefix match, ограничения длины, NULL-name guard или cycle/depth cap. Пустой head возвращает0 без чтения name. При дубликатах возвращается первый узел. Поля узла кроме name и next этим телом не читаются; их ресурсные роли потребуют полного caller100694xx. Это не detail-ID cache: у первого списка104e1148 link находится+24h, а здесь+28h.

## 0x1006a030 — DetailTexture_ResolveMappingAndCache

Разрешает requestedName через таблицу detail mapping, возвращает textureID и два32-bit поля записи, используя cache104e1148 по имени ресурса. Cdecl(name,outID,outMeta30,outMeta34), EAX=0или1, plain RET. Полное тело [1006a030,1006a1ef),447 bytes. Ghidra показывает void и теряет результат: native явно устанавливает EAX на каждой ветви до cookie check. Назначение detail texture доказано строками и вызовом ранее разобранного TGA loader10069630; смысл двух metadata полей по этому телу не устанавливается.

Сначала*outID=0; signed count104e8150 загружается единожды. При count<=0 или отсутствии совпадения return0, оба metadata outputs не изменяются. Таблица104e1150,stride38h(56): requestedName+0, resourceName+10h, raw fields+30h/+34h. Exact NUL comparison case-sensitive, первое совпадение. После совпадения redundant check вычисленногоentry!=0; затем*outMeta30=entry+30h, *outMeta34=entry+34h ДО поиска/загрузки ID. Это копирование raw bits, не доказанные pixel dimensions или float scales. Выходные pointers не валидируются; при alias порядок записей влияет на результат.

Поиск resourceName в cache104e1148: node name+0, textureID+20h, next+24h, exact first match. Hit→*outID=node.ID,return1 даже если cachedID==0. Miss→unbounded1000c900(local256,"gfx/%s.tga",resourceName),10069630(path,1,0),*outID=EAX. Loader mode1 создаёт24-bit RGB TGA/mip texture по прежнему контракту; отсутствие ресурса→0. При0 логирует1007d400("Detail texture %s not found!\n",path),return0, сохраняя уже записанные metadata. Failed load не заносится в cache.

НенулевойID→100b44cb(28h). При ненулевой allocation вызывается настоящий10069210 с ECX=newNode,args(resourceName,*outID),RET8. *outID перечитывается ПОСЛЕ allocator callback. При allocation==0 constructor пропускается, но return всё равно1; лог1007d4d0("Loaded detail texture %s\n",resourceName) вызывается в обоих случаях. NULL path из allocator — условный путь native; реальный allocator может бросать/обрабатывать отказ иначе, это здесь не доказано. Два logical names с общимresourceName разделяютID, но metadata берётся из каждой отдельной mapping entry. Нет local GL error check, GL deletion, invalidation или освобождения resource ID.

Known constructor10069210 сначала пишет payloadID+20h, затем неограниченно копирует имя, затем prepend link+24h. Его boundary risks из PASS254 остаются; этот caller не добавляет ограничение длины. Sprintf local256 также не имеет capacity guard. Table parser, включая длины имён и count, ещё не раскрыт полностью — недопустимо выдавать искусственные oversized fixtures за доказанную игровую достижимость. Native lookup не имеет cycle cap; stale heads после ранее разобранного cleanup требуют разбора outer lifecycle.

# Verification and limits

verify.py independently maps PE sections, pins all captured bytes and C against complete REA evidence, checks exact function boundaries, direct branches/calls, SDK slots, literals and semantic checkpoints. cache_verify.py interprets actual lookup/loader/known constructor instructions with explicit external mocks. input_verify.py is independently authored by a second analyst and interprets all three input bodies, including nested command→trace, with reader/engine/consumer mocks. native_vm.py retains a bounded subset from PASS254; cache fixtures exercise its integer instructions only. No game runtime, graphics or fidelity completion is claimed.

# Remaining queue

- Full mapping-table parser around1006a4xx..1006a6xx: confirm exact entry, name/count checks, metadata types and file format.
- Full common caller around100694xx..100695xx: confirm entry and ownership of both lists, second-list payload fields and binding to world textures.
- Original server customdecal sender and view-global writers; marker104cdd44 producer and outer initialization/teardown.
- Correct old candidate1006a0f0: it lies INSIDE1006a030; do not capture/count it as a new function.
- Existing particle/server backlog remains. REVIEW coverage measures saved static analysis, not complete compiling original sources.
