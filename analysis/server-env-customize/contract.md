# CEnvCustomize: применение свойств и связи финальной сцены

Статический разбор оригинального server hl.dll (SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`). 12 новых адресов; Ghidra C сопоставлен с полными диапазонами x86 и таблицами PE. Это контракт для будущего восстановления, не готовая реализация и не результат запуска игры. Вспомогательные функции повторно в прогресс не засчитываются.

Обозначения: T — CEnvCustomize, Q — выбранный объект, V — entvars по object+4, S — база строк gpGlobals+0x98, M — результат Q.virtual+0x78 (monster pointer). Адреса и смещения ниже шестнадцатеричные; значения режимов десятичные. Порядок операций и необычные ветви оригинала намеренно сохранены.

# Быстрая навигация

| Задача | Адрес |
|---|---|
| Выбор всех получателей, удаление контроллера | 10113720 |
| Модель, размеры, анимация, видимость, solid и AI | 10108f00 |
| Значение 0/1/2/3/4/5 и входной USE_TYPE | 1010b4a0 |
| Контроллеры костей и значение-сентинел 1024 | 10110290 |
| Поля карты, алиас цвета крови | 1010bfd0 |
| Создание, Spawn, Precache | 10107830, 101106e0, 1010ee90 |
| Сохранение и восстановление | 1010fa90, 1010f430 |
| ObjectCaps и экспорт | 1010e950, 10115ca0 |

# Поля и сериализация

Все 16 записей таблицы `1021a090`: count=1, flags=0. Типы: FLOAT=0, STRING=1, INTEGER=10. Радиус есть в данных, но не читается Use/Apply этой реализации.

| T+ | Имя в таблице / ключ карты | Тип |
|---|---|---|
| dc | m_flRadius | FLOAT |
| e0 | m_iszModel | STRING |
| e4 | m_iClass | INTEGER |
| e8 | m_iPlayerReact | INTEGER |
| ec | m_iPrisoner | INTEGER |
| f0 | m_iMonsterClip | INTEGER |
| f4 | m_iVisible | INTEGER |
| f8 | m_iSolid | INTEGER |
| fc | m_iProvoked | INTEGER |
| 100 | m_voicePitch | INTEGER |
| 104 | m_iBloodColor; также ключ m_bloodColor | INTEGER |
| 108 | m_fFramerate | FLOAT |
| 10c/110/114/118 | m_fController0/1/2/3 | FLOAT, отдельные записи |

V.body+114 и V.skin+110 — свойства самого контроллера, которые Apply копирует получателю. Они не совпадают с T+114/T+110, где находятся float-контроллеры костей. V.frame+134 не копируется, хотя в BSP присутствует ключ frame=-1. Параметры entvars обрабатывает общий путь загрузки, а не 17 собственных ветвей KeyValue.

# Режимы логических свойств

| policy | incoming ON=1 | OFF=0 | Любой иной incoming, включая SET=2 и TOGGLE=3 |
|---|---|---|---|
| 0 и любые кроме 1..5 | значение policy без изменений | то же | то же |
| 1 | включить | включить | включить |
| 2 | выключить | выключить | выключить |
| 3 | инверсия current | инверсия current | инверсия current |
| 4 | включить | выключить | инверсия current |
| 5 | выключить | включить | инверсия current |

Результат 1 означает включить, 2 — выключить. Все остальные значения Apply игнорирует. Инверсия вычисляется как `1 + (current != 0)`: принимается любой ненулевой битовый флаг, не только единица. USE_SET не читает float value; в policy 4/5 он тоже переключает состояние.

# Флаги самого контроллера

| V.spawnflags | Поведение |
|---|---|
| 0x1 | Разрешить Apply к M с состоянием +224==8; без флага вся обработка такого получателя пропускается |
| 0x2 | После Use вызвать общий UTIL_Remove(T), даже если никого не нашли |
| 0x4 | Диагностика через AlertMessage(1,...) |

Флаг 0x1 проверяет конкретное monster state 8, а не health/deadflag. Видимость не является проверкой живости. Этот класс не задаёт собственный Think, таймер, Touch, проверку master или задержку.

## 0x10107830 — CEnvCustomize_CreatePrivateData

Фабрика CEnvCustomize: выделяет 0x11c байт, устанавливает vptr 0x101e12d0 и entvars в T+4; существующее private data возвращает без повторной инициализации. Полный native диапазон 92 байта, cdecl с результатом EAX.

При NULL entvars вызывает CreateEntity и при успехе использует edict+80. Далее читает V+20c и edict+7c; при отсутствии private data вызывает PvAllocEntPrivateData(edict,0x11c). Собственные поля, включая -1-сентинелы, фабрика явно не инициализирует. Ошибочные ветви оригинала небезопасны: CreateEntity failure приводит к разыменованию NULL entvars; allocator failure — записи V по адресу 4. Не подменять контракт безопасной фабрикой при сравнении поведения; исправление такого дефекта — отдельное решение будущего порта.

RTTI: COL 10201644, type descriptor 1021f990, строка .?AVCEnvCustomize@@. Таблица: Spawn+2c=101106e0, Precache+30=1010ee90, KeyValue+34=1010bfd0, Save+38=1010fa90, Restore+3c=1010f430, ObjectCaps+40=1010e950, Use+e8=10113720. Think/Touch остаются базовыми wrappers 1000e2a0/1000e2b0; GetState+5c=1000d9e0.

## 0x10108f00 — CEnvCustomize_ApplyToEntity

Применяет настройки T к Q в фиксированном порядке: corpse gate, модель с сохранением bbox, четыре bone controller, framerate, body, skin, visible, solid, затем monster-specific blood/voice/class/player reaction/prisoner/monsterclip/provoked. ABI thiscall ECX=T, stack(Q,useType), RET 8; Q не проверяется на NULL внутри функции.

Сначала M=Q.virtual+78. Без spawnflag 1 при M!=NULL и M+224==8 выходит, не меняя ни видимость, ни остальные поля. Debug 4 сообщает corpse. M захватывается до смены модели и дальше не запрашивается заново.

При T+e0!=0 сохраняет старые Q.V.mins(dc..e4) и maxs(e8..f0), вызывает SetModel(Q.edict,S+T.e0), затем 1011a030/SetSize со СТАРЫМИ границами. Изменение модели не означает пересчёт bbox, сброс frame/sequence или ResetSequenceInfo. Далее вызывает 10110290(T.controller0..3,индекс 0..3,Q).

T+108 копируется в Q.V+13c, если значение не равно -1.0; native UCOMISS/LAHF/test AH,44/JNP пропускает только упорядоченное равенство, NaN проходит в запись (при обычных masked FP exceptions). Body копируется из T.V+114, кроме -1. Skin из T.V+110: -1 пропуск, -2 переключает Q.skin между 0 и 1 (любое ненулевое старое →0), -99 пишет -1, остальные — прямое значение.

Visible передаёт resolver текущий `~(Q.effects>>7)&1`: результат 1 очищает только EF_NODRAW=80, 2 устанавливает его. Solid получает `(Q.solid!=0)`: результат 2 пишет SOLID_NOT=0; 1 пишет SOLID_BSP=4 при первом символе текущего model string '*', иначе SOLID_SLIDEBOX=3. Исходный subtype solid не запоминается; SetOrigin/SetSize для этого переключения отдельно не вызывается.

При M!=NULL: ненулевой T.bloodColor → M+31c; voicePitch>0 действует только при точном classname monster_barney, monster_scientist или monster_sitting_scientist, пишет Q+370. Ненулевой class → M+350; после этого при валидном EHANDLE M+184 очищает его через 10017740(NULL) и устанавливает M+180 bit10000. Валидность здесь — ненулевой edict и совпадение serial, а не отдельная проверка health/free/private data. PlayerReact копируется в M+354 кроме -1.

Prisoner resolver использует M.V.spawnflags&10. Включение OR10 и, только при валидном M+184, очистка handle + M.conditions180|10000; выключение только AND~10. Monsterclip resolver работает с M.V.flags&800000, устанавливает/очищает этот бит. Provoked работает с M+2ec&1, устанавливает/очищает bit1. Никаких проверок диапазона для класса, blood color, pitch, body, skin и framerate здесь нет; debug-ветви не заменяют проверки. Семантические имена AI-полей согласуются с существующим разбором, конкретные значения отношения и прочие consumers остаются за его границами.

## 0x1010b4a0 — CEnvCustomize_ResolveBooleanPolicy

Разрешает policy 3/4/5 в команды включения/выключения по таблице выше; прочие значения возвращает как есть. thiscall ECX=T, stack(policy,current,useType,label), RET 10h, полный результат EAX. float value отсутствует.

При debug 4 и результате 1/2 печатает label=YES/NO. Toggle проверяет current!=0, поэтому входные маски prisoner=10 и monsterclip=800000 работают без нормализации. ON/OFF различаются только целочисленным useType==1/0; SET, TOGGLE и остальные значения идут по общей инверсии для policy 4/5.

## 0x1010bfd0 — CEnvCustomize_KeyValue

Распознаёт 17 регистрозависимых ключей для 16 собственных полей. m_iszModel использует AllocString, целочисленные настройки — atoi(1016b55e), radius/framerate/controller0..3 — atof(1016f5ec) с сохранением ST0 в float32. Успешная ветвь пишет KeyValueData+0c=1; неизвестный ключ передаёт базовому 1000dba0. RET 4.

Ключи и смещения перечислены в таблице. m_bloodColor и m_iBloodColor ведут в одну запись T+104; это не два разных свойства. Первые три сравнения inline strcmp, остальные используют точное равенство 1000aba0. В этом методе нет clamp, замены нулей на -1 или проверки конечности float. Значение m_flRadius принимается и сохраняется, но не создаёт spatial filter в Use/Apply. Нельзя автоматически считать отсутствующее поле нейтральным: например, framerate=0 и body/skin=0 меняют получателя, тогда как -1 их оставляет.

## 0x1010e950 — CEnvCustomize_ObjectCaps

Возвращает EAX=0. Если T+14 ненулевой, сначала вызывает его virtual+40 ради побочных эффектов, затем отбрасывает результат. 15 байт, thiscall, RET без stack-аргументов.

Этот override не возвращает унаследованную маску capabilities и не выполняет OR/AND с ней. Значение ObjectCaps не следует путать с состоянием видимости Q.

## 0x1010ee90 — CEnvCustomize_Precache

При ненулевом T+e0 передаёт S+model в helper 10116990; при нуле ничего не делает. 31 байт, RET, результат helper классом не сохраняется.

Helper проверяет непустой путь, пропускает '*'-brush model, для остальных пробует LoadFileForMe(path,NULL), освобождает успешный буфер и вызывает PrecacheModel; при отсутствующем файле возвращает 0. Эта подготовка не вызывает SetModel на T или на будущих получателях. Apply позднее всё равно использует настроенную строку; нет собственной проверки успешного precache в CEnvCustomize.

## 0x1010f430 — CEnvCustomize_Restore

Вызывает CBaseEntity::Restore 10017f30; при нулевом результате возвращает 0. Иначе вызывает reader 10117010 на restore object с class tag CEnvCustomize, T, таблицей 1021a090 и количеством 16. Возвращает полный EAX reader, RET 4; 49 байт.

Собственная часть не вызывает Spawn, Use или Apply и не перекладывает восстановленные настройки в другие объекты. Базовый Restore имеет отдельное восстановление entvars/private fields и условную перезагрузку собственной V.model; это не применение T.m_iszModel к целям. Последовательность base→own table не следует менять на повторную загрузку BSP-defaults.

## 0x1010fa90 — CEnvCustomize_Save

Сначала CBaseEntity::Save 10018000. При отказе возвращает 0; при успехе пишет 16 собственных полей через 1011adc0 с class tag CEnvCustomize и instance name из V.targetname либо V.classname, если targetname отсутствует. 95 байт, thiscall, RET 4, результат writer остаётся в EAX.

Сериализуются все настройки, включая неиспользуемый здесь radius. Это не снимок изменённых целевых объектов, не undo-список, не сохранение списка получателей и не таймер. Их состояния сохраняет общий механизм объектов независимо.

## 0x10110290 — CEnvCustomize_ApplyBoneController

thiscall ECX=T, stack(float value,int index,Q), RET 0ch. Ghidra ошибочно скрывает третий stack-аргумент; native 101102b7 загружает Q в ECX перед вызовом Q.SetBoneController 1000eb70. Упорядоченный ноль (включая -0) — пропуск; упорядоченное 1024.0 означает передать 0.0; остальные значения, включая NaN при masked exceptions, передаются без изменения.

Индекс не ограничивается внутри helper; Apply вызывает ровно 0,1,2,3. Вызов 1000eb70 возвращает ST0, который тут сразу удаляется FSTP ST(0). Debug 4 печатает исходный индекс и значение (для sentinel — literal 0). Нет записи контроллера в сам T, интерполяции, dt или нормализации угла на этом уровне; детали MDL controller conversion находятся ниже в 1000f880.

## 0x101106e0 — CEnvCustomize_Spawn

Пятибайтовый virtual tail: MOV EAX,[ECX]; JMP [EAX+30]. Для подтверждённого vptr это CEnvCustomize::Precache 1010ee90.

Нет инициализации sentinel -1, начального применения эффектов, установки NODRAW/solid/movetype, callback или таймера. Одного размещения env_customize на карте недостаточно, чтобы скрыть указанную модель; нужен Use. Не приписывать фабрике/Spawn редакторские значения BSP по умолчанию.

## 0x10113720 — CEnvCustomize_Use

Выбирает получателей и немедленно применяет к каждому Apply(Q,incomingUseType). ECX=T, stack(activator,caller,useType,float value), RET 10h; caller/value не используются. Если V.target отсутствует, применяет к activator; при NULL activator только возможная диагностика.

Если V.target задан, сначала полностью проходит resolver 10118500(cursor,S+target,activator), затем ВСЕГДА проходит classname resolver 10118460(NULL,S+target) и его продолжение. Второй проход не является fallback при отсутствии первого. Повторы не устраняются, поэтому совпадение объекта по обоим критериям способно применить policy 3/4/5 или skin=-2 дважды. Строка target заново читается после каждого Apply; не делается snapshot набора, не проверяется radius, расстояние, master или заранее сохранённое состояние.

Первый resolver отдельно понимает точный '*locus': возвращает activator на первом подходящем шаге, затем NULL по сравнению engine edict offsets (pfnEntOffsetOfPEntity, не IndexOfEdict); обычные имена идут через 10118590 с его existing custom-name lookup 10118980 и fallback targetname. Для classname используется engine FindEntityByString и пропуск edict без private data. Не сводить весь первый проход к простому strcmp targetname.

Если оба прохода пусты и debug 4 включён, вызов AlertMessage имеет ДВА %s в строке 101e1438, но native кладёт только ОДИН строковый аргумент (S+target) в 1011385a. Второй аргумент не сформирован. Это диагностический дефект оригинала; возможный мусор/сбой не подтверждён запуском. Остальные сообщения контроллера имеют свои обычные аргументы.

В общем хвосте заново читает flags. При flag2 вызывает 10119900(T), даже если activator отсутствовал, цели не найдены или Apply пропустил corpse. Helper помечает FL_KILLME=40000000 и очищает targetname после общего cleanup; это не немедленный engine FreePrivateData. Use не вызывает UseTargets и не передаёт value в настройки. Нет собственной защиты от повторного входа/повторного Use до удаления.

## 0x10115ca0 — env_customize_ExportThunk

PE экспорт env_customize, ordinal 536, пятибайтовый E9 tail-jump на фабрику 10107830. Это не второе тело создания объекта и не непосредственный обработчик Use.

Ghidra разворачивает factory-like псевдокод в экспорте, но физический диапазон состоит из единственного перехода. ABI и результат остаются фабричными; размер объекта подтверждён в цели перехода.

# Проверенные связи c_cof_cabin.bsp

BSP SHA-256 `dc15282bab893872686d21354b7dd41eac8d4c17412f23bc6c40380f0b6c3368`; entity lump offset 6194224, length 53945, SHA-256 `2ef0de1ab21a5b50816d6a5aa4548bc41165875962d2aca0b3fc1a5ea813fe7c`. Индексы — нумерация с нуля в исходном lump, не runtime edict IDs. В evidence сохранены все 8 env_customize и связанные исходные объекты/менеджеры, всего 16 фрагментов.

| Индекс | Контроллер | target | visible | Найденный исходный получатель |
|---|---|---|---|---|
| 253 | skybox_inv | skybox | 2 | 276 env_model sky_sphere4.mdl |
| 254 | skybox_vis | skybox | 1 | 276 env_model sky_sphere4.mdl |
| 316 | polis2mdl_inv | polis2mdl | 2 | 322 env_model epolis2.mdl |
| 317 | polis1mdl_inv | polis1mdl | 2 | 323 env_model epolis1.mdl |
| 320 | polis2mdl_vis | polis2mdl | 1 | 322 |
| 321 | polis1mdl_vis | polis1mdl | 1 | 323 |
| 332 | doc_vis | e1simonmdl | 1 | 191 env_model doctor_irl3.mdl |
| 333 | doc_inv | e1simonmdl | 2 | 191 |

У всех восьми radius=1024, playerReact/framerate/voicePitch/frame/skin/body=-1; spawnflags, controllers, solid, class, prisoner, monsterclip, provoked, bloodColor и replacement model не заданы. При обычном нулевом выделении private data последние опции нейтральны; эта предпосылка о движке отделена от явно прочитанных BSP-значений. Модель и последовательность этими восемью контроллерами не меняются, frame не копируется. Видимость policy1/2 задаётся безусловно относительно incoming USE_TYPE, не инвертируется.

multiwin 324: doc_vis, polis1mdl_inv и polis2mdl_inv имеют delay0. Его два ключа 2polis1mdl_inv и 2polis2mdl_inv также delay0, но объектов с такими targetname/classname в исходном lump нет; не переименовывать их молча и не считать алиасами без доказательства в resolver/runtime. multiend1 manager318: polis2mdl_vis и polis1mdl_vis delay1; skybox_vis delay34. Сам manager318 запускается multiwin через имя multiend1 с delay1, наряду с отдельным одноимённым manager315. Это относительные задержки разных менеджеров, не абсолютные wall-clock отметки. Анимационные Use на polis1mdl/polis2mdl — отдельные outputs manager318; их нельзя заменять одним visibility event.

В lump target skybox/e1simonmdl/polis1mdl/polis2mdl однозначно относится к указанным env_model; совпадений по classname с этими четырьмя строками нет. Это описание исходного BSP, не обещание отсутствия динамически созданных объектов. Рендер sky sphere renderfx137, длительности/события MDL и дальнейшее взаимодействие видимости с Think модели требуют отдельных разборов.

# Проверка и оставшиеся границы

capture.py воспроизводит полные диапазоны C/ASM, исходные bytes/table/literals и BSP-фрагменты. verify.py независимо сопоставляет PE sections, проверяет byte continuity, native semantic checkpoints, branch displacements/direct calls, vtable/RTTI, дескрипторы, export, API offsets и отдельным token walk сверяет BSP. write_notes.py переносит 12 адресных карточек в каталог; support не увеличивает REVIEW.

Не закрыто этим пакетом: все consumers AI enum/state/relationship, преобразование bone-controller в MDL 1000f880, custom-name resolver 10118980 в иных сценариях, engine allocation/defaults, повторный вход через callbacks и динамическое удаление, визуальная эквивалентность/длительности сцен. Radius не используется в подтверждённых Use/Apply; это не утверждение об отсутствии любых иных читателей по всему бинарнику. Исходные DLL/BSP не менялись; игра не запускалась, реализации в игру не переносились.
