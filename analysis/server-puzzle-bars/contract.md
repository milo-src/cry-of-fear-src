# CPuzzleBar1..5: переключение планок и проверка завершения

Pass37: ровно десять новых primary, полные saved C и native каждого прочитаны отдельно. Baseline 2231 REVIEW / 6424 pending. Исходная hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это восстановленные контракты поведения, не оригинальные исходники и не runtime/visual verification.

## Маршруты и обозначения

M — original this, V=*(M+4), G=*(10223188); P — первый private object, найденный по classname player; B — первый cof_puzzlebarbutton. Все offsets hex. ENTVARS descriptors: V248=iuser1, V24c=iuser2, V250=iuser3, V1cc=target. V20c — engine edict pointer по native API calls и SDK layout, не сериализованный descriptor. Названия «closed latch» и «spark latch» восстановлены из поведения; исходных полевых имён сверх iuser1/2 нет. Handle P378/37c очищается через EHANDLE assignment; его исходное имя и вся UI-логика не выводятся из этих тел. Он не совпадает с wheelchair handle P390.

[FireTargets](../server-targets/contract.md), [EHANDLE](../server-handles/contract.md), [relative scheduling](../server-queue-b/contract-parent.md), [sequence helper supports](../server-wheelchair-driving/contract.md). Старые hash-pinned contracts/notes не изменены; актуальные десять локальных тел перечислены здесь.

| Класс / export | Factory / vtable | Spawn / Precache (support) | Use +e8 | BarCheck export |
|---|---|---|---|---|
| CPuzzleBar2 / cof_puzzlebar2 |10061c00 /101b6438|10062bf0 /10062ba0|100630a0|10061de0|
| CPuzzleBar3 / cof_puzzlebar3 |10061c60 /101b6680|10062ce0 /10062bb0|10063110|10062090|
| CPuzzleBar4 / cof_puzzlebar4 |10061cc0 /101b68c8|10062dd0 /10062bc0|10063180|10062340|
| CPuzzleBar5 / cof_puzzlebar5 |10061d20 /101b6b10|10062ec0 /10062bd0|100631f0|100625f0|
| CPuzzleBar / cof_puzzlebar |10061d80 /101b6184|10062fb0 /10062be0|10063260|100628a0|

Factories allocate0x368 bytes (872 decimal) when no existing edict.private, install bare class vptr and pev; existing private is returned without RTTI validation. Allocation failure falls through the original write at NULL+4; failed CreateEntity also lacks a safe return. Five class exports are E9 thunks to those factories. RTTI and native vtables prove ownership. BarCheck names are actual decorated exports, while Use labels are recovered from vtable+e8 and ABI. Direct aligned E8/E9 scan found no calls to these ten bodies; data scan finds only the five Use vtable entries. This does not imply dead code: callbacks are address immediates in .text and BarCheck symbols are exported.

## Общий контекст (support, не дополнительные REVIEW)

Каждый Spawn вызывает virtual+30, SetModel(models/props/inomhusd/puzzle_bar.mdl), SetSize((-4,-4,0),(4,4,32)), затем V.solid=0, V.movetype=8, M31c=-1, M224=0, V248=0, V24c=0. При V250!=0 пишет V248=1 ДО sequence «closed»; иначе вызывает «opened», затем freshV248=0. Precache вызывает10116990 с тем же model path; внутренняя реализация precache остаётся отдельной границей. Spawn не вызывает MonsterInit и не устанавливает здесь BarCheck. Это отдельные начальные состояния, не строки переходов «close»/«open».

100c20c0(M,name) вызывает1000e9b0→GetModelPtr→sequence lookup. Signed result>=0: frame=0 если sequence отличается ИЛИ Mfc==0, затем sequence=result, ResetSequenceInfo1000e9e0 и virtual+1c0. У всех пяти конкретных таблиц +1c0=10014b30, ровно RET0: bounding-box effect здесь отсутствует. ResetSequenceInfo обновляет rates/flags через свои helpers, Mfc=flags&1, V.animtime=G.time, V.framerate=1, Mf8=0, Mf4=freshG.time. На отрицательном result AlertMessage(type2,"%s has no sequence named:%f\n",classnamePtr,namePtr) передаёт namePtr одним DWORD к %f; затем sequence=0 без reset frame/info. Исходная ошибка формата сохраняется. Use меняет latches независимо от успеха lookup; здесь нет rollback.

1000e1f0 virtual+8 вызывает virtual+4(delay,0), у этих классов10017110. Normal branch (M14=0,M1c=0, !(V.flags&0x20)) пишет V.nextthink=f32(clock+delay), затем M58/M5c из свежего nextthink. Clock=V.ltime только при movetype7, иначе G.time; Spawn устанавливает8. Alternate branch пишет M58=clock+delay и вызывает10018090,100c4880(M,0) по закреплённому scheduler contract. Поэтому «через1 секунду» означает relative scheduling request, а не гарантированную немедленную или однократную доставку.

Classname helper10118460(previous,name) передаёт literal classname в10118480. Engine FindEntityByString перебирается дальше через edicts с NULL private; engine NULL либо EntOffsetOfPEntity==0 завершает поиск. Первый nonnull private возвращается без проверки RTTI. Каждая из семи lookup в BarCheck начинается с previous=NULL. Это глобальные первые совпадения, не связанная группа по targetname/расстоянию/активатору.

## 0x10061de0 CPuzzleBar2_BarCheck

Проверяет пять первых classname-планок по порядку, гасит их spark latches и при успехе завершает puzzle UI/target path.

Полное тело 10061de0..1006208c,685 bytes. Native __thiscall ECX=M,noargs RET; decorated export ?BarCheck@CPuzzleBar2@@QAEXXZ. Original M сохраняется в EBX только для последующего FireTargets caller. Локальные attachment vectors на stack не инициализируются самим BarCheck; корректное заполнение — граница engine GetAttachment.

Порядок lookup: cof_puzzlebar → cof_puzzlebar2 → cof_puzzlebar3 → cof_puzzlebar4 → cof_puzzlebar5. Для каждого отдельно: NULL result или DWORD found.V248==0 немедленно завершает всё тело. Любое ненулевое V248 считается закрытым. Если found.V24c!=0:1000e7c0(found,0,&origin,&angles) вызывает GetAttachment(found.edict,index0,origin,angles), затем1011a290(&origin), затем fresh found.V24c=0. Angles результат далее не используется. Если latch0, эффекта и записи нет.

1011a290 — sparks, не звук: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin,NULL), WriteByte(TE_SPARKS=9), WriteCoord(origin.x),y,z,MessageEnd. Нет sound call, attenuation/pitch либо поиска материала. Spark latch обнуляется ПОСЛЕ callbacks. Эффекты выполняются сразу на каждом прошедшем элементе: если третья планка открыта, эффекты первых двух уже произошли. Нет предварительной проверки всех пяти, rollback или повторной проверки ранее найденных состояний.

После пяти успешных элементов находит первый classname player; NULL завершает тело. Через100125e0(P.V) получает existing private либо player factory result, затем10017740(result+378,NULL) пишет оба DWORD378/37c=0. Native push0 сохраняется на stack через cdecl resolver, а ECX для assignment — именно result+378; это не нулевой аргумент factory. Затем ищет первый cof_puzzlebarbutton; NULL оставляет выполненное первое очищение handle и завершает тело.

При B!=NULL вызывает10101ff0(B.V.target+G.stringBase,P,originalM,3,+0.0f). Activator=P, caller=original M, не найденная последняя планка и не B. FireTargets может интерпретировать префиксы/aliases и вызвать virtual Use согласно отдельному контракту. Только ПОСЛЕ его возврата fresh B.V248=1. B.V248 перед этим вообще не проверяется: повторный успешный BarCheck может повторно вызвать targets. Сохранённые P/B не перевалидируются после reentrant callbacks; entity deletion/races не исправляются.

Затем10117180(P.V.edict,P.V.edict) возвращает view к тому же edict. Support при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach(id10226618,size-1) с SHORT(-1),BYTE(-1),MessageEnd и пишет resolved P2038=IndexOfEdict(viewEdict), если resolver result!=NULL. Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для NULL первого edict support пытается PEntityOfEntOffset(0), lookup по edict offset0 (world), для side effects, но final SetView всё равно получает исходный NULL; caller здесь не добавляет guard.

Далее MSG_ONE Puzzlebar(id10226594,registered size1), recipient=fresh P.V.edict, BYTE0,MessageEnd. После сообщения100125e0(P.V) вызывается снова,10017740(result+378,NULL) снова очищает оба DWORD. Это два отдельных resolve/clear вокруг button target/view/message, не один общий reset. Ни health/stamina/movement lock, ни следующая проверка/clear callback, ни player HUD consumer в этом теле не реализованы.

Изученные пять Use назначают общий100628a0, а не этот индивидуальный экспорт; полная достижимость данного exported BarCheck через save/restore/динамическое разрешение не доказывается bounded scan.


## 0x10062090 CPuzzleBar3_BarCheck

Проверяет пять первых classname-планок по порядку, гасит их spark latches и при успехе завершает puzzle UI/target path.

Полное тело 10062090..1006233c,685 bytes. Native __thiscall ECX=M,noargs RET; decorated export ?BarCheck@CPuzzleBar3@@QAEXXZ. Original M сохраняется в EBX только для последующего FireTargets caller. Локальные attachment vectors на stack не инициализируются самим BarCheck; корректное заполнение — граница engine GetAttachment.

Порядок lookup: cof_puzzlebar → cof_puzzlebar2 → cof_puzzlebar3 → cof_puzzlebar4 → cof_puzzlebar5. Для каждого отдельно: NULL result или DWORD found.V248==0 немедленно завершает всё тело. Любое ненулевое V248 считается закрытым. Если found.V24c!=0:1000e7c0(found,0,&origin,&angles) вызывает GetAttachment(found.edict,index0,origin,angles), затем1011a290(&origin), затем fresh found.V24c=0. Angles результат далее не используется. Если latch0, эффекта и записи нет.

1011a290 — sparks, не звук: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin,NULL), WriteByte(TE_SPARKS=9), WriteCoord(origin.x),y,z,MessageEnd. Нет sound call, attenuation/pitch либо поиска материала. Spark latch обнуляется ПОСЛЕ callbacks. Эффекты выполняются сразу на каждом прошедшем элементе: если третья планка открыта, эффекты первых двух уже произошли. Нет предварительной проверки всех пяти, rollback или повторной проверки ранее найденных состояний.

После пяти успешных элементов находит первый classname player; NULL завершает тело. Через100125e0(P.V) получает existing private либо player factory result, затем10017740(result+378,NULL) пишет оба DWORD378/37c=0. Native push0 сохраняется на stack через cdecl resolver, а ECX для assignment — именно result+378; это не нулевой аргумент factory. Затем ищет первый cof_puzzlebarbutton; NULL оставляет выполненное первое очищение handle и завершает тело.

При B!=NULL вызывает10101ff0(B.V.target+G.stringBase,P,originalM,3,+0.0f). Activator=P, caller=original M, не найденная последняя планка и не B. FireTargets может интерпретировать префиксы/aliases и вызвать virtual Use согласно отдельному контракту. Только ПОСЛЕ его возврата fresh B.V248=1. B.V248 перед этим вообще не проверяется: повторный успешный BarCheck может повторно вызвать targets. Сохранённые P/B не перевалидируются после reentrant callbacks; entity deletion/races не исправляются.

Затем10117180(P.V.edict,P.V.edict) возвращает view к тому же edict. Support при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach(id10226618,size-1) с SHORT(-1),BYTE(-1),MessageEnd и пишет resolved P2038=IndexOfEdict(viewEdict), если resolver result!=NULL. Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для NULL первого edict support пытается PEntityOfEntOffset(0), lookup по edict offset0 (world), для side effects, но final SetView всё равно получает исходный NULL; caller здесь не добавляет guard.

Далее MSG_ONE Puzzlebar(id10226594,registered size1), recipient=fresh P.V.edict, BYTE0,MessageEnd. После сообщения100125e0(P.V) вызывается снова,10017740(result+378,NULL) снова очищает оба DWORD. Это два отдельных resolve/clear вокруг button target/view/message, не один общий reset. Ни health/stamina/movement lock, ни следующая проверка/clear callback, ни player HUD consumer в этом теле не реализованы.

Изученные пять Use назначают общий100628a0, а не этот индивидуальный экспорт; полная достижимость данного exported BarCheck через save/restore/динамическое разрешение не доказывается bounded scan.


## 0x10062340 CPuzzleBar4_BarCheck

Проверяет пять первых classname-планок по порядку, гасит их spark latches и при успехе завершает puzzle UI/target path.

Полное тело 10062340..100625ec,685 bytes. Native __thiscall ECX=M,noargs RET; decorated export ?BarCheck@CPuzzleBar4@@QAEXXZ. Original M сохраняется в EBX только для последующего FireTargets caller. Локальные attachment vectors на stack не инициализируются самим BarCheck; корректное заполнение — граница engine GetAttachment.

Порядок lookup: cof_puzzlebar → cof_puzzlebar2 → cof_puzzlebar3 → cof_puzzlebar4 → cof_puzzlebar5. Для каждого отдельно: NULL result или DWORD found.V248==0 немедленно завершает всё тело. Любое ненулевое V248 считается закрытым. Если found.V24c!=0:1000e7c0(found,0,&origin,&angles) вызывает GetAttachment(found.edict,index0,origin,angles), затем1011a290(&origin), затем fresh found.V24c=0. Angles результат далее не используется. Если latch0, эффекта и записи нет.

1011a290 — sparks, не звук: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin,NULL), WriteByte(TE_SPARKS=9), WriteCoord(origin.x),y,z,MessageEnd. Нет sound call, attenuation/pitch либо поиска материала. Spark latch обнуляется ПОСЛЕ callbacks. Эффекты выполняются сразу на каждом прошедшем элементе: если третья планка открыта, эффекты первых двух уже произошли. Нет предварительной проверки всех пяти, rollback или повторной проверки ранее найденных состояний.

После пяти успешных элементов находит первый classname player; NULL завершает тело. Через100125e0(P.V) получает existing private либо player factory result, затем10017740(result+378,NULL) пишет оба DWORD378/37c=0. Native push0 сохраняется на stack через cdecl resolver, а ECX для assignment — именно result+378; это не нулевой аргумент factory. Затем ищет первый cof_puzzlebarbutton; NULL оставляет выполненное первое очищение handle и завершает тело.

При B!=NULL вызывает10101ff0(B.V.target+G.stringBase,P,originalM,3,+0.0f). Activator=P, caller=original M, не найденная последняя планка и не B. FireTargets может интерпретировать префиксы/aliases и вызвать virtual Use согласно отдельному контракту. Только ПОСЛЕ его возврата fresh B.V248=1. B.V248 перед этим вообще не проверяется: повторный успешный BarCheck может повторно вызвать targets. Сохранённые P/B не перевалидируются после reentrant callbacks; entity deletion/races не исправляются.

Затем10117180(P.V.edict,P.V.edict) возвращает view к тому же edict. Support при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach(id10226618,size-1) с SHORT(-1),BYTE(-1),MessageEnd и пишет resolved P2038=IndexOfEdict(viewEdict), если resolver result!=NULL. Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для NULL первого edict support пытается PEntityOfEntOffset(0), lookup по edict offset0 (world), для side effects, но final SetView всё равно получает исходный NULL; caller здесь не добавляет guard.

Далее MSG_ONE Puzzlebar(id10226594,registered size1), recipient=fresh P.V.edict, BYTE0,MessageEnd. После сообщения100125e0(P.V) вызывается снова,10017740(result+378,NULL) снова очищает оба DWORD. Это два отдельных resolve/clear вокруг button target/view/message, не один общий reset. Ни health/stamina/movement lock, ни следующая проверка/clear callback, ни player HUD consumer в этом теле не реализованы.

Изученные пять Use назначают общий100628a0, а не этот индивидуальный экспорт; полная достижимость данного exported BarCheck через save/restore/динамическое разрешение не доказывается bounded scan.


## 0x100625f0 CPuzzleBar5_BarCheck

Проверяет пять первых classname-планок по порядку, гасит их spark latches и при успехе завершает puzzle UI/target path.

Полное тело 100625f0..1006289c,685 bytes. Native __thiscall ECX=M,noargs RET; decorated export ?BarCheck@CPuzzleBar5@@QAEXXZ. Original M сохраняется в EBX только для последующего FireTargets caller. Локальные attachment vectors на stack не инициализируются самим BarCheck; корректное заполнение — граница engine GetAttachment.

Порядок lookup: cof_puzzlebar → cof_puzzlebar2 → cof_puzzlebar3 → cof_puzzlebar4 → cof_puzzlebar5. Для каждого отдельно: NULL result или DWORD found.V248==0 немедленно завершает всё тело. Любое ненулевое V248 считается закрытым. Если found.V24c!=0:1000e7c0(found,0,&origin,&angles) вызывает GetAttachment(found.edict,index0,origin,angles), затем1011a290(&origin), затем fresh found.V24c=0. Angles результат далее не используется. Если latch0, эффекта и записи нет.

1011a290 — sparks, не звук: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin,NULL), WriteByte(TE_SPARKS=9), WriteCoord(origin.x),y,z,MessageEnd. Нет sound call, attenuation/pitch либо поиска материала. Spark latch обнуляется ПОСЛЕ callbacks. Эффекты выполняются сразу на каждом прошедшем элементе: если третья планка открыта, эффекты первых двух уже произошли. Нет предварительной проверки всех пяти, rollback или повторной проверки ранее найденных состояний.

После пяти успешных элементов находит первый classname player; NULL завершает тело. Через100125e0(P.V) получает existing private либо player factory result, затем10017740(result+378,NULL) пишет оба DWORD378/37c=0. Native push0 сохраняется на stack через cdecl resolver, а ECX для assignment — именно result+378; это не нулевой аргумент factory. Затем ищет первый cof_puzzlebarbutton; NULL оставляет выполненное первое очищение handle и завершает тело.

При B!=NULL вызывает10101ff0(B.V.target+G.stringBase,P,originalM,3,+0.0f). Activator=P, caller=original M, не найденная последняя планка и не B. FireTargets может интерпретировать префиксы/aliases и вызвать virtual Use согласно отдельному контракту. Только ПОСЛЕ его возврата fresh B.V248=1. B.V248 перед этим вообще не проверяется: повторный успешный BarCheck может повторно вызвать targets. Сохранённые P/B не перевалидируются после reentrant callbacks; entity deletion/races не исправляются.

Затем10117180(P.V.edict,P.V.edict) возвращает view к тому же edict. Support при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach(id10226618,size-1) с SHORT(-1),BYTE(-1),MessageEnd и пишет resolved P2038=IndexOfEdict(viewEdict), если resolver result!=NULL. Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для NULL первого edict support пытается PEntityOfEntOffset(0), lookup по edict offset0 (world), для side effects, но final SetView всё равно получает исходный NULL; caller здесь не добавляет guard.

Далее MSG_ONE Puzzlebar(id10226594,registered size1), recipient=fresh P.V.edict, BYTE0,MessageEnd. После сообщения100125e0(P.V) вызывается снова,10017740(result+378,NULL) снова очищает оба DWORD. Это два отдельных resolve/clear вокруг button target/view/message, не один общий reset. Ни health/stamina/movement lock, ни следующая проверка/clear callback, ни player HUD consumer в этом теле не реализованы.

Изученные пять Use назначают общий100628a0, а не этот индивидуальный экспорт; полная достижимость данного exported BarCheck через save/restore/динамическое разрешение не доказывается bounded scan.


## 0x100628a0 CPuzzleBar_BarCheck

Проверяет пять первых classname-планок по порядку, гасит их spark latches и при успехе завершает puzzle UI/target path.

Полное тело 100628a0..10062b4c,685 bytes. Native __thiscall ECX=M,noargs RET; decorated export ?BarCheck@CPuzzleBar@@QAEXXZ. Original M сохраняется в EBX только для последующего FireTargets caller. Локальные attachment vectors на stack не инициализируются самим BarCheck; корректное заполнение — граница engine GetAttachment.

Порядок lookup: cof_puzzlebar → cof_puzzlebar2 → cof_puzzlebar3 → cof_puzzlebar4 → cof_puzzlebar5. Для каждого отдельно: NULL result или DWORD found.V248==0 немедленно завершает всё тело. Любое ненулевое V248 считается закрытым. Если found.V24c!=0:1000e7c0(found,0,&origin,&angles) вызывает GetAttachment(found.edict,index0,origin,angles), затем1011a290(&origin), затем fresh found.V24c=0. Angles результат далее не используется. Если latch0, эффекта и записи нет.

1011a290 — sparks, не звук: MessageBegin(MSG_PVS=4,SVC_TEMPENTITY=23,origin,NULL), WriteByte(TE_SPARKS=9), WriteCoord(origin.x),y,z,MessageEnd. Нет sound call, attenuation/pitch либо поиска материала. Spark latch обнуляется ПОСЛЕ callbacks. Эффекты выполняются сразу на каждом прошедшем элементе: если третья планка открыта, эффекты первых двух уже произошли. Нет предварительной проверки всех пяти, rollback или повторной проверки ранее найденных состояний.

После пяти успешных элементов находит первый classname player; NULL завершает тело. Через100125e0(P.V) получает existing private либо player factory result, затем10017740(result+378,NULL) пишет оба DWORD378/37c=0. Native push0 сохраняется на stack через cdecl resolver, а ECX для assignment — именно result+378; это не нулевой аргумент factory. Затем ищет первый cof_puzzlebarbutton; NULL оставляет выполненное первое очищение handle и завершает тело.

При B!=NULL вызывает10101ff0(B.V.target+G.stringBase,P,originalM,3,+0.0f). Activator=P, caller=original M, не найденная последняя планка и не B. FireTargets может интерпретировать префиксы/aliases и вызвать virtual Use согласно отдельному контракту. Только ПОСЛЕ его возврата fresh B.V248=1. B.V248 перед этим вообще не проверяется: повторный успешный BarCheck может повторно вызвать targets. Сохранённые P/B не перевалидируются после reentrant callbacks; entity deletion/races не исправляются.

Затем10117180(P.V.edict,P.V.edict) возвращает view к тому же edict. Support при private!=NULL и virtual+d0()!=0 шлёт MSG_ONE ModelAttach(id10226618,size-1) с SHORT(-1),BYTE(-1),MessageEnd и пишет resolved P2038=IndexOfEdict(viewEdict), если resolver result!=NULL. Независимо от этого gate вызывает engine SetView(originalPlayerEdict,viewEdict). Для NULL первого edict support пытается PEntityOfEntOffset(0), lookup по edict offset0 (world), для side effects, но final SetView всё равно получает исходный NULL; caller здесь не добавляет guard.

Далее MSG_ONE Puzzlebar(id10226594,registered size1), recipient=fresh P.V.edict, BYTE0,MessageEnd. После сообщения100125e0(P.V) вызывается снова,10017740(result+378,NULL) снова очищает оба DWORD. Это два отдельных resolve/clear вокруг button target/view/message, не один общий reset. Ни health/stamina/movement lock, ни следующая проверка/clear callback, ни player HUD consumer в этом теле не реализованы.

Все пять Use в изученных таблицах назначают именно этот100628a0 в M78.


## 0x100630a0 CPuzzleBar2_Use

Переключает open/close state и запрашивает BarCheck через1 секунду; все варианты назначают общий callback100628a0.

Native 100630a0..10063105,102 bytes, __thiscall ECX=M, RET16. Owner CPuzzleBar2 доказан factory/RTTI/vtable slot+e8. Четыре stack args Use (activator,caller,useType,value) не читаются. Ghidra void(void) не является корректной полной ABI сигнатурой. Нет ShouldToggle, master, player permission либо solved-state gate.

Первоначально читается DWORD currentV248. Если0: sequence helper100c20c0(M,"close"), затем freshV248=1, затем отдельно freshV24c=1. Иначе:100c20c0(M,"open"), затем freshV248=0; V24c в этой ветке НЕ очищается. Все ненулевые исходные значения выбирают open, не только1. Последующие записи повторно читают M.pev после вызова и между latch stores.

После любой ветки вызывает virtual+8(1.0f), затем пишет M78=100628a0. Это общий CPuzzleBar::BarCheck даже для CPuzzleBar2/3/4/5; индивидуальные exported BarCheck не подставляются. Порядок scheduler-before-callback assignment точен и значим для reentrancy. Повторный Use заново запрашивает задержку и переключает state; нажатия не coalesce здесь по busy flag. Отложенная проверка проверяет текущие состояния, не snapshot момента Use.

Латчи меняются даже если sequence name не найден или engine callbacks поменяли entity. Open сохраняет прежний spark latch; при последующей закрытой проверке этот latch может дать эффект. Нет непосредственного sparks/FireTargets/сообщения здесь: всё отложено в общем BarCheck. Никакой собственной интерполяции, обновления animation frame каждый tick, проверки длительности модели или звука здесь нет; эти подсистемы не объявляются восстановленными данным пакетом.


## 0x10063110 CPuzzleBar3_Use

Переключает open/close state и запрашивает BarCheck через1 секунду; все варианты назначают общий callback100628a0.

Native 10063110..10063175,102 bytes, __thiscall ECX=M, RET16. Owner CPuzzleBar3 доказан factory/RTTI/vtable slot+e8. Четыре stack args Use (activator,caller,useType,value) не читаются. Ghidra void(void) не является корректной полной ABI сигнатурой. Нет ShouldToggle, master, player permission либо solved-state gate.

Первоначально читается DWORD currentV248. Если0: sequence helper100c20c0(M,"close"), затем freshV248=1, затем отдельно freshV24c=1. Иначе:100c20c0(M,"open"), затем freshV248=0; V24c в этой ветке НЕ очищается. Все ненулевые исходные значения выбирают open, не только1. Последующие записи повторно читают M.pev после вызова и между latch stores.

После любой ветки вызывает virtual+8(1.0f), затем пишет M78=100628a0. Это общий CPuzzleBar::BarCheck даже для CPuzzleBar2/3/4/5; индивидуальные exported BarCheck не подставляются. Порядок scheduler-before-callback assignment точен и значим для reentrancy. Повторный Use заново запрашивает задержку и переключает state; нажатия не coalesce здесь по busy flag. Отложенная проверка проверяет текущие состояния, не snapshot момента Use.

Латчи меняются даже если sequence name не найден или engine callbacks поменяли entity. Open сохраняет прежний spark latch; при последующей закрытой проверке этот latch может дать эффект. Нет непосредственного sparks/FireTargets/сообщения здесь: всё отложено в общем BarCheck. Никакой собственной интерполяции, обновления animation frame каждый tick, проверки длительности модели или звука здесь нет; эти подсистемы не объявляются восстановленными данным пакетом.


## 0x10063180 CPuzzleBar4_Use

Переключает open/close state и запрашивает BarCheck через1 секунду; все варианты назначают общий callback100628a0.

Native 10063180..100631e5,102 bytes, __thiscall ECX=M, RET16. Owner CPuzzleBar4 доказан factory/RTTI/vtable slot+e8. Четыре stack args Use (activator,caller,useType,value) не читаются. Ghidra void(void) не является корректной полной ABI сигнатурой. Нет ShouldToggle, master, player permission либо solved-state gate.

Первоначально читается DWORD currentV248. Если0: sequence helper100c20c0(M,"close"), затем freshV248=1, затем отдельно freshV24c=1. Иначе:100c20c0(M,"open"), затем freshV248=0; V24c в этой ветке НЕ очищается. Все ненулевые исходные значения выбирают open, не только1. Последующие записи повторно читают M.pev после вызова и между latch stores.

После любой ветки вызывает virtual+8(1.0f), затем пишет M78=100628a0. Это общий CPuzzleBar::BarCheck даже для CPuzzleBar2/3/4/5; индивидуальные exported BarCheck не подставляются. Порядок scheduler-before-callback assignment точен и значим для reentrancy. Повторный Use заново запрашивает задержку и переключает state; нажатия не coalesce здесь по busy flag. Отложенная проверка проверяет текущие состояния, не snapshot момента Use.

Латчи меняются даже если sequence name не найден или engine callbacks поменяли entity. Open сохраняет прежний spark latch; при последующей закрытой проверке этот latch может дать эффект. Нет непосредственного sparks/FireTargets/сообщения здесь: всё отложено в общем BarCheck. Никакой собственной интерполяции, обновления animation frame каждый tick, проверки длительности модели или звука здесь нет; эти подсистемы не объявляются восстановленными данным пакетом.


## 0x100631f0 CPuzzleBar5_Use

Переключает open/close state и запрашивает BarCheck через1 секунду; все варианты назначают общий callback100628a0.

Native 100631f0..10063255,102 bytes, __thiscall ECX=M, RET16. Owner CPuzzleBar5 доказан factory/RTTI/vtable slot+e8. Четыре stack args Use (activator,caller,useType,value) не читаются. Ghidra void(void) не является корректной полной ABI сигнатурой. Нет ShouldToggle, master, player permission либо solved-state gate.

Первоначально читается DWORD currentV248. Если0: sequence helper100c20c0(M,"close"), затем freshV248=1, затем отдельно freshV24c=1. Иначе:100c20c0(M,"open"), затем freshV248=0; V24c в этой ветке НЕ очищается. Все ненулевые исходные значения выбирают open, не только1. Последующие записи повторно читают M.pev после вызова и между latch stores.

После любой ветки вызывает virtual+8(1.0f), затем пишет M78=100628a0. Это общий CPuzzleBar::BarCheck даже для CPuzzleBar2/3/4/5; индивидуальные exported BarCheck не подставляются. Порядок scheduler-before-callback assignment точен и значим для reentrancy. Повторный Use заново запрашивает задержку и переключает state; нажатия не coalesce здесь по busy flag. Отложенная проверка проверяет текущие состояния, не snapshot момента Use.

Латчи меняются даже если sequence name не найден или engine callbacks поменяли entity. Open сохраняет прежний spark latch; при последующей закрытой проверке этот latch может дать эффект. Нет непосредственного sparks/FireTargets/сообщения здесь: всё отложено в общем BarCheck. Никакой собственной интерполяции, обновления animation frame каждый tick, проверки длительности модели или звука здесь нет; эти подсистемы не объявляются восстановленными данным пакетом.


## 0x10063260 CPuzzleBar_Use

Переключает open/close state и запрашивает BarCheck через1 секунду; все варианты назначают общий callback100628a0.

Native 10063260..100632c5,102 bytes, __thiscall ECX=M, RET16. Owner CPuzzleBar доказан factory/RTTI/vtable slot+e8. Четыре stack args Use (activator,caller,useType,value) не читаются. Ghidra void(void) не является корректной полной ABI сигнатурой. Нет ShouldToggle, master, player permission либо solved-state gate.

Первоначально читается DWORD currentV248. Если0: sequence helper100c20c0(M,"close"), затем freshV248=1, затем отдельно freshV24c=1. Иначе:100c20c0(M,"open"), затем freshV248=0; V24c в этой ветке НЕ очищается. Все ненулевые исходные значения выбирают open, не только1. Последующие записи повторно читают M.pev после вызова и между latch stores.

После любой ветки вызывает virtual+8(1.0f), затем пишет M78=100628a0. Это общий CPuzzleBar::BarCheck даже для CPuzzleBar2/3/4/5; индивидуальные exported BarCheck не подставляются. Порядок scheduler-before-callback assignment точен и значим для reentrancy. Повторный Use заново запрашивает задержку и переключает state; нажатия не coalesce здесь по busy flag. Отложенная проверка проверяет текущие состояния, не snapshot момента Use.

Латчи меняются даже если sequence name не найден или engine callbacks поменяли entity. Open сохраняет прежний spark latch; при последующей закрытой проверке этот latch может дать эффект. Нет непосредственного sparks/FireTargets/сообщения здесь: всё отложено в общем BarCheck. Никакой собственной интерполяции, обновления animation frame каждый tick, проверки длительности модели или звука здесь нет; эти подсистемы не объявляются восстановленными данным пакетом.

## Проверки и открытые границы

capture.py сохраняет все полные primary и перечисленные support C/native, RTTI, export bindings, field descriptors, API binding, literals, ограниченные native/data/lexical references. Два registration block внутри100e5fc0 прочитаны отдельно; вся LinkUserMessages не получает новый REVIEW. verify.py независимо сопоставляет bytes с PE через struct и проверяет каждое тело/ABI, порядок семи classname lookup, callback target, five-vtable ownership, spark/view/wire и согласованность карточек. Replay сохраняет initial pending evidence после интеграции.

Ровно эти10 тел закрыты; CPuzzleBarButton10063590 и другие callers, map entity configuration, клиент Puzzlebar consumer и соответствие ресурсов/анимаций всей головоломки остаются отдельными задачами. Даже пять начальных Spawn здесь support-only: не увеличивают REVIEW. Никаких изменений игры, ресурсов или старых hash-pinned документов.
