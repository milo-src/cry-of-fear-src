# Статуи: фабрики, экспортные входы, Precache и ObjectCaps

Pass 43: 18 новых адресов после 2368 REVIEW / 6287 pending. Это пять фабрик, пять коротких экспортных переходов, четыре Precache и четыре ObjectCaps. Полные saved C и native прочитаны отдельно для каждого адреса. Оригинальный server hl.dll: SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра и DLL не запускались; runtime parity не заявлена.

Навигация: [Use и интерфейс](../server-statue-use/contract.md), [направления и комбинация](../server-statue-directions/contract.md), [Spawn, startpos, Save/Restore и completion Use](../server-statue-lifecycle/contract.md). Эти прежние документы сохранены побайтно. Текущий пакет закрывает перечисленные входы, а не все карты, модели или движок.

Адреса и смещения записаны в hex, прочие числа — decimal, если явно не указан префикс 0x. M — объект; V — entvars; E — edict. Native использует V+0x20c для E, E+0x7c для private data и E+0x80 для entvars. Это соответствует закреплённому 32-bit SDK layout, а не размеру host pointer на машине анализа.

| Класс | Factory | Export thunk | vptr | Precache | ObjectCaps |
|---|---|---|---|---|---|
| CStatueEagle | 10073e50 | 10075aa0 | 101ba3d8 | 10075030 | 10074ff0 |
| CStatueHorse | 10073eb0 | 10075ab0 | 101ba620 | 10075050 | 10075000 |
| CStatueLion | 10073f10 | 10075ac0 | 101ba4fc | 10075070 | 10075010 |
| CStatueOwl | 10073f70 | 10075ad0 | 101ba2b4 | 10075090 | 10075020 |
| CStatuePuzzleComplete | 10073fd0 | 10075ae0 | 101ba744 | inherited 1000df90 | inherited 1000df20 |

## Supporting границы

GiveFnptrsToDll 100b4aa0 копирует 144 DWORD в engine table 10222f48, затем сохраняет globalvars pointer в 10223188; RET 8. Сопоставление header и native подтверждает CreateEntity: slot 21 / 10222f9c; PvAllocEntPrivateData: slot 63 / 10223044; PrecacheModel: slot 0 / 10222f48; PrecacheSound: slot 1 / 10222f4c; LoadFileForMe: slot 95 / 102230c4; FreeFile: slot 96 / 102230c8; AlertMessage: slot 61 / 1022303c. Реализация engine callbacks здесь не восстановлена и не исполнялась.

Model helper 10116990 — cdecl с одним path pointer. NULL или пустая строка вызывает AlertMessage(1,"Warning: modelname not specified\n") и возвращает 0. Начальный '*' также возвращает 0 без загрузки. Иначе LoadFileForMe(path,NULL); при NULL result возврат 0, при успехе FreeFile(buffer), затем PrecacheModel(path), полный EAX возвращается. Отсутствие модели не вызывает локального fatal/early return у вызывающего Precache. Sound helper 10116a30 восстанавливает свой EBP и делает JMP [10222f4c]; исходный stack argument сохраняется, полного дополнительного вызова/возврата здесь нет. Его Ghidra warning о jumptable не означает switch.

Четыре Spawn 10075530 / 10075660 / 10075790 / 100758c0 сохранены как full supports: первым вызовом dispatch через virtual +0x30 они достигают соответствующего Precache, затем продолжают SetModel и настройку entity без проверки EAX Precache. Полный Spawn/state/persistence контракт остаётся в lifecycle. Собственные save descriptors животных: FIELD_INTEGER (type 10), m_iPosition, M+0x100, count 1, flags 0, ширина 4 bytes. Factory не записывает это поле; нулевое initial storage нельзя доказать только локальным телом factory.

RTTI пяти concrete классов и все сохранённые vtable slots закреплены raw PE bytes. Четыре ObjectCaps входят в slot +0x40 животных, а Precache — в +0x30. У completion эти slots унаследованы: 1000df20 и 1000df90; дополнительных concrete тел не придумано. Старые contracts и текущий пакет не доказывают, что любой runtime linked pointer имеет ожидаемый тип или что engine allocator всегда возвращает нулевую память.

## 0x10073e50 — CStatueEagle_Factory_GetOrCreatePrivateData

Возвращает существующий private object либо создаёт CStatueEagle для entvars.

Полное native тело 10073e50..10073eab, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.

Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.

Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,0x104) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно 0x104 bytes (260 decimal). E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr 101ba3d8, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.

При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.

PE export statue_eagle по адресу 10075aa0 — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию. Собственный m_iPosition по +0x100 здесь не инициализируется.


## 0x10073eb0 — CStatueHorse_Factory_GetOrCreatePrivateData

Возвращает существующий private object либо создаёт CStatueHorse для entvars.

Полное native тело 10073eb0..10073f0b, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.

Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.

Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,0x104) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно 0x104 bytes (260 decimal). E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr 101ba620, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.

При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.

PE export statue_horse по адресу 10075ab0 — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию. Собственный m_iPosition по +0x100 здесь не инициализируется.


## 0x10073f10 — CStatueLion_Factory_GetOrCreatePrivateData

Возвращает существующий private object либо создаёт CStatueLion для entvars.

Полное native тело 10073f10..10073f6b, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.

Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.

Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,0x104) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно 0x104 bytes (260 decimal). E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr 101ba4fc, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.

При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.

PE export statue_lion по адресу 10075ac0 — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию. Собственный m_iPosition по +0x100 здесь не инициализируется.


## 0x10073f70 — CStatueOwl_Factory_GetOrCreatePrivateData

Возвращает существующий private object либо создаёт CStatueOwl для entvars.

Полное native тело 10073f70..10073fcb, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.

Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.

Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,0x104) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно 0x104 bytes (260 decimal). E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr 101ba2b4, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.

При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.

PE export statue_owl по адресу 10075ad0 — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию. Собственный m_iPosition по +0x100 здесь не инициализируется.


## 0x10073fd0 — CStatuePuzzleComplete_Factory_GetOrCreatePrivateData

Возвращает существующий private object либо создаёт CStatuePuzzleComplete для entvars.

Полное native тело 10073fd0..1007402b, 92 bytes. Cdecl, один DWORD stack argument V, обычный RET, ESI/EBP сохраняются. ECX не является входным this. При V==NULL вызывается engine CreateEntity(); nonzero E преобразуется в V=E+0x80 и сохраняется в исходный argument slot. При NULL E V остаётся NULL, после чего выполняется чтение [V+0x20c]; безопасного early return нет.

Далее E=[V+0x20c]. Если E ненулевой и [E+0x7c] ненулевой, этот private pointer остаётся в EAX и сразу возвращается. На этой ветке нет записи pev/vptr, проверки RTTI, вызова constructor, Spawn или очистки состояния. Ghidra iRam00000004 на объединённой ветке не означает настоящий глобальный объект по адресу 4; native existing-private ветка просто обходит все stores.

Если E==NULL или private pointer==NULL: PvAllocEntPrivateData(E,0xdc) с аргументами справа налево; вызывающий снимает 8 bytes. Размер именно 0xdc bytes (220 decimal). E==NULL не отсекается. Результат EAX сохраняется в stack argument slot; при nonzero записывается [EAX]=vptr 101ba744, затем [EAX+4]=V, и EAX возвращается как pointer. Других object field stores нет; constructor/base initialization и callback assignment не вызываются.

При allocation result NULL native выполняет XOR EAX,EAX и MOV [EAX+4],ESI, то есть попытку записи по адресу 4. Это оригинальная ошибка/граница аварии, а не clean NULL return, fallback allocation или действительное глобальное состояние. Исключения памяти и поведение engine allocator не моделируются; документация не исправляет этот путь.

PE export statue_puzzle_complete по адресу 10075ae0 — единственный 5-byte E9 переход к этой factory. Экспорт не содержит второй копии 92-byte body. Allocation success не означает завершённый Spawn, загруженную модель или проверенную puzzle комбинацию. У completion размер меньше животных; own position descriptor не добавляется.


## 0x10075aa0 — statue_eagle_ExportThunk

Экспортный вход statue_eagle передаёт управление factory CStatueEagle.

PE name точно "statue_eagle", ordinal 746, entry 10075aa0. Native диапазон 10075aa0..10075aa4, ровно 5 bytes: E9 rel32 к 10073e50. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.

Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable 101ba3d8, но эта логика физически находится только в 10073e50. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.

EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.


## 0x10075ab0 — statue_horse_ExportThunk

Экспортный вход statue_horse передаёт управление factory CStatueHorse.

PE name точно "statue_horse", ordinal 747, entry 10075ab0. Native диапазон 10075ab0..10075ab4, ровно 5 bytes: E9 rel32 к 10073eb0. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.

Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable 101ba620, но эта логика физически находится только в 10073eb0. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.

EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.


## 0x10075ac0 — statue_lion_ExportThunk

Экспортный вход statue_lion передаёт управление factory CStatueLion.

PE name точно "statue_lion", ordinal 748, entry 10075ac0. Native диапазон 10075ac0..10075ac4, ровно 5 bytes: E9 rel32 к 10073f10. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.

Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable 101ba4fc, но эта логика физически находится только в 10073f10. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.

EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.


## 0x10075ad0 — statue_owl_ExportThunk

Экспортный вход statue_owl передаёт управление factory CStatueOwl.

PE name точно "statue_owl", ordinal 749, entry 10075ad0. Native диапазон 10075ad0..10075ad4, ровно 5 bytes: E9 rel32 к 10073f70. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.

Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable 101ba2b4, но эта логика физически находится только в 10073f70. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.

EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.


## 0x10075ae0 — statue_puzzle_complete_ExportThunk

Экспортный вход statue_puzzle_complete передаёт управление factory CStatuePuzzleComplete.

PE name точно "statue_puzzle_complete", ordinal 750, entry 10075ae0. Native диапазон 10075ae0..10075ae4, ровно 5 bytes: E9 rel32 к 10073fd0. JMP не создаёт новый return address, не меняет stack arguments и не выполняет дополнительный prologue. Возврат идёт из factory непосредственно исходному caller с plain RET; caller по-прежнему отвечает за свой единственный DWORD argument.

Развёрнутый Ghidra C повторяет фабричную логику, включая allocation и vtable 101ba744, но эта логика физически находится только в 10073fd0. В данном primary нет собственного CreateEntity/allocator call, object store, Spawn или Precache. Карточка описывает отдельный экспортный адрес и его ABI-переход; количество реальных factory bodies остаётся пять.

EAX результата и все native failure boundaries полностью наследуются от target factory. Символ PE доказывает доступность именованного входа, но не конкретную последовательность engine entity loading, успешность создания карты или наличие runtime caller. Проверка не выполняла экспорт.


## 0x10075030 — CStatueEagle_Precache

Запрашивает precache модели statue_eagle и общего звука движения статуи.

Полное native тело 10075030..10075047, 24 bytes. Slot 101ba3d8+0x30. Stack arguments отсутствуют, ECX не читается; ordinary RET. Сначала push pointer 101ba9c0 на точную строку "models/props/utomhusd/eagle.mdl", direct CALL 10116990. Затем, без TEST результата, push 101ba910 на "statue_puzzle/statue_move.wav", direct CALL 10116a30. ADD ESP,8 снимает оба оставленных DWORD arguments после второго вызова.

Model helper EAX игнорируется: sound callback достигается также после normal zero return helper (в том числе missing file). При normal return самой функции EAX остаётся от sound callback, без собственной нормализации или гарантии boolean success; тип void у Ghidra не доказывает, что EAX очищен. Функция не пишет M/V, не проверяет наличие модели после загрузки и не устанавливает model index объекту.

Подтверждённый concrete caller — Spawn 10075530: его первый virtual +0x30 при неизменном vptr ведёт сюда; затем Spawn продолжает собственную работу независимо от результата. Model wrapper, sound tail bridge и API table закреплены full C/native supports. Загружать/менять ресурсы при reverse не требовалось; фактическое наличие ресурса, cache state и engine errors остаются runtime boundary.


## 0x10075050 — CStatueHorse_Precache

Запрашивает precache модели statue_horse и общего звука движения статуи.

Полное native тело 10075050..10075067, 24 bytes. Slot 101ba620+0x30. Stack arguments отсутствуют, ECX не читается; ordinary RET. Сначала push pointer 101baa1c на точную строку "models/props/utomhusd/horse.mdl", direct CALL 10116990. Затем, без TEST результата, push 101ba910 на "statue_puzzle/statue_move.wav", direct CALL 10116a30. ADD ESP,8 снимает оба оставленных DWORD arguments после второго вызова.

Model helper EAX игнорируется: sound callback достигается также после normal zero return helper (в том числе missing file). При normal return самой функции EAX остаётся от sound callback, без собственной нормализации или гарантии boolean success; тип void у Ghidra не доказывает, что EAX очищен. Функция не пишет M/V, не проверяет наличие модели после загрузки и не устанавливает model index объекту.

Подтверждённый concrete caller — Spawn 10075660: его первый virtual +0x30 при неизменном vptr ведёт сюда; затем Spawn продолжает собственную работу независимо от результата. Model wrapper, sound tail bridge и API table закреплены full C/native supports. Загружать/менять ресурсы при reverse не требовалось; фактическое наличие ресурса, cache state и engine errors остаются runtime boundary.


## 0x10075070 — CStatueLion_Precache

Запрашивает precache модели statue_lion и общего звука движения статуи.

Полное native тело 10075070..10075087, 24 bytes. Slot 101ba4fc+0x30. Stack arguments отсутствуют, ECX не читается; ordinary RET. Сначала push pointer 101ba9ec на точную строку "models/props/utomhusd/lion.mdl", direct CALL 10116990. Затем, без TEST результата, push 101ba910 на "statue_puzzle/statue_move.wav", direct CALL 10116a30. ADD ESP,8 снимает оба оставленных DWORD arguments после второго вызова.

Model helper EAX игнорируется: sound callback достигается также после normal zero return helper (в том числе missing file). При normal return самой функции EAX остаётся от sound callback, без собственной нормализации или гарантии boolean success; тип void у Ghidra не доказывает, что EAX очищен. Функция не пишет M/V, не проверяет наличие модели после загрузки и не устанавливает model index объекту.

Подтверждённый concrete caller — Spawn 10075790: его первый virtual +0x30 при неизменном vptr ведёт сюда; затем Spawn продолжает собственную работу независимо от результата. Model wrapper, sound tail bridge и API table закреплены full C/native supports. Загружать/менять ресурсы при reverse не требовалось; фактическое наличие ресурса, cache state и engine errors остаются runtime boundary.


## 0x10075090 — CStatueOwl_Precache

Запрашивает precache модели statue_owl и общего звука движения статуи.

Полное native тело 10075090..100750a7, 24 bytes. Slot 101ba2b4+0x30. Stack arguments отсутствуют, ECX не читается; ordinary RET. Сначала push pointer 101ba8e8 на точную строку "models/props/utomhusd/owl.mdl", direct CALL 10116990. Затем, без TEST результата, push 101ba910 на "statue_puzzle/statue_move.wav", direct CALL 10116a30. ADD ESP,8 снимает оба оставленных DWORD arguments после второго вызова.

Model helper EAX игнорируется: sound callback достигается также после normal zero return helper (в том числе missing file). При normal return самой функции EAX остаётся от sound callback, без собственной нормализации или гарантии boolean success; тип void у Ghidra не доказывает, что EAX очищен. Функция не пишет M/V, не проверяет наличие модели после загрузки и не устанавливает model index объекту.

Подтверждённый concrete caller — Spawn 100758c0: его первый virtual +0x30 при неизменном vptr ведёт сюда; затем Spawn продолжает собственную работу независимо от результата. Model wrapper, sound tail bridge и API table закреплены full C/native supports. Загружать/менять ресурсы при reverse не требовалось; фактическое наличие ресурса, cache state и engine errors остаются runtime boundary.


## 0x10074ff0 — CStatueEagle_ObjectCaps

Вызывает ObjectCaps связанного объекта при наличии ссылки и возвращает нулевые caps для statue_eagle.

Полное native тело 10074ff0..10074ffe, 15 bytes. Thiscall ECX=M, без stack arguments, plain RET. Slot 101ba3d8+0x40. Первой инструкцией ECX=[M+0x14], затем TEST ECX; NULL linked pointer пропускает callback. При nonzero: EAX=[ECX], CALL [EAX+0x40] с ECX равным linked object. Это обычный indirect CALL, не tail JMP.

После callback либо NULL ветки всегда XOR EAX,EAX и RET: полный 32-bit результат равен 0 при нормальном завершении. Возвращённые linked caps игнорируются, не OR/AND с собственными флагами. Callback может иметь side effects; убрать его только потому, что итог равен 0, было бы изменением оригинального поведения.

M==NULL, повреждённый linked pointer и неверная linked vtable не защищены. Нет рекурсивного cycle guard: если runtime связь направлена на себя/цикл и targets dispatch сюда, callback может рекурсировать. Это условная граница, не утверждение о наличии такого цикла в карте. Локально не вызывается base ObjectCaps и не изменяются поля M; глубина и эффекты динамического linked target не восстановлены этим конкретным телом.


## 0x10075000 — CStatueHorse_ObjectCaps

Вызывает ObjectCaps связанного объекта при наличии ссылки и возвращает нулевые caps для statue_horse.

Полное native тело 10075000..1007500e, 15 bytes. Thiscall ECX=M, без stack arguments, plain RET. Slot 101ba620+0x40. Первой инструкцией ECX=[M+0x14], затем TEST ECX; NULL linked pointer пропускает callback. При nonzero: EAX=[ECX], CALL [EAX+0x40] с ECX равным linked object. Это обычный indirect CALL, не tail JMP.

После callback либо NULL ветки всегда XOR EAX,EAX и RET: полный 32-bit результат равен 0 при нормальном завершении. Возвращённые linked caps игнорируются, не OR/AND с собственными флагами. Callback может иметь side effects; убрать его только потому, что итог равен 0, было бы изменением оригинального поведения.

M==NULL, повреждённый linked pointer и неверная linked vtable не защищены. Нет рекурсивного cycle guard: если runtime связь направлена на себя/цикл и targets dispatch сюда, callback может рекурсировать. Это условная граница, не утверждение о наличии такого цикла в карте. Локально не вызывается base ObjectCaps и не изменяются поля M; глубина и эффекты динамического linked target не восстановлены этим конкретным телом.


## 0x10075010 — CStatueLion_ObjectCaps

Вызывает ObjectCaps связанного объекта при наличии ссылки и возвращает нулевые caps для statue_lion.

Полное native тело 10075010..1007501e, 15 bytes. Thiscall ECX=M, без stack arguments, plain RET. Slot 101ba4fc+0x40. Первой инструкцией ECX=[M+0x14], затем TEST ECX; NULL linked pointer пропускает callback. При nonzero: EAX=[ECX], CALL [EAX+0x40] с ECX равным linked object. Это обычный indirect CALL, не tail JMP.

После callback либо NULL ветки всегда XOR EAX,EAX и RET: полный 32-bit результат равен 0 при нормальном завершении. Возвращённые linked caps игнорируются, не OR/AND с собственными флагами. Callback может иметь side effects; убрать его только потому, что итог равен 0, было бы изменением оригинального поведения.

M==NULL, повреждённый linked pointer и неверная linked vtable не защищены. Нет рекурсивного cycle guard: если runtime связь направлена на себя/цикл и targets dispatch сюда, callback может рекурсировать. Это условная граница, не утверждение о наличии такого цикла в карте. Локально не вызывается base ObjectCaps и не изменяются поля M; глубина и эффекты динамического linked target не восстановлены этим конкретным телом.


## 0x10075020 — CStatueOwl_ObjectCaps

Вызывает ObjectCaps связанного объекта при наличии ссылки и возвращает нулевые caps для statue_owl.

Полное native тело 10075020..1007502e, 15 bytes. Thiscall ECX=M, без stack arguments, plain RET. Slot 101ba2b4+0x40. Первой инструкцией ECX=[M+0x14], затем TEST ECX; NULL linked pointer пропускает callback. При nonzero: EAX=[ECX], CALL [EAX+0x40] с ECX равным linked object. Это обычный indirect CALL, не tail JMP.

После callback либо NULL ветки всегда XOR EAX,EAX и RET: полный 32-bit результат равен 0 при нормальном завершении. Возвращённые linked caps игнорируются, не OR/AND с собственными флагами. Callback может иметь side effects; убрать его только потому, что итог равен 0, было бы изменением оригинального поведения.

M==NULL, повреждённый linked pointer и неверная linked vtable не защищены. Нет рекурсивного cycle guard: если runtime связь направлена на себя/цикл и targets dispatch сюда, callback может рекурсировать. Это условная граница, не утверждение о наличии такого цикла в карте. Локально не вызывается base ObjectCaps и не изменяются поля M; глубина и эффекты динамического linked target не восстановлены этим конкретным телом.

## Границы и воспроизводимость

capture.py сохраняет 18 primary, семь full supports, полные native byte ranges, PE exports, RTTI, descriptors, literals и API slots. verify.py независимо строит PE map, проверяет каждый конкретный адрес, реальный E9 target, native размеры и return/callback порядок, а также соответствие contract и notes. Pending baseline сохранён до интеграции; replay не зависит от того, стали ли эти карточки REVIEW позднее.

Закрываются только перечисленные 18 адресов. Пять экспортов являются thunks, а не пятью новыми фабричными алгоритмами. Механики Spawn/Save/Restore/directions уже описаны в связанных пакетах; ресурсы и движок не восстановлены этим пакетом. Старые документы не переписывались. Коммиты и игровые изменения не выполнялись.
