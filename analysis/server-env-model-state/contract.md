# CEnvModel: состояние, сохранение и видимость в кооперативе

Статический разбор оригинального `hl.dll`, PASS231. Семь новых адресов; ранее описанные Spawn, Precache, KeyValue, Think, Use и SetSequence здесь служат связующим доказательством и не пересчитываются. Запуска игры и переноса реализации нет.

## Как читать

`T` — объект CEnvModel, `V = *(T+4)` — entvars, `S = *(gpGlobals+0x98)` — база pooled strings. Числа смещений записаны в hex. Адреса и полный машинный код привязаны к SHA-256 в evidence.json. Сохранённый C — декомпиляция, не оригинальный исходник; сигнатуры и возвращаемые значения сверены с x86.

Для прежнего разбора анимаций: `analysis/menu/switching.md`. Для базового состояния анимации: `analysis/server-animation-state/contract.md`; для сериализатора: `analysis/server-serializer/contract.md`. Новые связи финальной сцены — ниже; очередь событий описана в `analysis/server-multi-manager/contract.md`.

# Новые функции

## 0x10091960 — CEnvModel_GetOrAllocate

Фабрика CEnvModel: получает entvars, возвращает существующий private object либо выделяет 0x120 байт и устанавливает vptr 0x101c00a0 и pev. Полный native body — 92 байта; cdecl с одним аргументом, результат в EAX, хотя Ghidra показывает void.

При входном V==NULL вызывает engine CreateEntity через 0x10222f9c; ненулевой edict превращает в V=edict+0x80. Затем читает V+0x20c. Если edict ненулевой и его private pointer +0x7c уже установлен, возвращает этот указатель без проверки типа, замены vptr или Spawn. Иначе вызывает PvAllocEntPrivateData(edict,0x120) через 0x10223044. При успехе пишет только vptr и pev; инициализация остальных полей не доказана этой функцией.

Нельзя добавлять безопасный NULL-return как описание оригинала: неудачный CreateEntity оставляет NULL V перед чтением V+0x20c; неудачное выделение приводит к записи pev по адресу 4. RTTI: COL 0x101fc898, type descriptor 0x1021ddf8, имя `.?AVCEnvModel@@`. Сходство с фабрикой 0x100125e0 проверено побайтно вне двух immediates размера и vptr.

## 0x10094c80 — CEnvModel_GetStateFromOffFlag

Возвращает полный EAX 0 либо 2: `2 * ((~byte(V.spawnflags)) & 1)`. При spawnflags bit1=0 объект логически On (2); при установленном bit1 — Off (0). Это чтение состояния переключателя, а не процента или завершённости анимации.

Слот vtable +0x5c указывает непосредственно сюда. Слот +0x58 — ранее известный wrapper 0x1000d9d0: вызывает +0x5c и возвращается RET4, не используя переданный контекст. Нативный getter занимает 19 байт и ничего не записывает; приведённый Ghidra return char не отражает полный EAX. Поля SequenceFinished/SequenceLoops, номер кадра, iuser1 и effects на результат не влияют.

## 0x10098900 — CEnvModel_ObjectCapsWithParentSideEffect

Метод слота +0x40 возвращает 0 после необязательного вызова parent->virtual(+0x40). Parent берётся из T+0x14. Результат родителя отбрасывается, но сам вызов и его побочные эффекты сохраняются.

Полный body — 15 байт, thiscall без stack args. NULL parent пропускает вызов; в обеих ветках `xor eax,eax; ret`. Нельзя заменить описание на наследование маски родителя. Это не метод определения On/Off или видимости.

## 0x1009a7d0 — CEnvModel_RestoreState

Восстанавливает восемь собственных полей CEnvModel после успешного CBaseAnimating_Restore. Thiscall(reader*), RET4, полный результат в EAX; native body — 49 байт. При нулевом результате 0x1000ea60 немедленно возвращает 0.

После успешной базы вызывает ReadFields 0x10117010 с ECX=reader и аргументами ("CEnvModel",T,0x102140d8,8), затем возвращает его EAX без преобразования. Восемь descriptors декодированы ниже. Здесь нет вызова Spawn, SetSequence, RandomLong, SetBodygroup, нового LookupSequence, visibility helper или планирования Think. Поэтому загрузку нельзя моделировать как повторный Spawn: случайные числа читаются из сохранённых полей, а не генерируются этим wrapper заново.

Этот body не доказывает транзакционную загрузку и не откатывает уже прочитанное при ошибке. Унаследованные блоки, восстановление engine entvars и внешний restore-dispatch учитываются отдельно по базовому/serializer контракту.

## 0x1009b1d0 — CEnvModel_SaveState

Сохраняет восемь собственных полей CEnvModel после CBaseAnimating_Save. Thiscall(writer*), RET4, EAX сохраняет результат вызываемой функции; native body — 95 байт. Нулевой результат 0x1000eaa0 немедленно возвращается вызывающему.

Далее ECX=writer; WriteFields 0x1011adc0 получает (owner,"CEnvModel",T,0x102140d8,8). Owner равен S+V.targetname при ненулевом string ID targetname (+0x1d0), иначе S+V.classname (+0). Выбор делается по ID, не по первому символу строки. Owner служит диагностическим контекстом, а не девятым сохраняемым полем.

Возвращается EAX WriteFields без дополнительной проверки. По уже разобранному serializer обычный возврат writer может быть 1 и после предупреждения о переполнении; сам wrapper не подтверждает целостность сохранённого файла. Sequence/frame и spawnflags отсутствуют в этой восьмёрке, но это не означает их отсутствия в унаследованном ENTVARS-блоке.

## 0x100a9ce0 — CEnvModel_RefreshCoopSlotVisibility

Пересчитывает EF_NODRAW для модели, привязанной через V.iuser1 (+0x248) к одному из первых четырёх клиентских слотов. Thiscall без stack args; body 302 байта. Если iuser1==0, немедленно выходит без чтения cvar, обхода клиентов и записи effects.

При ненулевом iuser1 получает `mp_copsalwaysvisible` через engine CVarGetFloat 0x1022302c. Возвращённый ST0 сначала округляется в float32. Четыре локальных признака присутствия инициализируются результатом ordered `cvar > 0`; ноль, отрицательное значение и unordered NaN при masked FP exception дают false. Начальное maxClients берётся из gpGlobals+0x90; цикл проходит индексы с 1 до свежего signed maxClients, перечитывая границу после каждого шага.

Для каждого индекса вызывает 0x10119680. NULL result пропускается. Затем требует ordered equality player.pev.fuser4 (+0x264) с нулём: +0 и -0 подходят, ненулевое значение и NaN не подходят. Resolver проверяет допустимый индекс, engine edict и edict.free, затем возвращает private pointer; дополнительных IsPlayer, alive, health, deadflag или team проверок в этом helper нет.

Только подходящий клиент с индексом 1..4 устанавливает свой локальный признак в true и сразу делает `model.effects &= ~0x80`, сохраняя остальные биты. Клиенты с индексом >4 также обходятся, но ничего не меняют. Номер означает физический клиентский слот, не порядковый номер среди подходящих игроков.

После обхода заново читает model.iuser1. При значении 1..4 и false соответствующего признака делает `effects |= 0x80`. При true, либо iuser1 вне 1..4, финальной записи нет. Поэтому `mp_copsalwaysvisible > 0` предотвращает финальное скрытие, но сам по себе НЕ очищает прежний EF_NODRAW: для очистки необходим хотя бы один подходящий игрок в слотах 1..4. Некорректный ненулевой iuser1 также может косвенно очистить флаг во время обхода; итоговая ветка его не исправляет. Если для выбранного слота игрока нет, другой подходящий слот сначала снимет бит, а финальная ветка снова его установит.

Две таблицы переходов 0x100a9e10/0x100a9e20 декодированы и привязаны к native branches. Прямой подтверждённый caller — SetSequence 0x1009bed0, причём только после проверки выбранного sequence string ID на ненулевое значение. Пустая выбранная строка не вызывает эту функцию. Это событийное обновление при выборе sequence, а не доказанный отдельный периодический монитор подключений; Restore напрямую его не вызывает. В таблицу собственных восьми save fields iuser1/effects не входят: они расположены в V.

## 0x100aa780 — env_model_ExportFactoryThunk

PE export `env_model`, ordinal 553, представляет ровно один E9 tail jump в 0x10091960 (5 байт). Сохраняет ABI и результат фабрики, не вызывает Spawn или отдельный конструктор.

Развёрнутый Ghidra C этого export дублирует логику фабрики, но машинный код не содержит второй копии. В каталоге это отдельная адресная запись экспорта; не следует учитывать её как вторую независимую реализацию поведения.

# Таблица сохранения и виртуальные методы

Собственная table начинается по 0x102140d8, восемь 16-байтовых descriptors. Все count=1, flags=0. STRING — type1, INTEGER — type10, BOOLEAN — type12.

| Offset T | Native имя | Type |
| --- | --- | --- |
| 0x110 | m_iszSequence_On | STRING 1 |
| 0x114 | m_iszSequence_Off | STRING 1 |
| 0x118 | m_iAction_On | INTEGER 10 |
| 0x11c | m_iAction_Off | INTEGER 10 |
| 0x104 | m_ChestNumbers | INTEGER 10 |
| 0x108 | number1 | INTEGER 10 |
| 0x10c | number2 | INTEGER 10 |
| 0x100 | m_bIssuedNote | BOOLEAN 12 |

Унаследованный CBaseAnimating отдельно хранит FrameRate/ec, GroundSpeed/f0, LastEventCheck/f4, SequenceFinished/f8 и SequenceLoops/fc. Наличие имени m_bIssuedNote в descriptor не устанавливает место его изменения или выдачу записки: этот путь остаётся отдельной задачей.

| Vtable offset | Target | Роль |
| --- | --- | --- |
| 0x04 / 0x08 | 10017110 / 1000e1f0 | relative scheduler и wrapper |
| 0x2c | 1009e640 | Spawn |
| 0x30 | 10099570 | Precache |
| 0x34 | 10096bc0 | KeyValue |
| 0x38 / 0x3c | 1009b1d0 / 1009a7d0 | Save / Restore |
| 0x40 | 10098900 | ObjectCaps |
| 0x58 / 0x5c | 1000d9d0 / 10094c80 | context wrapper / state getter |
| 0xe0 | 100a0b90 | прямой Think |
| 0xe4 | 1000e2b0 | базовый Touch wrapper |
| 0xe8 | 100a8e80 | прямой Use |

# Связь с ранее разобранной анимацией

SetSequence выбирает Off при bit1, иначе On. Если выбранный ID==0, не выполняет ни visibility refresh, ни смену sequence/frame/loops. Иначе вызывает visibility refresh, LookupSequence, при -1 выдаёт диагностическое сообщение и использует sequence0. Затем frame=0, ResetSequenceInfo, и **перезаписывает** SequenceLoops результатом `selectedAction == 1`: action0/2/прочие выключают loop независимо от флага самой MDL. Историческая краткая карточка указывает принудительный loop для action1; это уточнение фиксирует также обязательную запись false для остальных действий.

Use сначала выполняет существующую ветку chestnums, если T+104!=0: числа number1/number2 увеличиваются на 1, форматируются `%i7%i9`, преобразуются atoi и записываются первому найденному player+0x2040. Эта ветка стоит ДО ShouldToggle и может выполняться даже при отвергнутом ON/OFF. Дальше ShouldToggle(type,~spawnflags&1), смена bit1, SetSequence, относительный think 0.1. Caller/activator/value не выбирают клиентский слот для visibility helper.

Spawn после SetSequence и планирования think 0.1 делает два RandomLong(0,8), сохраняя number1/number2, даже если chestnums==0; при chestnums дополнительно устанавливает bodygroups 1 и 2. Restore этих действий не повторяет. Think продвигает frame и при Finished!=0/Loops==0 завершает работу без следующего scheduling, если selectedAction!=2. При action2 переключает bit1, вызывает SetSequence и продолжает scheduling (обычно 0.1, при flag8 — 0). Ни GetState, ни ObjectCaps не проверяют Finished.

# Финальная сцена c_cof_cabin

Полный BSP и entity lump привязаны к хешам; шесть точных фрагментов заново извлечены и независимо проверены. Из двух объектов с targetname `multiend1` именно индекс 318 содержит перечисленные model outputs; индекс 315 имеет тот же targetname и отдельную цепочку звука/текста/камеры. Их нельзя сливать в один объект.

| BSP index / targetname | Model | On | Off | Output от manager 318 |
| --- | --- | --- | --- | --- |
| 191 / e1simonmdl | models/cutscene/doctor_irl3.mdl | doc3_scene1 | doc3_scene1 | 0 секунд |
| 319 / doormdl | models/cutscene/mandoor.mdl | e1kam1idle | e1kam1 | 0.9 секунды |
| 322 / polis2mdl | models/cutscene/epolis2.mdl | e1kam1 | e1kam1 | 1 секунда |
| 323 / polis1mdl | models/cutscene/epolis1.mdl | e1kam1 | e1kam1 | 1 секунда |

Все четыре фрагмента не задают spawnflags, action On/Off, chestnums или iuser1. При обычных нулевых начальных значениях (это условие, не runtime-наблюдение) Spawn выбирает On; TOGGLE от manager переключает на Off. Поэтому дверь меняется с `e1kam1idle` на `e1kam1`; у трёх персонажей имя On и Off одинаково, но SetSequence всё равно сбрасывает кадр и информацию последовательности, то есть запускает её заново. По тому же условию iuser1=0 helper видимости сразу выходит, а action0 отключает loop.

Задержки отсчитываются от реального старта manager, не от начала карты. В manager 318 также есть `polis1mdl_vis` и `polis2mdl_vis` на 1 секунде: это отдельные получатели env_customize, не сама анимация модели. При описанных ранее обычных mode/defaults manager сохраняет порядок равных задержек из исходных pairs. Полная визуальная последовательность требует проверки остальных receivers, модели/MDL sequence metadata, runtime defaults и engine scheduling.

# Что остаётся

- Полный путь m_bIssuedNote и игрового значения player+0x2040; не выводить назначение лишь из имени поля.
- Подтверждение engine zero-init/default keys, сохранения entvars и поведения восстановления всей сцены.
- MDL sequence existence, timing/events/bodygroups и фактическое воспроизведение кадров.
- Камеры, env_customize и звуковые receivers финальной сцены; их порядок между разными сущностями в кадре.
- Поведение engine API, FP exception masks и графический результат — вне этого статического пакета.

Исторические заметки сохранены. Новых игровых исходников или изменений ресурсов этот этап не создаёт.
