# CFuncTimer: диагностический trigger местного времени

PASS272. Статический разбор **четырёх полных native-тел оригинального server DLL, 330 байт**. Полные canonical C/index сопоставлены с исходными bytes/instructions, RTTI, virtual bindings и export metadata. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись. Это контракты для последующего восстановления; готовые собираемые исходники, точность времени или gameplay equivalence не заявлены. Адреса и смещения — hex; длины, количества и export ordinals — decimal, если не оговорено иначе.

M=this, V=[M+4]. CFuncTimer имеет размер 180 hex, vptr 101e4a84, COL 10202398, TypeDescriptor 1021fe64, CHD 102023ac, BCA 102023bc. Шесть RTTI records задают CFuncTimer→CBaseTrigger→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity. Правильная база — CBaseTrigger vptr 101e1640 / COL 10201690. Сравнение всех 72 слотов показывает единственный собственный override: Spawn +2c=101107d0. Таблица заканчивается на 101e4ba4 перед строкой STARTING TIMER AT..., а не дополнительным методом.

Touch +e4=1000e2b0 остаётся inherited dispatcher. Spawn устанавливает callback 1010eb90 в mutable member M+7c; descriptor 10211850 подтверждает m_pfnTouch (type 0b hex / 11 decimal, count 1, flags 0). KeyValue/Save/Restore остаются 10102480/10102b20/10102890; собственного persistence block или дополнительных declared save fields нет. IsPlayer +d0=1000db80 возвращает полный 0. Ни factory, ни Spawn не добавляют собственного Think или периодического scheduler. Callback выводит текущую строку часов при касании и запрашивает удаление trigger; название класса не является доказательством вычисления elapsed duration.

ENTVARS descriptors: 1021ab00 → origin +8 (type 8); 1021b040 → iuser1 +248 (type 10, name 101e543c), count 1/flags 0. Callback выбирает START при iuser1=0 и END при любом ненулевом значении; отдельной сохранённой пары timestamps в этих телах нет.

## 0x101079b0 — CFuncTimer_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CFuncTimer размером 180 hex и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [101079b0, 10107a0c). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, 0x180), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e4a84 и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 101079d1; NULL от allocator — к записи saved V в [4] на 10107a06 после XOR EAX,EAX. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, timer initialization, записи classname, callback assignment или Spawn. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x1010eb90 — CFuncTimer_PlayerTouchReportLocalClock

При касании player-like entity выводит START/END с текущим местным временем через ProFont и console, затем запрашивает удаление trigger.

Экспорт ?PlayerTouch@CFuncTimer@@QAEXPAVCBaseEntity@@@Z, ordinal 224, указывает прямо на это же тело — дополнительного REVIEW нет. Thiscall(M, other), RET 4; 200 байт [1010eb90, 1010ec58), 66 инструкций. EDI сохраняет исходный M, ESI — исходный other. EBP frame 90h: message buffer [EBP-90] на 128 байт, time buffer [EBP-10] на 12 байт до cookie [EBP-4]. Cookie=global 1021baf4 XOR EBP.

NULL other выходит через cookie check без virtual/clock/output/removal calls. Иначе other.vptr+d0 вызывается с ECX=other без stack args. Проверяется **полный EAX**: ноль завершает вызов, любой ненулевой DWORD продолжает. Нет low-byte normalization, alive/team/master/flags/Touch-latch guard. Cached other сохраняется после callbacks даже при изменении caller argument slot.

Первая успешная операция — cdecl 10174f1b(time buffer), один DWORD, cleanup 4. Это common_strtime-style entry, связанный с local wall clock отдельным bounded support audit, а не game time или elapsed-time arithmetic. Result игнорируется. Buffers предварительно не очищаются; успешность, NUL и длина не проверяются. Только **после clock callback** читается свежий M.pev.iuser1 +248. Ноль выбирает START, любое ненулевое значение, включая отрицательное, — END. После выбора branch не меняется.

| Mode | HUD format | Console format |
|---|---|---|
| 0 | 101e4ba4: STARTING TIMER AT %s - SAVED IN CONSOLE | 101e4bcc: Start time was %s\n |
| Nonzero | 101e4be0: ENDING TIMER AT %s - SAVED IN CONSOLE | 101e4c08: End time was %s\n |

Сначала cdecl formatter 1001f160(message buffer, HUD format, time buffer), три DWORD. Это variadic formatter без переданной capacity, **не snprintf(buffer,128)**. EAX игнорируется. Обычная короткая strtime строка помещается, но защита от malformed output этим wrapper или поздним cookie check не доказана.

Затем cdecl 10119810(cached other, message buffer, 2, 0), четыре DWORD. Existing REVIEW устанавливает **ProFont**, не CenterPrint/TextMsg: style BYTE 2 и STRING, broadcast argument 0. Helper отдельно проверяет recipient virtual +d4 и обычно отправляет MSG_ONE_UNRELIABLE destination 8. Style 2 не означает две секунды. Предыдущий IsPlayer +d0 не гарантирует, что ProFont отправит сообщение. Его eligibility/result здесь не проверяются.

Далее свежая engine cell 1022303c вызывает cdecl AlertMessage(1, console format, тот же time buffer), три DWORD. Форматы различаются, local time string address общий; повторного clock query нет. Все десять DWORD formatter/ProFont/Alert (3+4+3) снимаются одним **ADD ESP,28h** на 1010ec3a. Отложенный cleanup не объединяет независимые группы аргументов в одну сигнатуру.

Последним cdecl 10119900(original M), один DWORD, cleanup 4. Это существующий UTIL_RemoveWithBossBarCleanup: cleanup и mark-for-removal, не немедленный free. Вызов происходит после console независимо от formatter result и факта ProFont send при нормальном возврате зависимостей. Нет local Touch disable, раннего one-shot latch или проверки removal result. Reentrant успешный Touch до удаления может повторить sequence; runtime достижимость не доказана.

Все exits восстанавливают cookie через XOR EBP и вызывают 1013dbb3, затем возвращают nonvolatile registers/frame и RET 4. EAX — побочный result, не bool success или duration. M/other не проходят lifetime/serial validation. Clock/IsPlayer mutation может изменить branch через fresh pev; поздние formatter/ProFont/Alert mutations его не перевыбирают. Общий time buffer может меняться между consumers. При отказе clock без пригодной строки uninitialized/unterminated local data может попасть в последующие операции; synthetic fallback не добавляется. Нет rollback, transaction или reentry guard.

## 0x101107d0 — CFuncTimer_SpawnInstallPlayerTouch

Инициализирует trigger, устанавливает PlayerTouch callback и перелинковывает текущий origin без запуска периодического timer.

thiscall(M), без stack args, plain RET; 33 байта [101107d0, 101107f1). ESI сохраняет M. Порядок: direct InitTrigger 1010ba80(M); reload fresh V и вычисление pointer V+8; запись M+7c=1010eb90; cdecl SetOrigin bridge 10119fe0(M, saved origin pointer), два DWORD с caller cleanup 8. Оба аргумента последнего вызова потеряны в saved C и восстановлены по PUSH sequence. EAX — побочный helper output.

Origin — pointer в post-InitTrigger entvars, не local Vector snapshot. Touch store находится после pointer calculation и до helper; между calculation/store внешнего callback нет. Helper/engine может уже видеть установленный Touch. Последующих overwrite/restore Touch нет; другие callback fields не очищаются.

InitTrigger выполняет уже разобранную настройку angles/movedir, solid/movetype/model и showtriggers-based NODRAW. Эти эффекты принадлежат helper contract. SetOrigin bridge тестирует virtual +d0; конкретный inherited 1000db80=0 исключает player-only копии в M+618..620 при неизменённой native binding. Затем engine SetOrigin 10222fb8 получает свежий V.edict и ранее переданный origin pointer. Поэтому relink нельзя заменить простым присваиванием origin. Возможная замена M.pev не изменяет ранее сформированный pointer.

Нет SetSize, DropToFloor, clamp/trace, timestamp write, timer start, Think/Use installation, scheduling, output-target dispatch или own persistence. Это привязка callback; wall-clock diagnostic задаёт сам callback.

## 0x10115d10 — func_timer_ExportFactoryThunk

Экспорт func_timer передаёт вызов фабрике CFuncTimer без дополнительной инициализации.

Original ordinal 595 decimal; пять байт [10115d10, 10115d15) `e99b1cffff`, tail JMP 101079b0. Cdecl entvars input, EAX result, caller cleanup и unsafe failure paths наследуются от factory. Собственных RET, classname write, Spawn, Touch binding или timestamp operation нет. Expanded saved C повторяет factory pseudocode, а не дополнительные native instructions.


# Bounded clock support и границы доказательства

Полная native цепочка 10174f1b→10174da4 имеет 202 байта / 84 инструкции и **нулевой дополнительный primary credit**. Эти CRT helpers не имеют новых canonical C/catalog cards; они объясняют зависимость PlayerTouch. Wrapper [10174f1b,10174f37), 28 байт, cdecl(buffer), вызывает formatter(buffer,9), снимает два аргумента через POP ECX и возвращает исходный buffer при полном EAX=0, иначе NULL через NEG/SBB/NOT/AND. Сравнение не ограничено low byte.

Formatter [10174da4,10174e52), 174 байта, cdecl(buffer,unsigned size), plain RET и cookie-protected frame. NULL buffer или size=0 вызывают error-pointer helper 10175fa9, записывают decimal 22, вызывают invalid-parameter boundary 1016fa52 и возвращают 22, если handler вернулся. При ненулевых buffer/size сначала buffer[0]=0, затем size<9 даёт тем же путём decimal 34. Отрицательные signed bit patterns являются большими unsigned sizes. Остальные байты short buffer не очищаются.

Для size>=9 IAT 101a1104 получает stdcall pointer на 16-byte local. Независимые import descriptors доказывают **KERNEL32.dll!GetLocalTime**: descriptor 10210020, lookup slot 10210174, исходный IAT slot 101a1104, DLL name 10210268, hint/name GetLocalTime по 10210700. WORD hour +8, minute +a, second +c преобразуются тремя unsigned DIV 10 в HH:MM:SS, colons на 2/5, NUL на 8. Success возвращает полный 0 и не очищает прежнее error storage. Это один snapshot местных системных часов, не gpGlobals time, UTC или сохранённая длительность между START/END.

Нет locale query, 12-hour conversion, date/timezone-name/millisecond output или arithmetic между событиями. Для валидных clock ranges результат фиксирован: восемь символов и NUL. Произвольные invalid WORD values не валидируются. Реальные clock/timezone behavior, полная TLS/invalid-handler machinery и cookie-failure backend — внешние границы. Nonreturning invalid handler не превращён в обычный return.

Повторно проверены existing helpers: unlimited variadic formatter 1001f160, ProFont 10119810 и deferred removal 10119900. Их прежние REVIEW не пересчитываются. Formatter получает unlimited size ffffffff и runtime options; отрицательный result нормализуется к -1, но PlayerTouch его игнорирует. ProFont имеет отдельный virtual +d4 gate; style 2 и broadcast byte 0 не гарантируют network delivery/rendering. Removal выполняет boss-bar cleanup, 10102c50, затем OR kill flag 40000000 в свежем pev.flags +1a8 и clear свежего targetname +1d0; это не немедленный free и не output-target dispatch.

# Проверки

Primary scope: четыре полных тела / 330 байт, полный C/native audit, 72 vtable slots, RTTI, оба original exports и inherited field bindings. Lifecycle/Spawn остаются статическим контрактом. Подробные доказательства: audit-lifecycle.md/.json, audit-touch.md/.json, audit-clock.md/.json, evidence.json; воспроизводимые проверки: capture.py и verify.py.

Touch fixtures: **94 cases / 4810 steps / 66 из 66 native instructions**, одно полное тело 200 байт. Проверяются guards, полный IsPlayer result, modes, cached M/other, fresh mode после clock, поздние callback mutations, свежая Alert cell, точные stack arguments, cleanup 28h, cookie и RET 4. Внешние IsPlayer/clock/formatter/ProFont/Alert/removal/cookie — явные mocks. Clock всегда пишет 23:59:58 независимо от configured EAX; formatter всегда формирует пригодную строку независимо от configured result. Это доказательство игнорирования EAX caller, **не доказательство output semantics реального CRT failure**.

Clock fixtures: **521 cases / 34 875 steps / 84 из 84 native instructions**, два полных support bodies / 202 байта. Wrapper исполняет actual decoded formatter как nested call. Проверены валидные digits, null/zero/short buffers, unsigned large sizes, error 22/34, сохранение прежнего error при success, output guards и реальный RET/stack cleanup. GetLocalTime, error-pointer, returning invalid-handler и cookie — mocks. Реальные OS API, target DLL и CRT handler не исполняются. Полная x86/exception model, TLS ownership, invalid memory и clock adjustments не заявлены.

Обе fixture группы работают на исходных декодированных инструкциях с закреплённым VM; они не являются gameplay equivalence или готовым восстановлением исходников. Диагностические START/END сообщения и removal следует сохранять отдельно от будущего решения исправить либо расширить эту оригинальную механику.
