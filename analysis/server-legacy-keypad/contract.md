# Legacy keypad — PASS106

Статический разбор оригинального server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 22 новых адреса, полный сохранённый C и native диапазоны; 2 вспомогательных тела и 3 окна caller/registration. Машинные байты, PE exports, RTTI, vtables, строки и save descriptors закреплены evidence.json. Это анализ поведения, не восстановленные компилируемые исходники и не проверка в игре.

Обозначения: K — CCofKeypad; V=entity.pev (+4); A — activator; P — player private data. Четыре Use-аргумента подтверждены RET 0x10, даже где Ghidra показывает один/ни одного. 100125e0 — фабрика/получение CBasePlayer, а не безопасный RTTI-cast: имеющийся private data возвращается без проверки типа, при его отсутствии возможна аллокация. Аналогично фабрики K. Имена новых методов описательные; имена классов подтверждены RTTI.

## Протокол и навигация

Это старая семья cof_keypad/2/3/4, не CKeypadNew. Уже разобранная CKeypadNew с собственной строкой ввода, Win32 keyboard polling и другими полями находится в analysis/server-entity-lifecycle/contract.md. Команда `keypadnumber` идёт именно в 100e5890: native окно 10019409..1001944d выполняет atoi(Cmd_Argv(1)), получает P через 100125e0(V), вызывает thiscall Submit(P,parsed). Локально нет argc/NULL-P/distance/UI-owner проверки. Диспетчер 10018d60 целиком этим пакетом не закрывается.

RegUserMsg `Keypad` имеет размер 3 и ID в 1022658c. Сообщения ниже MSG_ONE с P.edict: три BYTE, без строк. Точный смысл client UI flags требует отдельного decoder audit; здесь фиксируются wire значения. В рассмотренных серверных Use/Submit нет EnableControl, SetView, изменения hideHUD или P+1ea0. Нельзя переносить блокировку управления из новой панели по аналогии.

| Вход | Получатель | Изменение кода/type | Keypad bytes |
|---|---|---|---|
| CCofKeypad::Use | activator-player | нет | P.type,0,1 |
| CCofKeypad2::Use | activator-player | 2791..2799 / 1 | P.type,0,0 |
| CCofKeypad3::Use | activator-player | код сохранён / 2 | P.type,0,0 |
| CCofKeypad4::Use | первый player | 5247 / 2 | P.type,0,0 |
| Submit success | P команды | после End код=9999 | P.type,1,0 |
| Submit failure | P команды | без изменения | сообщения нет |

PLAYER descriptors: m_iKeypadNumber +2040 type10 count1; m_iKeypadType +2044 type10 count1. CCofKeypad m_IsCorrect +dc type12 count1; native обращается BYTE. Варианты 2/3/4 имеют другие vtables и размер 368h, нельзя считать их наследниками с тем же полем dc только по именам. Их Save/Restore slots идут в 100c1ec0/100c19a0; здесь закреплены адреса, но не заявлен новый разбор наследуемых тел.

## 0x10090be0 — CCofKeypad_GetOrCreatePrivateData

Фабрика CCofKeypad: принимает entvars*, возвращает существующий edict private data либо выделяет E0h байт и записывает vtable 101c09a4 и pev +4. RTTI .?AVCCofKeypad@@ связывает её с Use100a71a0, Spawn1009dae0, Save1009aec0, Restore1009a5d0, Precache100992a0 и ObjectCaps100988e0.

При NULL V вызывает CreateEntity и использует edict+80h. Затем V+20c -> edict, edict+7c -> private data. Повторный путь не проверяет класс. Новая память запрашивается AllocEntPrivateData(edict,E0h), другие поля не инициализируются явными инструкциями; Spawn не вызывается. Ошибки не превращены в безопасный NULL-return: CreateEntity failure оставляет NULL V для dereference; AllocEntPrivateData failure обнуляет EAX, затем пишет [EAX+4]. Нельзя приписывать фабрике сброс m_IsCorrect.

## 0x10090ac0 — CCofKeypad2_GetOrCreatePrivateData

Фабрика CCofKeypad2 выделяет 368h байт, ставит vtable 101c4da8 и pev +4; существующий private data возвращает без проверки класса. RTTI .?AVCCofKeypad2@@, Spawn1009da50 и Use100a6fe0 подтверждены сырыми указателями.

NULL-V/CreateEntity, edict+7c reuse, AllocEntPrivateData и failure dereferences идентичны структуре 10090be0, но проверены в собственном native диапазоне. Явных дополнительных инициализаций/Spawn нет. Save/Restore не используют таблицу CCofKeypad+dc в этой функции; не выводить общий layout по похожим именам.

## 0x10090b20 — CCofKeypad3_GetOrCreatePrivateData

Фабрика CCofKeypad3 выделяет 368h байт, ставит vtable 101c4ff8 и pev +4; существующий private data возвращает без проверки класса. RTTI .?AVCCofKeypad3@@, Spawn1009da80 и Use100a70a0 закреплены.

При NULL V использует CreateEntity, затем edict+80h. edict+7c reuse и AllocEntPrivateData имеют те же незащищённые failure пути, что базовая фабрика: NULL V dereference или запись по адресу4. Другие поля явно не инициализирует, Spawn не вызывает. Это отдельное тело, не alias фабрики2.

## 0x10090b80 — CCofKeypad4_GetOrCreatePrivateData

Фабрика CCofKeypad4 выделяет 368h байт, ставит vtable 101c5240 и pev +4; существующий private data возвращает без проверки класса. RTTI .?AVCCofKeypad4@@ связывает Spawn1009dab0 и Use100a7120.

NULL V вызывает CreateEntity, затем edict+80h; reuse edict+7c обходится без RTTI. Ошибки CreateEntity/AllocEntPrivateData приводят к тем же незащищённым dereference/write4 путям. Код5247 задаётся только Use, не фабрикой. Spawn и дополнительные инициализации здесь отсутствуют.

## 0x100aa380 — cof_keypad_ExportFactoryThunk

PE export cof_keypad — единственный JMP 10090be0. Передаёт исходный entvars* и результат фабрики без собственного стека, проверки или Spawn.

Raw export table и rel32 E9 проверены отдельно; размер/инициализация принадлежат CCofKeypad factory, не экспортной обёртке.

## 0x100aa390 — cof_keypad2_ExportFactoryThunk

PE export cof_keypad2 — единственный JMP 10090ac0, фабрика CCofKeypad2 с аллокацией368h. Собственной логики Use/Spawn нет.

Raw PE name/ordinal/function RVA и rel32 E9 связывают classname с factory; семантику кода279x смотреть в Use100a6fe0.

## 0x100aa3a0 — cof_keypad3_ExportFactoryThunk

PE export cof_keypad3 — единственный JMP 10090b20, фабрика CCofKeypad3. Сохраняет входной ABI и результат без собственных действий.

Имя экспорта подтверждено PE, переход подтверждён native. Установка type2 и сохранение прежнего кода находятся в Use100a70a0, не здесь.

## 0x100aa3b0 — cof_keypad4_ExportFactoryThunk

PE export cof_keypad4 — единственный JMP 10090b80, фабрика CCofKeypad4. Никакого выбора игрока или установки кода внутри thunk нет.

Raw PE и rel32 E9 проверены. Выбор первого player и код5247 находятся в Use100a7120.

## 0x1009a5d0 — CCofKeypad_RestoreCorrectFlag

Restore вызывает базовый 10017f30; при нулевом результате сразу возвращает0. Иначе вызывает reader10117010 с блоком CCofKeypad, this, таблицей102140c8 и count1, возвращая результат reader.

Таблица содержит m_IsCorrect +dc type12 count1 flags0. RET4; отдельного сброса flag, открытия UI или восстановления P2040 здесь нет. PLAYER код/type принадлежат собственной таблице игрока. Строка блока101c4d64 и аргументы подтверждены native.

## 0x1009aec0 — CCofKeypad_SaveCorrectFlag

Save вызывает базовый10018000 и прекращает работу при0. Иначе writer1011adc0 получает diagnostic name STRING(targetname), а при нулевом targetname — STRING(classname), затем блок CCofKeypad, this, descriptor102140c8, count1; результат возвращается вызывающему.

Сохраняется m_IsCorrect+dc type12; targetname берётся из V1d0, classname из V0, string base=gpGlobals+98. Никакого изменения флага/UI/кода игрока. У обоих путей RET4; аргументы native восстановлены несмотря на неполную сигнатуру decompiler.

## 0x100a6fe0 — CCofKeypad2_UseGenerate279x

Use проверяет A.virtual+d0 (IsPlayer), получает P через фабрику100125e0(A.pev), затем на каждом вызове генерирует RandomLong(1,9), форматирует "279%i" в локальный буфер8 и atoi сохраняет в P2040. Ставит P2044=1 и отправляет Keypad(P.type,0,0).

A==NULL перед virtual call не проверяется. Проверка ненулевого P есть после фабрики; её allocation failure semantics отдельно закреплены в support ASM. Остальные Use args и this не используются, RET16. Код всегда перегенерируется, проверки m_IsCorrect/прежнего кода нет. Форматирование1001f160 использует CRT unlimited size; при нормальном результате RandomLong строка2791..2799 занимает5 байт с NUL. Нет EnableControl/SetView/записи P1ea0, activation sound и targets в этом теле.

## 0x100a70a0 — CCofKeypad3_UseSelectType2

Use требует A.IsPlayer и ненулевой P=100125e0(A.pev); устанавливает только P2044=2 и отправляет Keypad(P.type,0,0). P2040 не изменяется: прежний код, включая sentinel9999, сохраняется.

A==NULL не проверяется перед virtual+d0. This/остальные args не используются, RET16. Нет генерации кода, проверки correct, targets, звука или серверного отключения управления. Отличать от варианта4, который перезаписывает код и выбирает первого player.

## 0x100a7120 — CCofKeypad4_UseFirstPlayer5247

Use игнорирует this и все4 аргумента, ищет первый classname player через10118460(NULL,"player"), получает P через100125e0 и при успехе задаёт P2044=2, P2040=0x147f (5247). Отправляет Keypad(P.type,0,0).

Если поиск/P возвращаетNULL, выходит; проверок IsPlayer/activator нет, NULL activator не мешает этому телу. RET16 подтверждает Use ABI. Нет рандома/таймера/correct gate. Multiplayer recipient определяется поиском первого player, а не инициатором.

## 0x100a71a0 — CCofKeypad_UseOpenUI

Если BYTE K.dc!=0, Use сразу выходит. Иначе требует A!=NULL, A.IsPlayer и ненулевой P=100125e0(A.pev), затем отправляет Keypad(P.type,0,1). Код и type игрока, флаг correct и остальные поля не изменяет.

Caller/useType/value не используются, RET16. Нет дистанции, сохранения handle панели/владельца, звука, targets, EnableControl/SetView. Это только guarded server message; визуальное открытие и keyboard capture требуют client decoder. K.dc может снова стать0 после ошибочного Submit — см.100e5890.

## 0x100e5890 — CBasePlayer_SubmitLegacyKeypadCode

Thiscall(P,int entered), RET4. Ищет первую cof_keypad на карте, независимо от ранее открытой панели. При отсутствии Alert(type4,"Error: Can't find keypad entity!\n") и return. Успех требует entered==P2040 и P2040!=9999. Тогда ставит BYTE K.dc=1, показывает ProFont(P,text,5,0), вызывает FireTargets(STRING(K.pev.target),P,P,3,0), отправляет Keypad(P.type,1,0) и только после MessageEnd пишет P2040=9999.

Text при V.message!=0 — VarArgs("%s",STRING(message)); иначе literal CP1251 "Замок на двери открыт.". Аргументы ProFont/FireTargets восстановлены native, в C они потеряны. Для target нет отдельной проверки string index!=0. Между первым flag write и target фабрика K вызывается повторно; последовательность callbacks сохранять, P.type читается уже после FireTargets. Тип use3 — USE_TOGGLE. Нет проверки прежнего K.dc, proximity, связи K с P, session/owner или ограничения четырьмя цифрами в этом теле.

При несовпадении ИЛИ code9999: BYTE K.dc=0, EmitSound(P.edict,channel0,"keypad/keypad_deny.wav",1.0,0.8,flags0,pitch100); ни Keypad-сообщения, ни изменения P.code/type. Следовательно повторная отправка даже9999 после успеха сбрасывает correct у первой панели. Последующий Use вновь проходит gate, хотя code остаётся9999 до нового writer. Это установлено статически, достижимость UI/многопользовательских сценариев отдельно не проверена.

## 0x100a6790 — CCofCodeNote_UseGiveLegacyCodeNote

Use требует лишь A!=NULL, но получателем выбирает первого classname player, затем P через100125e0. Ищет первый из16 слотов с пустым note1 (strlen(P+7e8+(i-1)*120h)==0). Если места нет — return. Для S=P+i*120h копирует 6 байт "nerds\0" в note1 S6c8, page1 S688, sound S708, title S738 и label S778, затем отправляет AddNote(MSG_ONE,P.edict).

Wire: BYTE slot, BYTE1, SHORT P2040, BYTE N.pev.iuser1(+248), затем11 STRING: notes1..4 (6c8,6d8,6e8,6f8), pages1..4 (688,698,6a8,6b8), sound708,title738,label778, End. Остальные строки/байты слота здесь не обнуляются. SHORT ограничивает переданный код16битами; конкретное клиентское представление не выводится из сервера. AddNote variable size=-1, global10226648; регистрация закреплена.

RTTI .?AVCCofCodeNote@@ и vtable101c815c+e8 доказывают класс. Нет IsPlayer(A), duplicate scan, issued flag, чтения notes-файла, handle P630, изменения P.code/type, удаления сущности или cooldown. Повторные вызовы заполняют новые слоты до16, потому что note1 становится непустым. RET16, caller/useType/value не используются. Это отдельный producer от обычного документа PASS104 и computer credential note PASS102.

## 0x1009dae0 — CCofKeypad_SpawnHidden

Spawn сначала вызывает virtual Precache(+30), затем V.solid(+10c)=0, V.effects(+118)=80h и V.movetype(+108)=0. Это невидимая несолидная неподвижная сущность.

80h здесь EF_NODRAW в effects, не FL_NOTARGET во flags. Значение присваивается целиком, не OR. Нет SetModel, SetSize, think/use pointer assignment, записи correct или полей кода игрока. V читается заново после Precache и между записями.

## 0x1009da50 — CCofKeypad2_SpawnHidden

Spawn CCofKeypad2 присваивает V.solid=0, V.effects=80h (EF_NODRAW), V.movetype=0; virtual Precache не вызывает.

Отдельное полное native тело заканчивается RET на1009da77. Нет кода279x/type1, SetModel/SetSize, targets или явного сброса private полей; code/type устанавливаются Use.

## 0x1009da80 — CCofKeypad3_SpawnHidden

Spawn CCofKeypad3 присваивает V.solid=0, V.effects=80h (EF_NODRAW), V.movetype=0. Precache-call отсутствует.

Полный native диапазон доRET1009daa7; нет code/type writes, callback assignments, SetModel или SetSize. Effects перезаписывается, а не дополняется битом.

## 0x1009dab0 — CCofKeypad4_SpawnHidden

Spawn CCofKeypad4 присваивает V.solid=0, V.effects=80h (EF_NODRAW), V.movetype=0 без вызова Precache.

Полный native диапазон доRET1009dad7. Код5247 здесь не устанавливается, player не выбирается; эти действия происходят в Use. Нет SetModel/SetSize или других явных инициализаций.

## 0x100992a0 — CCofKeypad_PrecacheSounds

Precache последовательно вызывает sound helper10116a30 для keypad/keypad_activate.wav, keypad/keypad_deny.wav, keypad/keypad_press.wav. This не используется, собственных writes/условий нет.

Строки по101c4d70,101c4d8c,101b6d68 закреплены из PE; после трёх вызовов cleanup12 и RET. Precache не воспроизводит звуки, не отправляет сообщения, не открывает интерфейс. Где звучат activate/press, этот метод не доказывает.

## 0x100988e0 — CCofKeypad_ObjectCapsDiscardMoveWithResult

ObjectCaps берёт parent/move-with pointer this+14; если ненулевой, вызывает его virtual ObjectCaps(+40), но затем всегда обнуляет EAX и возвращает0.

Это не наследование parent caps: результат вызова отбрасывается, возможные побочные эффекты остаются. Нет собственного capability bit/use-distance logic. Доказаны NULL branch100988e5, virtual100988e9 и XOR EAX100988ec.

## Следующие связи и границы

Закрытые22 тела не ставить снова в pending. Дальше: lifecycle/export CCofCodeNote (Spawn1009d770 и его factory/classname), прочие writers P2040/P2044 (сохранённые C10028c40,1007d430,100a8e80,100b0eb0 и другие caller sites; это не исчерпывающий native xref список), client Keypad/AddNote декодеры и клавиатурные flags, сценарии сохранения/перезагрузки и нескольких игроков. CKeypadNew отдельно уже разобран в server-entity-lifecycle; незакрытый export10020000 можно проверить вместе с соседними экспортами. Yes/No и прочие диалоги — отдельная очередь. Сохранённый корпус не покрывает все функции игры; счётчик REVIEW не означает runtime equivalence.
