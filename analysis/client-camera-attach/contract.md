# AttachCam: серверная привязка и клиентское состояние камеры

Два новых клиентских тела получены REA/Ghidra12.1.4 из оригинального client.dll SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`, затем полностью проверены по native disassembly. Сохранены portable REA Evidence, две C-копии с LF normalization и capture metadata. Семь C / восемь ASM включают support readers и один bounded hook block. DLL не загружалась как исполняемый target; игра не запускалась. Подключённому REA не хватало GHIDRA_INSTALL_DIR, поэтому использован уже установленный локальный static helper tools/rea_ghidra.py; настройки приложения не менялись.

Все addresses/offsets ниже hex; значения float и размеры payload decimal. Связи: [серверные ladder/MDL камеры](../server-camera-cutscene/contract.md), [MDL controller lifecycle](../server-cutscene-lifecycle/contract.md), [существующий camera_model](../server-entity-lifecycle/contract.md), [base animation events](../server-monster-events/contract.md). Здесь не восстанавливается окончательная view matrix, расположение камеры или визуальное сглаживание.

## 0x1006e4b0 — MsgFunc_AttachCam_Forward

Client message hook cdecl(name,size,buffer), plain RET; добавляет fixed pointer1018a0c0 первым argument и вызывает cdecl1006f890(pointer,name,size,buffer). Возвращает EAX helper без изменения, то есть1 при его обычном завершении. Ghidra описывает wrapper как void, но native не стирает возвращённое значение.

Native hook в1006cf00:1006d2bc PUSH1006e4b0,1006d2c1 PUSH literal1014e9f0="AttachCam",1006d2c6 CALL[101b2650]. Callback соответствует engine pfnHookUserMsg, slot18 decimal от client table101b2608. Initialize1001d5a0 копирует в эту таблицу101 DWORD исходного API; bounded native связывает адрес таблицы с аргументом движка. Это подтверждает связь имени сообщения с данным entry, а не только совпадение C-callers. Wrapper не проверяет name/size/buffer, не парсит данные и не использует ECX как receiver; все четыре arguments helper находятся на stack.

## 0x1006f890 — Client_AttachCam_DecodeAndResetTransition

Принимает camera index, сохраняет первый byte параметров, сбрасывает transition globals и устанавливает либо очищает borrowed client entity pointer. Cdecl(context,name,size,buffer), plain RET/EAX1 во всех обычных ветвях. Первые context/name arguments не читаются. Нет проверки parser bad-read, отсутствующей entity, повторной привязки или lifetime; глобальные поля не являются доказанными C++ member names.

Начинает10080850(buffer,size): reader buffer105440b4, size105440b8, cursor105440bc=0, bad105440c0=0. Затем строго: ReadSignedShortLE10080a10→saved signed index; ReadUnsignedByte100808b0→DWORD10542bc4; второй ReadUnsignedByte→DWORD10542bc8; три ReadLongLE100809b0. Первый/второй long конвертируются signed int32→float32 в105431b4/b8 через CVTDQ2PS; третий long только потребляется, результат игнорируется. До этих чтений нет length guard в caller.

Сразу после чтения **перезаписывает**10542bc8=1, vector105431b4..bc=runtime vector105595cc..d4. Поэтому второй byte и все три long не определяют итоговые mode/vector, но чтения двигают общий cursor либо устанавливают bad. Далее float10542bcc=2.0,10542bd4=2.0,10542bd0=8.5; BYTE10542bb3=0 и BYTE10559514=0. Эти записи выполняются и при attach, и при detach, и при malformed/short input. Runtime source vectors не заменяются предположенными нулями/координатами.

При saved signed index<=0: если прежний DWORD10542bc0!=0, ставит10542bc8=2, vector105431b4..bc=10550324..2c, float10542bcc=2.5. Остальные общие значения2.0/8.5 и reset bytes сохраняются. Затем независимо от прежнего pointer10542bc0=0, EAX1. Это снятие клиентского указателя, не удаление server entity и не доказательство завершённой интерполяции. Повторный detach при pointer0 оставляет общий mode1 и source105595cc, а не повторяет mode2 transition.

При index>0 вызывает engine[101b26dc](index)=GetEntityByIndex, записывает возвращённый pointer в10542bc0 без NULL guard. Перечитывает source vector105595cc..d4 и копирует в105431cc..d4; затем engine[101b2690](&105431c0)=GetViewAngles заполняет три float105431c0..c8. Это получение текущих углов, не SetViewAngles и не готовое положение model attachment. Даже при GetEntityByIndexNULL эти действия исполняются и функция возвращает1; отдельного success test нет. Индекс уже signed16, поэтому wire значения8000..ffff попадают в detach, а не в поиск entity.

Reader bounds: unsigned-byte и short имеют общий cursor/size/bad; недостаток данных возвращает−1 без продвижения. ReadLong100809b0 проверяет signed(cursor+4)<=size после32-bit LEA, при успехе сначала cursor+=4, затем собирает four unsigned bytes little-endian в32-bit EAX; при failure bad=1, EAX−1, cursor неизменен. Caller воспринимает EAX long как signed при преобразовании float. Null buffer, отрицательные/переполненные sizes/cursor и указатели не валидируются дополнительными guards; это описание native проверки, не гарантия безопасного parser для произвольных данных.

## Связь с коротким серверным сообщением

Native серверные Use100a43a0/100a4670 из pass157 посылают AttachCam: SHORT entityIndex,BYTE0, то есть3 bytes. Completion1009f4a0 посылает SHORT0,BYTE0. Native registry1022664c регистрирует variable-sized AttachCam; клиентская длина чтений2+1+1+4+4+4=16 bytes не является требованием, проверенным caller перед обработкой.

Из проверенных reader ветвей для payload ровно3 bytes следует: первый short и byte читаются, cursor=3 и10542bc4=0. Второй byte и все три long возвращают−1 без продвижения и выставляют bad=1. Их итоговые mode/vector затем перезаписываются, а index/первый byte сохраняются. Обработчик всё равно выполняет attach/detach и возвращает1. Следующий BeginRead сбросит bad. Это статический вывод из обеих DLL, не runtime capture; нельзя «исправить» формат до16 bytes или отвергать3-byte message при точном восстановлении без отдельного решения пользователя.

Дополнительные входные bytes читаются указанным порядком, но не используются для итоговых перезаписанных полей; лишние bytes после16 игнорируются этим телом. При truncated short возвращённый−1 приводит к detach. При наличии только2 bytes index ещё может быть положительным, первый byte становится−1 и сохраняется в10542bc4; caller не превращает это в отказ. Политика consumers10542bc4 и завершение transition должны быть разобраны отдельно.

## Camera_model и оставшиеся связи

Повторная сверка прежнего server-entity-lifecycle показывает: CAnimatedCameraModel vtable101a9e04 уже имеет разобранные Spawn/Precache/KeyValue/Save/Restore/ModelCameraUse/StartNextAnimation. Slot11c указывает на общий100bf310 CBaseMonster_HandleAnimationEvent. Поэтому дублирующий разбор этих тел не добавляется в счётчик. Собственный StartNextAnimation не возвращает view игроку; серверный MDL controller и другие callers владеют отдельными участками lifecycle.

Открыты native readers/writers transition globals10542bc0/c4/c8/cc/d0/d4,105431b4..d4,105595cc и10550324; refdef/view calculations, attachment selection и точная CameraZoom/SetFOV связь. Старый CameraZoom REVIEW не уточнялся этим пакетом. Отдельно нужны engine client entity lifetime, model events конкретных ladder/death assets, other server pDeathScene owners/reset и save-load roundtrip. Два новых файла расширяют исходный сохранённый корпус: это не уменьшение старой очереди на два файла.

Replay сохранённого статического пакета: `python analysis/client-camera-attach/capture.py`, `write_notes.py`, `verify.py`. Повторный запуск Ghidra не нужен: portable Evidence и normalized C закреплены хешами, native bytes проверяются по оригинальной DLL.
