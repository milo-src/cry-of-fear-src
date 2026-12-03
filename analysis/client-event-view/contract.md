# Client event view: origin выстрела, вспышка, tracer и finishladder

PASS244: пять полных C/ASM тел client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360, REA/Ghidra12.1.4. Дополнительно native callback1006e2e0 и его регистрация разобраны по exact bytes; Ghidra не распознал этот адрес как процедуру. Сохранены оба исходных отказа и verification queries_succeeded=false; остальные десять запросов (5 C+5 info) успешны и проверены по отдельности. Callback не заменён выдуманным provider C и не прибавлен к REVIEW/file count. Ни DLL, ни игра не запускались. Addresses/offsets hex; игровые числа decimal.

## 0x1004e250 — Event_GetGunPosition_ObserverAware

Возвращает через pos* исходную точку оружейного эффекта: origin плюс выбранный view offset. Cdecl(event_args_t* args,float* pos,float* origin), plain RET; EAX сохраняет pos pointer, хотя исходный return type не устанавливается по этому артефакту. Тело [1004e250,1004e30e),190 bytes. Нет trace, назначения aim direction, поиска attachment или изменения state игрока.

Начальное view_ofs=(0,0,28), idx=args.entindex(+4).1004e370(idx) из [shell packet](../client-event-shell/contract.md) проверяет signed диапазон1..GetMaxClients. False сразу ведёт к origin+(0,0,28); ducking и local predicate не читаются. True вызывает1004e310(idx). Если helper вернул0 — fallback, проверка args.ducking(+2c). Если helper nonzero, native ЗАНОВО читает global mode105593b8:4→fallback;0→engine viewheight; другое nonzero→читает spec_pip pointer1018e998/value+c. Только ordered equality float2.0→fallback; NaN/другие значения→engine viewheight. Эта повторная проверка не заменяется кешированным состоянием до helper/engine callbacks.

Engine path вызывает pEventAPI101b2758+18 EV_LocalPlayerViewheight(&local vec3), позволяя изменить все три float. Не проверяет args.ducking. Fallback: ducking==1 выбирает z12.0 из1013f534; любые другие int значения сохраняют28. Для z12 native загружает XMM1 и прыгает сразу1004e2c8, не перезаписывая local stack z28; отличие не видно обычному caller, но важно для точной проверки control flow. Nonplayer никогда не получает12, даже при ducking1.

После выбора offsets выполняет три MUL-free ADDSS: pos.x=origin.x+view.x, затем y, затем z. Native stores1004e2d9/2e7/2f5; исходные компоненты читаются непосредственно перед соответствующим сложением. In-place pos==origin поддерживается этим порядком для доступных vec3; произвольное частичное перекрытие не гарантируется. Все действия float32 с действующим MXCSR, не точная вещественная арифметика. Нет clamp, distance/range, scale или frametime.

Существенное отличие от1004e050 GetDefaultShellInfo: при совпадающем first-person spectator target функция гильзы берёт engine local viewheight, а эта функция специально выбирает28/12 по event.ducking. Нельзя объединить их в один безусловный helper. Код близок к SDK EV_GetGunPosition, но contract подтверждён целиком native, включая NaN и повторное чтение mode после EV_IsLocal.

## 0x1004dfe0 — Event_CreateTracer_EngineTailcall

Прозрачная cdecl(start*,end*) обёртка R_TracerEffect. Полное тело [1004dfe0,1004dff1),17 bytes. PUSH/MOV/POP EBP сохраняют frame caller; загружает pEfxAPI101b2754 и slot+ac, затем JMP EAX. SDK32+ac соответствует R_TracerEffect(float*,float*). Stack arguments и return address не переставляет; engine callback возвращается прямо вызывающему коду.

Ghidra предупреждает о jumptable/indirect call и печатает void(void). Здесь native плюс API layout доказывают tail dispatch и два унаследованных stack parameters, а не switch/jumptable. Обёртка не создаёт beam geometry сама, не трассирует мир, не меняет endpoints, цвет/длительность/частоту tracer. NULL API/slot не проверяет. Поведение движка и видимый tracer требуют отдельного разбора.

## 0x1004e390 — Event_SetViewModelMuzzleFlashFlag

Вызывает1004e3c0 GetViewModel; при non-NULL выполняет ровно DWORD(entity+2ec) |=2. Полное тело [1004e390,1004e3a1),17 bytes; no arguments, plain RET. SDK32 cl_entity.curstate2b0 +entity_state.effects3c=2ec; constant2 соответствует EF_MUZZLEFLASH. Остальные bits сохраняются, повторный вызов идемпотентен по этому полю.

NULL result немедленно возвращает без записи. Native EAX остаётся исходным entity pointer либо0; не интерпретировать его как отдельный bool success. Нет entity type/model validity guards. Функция не создаёт dynamic light,flash model,не выбирает attachment и не очищает flag: это работа последующих renderer/engine consumers. SDK comment «single frame ELIGHT on entity attachment0» сам по себе не доказывает implementation оригинального движка. Не смешивать с отдельной очередью events/muzzleflash.sc из [studio weapon packet](../client-studio-weapon/contract.md).

## 0x1004e3b0 — Event_GetEntityByIndex_EngineTailcall

cdecl(int idx)→GetEntityByIndex tail jump. Тело [1004e3b0,1004e3ba),10 bytes: сохраняет/восстанавливает EBP и JMP DWORD[101b26dc]. SDK engine table101b2608 связывает slot с GetEntityByIndex. Stack index передаётся без проверки диапазона, преобразования idx−1 или повторного поиска. Результат entity pointer/NULL целиком определяет engine callback.

Decompiled void(void) и предупреждение о jumptable здесь не отражают native forwarding ABI. Нет собственных stores,allocations,lifetime ownership,refcount или side effects над entity. Отдельная проверка1004e370 никак не встроена в эту обёртку. Это полезный именованный маршрут к API, а не восстановление внутренней таблицы сущностей движка.

## 0x1004e3c0 — Event_GetViewModel_EngineTailcall

No-argument engine GetViewModel tail jump, весь native body [1004e3c0,1004e3c6) — один JMP DWORD[101b26d8]. Engine table101b2608 и SDK32 подтверждают GetViewModel, не GetLocalPlayer (тот по101b26d4). Возвращает указатель модели в руках/NULL так, как вернёт движок, без разыменования или проверки.

Ghidra void wrapper/indirect jump warning не являются доказательством потерянной реализации: вся обёртка действительно состоит из одного косвенного перехода.1004e390 является доказанным прямым consumer и проверяет NULL перед effects|=2. Остальные engine policy, выбор viewmodel для dual-wield/observer, ownership и очистка effects остаются за границей этого тела.

# Native support: finishladder1006e2e0

Регистрация1006d3f2 PUSH1006e2e0,1006d3f7 PUSH literal1014ead4="finishladder",1006d3fc CALL[101b264c]=pfnAddCommand. Полный callback [1006e2e0,1006e2eb): MOV DWORD[10542bc0],0;RET. Всего11 bytes. Ни аргументы команды, ни ECX не читаются. Никакого EnableControl, уничтожения entity, teleport, change angles/FOV, сброса movement flags или transition timers в callback нет. EAX не задаётся, return value не обещается.

Указатель10542bc0 — borrowed camera entity из уже разобранного [AttachCam1006f890](../client-camera-attach/contract.md). В отличие от AttachCam detach callback finishladder не проверяет старый pointer и не выставляет mode2/таймер2.5/переходные векторы. Очищает pointer даже если0; освобождения памяти нет. Старое общее описание «снимает camera/input state» уточняется именно до этой единственной native store, без переписывания hash-pinned исторических отчётов.

Серверная связь уже есть в [ladders](../movement/ladders.md) и pinned ladder-think.asm1004ed40: завершение ladder unfreezes игрока, убирает camera,посылает AttachCam(0,0),затем команду finishladder\n; расположение endpoint и CameraZoom выполняются отдельно на сервере. Этот пакет не объявляет новый серверный REVIEW и не переносит эти действия в клиентский callback. Команда и AttachCam имеют разное поведение при отдельном вызове и разный transport; порядок доставки в runtime отдельно не измерялся.

# Очередь после PASS244

Закрыт gun-position1004e250 из PASS243 и известный reset callback finishladder по native evidence. Остальные writes/reset10542bc0 (включая инициализацию), borrowed entity lifetime,transition consumers и runtime timing остаются открытыми. Для1006e2e0 нет provider C entry — ограничение индекса Ghidra сохранено явно; повторный unchanged запрос не делался и count не увеличен.

Следующие связанные задачи: engine R_TempModel allocation/update/collision/sound,consumer EF_MUZZLEFLASH, weapon-specific event dispatch/tracer frequency и прочая server очередь. API wrappers не считаются разобранной внутренней реализацией engine. Пять новых C расширяют сохранённый корпус; прежние4959 pending не уменьшаются.

Replay: python analysis/client-event-view/capture.py, write_notes.py, verify.py. Проверки включают exact PE bytes, полный успешный REA subset и сохранённые отказы, API/layout, branch decoding, bounded native execution model для gun-position с подставленными external callbacks и граничными режимами. Это статическая проверка описанных тел; не запуск DLL, не runtime equivalence игры.
