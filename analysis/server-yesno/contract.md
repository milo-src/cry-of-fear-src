# CCofYesNo и завершение CCofCodeNote — PASS107

Статический анализ оригинального server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 12 новых адресов, 3 вспомогательных полных тела, 2 окна commands/registration; evidence.json закрепляет C, ASM, PE exports, RTTI, vtables, строки, поля сохранения и engine slots. Бинарник не исполнялся. Это описание native поведения, не готовые исходники или доказательство runtime equivalence.

Y — CCofYesNo, V=Y.pev(+4), A — аргумент ответа/activator, P — private data игрока. 100125e0 — фабрика/получение CBasePlayer, не безопасный cast: reuse не проверяет тип. В Use требуется IsPlayer; Yes/No допускают непустой A с IsPlayer=false и всё равно доходят до cvar/targets. Названия методов описательные; классы подтверждены RTTI.

## Связи команд, протокола и сохранения

ClientCommand native1001c9d3..1001cb86: `yesnoactivate` вызывает Yes100a9e30; `yesnono` вызывает No10098750. Обе ветки получают P из command entvars и проверяют ненулевой результат; берут atoi(Cmd_Argv(1)), PEntityOfEntIndex; при NULL пробуют PEntityOfEntOffset(0), затем проверяют edict/private data. Берут V=private.pev, V.containing edict и его classname; требуется точное case-sensitive `cof_yesno`. После этого factory10018680(V) и handler(Y,P). Между factory и handler нет NULL-check. При NULL V.containing код формирует0 и затем dereference; это не полноценная валидация повреждённой entity.

В этих ветках нет argc, range, distance, проверки ранее открытого окна, ownership, одноразового token или повторной проверки требований. Сохранённый entity index не serial-bearing EHANDLE; serial в этом пути не сравнивается. Общие предшествующие gates ClientCommand целиком здесь не закрываются. Не делать из локального анализа утверждение о сетевой достижимости во всех режимах.

RegUserMsg `YesNo`, size=-1, global102265c4. Use отправляет MSG_ONE(P.edict): STRING STRING(V.message), SHORT IndexOfEdict(Y.edict), End. Это имя/путь tga для клиента согласно error string, но реальный asset load/render/input здесь не исследован. Server handler Yes/No сам не отправляет сообщение закрытия и не делает EnableControl/SetView.

| KeyValue | Поле Y | Descriptor / тип |
|---|---|---|
| weaponneed | dc | m_sWeapon / string_t1 |
| itemneed | e0 | m_sItem / string_t1 |
| noitemmsg | e4 | m_sNotHaveWeaponMessage / string_t1 |
| notrigger | e8 | m_sNoTrigger / string_t1 |
| cvarset | ec | m_sCvar / string_t1 |
| cvarsetno | f0 | m_sCvarNo / string_t1 |
| cvarvalue | f4 | m_cvarvalue / integer10 |
| cvarvalueno | f8 | m_cvarvalueno / integer10 |

Save table10214158 содержит8 записей count1/flags0 в порядке f4,ec,dc,e0,e4,e8,f0,f8. Message, target, targetname, spawnflags — entvars; отдельный session/owner в этих8 полях отсутствует. `ryesno` — точное особое targetname, не classname: Use заранее обнуляет P.velocity.x/y, ставит P.fuser3=1; оба ответа для player ставят fuser3=0. Вертикальную скорость не меняет. Потребители fuser3/смысл физической блокировки остаются отдельным исследованием.

## 0x10090760 — CCofCodeNote_GetOrCreatePrivateData

Фабрика CCofCodeNote принимает entvars*, возвращает существующий edict+7c private data либо выделяет DCh байт и записывает vtable101c815c и pev+4. RTTI .?AVCCofCodeNote@@ связывает Use100a6790, разобранный PASS106, со Spawn1009d770.

NULL V вызывает CreateEntity и преобразует edict в V=edict+80h. Reuse не проверяет тип; allocation только ставит два указателя, Spawn/Use не вызываются. CreateEntity failure приводит к NULL-V dereference, allocation failure — XOR EAX затем write[EAX+4]. Вtable Save/Restore — базовые10018000/10017f30, KV1000dba0, Precache1000df90; собственных code/issued полей фабрика не задаёт. Код для AddNote берётся у player в Use, а не хранится здесь.

## 0x100aa100 — cof_addcodenote_ExportFactoryThunk

PE export cof_addcodenote — 5-байтовый JMP10090760. Связывает map classname с CCofCodeNote factory, без собственной инициализации или создания архивной записи.

Ghidra C показывает развёрнутую фабрику, однако объявленный и проверенный native range содержит только E9 rel32. Для ABI и побочных эффектов использовать native маршрут в10090760, не считать thunk вторым исполняемым конструктором. Export name/RVA проверены по raw PE.

## 0x1009d770 — CCofCodeNote_SpawnHidden

Spawn вызывает virtual Precache(+30), затем V.solid(+10c)=0, effects(+118)=80h (EF_NODRAW), movetype(+108)=0. Это невидимая несолидная неподвижная сущность, выполняющая выдачу через Use.

Effects присваивается целиком. Нет SetModel/SetSize, selection player, чтения кода, изменения archive/issued/handle, RemoveEntity. Vtable штатного класса указывает Precache1000df90; вызов всё равно virtual. Вместе с factory/export и Use PASS106 замыкает локальный lifecycle code-note; клиентская обработка AddNote и сценарии карты остаются отдельно.

## 0x10018680 — CCofYesNo_GetOrCreatePrivateData

Фабрика CCofYesNo выделяет FCh байт, ставит vtable101a743c и pev+4; reuse edict.private data не проверяет класс. RTTI .?AVCCofYesNo@@ связывает KV10096830, Spawn1009e1d0, Use100a8140, Save1009b050, Restore1009a6d0.

NULL V/CreateEntity, edict+80h/7ch и failure dereferences идентичны структуре других фабрик, проверены собственным native телом. При allocator failure запись по адресу4; при CreateEntity failure dereference NULL V. Собственных явных сбросов восьми полей, вызова Spawn или открытия окна нет. Use slot+e8, базовые Precache1000df90 и Caps1000df20.

## 0x100aa630 — cof_yesno_ExportFactoryThunk

PE export cof_yesno — JMP10018680 без собственного стека/условий/Spawn. Только связывает classname с CCofYesNo factory.

Как у cof_addcodenote, сохранённый C разворачивает factory, а native range —5 байт E9. Export и rel32 проверены. Этот адрес не выполняет Yes/No и не отправляет user message.

## 0x1009a6d0 — CCofYesNo_RestoreFields

Restore вызывает базовый10017f30 и при0 возвращает0. Иначе вызывает reader10117010(block="CCofYesNo",this,table10214158,count8) и возвращает его результат; RET4.

Восстанавливает6 string_t и2 integer поля таблицы; явных дополнительного сброса/cvar writes/targets/открытия окна нет. Entity message/target и прочие базовые поля обрабатываются наследуемым restore. Таблица/имя блока101c6108 подтверждены native и raw descriptors.

## 0x1009b050 — CCofYesNo_SaveFields

Save вызывает базовый10018000; при0 прекращает запись. Иначе writer1011adc0 получает diagnostic STRING(V.targetname) при ненулевом индексе, иначе STRING(V.classname), блок CCofYesNo, this, table10214158,count8; возвращает результат writer, RET4.

Targetname находится V1d0, classname V0, string base gpGlobals+98. Не смешивать diagnostic name с сохраняемым m_sNoTrigger+e8 или target V1cc. Все8 полей и порядок таблицы закреплены; функция ничего не запускает и не меняет cvars.

## 0x1009e1d0 — CCofYesNo_SpawnValidateImage

Spawn вызывает virtual Precache, затем solid0/effects80h/movetype0. Если V.message==0, выводит Alert(type1,"YesNo error! YesNo with no tga at %f %f %f!\\n",double origin.x,y,z).

Это диагностическое сообщение, а не удаление сущности или ошибка возврата. Ненулевой string_t считается достаточным: существование файла и непустота STRING не проверяются. Нет SetModel/SetSize, default image или сброса requirements/cvars. Native доRET1009e248 полностью проверен.

## 0x10096830 — CCofYesNo_KeyValue

Обрабатывает8 ключей из таблицы выше:6 строковых значений преобразует AllocString, cvarvalue/cvarvalueno — atoi в целые f4/f8. Каждый распознанный ключ ставит KeyValueData.handled(+c)=1 и возвращает; неизвестный передаёт базовому1000dba0.

Сравнения точные case-sensitive (первые3 inline, остальные helper1000aba0), отрицательные/нечисловые значения отдельно не проверяются, floating text не парсится как float. При применении cvar целое позже конвертируется в float. Собственных message/target/spawnflags ключей здесь нет: fallback. RET4; указатели KeyValueData/key/value принимаются без локальных NULL guards.

## 0x100a8140 — CCofYesNo_UseCheckRequirementsAndOpen

Use(Y,A,caller,useType,value), RET16: требует A!=NULL и A.IsPlayer. Если V.message==0, Alert1 с координатами и return. Затем получает P=100125e0(A.pev), проверяет P. Для targetname точно "ryesno" обнуляет P.pev.velocity.x/y и ставит fuser3=1. После этого проверяет weaponneed через100e2380(P,STRING(Y.dc)) и itemneed через100e2240(P,STRING(Y.e0),0), пропуская нулевые string_t. Оба заданных требования должны пройти.

100e2380 ищет exact classname в6 weapon chains без удаления. 100e2240 ищет exact GUI inventory name в3/6 слотах в зависимости от P.m_bThreeSlots; flag0 не удаляет. При провале требований отправляет ProFont(P,STRING(Y.e4),5,0), если noitemmsg!=0, иначе молча выходит. Особый fuser3 уже установлен ДО требований и на отказе здесь не откатывается. Ни оружие, ни inventory в Use не расходуются.

При успехе YesNo MSG_ONE: STRING(V.message), SHORT IndexOfEdict(Y.edict), End. Не передаёт два требования или token, не хранит P/handle, не пишет cvar/targets. Caller/useType/value игнорируются. Этот payload и ABI восстановлены native: Ghidra C содержит искажённые аргументы MessageBegin и GetPlayer. Нет server EnableControl/SetView; вертикальная скорость для ryesno сохраняется.

## 0x100a9e30 — CCofYesNo_AnswerYes

Thiscall(Y,A), RET4; при NULL A ничего не делает. Если A.IsPlayer и STRING(V.targetname)=="ryesno", получает P из A.pev и без NULL-check результата сбрасывает P.pev.fuser3=0. Затем независимо от результата IsPlayer проверяет spawnflags bit1. При установленном бите получает P через factory(A.pev) и, если P!=NULL, вызывает HasWeapon(STRING(Y.dc)) при dc!=0 с отброшенным результатом; затем FindInventoryNameAndOptionallyRemove(P,STRING(Y.e0),1) при e0!=0, тоже игнорируя результат.

Следовательно weaponneed здесь НЕ удаляет оружие; itemneed flag1 вызывает очистку найденного GUI inventory slot через100dd990. Это не доказательство удаления weapon entity. Наличие требований повторно не запрещает последующий cvar/target. При spawnflag bit1=0 не вызывает эти helpers вообще. Затем если Y.ec!=0, CVarSetFloat(STRING(ec),float(int Y.f4)); если V.target!=0, FireTargets(STRING(target),A,A,USE_TOGGLE3,0). Порядок: ryesno reset -> optional lookup/remove -> cvar -> target.

Не-player A пропускает только ryesno reset, но может дойти до factory в flagged ветке и cvar/targets; factory не является валидирующим player-cast. Нет открытия/закрытия UI, команды подтверждения владения, one-shot flag, повторного Use gate, удаления Y или дистанции. Команда yesnoactivate проверяет classname entity, но не факт предшествующего Use.

## 0x10098750 — CCofYesNo_AnswerNo

Thiscall(Y,A), RET4; NULL A -> return. Для player и точного targetname "ryesno" сбрасывает P.pev.fuser3=0 через100125e0(A.pev), без проверки результата. Затем, независимо от IsPlayer, при Y.f0!=0 вызывает CVarSetFloat(STRING(f0),float(int Y.f8)); при Y.e8!=0 — FireTargets(STRING(e8),A,A,USE_TOGGLE3,0).

Не проверяет/расходует requirements и не использует V.target. Порядок reset -> no-cvar -> no-trigger. Отсутствуют server close-message, EnableControl/SetView, изменение velocity, one-shot state или удаление entity. Native1009876e обходит только special player branch, а не весь ответ. Клиентский cancel/UI routing отдельно не доказан.

## Следующие связи и границы

Закрыты3 оставшихся локальных тела CCofCodeNote и9 тел CCofYesNo; не повторять их в очереди. Нужен client YesNo decode/buttons/cancel и разбор потребителей P.pev.fuser3/специального ryesno, map instance reachability, сохранение/повторное использование entity index. Legacy keypad code/type writers и client Keypad/AddNote остаются из PASS106. Нельзя считать отсутствие session gate в этих локальных телах доказательством всех сетевых сценариев. Поддержка100dd990 частично описана прежним inventory review; все каскадные эффекты удаления остаются отдельной задачей.
