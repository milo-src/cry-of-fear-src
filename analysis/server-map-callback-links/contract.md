# Map entity exports and small virtual callbacks — native audit

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых карточек; четыре фабрики, env_spark и общий Activate — ранее разобранные опоры без повторного зачёта. Ни игра, ни DLL не запускаются. Имена с VirtualSlot описательные: точные имена исходных методов не установлены.

Обозначения: E — private object, V — entvars, D — edict. Экспорты ниже — буквально один пятибайтовый E9, сохраняющий аргумент на стеке и адрес возврата для cdecl фабрики. Сохранённый C ошибочно разворачивает фабрику в каждом экспорте и показывает iRam00000004; решения о ветвлениях и ABI принимаются по полным native ranges.

Общий контракт четырёх 92-байтовых фабрик: V берётся из [entry ESP+4]. При V=NULL вызывается pfnCreateEntity через 10222f9c; ненулевой D превращается в V=D+80h. Затем D=[V+20c]; при D!=NULL и [D+7c]!=NULL фабрика сразу возвращает существующий private pointer в EAX, без проверки его класса, vptr или обновления E+4. Иначе вызывает pfnPvAllocEntPrivateData(D,size) через 10223044. При успехе записывает только [E]=vptr и [E+4]=V и возвращает E в EAX; прочие поля здесь не инициализируются. Сохраняет ESI/EBP, завершает plain RET, аргумент убирает вызывающая сторона. Возврат EAX фабрики не доказывает, что движковый вызывающий код использует его у экспортного entry point.

Оригинальные аварийные ветки сохранены в описании: неудачный CreateEntity оставляет V=NULL, после чего читается [NULL+20c]; D=NULL всё равно передаётся allocator. При allocator=NULL выполняется XOR EAX,EAX и запись [EAX+4]=V, а не безопасный возврат NULL. Никаких Spawn/Precache/Use, очистки памяти, проверки типа существующего private data или присвоения classname эти тела не содержат. Внешние гарантии allocator и поведения engine здесь не доказаны.

## 0x10013f60 — CBasePlayer_ObjectCaps_ReturnImpulseUse

CBasePlayer vtable101a4da8, slot40: возвращает полный EAX=8 после необязательного вызова ObjectCaps связанного объекта [P+14]. Результат вложенного вызова не объединяется с 8 и не передаётся наружу.

Полное тело18 bytes: ECX=[ECX+14]; если ECX!=NULL, EAX=[ECX] и CALL [EAX+40] с ECX связанного объекта; затем MOV EAX,8 / RET. Нет аргументов на стеке, проверки исходного P, рекурсивных циклов или кеширования. Вложенный вызов может иметь побочные эффекты, поэтому заменять метод безусловным return8 без вызова нельзя. Внешний метод не меняет поля P сам.

Связь с потребителем уже разобрана в analysis/server-player-use-revive/contract.md: бит8 относится к пути pressed impulse use, и выбранный пространственным поиском другой player достигает virtuale8/100f88c0. Сам ObjectCaps не проверяет нажатия, расстояние, состояние здоровья или успех CPR. Основание имени — конкретный slot и его ранее проверенный потребитель, не соседство адресов.

## 0x10014250 — CRotButton_PostActivateVirtualSlot48_NoOp

CRotButton vtable101a5948, slot48: пустой callback, буквально RET 0 (C2 00 00), без чтения this, записи памяти или определения возвращаемого EAX.

Общий Activate10017250 сначала обрабатывает flags E+60, затем при E+74==0 записывает E+74=1, вызывает10017bc0 и после него заново читает vptr E, завершая JMP [vptr+48]. Поэтому пустой callback не отменяет всю предшествующую активацию; при E+74!=0 этот конкретный dispatch отсутствует. Native tail1001728a..10017291 закреплён в evidence.

У линейного CBaseButton slot48=100140a0 пересчитывает endpoints; CRotButton не выполняет этот пересчёт через slot48 (analysis/server-button-variants/contract.md). RET0 оставляет стек аргументов неизменным, эквивалентен plain RET по очистке стека, но исходные байты различны. Не следует трактовать случайное входное EAX как boolean или подтверждать отсутствие других путей изменения endpoints.

## 0x10014b40 — CBasePlayer_VirtualSlot12c_ReturnZero

Конкретная таблица CBasePlayer101a4da8 в slot12c указывает10014b40: XOR EAX,EAX / RET, полный 32-битный результат0, без чтения this и побочных эффектов.

Тело ровно3 bytes33 c0 c3. Оно не читает и не убирает аргументы на стеке. Из этих инструкций нельзя установить исходный return type (bool/int/pointer) или смысл проверки. Точное имя метода и полный набор вызывающих мест остаются открыты; запись фиксирует доказанные owner/slot/ABI, а не заявляет восстановление отдельной игровой механики. Совместное использование тела другими классами этим захватом не исключено.

## 0x100155f0 — CBasePlayer_VirtualSlot240_NoOpRet8

Конкретная таблица CBasePlayer101a4da8 в slot240 указывает100155f0: пустой callback с RET8, который убирает8 bytes аргументов после адреса возврата, ничего не читая и не записывая.

Полное тело C2 08 00. Входные ECX, EAX и flags не изменяет; EAX здесь не определяется как результат. Размер очистки допускает два DWORD либо другую структуру аргументов суммарно8 bytes — типы и назначение по одному RET8 неизвестны. Точное исходное имя и callers не восстановлены. Захват145 slots заканчивается на240 и не доказывает полный размер vtable или уникальность владельца. Эта запись не заменяет неизвестный метод догадкой о damage, movement или оружии.

## 0x10016750 — env_debris_ExportAlias_CEnvSparkFactory

PE export env_debris, ordinal537, entry10016750: JMP10012700, та же CEnvSpark factory, что у env_spark10016770 (ordinal563). Allocation E4h, vptr101a5bc8, RTTI CEnvSpark → CBaseEntity с нулевым смещением базового subobject.

Применяется общий factory-контракт выше, включая reuse private data и исходные незащищённые failure paths. Экспорт не создаёт отдельный класс обломков и не вызывает генерацию частиц сам. env_spark — support, повторного REVIEW не получает. Полные исходные5 bytes env_debris E9 AB BF FF FF и env_spark E9 8B BF FF FF закрепляют совпадение цели без обращения к декомпиляторным именам.

Factory не меняет V.classname: одинаковая фабрика не доказывает одинаковое поведение всех будущих потребителей разных classname. Методы CEnvSpark уже индексированы в analysis/server-environment-exports/contract.md и analysis/server-queue-a/contract-extra.md; этот пакет закрывает экспортную связь, не выдаёт их за новые восстановления.

## 0x10016760 — env_global_ExportThunk_CEnvGlobalFactory

PE export env_global, ordinal547, entry10016760: JMP100126a0, allocation E8h, vptr101a500c. RTTI подтверждает CEnvGlobal → CBaseEntity; полное тело экспорта5 bytes E9 3B BF FF FF.

Применяется общий factory-контракт: reuse существующего private pointer либо запись vptr и E+4 после allocator, plain RET. Сама фабрика не читает имя глобального состояния, не выбирает initialstate и не выполняет Use. Эти механики и native поля globalstate@dc, triggermode@e0, initialstate@e4 разобраны отдельно в analysis/server-queue-a/contract-extra.md; повторный зачёт фабрики100126a0 отсутствует.

## 0x10016780 — env_state_ExportThunk_CEnvStateFactory

PE export env_state, ordinal565, entry10016780: JMP10012760, allocation ECh, vptr101a5160. RTTI подтверждает CEnvState → CBaseEntity; полное тело5 bytes E9 DB BF FF FF.

Применяется общий factory-контракт с теми же условиями reuse/allocation/failure. Здесь нет установки state, master или сроков включения/выключения. Отдельные Spawn/KeyValue/Use и поля уже описаны в analysis/server-queue-a/contract-extra.md. Нулевые defaults за E+4 нельзя выводить из данной фабрики без внешнего контракта allocator. Factory10012760 остаётся support без повторного REVIEW.

## 0x100167c0 — multisource_ExportThunk_CMultiSourceFactory

PE export multisource, ordinal722, entry100167c0: JMP10012820, allocation264h, vptr101a491c. RTTI подтверждает CMultiSource → CBaseEntity; полное тело5 bytes E9 5B C0 FF FF.

Применяется общий factory-контракт. Экспорт и фабрика не сканируют карту, не регистрируют входы и не вычисляют логическое объединение сигналов. Сохранённые массивы entities@dc и triggered@1dc, total@25c/globalstate@260 и обработчики разобраны в analysis/server-queue-a/contract-extra.md. Размер264h согласуется с ними, но не устанавливает их начальные значения. Factory10012820 повторно не засчитывается.
