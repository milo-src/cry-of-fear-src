# Boat exit/hide marker entities — pass205

Шесть новых полных native bodies: две фабрики, два Spawn, два 5-byte export thunks. Это шесть адресов/шесть C-файлов, но не шесть сложных независимых алгоритмов: Ghidra C для exports разворачивает factory, а ASM содержит только JMP. Проверены два support bodies10119fe0 и1000db80. Source hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Анализ статический, без игры, сборки и изменения ресурсов; имена candidate, кроме PE exports/RTTI/native descriptor strings.

M — private object, V=*(M+4), E=*(V+20c). Поля и constants hex. Заводские объекты имеют размерdc, а не размер11c класса CBoat. RTTI подтверждает два разных класса, хотя их Spawn структурно одинаков.

## 0x10021b80 — CBoatExitSpot_Factory

cdecl(entvars*) возвращает в EAX существующий private object либо выделяет0xdc байт с vptr101aa860 и M.pev=аргумент. RTTI .?AVCBoatExitSpot@@,COL101f9464,type1021cb64. Это pointer result, не void из декомпиляции.

Если входной V==NULL, engine CreateEntity10222f9c возвращает edict; при ненулевом EAX V=edict+80. Далее без дополнительной проверки читает V+20c. При E!=NULL и E.private7c!=NULL возвращает этот pointer без проверки RTTI и без перезаписи vptr/pev. Иначе вызывает AllocEntPrivateData10223044(E,0xdc), затем при успехе записывает только vptr и pev. Остальные поля здесь явно не инициализируются, Spawn не вызывается.

CreateEntity==NULL оставляет V==0, последующий read[20c] — некорректный адрес. AllocEntPrivateData==NULL ведёт к XOR EAX,EAX и store[EAX+4]=V, а не безопасному NULL return. Это точные локальные ветви машинного кода, не исправленная безопасная фабрика. Псевдокод iRam00000004 не означает обязательную запись по адресу4 при обычном reuse: native JNE21bd9 сразу идёт в epilogue с прежним EAX.

## 0x10021be0 — CBoatHideSpot_Factory

Та же cdecl factory схема для RTTI .?AVCBoatHideSpot@@, но новый объект получает vptr101aa740 (COL101f9414,type1021cb48). Allocation0xdc; существующий E.private возвращается без проверки класса и без вызова Spawn.

Вход V==NULL→CreateEntity→при успехе+80; E=V.edict20c; reuse E.private7c если ненулевой. Иначе allocator(E,dc),успех→vptr/pev stores. Поведение failed CreateEntity и failed allocator аналогично ExitSpot: нет безопасного отказа, возможны read20c/store4. Эта функция не создаёт лодку, не привязывает игрока, не выбирает место высадки и не переносит объект в координаты другой entity; эти действия происходят в уже разобранных boat consumers.

## 0x10023290 — CBoatExitSpot_Spawn

thiscall Spawn для ExitSpot через vtable+2c. Сначала helper SetOrigin10119fe0(M,&V.origin8), затем solid=0(SOLID_NOT),effects=0x80(EF_NODRAW), затем копирует общий runtime vector10222f34..3c в V.v_angle74..7c. Обычный RET; ничего не планирует.

Native PUSH в23299/2329a сохраняет потерянные C-аргументы origin helper. У исходного ExitSpot vtable+d0=1000db80 (XOR EAX,EAX;RET), поэтому при обычном объекте не выполняется условная запись helper в object618..620; выполняется engine SetOrigin10222fb8(E,origin). Это важно для размера allocationdc. Если factory reuse вернул чужой тип, исходный код его не валидирует; типичный RTTI путь не надо распространять на произвольный подменённый vptr.

Effects записывается целиком128, а не OR с прежними флагами. V.v_angle и V.angles50 — разные поля: углы самой точки высадки не обнуляются этим кодом. В shared vector PE-backed bytes отсутствуют: он лежит в zero-fill части .data, поэтому начальное значение загрузчика0, но runtime constancy не доказана. Контракт сохраняет COPY shared-vector, а не объявляет безусловную запись вечного vec3(0).

В теле нет SetModel/Precache/SetSize, собственного Think/Use/Touch, изменения movetype, message/iuser1..4 или V.angles. По одному solid0 нельзя заключать о всех возможных коллизиях engine; доказаны именно store и EF_NODRAW. Map values origin/angles/message/iuser остаются доступны потребителям. Не заявляется проверка поведения marker rendering в игре.

## 0x100232e0 — CBoatHideSpot_Spawn

thiscall Spawn для HideSpot через vtable+2c: SetOrigin(M,&V.origin),solid0,effects128,copy shared vector в V.v_angle. Native тело совпадает по операциям с ExitSpot Spawn; единственная разница байтов — относительный displacement CALL общего origin helper.

Для собственного HideSpot vtable+d0 также указывает на zero-return1000db80, поэтому helper не копирует origin в object618/620. V.angles,origin,iuser/message здесь не заменяются координатами лодки. Никакой выбор игрока или телепортация в этом Spawn не выполняются: Embark10022980 отдельно находит первый classname boat_hide_spot, после сетевого Boat message использует его origin для SetOrigin игрока. При отсутствии hide spot ранее разобранный caller продолжает прочие действия; этот Spawn не компенсирует missing marker.

Shared vector не считается immutable constant; effects assignment не OR. Нет локальных physics bounds, модельной геометрии, таймеров или callbacks. Размерdc и базовые Save/Restore slots не доказывают отсутствие engine/map state, только отсутствие custom state в этих рассматриваемых телах.

## 0x100235f0 — boat_exit_ExportThunk

PE export boat_exit,ordinal393,entry100235f0. Пять байтов E9 8b e5 ff ff: tail JMP10021b80. Исходный stack cdecl argument сохраняется, EAX фабрики возвращается напрямую caller; собственного Spawn или второго allocation нет.

Декомпилятор показал развёрнутое тело CBoatExitSpot factory; это не отдельный implementation. Связь целиком: export→factory→vptr101aa860→slot2c10023290. Реальное engine/map dispatch, порядок keyvalue parsing и вызов Spawn находятся за границей данного thunk. Нельзя автоматически добавить вызов Spawn в export при реконструкции.

## 0x10023600 — boat_hide_spot_ExportThunk

PE export boat_hide_spot,ordinal394,entry10023600. Пять байтов E9 db e5 ff ff: tail JMP10021be0, forwarding исходного cdecl stack и pointer result без дополнительной логики.

Связь export→factory→vptr101aa740→Spawn100232e0 подтверждается export table, machine branch и RTTI slots. Повтор C в Ghidra не означает повторного исполнения фабрики. Сам thunk не выполняет classname search, не отправляет Boat message и не переносит игрока.

# Связи с разобранными consumers

server-boat-boarding: RequestExit10022b20 ищет все boat_exit в sphere radius300 и оставляет последний найденный B110; Disembark10022750 использует exit.origin для игрока и exit.angles через player helper, а signed iuser1/2/3 конвертирует в float координаты лодки, iuser4 — её yaw. Поэтому сохранение V.angles и iuser при marker Spawn существенно для оригинального поведения. Это ранее разобранные consumers, не новые REVIEW.

server-boat-motion: BoatThink10021c40 проверяет boat_exit для подсказки, читает message, B114 хранит последний показанный marker отдельно от выбранного B110. Spawn не стирает message. Embark использует первый boat_hide_spot; marker entities сами не управляют временем посадки/высадки.

Обе vtable: +4=10017110,+8=1000e1f0,+30=1000df90,+38=10018000,+3c=10017f30,+d0=1000db80. Сохранены как связи без нового утверждения о полном поведении этих не перечитанных здесь inherited методов. Entvars descriptors подтверждают origin8,angles50,v_angle74,solid10c,effects118,message1d8,iuser1248/iuser224c/iuser3250/iuser4254.

# Проверка и остаток

capture.py фиксирует8 C/8 ASM,PE exports393/394,2 RTTI и14 slots,10 native descriptors,а также section metadata shared vector с явным runtime_constancy_proved=false. verify.py проверяет байты независимым PE mapper, ветвления, ABI, симметрию тел и export relation. Проверки доказывают воспроизводимость и выбранные native invariants, не runtime эквивалентность.

Далее client Boat/Ripple handlers,client command producers,входящие ссылки/владелец100230d0,модельные animation events и runtime save/load. Полный map keyvalue path и engine-level entity lifecycle этим пакетом не закрыты. Новые6 REVIEW не заменяют прошлые карточки и не являются готовыми исходниками игры.
