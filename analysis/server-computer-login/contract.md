# CCofComputer: создание, сохранение, интерфейс и проверка логина

Восемь новых статических REVIEW оригинального server hl.dll, SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Основные C и native тела прочитаны полностью. Пакет сохраняет 15 C, отдельный C вызывающего ClientCommand и 18 ASM диапазонов, включая ограниченные окна вызова и регистрации сообщений. Игра и DLL не запускались, файлы игры не менялись.

E — private CCofComputer, V=E.pev (указатель E+4), A — activator entity, P — private player, полученный через 100125e0. Смещения записаны в hex. Имена CCofComputer и двух буферов подтверждены RTTI/дескрипторами, названия остальных состояний аналитические. Карта: export100aa1c0 → factory100185c0; Spawn1009d7b0 → Precache10099270; Use100a6980 → Computer UI; ClientCommand computercheck →100934a0; Save1009ada0/Restore1009a510.

Vtable101a755c связывает +2c=Spawn, +30=Precache, +38=Save, +3c=Restore, +e8=Use. Именно этот порядок Save/Restore подтверждён телами сериализаторов; нельзя назначать имена по порядку адресов. RTTI .?AVCCofComputer@@. Собственные поля сериализации: m_sUserName, offset dc, type14, count64; m_sPassword, offset11c, type14, count64. Это массивы байтов, не string_t и не указатели.

## 0x100185c0 — CCofComputer_GetOrCreatePrivateData

Cdecl(entvars*), plain RET, результат в EAX — найденный или созданный private object. При нулевом аргументе вызывает CreateEntity и при успехе берёт edict+80 как entvars. Из entvars+20c читает edict; существующий private edict+7c возвращает без проверки класса и без переназначения pev.

Если private отсутствует или edict нулевой, PvAllocEntPrivateData(edict,15ch). При успехе записывает только vtable101a755c и object+4=entvars. Spawn, Precache, конструктор базового класса и явное обнуление 15c байтов здесь не вызываются; свойства памяти engine allocator отдельно. После неуспешного CreateEntity остаётся нулевой entvars и выполняется разыменование +20c. После неуспешного allocator EAX обнуляется, затем native10018616 всё равно пишет [EAX+4]=entvars. Это исходные незащищённые пути, а не корректный безопасный возврат NULL. Ghidra iRam00000004 не является настоящей переменной игры.

## 0x100aa1c0 — cof_computer_ExportFactoryThunk

Экспорт cof_computer состоит из одного пятибайтного JMP100185c0. Наследует cdecl аргумент entvars и результат factory; не содержит отдельного выделения памяти, Spawn или инициализации логина.

Сохранённый C разворачивает factory и выглядит как второе полное тело. Native range100aa1c0..100aa1c4 доказывает thunk: учитывать как отдельный сохранённый файл/адрес, но не как независимую реализацию.

## 0x10099270 — CCofComputer_Precache

Virtual+30, plain RET. Последовательно вызывает SafePrecacheSound10116a30 для buttons/keyboard_type.wav, buttons/computer_logon.wav, buttons/computer_deny.wav, затем SafePrecacheModel10116990 для models/props/inomhusd/cafe_monitor.mdl.

Собственных проверок, ветвей и записи полей нет. Результаты helpers не используются; конечный EAX не является самостоятельным статусом успеха CCofComputer. Здесь звуки только регистрируются, не воспроизводятся. Политика safe precache helpers и engine хранится отдельно.

## 0x1009d7b0 — CCofComputer_SpawnRandomCredentials

Thiscall E, plain RET. Вызывает virtual+30, затем V.solid=0, V.movetype=0, V.effects=0, V.frame=0; SetModel(V.edict,"models/props/inomhusd/cafe_monitor.mdl"); V.body=(V.iuser1!=0)+1; V.renderfx=100. Все имена этих entvars сверены с native ENTVARS descriptors, включая body+114 и renderfx+160.

Два независимых RandomLong(1,8): первый → V.iuser2+24c, второй → V.iuser3+250. Затем V.fuser1+258=0. Тело не обнуляет iuser1: body может изначально стать 2, если входное состояние ненулевое. Оба индекса перечитываются после engine calls и используются непосредственно, без -1 и проверки диапазона.

strncpy(E+dc, users[index],40h) и strncpy(E+11c,passwords[index],40h). Bases таблиц10213f14/102141e8; допустимые выбранные элементы начинаются с base+4. Native прямые указатели и строки сохранены в evidence.credentials. Все 16 исходных строк короче64, поэтому при штатном strncpy завершаются и дополняются нулями; отдельной записи terminator после вызова нет. Замена только отображаемого текста, без этих индексов, нарушила бы связь с записками CPasswordNote.

| Индекс | Логин | Пароль |
|---|---|---|
| 1 | davidspc | apple45 |
| 2 | jillusername | cloudyday |
| 3 | excelsior | rosesarered |
| 4 | dorrarpc | junesummer |
| 5 | confuseduser | unforgettable |
| 6 | leatherhoff45 | thebeatles54 |
| 7 | ea45 | marriageinapril |
| 8 | dorrardavid | jillanddavid |

Две колонки выбираются независимо. Здесь нет требования одинакового индекса логина и пароля. Эти строки являются данными игровой головоломки из исходного бинарника.

## 0x1009ada0 — CCofComputer_SaveTwoCredentialBuffers

Thiscall E, аргумент save context, RET4. Сначала CBaseEntity save10018000(E,context). При EAX=0 возвращает этот результат; при ненуле вызывает writer1011adc0 с ECX=context, args(entityLabel,"CCofComputer",E,1021420c,2). entityLabel — gpGlobals.stringbase+V.targetname, если targetname ненулевой, иначе stringbase+V.classname.

Оба 64-байтных массива имеют type14, count64; writer выбирает raw byte field path. Собственные iuser1/2/3 и fuser1 отсутствуют в этой двухэлементной таблице: это entvars, переданные базовому save раньше. Не утверждать, что всё состояние находится только в двух массивах, и не сохранять указатели вместо их содержимого. Финальный результат writer передаётся в EAX без отдельного принудительного true; особенности общего writer и save stream описаны в закреплённых support источниках. Случайные индексы здесь не генерируются.

## 0x1009a510 — CCofComputer_RestoreTwoCredentialBuffers

Thiscall E, аргумент restore context, RET4. Сначала base restore10017f30(E,context). При нулевом результате прекращает работу. Иначе reader10117010 с ECX=context, args("CCofComputer",E,1021420c,2); результат возвращается без дополнительного преобразования.

Общий reader10117010 проверяет имя блока и читает поля; при flags0 оба массива предварительно очищаются. Модель/размеры могут восстанавливаться внутри base restore; собственный wrapper не вызывает Spawn, не выбирает новые username/password и не посылает Computer. Два сохраняемых массива и entvars должны оставаться согласованными после полного базового восстановления; runtime save/load этим статическим разбором не подтверждён.

## 0x100a6980 — CCofComputer_UseOpenInterfaceAndLockCommands

Thiscall E, **четыре stack args** (activator,caller,useType,value), RET10h. Ghidra показывает только activator, потому что остальные три не читаются. ActivatorNULL, virtuald0(A)==0 или player factory100125e0(A.pev)==NULL → возврат без сообщения. При успехе P используется как получатель.

Формирует строку в локальном 16-байтном buffer через varargs helper1001f160(buffer,"%i%i%i%i",P+235c,P+2360,P+2364,P+2368). Это четыре signed int без разделителей и без фиксированной ширины. Локально не проверяется диапазон0..9 и не передаётся размер16: helper использует size_t(-1) для vsprintf. Не заменять на гарантированный четырёхзначный код без исследования producers; защитная cookie не ограничивает длину форматирования.

MessageBegin(1,idComputer,0,P.pev.edict), затем BYTE V.iuser1, BYTE0, BYTE0, BYTE0, STRING code, MessageEnd. Native registration100e65b6 связывает id global102265ec с "Computer",size−1. После End пишет DWORD P+1ea0=1. Это конкретный writer ограничения команд; сам Use не вызывает EnableControl, не ставит FL_FROZEN, не воспроизводит звук и не проверяет расстояние/линию видимости или тип Use. Эти ограничения, если они есть, принадлежат callers/engine. Для P+1ea0 и четырёх code offsets отдельные descriptors не найдены в полной PLAYER207 таблице; сохранённое отсутствие имён не означает отсутствие иных serializers.

## 0x100934a0 — CCofComputer_CheckLoginAndGrantCodeNote

Thiscall E, args(A,inputUser,inputPassword), RET0ch. Оба входных C-string сравниваются с E.m_sUserName и E.m_sPassword через native двухбайтные loops, чувствительно к регистру и до NUL; сравнение пароля выполняется даже при неверном логине. У входных указателей и activator нет локального NULL guard. Проверка не хеширует, не меняет заданные credentials и не использует случайность.

Условие и действия исходного автомата:

| Ввод / состояние | Действия до общего обновления body |
|---|---|
| Оба совпали, V.iuser1 уже ненулевой | Пропускает target, сообщения, выдачу записки, P+1ea0 и изменение fuser1 |
| Оба совпали, V.iuser1==0 | Сначала iuser1=1; затем target и успешная ветвь ниже |
| Хотя бы один не совпал | Сначала iuser1=0; затем сообщение ошибки, если A разрешён как player |

Успешная первая ветвь: если V.target ненулевой, FireTargets(stringbase+target,**A,E,3,0.0f**) до проверки A.virtuald0 и до UI. Ghidra теряет последние три аргумента, native10093562..10093578 сохраняет их. Затем A.virtuald0() и GetPlayer(A.pev); при успехе форматирует тот же code из четырёх P integers. Computer адресуется **A.pev.edict** (Use адресовал P.pev.edict): BYTE текущий V.iuser1, BYTE0, BYTE0, BYTE CVTTSS2SI(V.fuser1), STRING code. Fuser1 читается во время отправки, до установки в1. После callbacks состояние может отличаться от записанной ранее1; поля не зафиксированы единым снимком.

Затем ищет первый пустой note slot1..16. Проверяемый char buffer P+7e8+(slot−1)*120h сканируется до NUL и считается свободным при strlen==0; local длина не ограничена размером поля. Если все16 заняты, AddNote не посылается, но P+1ea0 всё равно ставится1. Если слот найден, i=slot, delta=i*120h; в пять buffers P+delta+[6c8,688,708,738,778] копируется ровно6 bytes "nerds\0". Остальные note buffers не очищаются и не заполняются.

AddNote адресуется P.pev.edict, id global10226648, зарегистрированный "AddNote",size−1: BYTE slot, BYTE1, SHORT atoi(code), BYTE1, затем 11 STRING pointers P+delta+[6c8,6d8,6e8,6f8,688,698,6a8,6b8,708,738,778] в этом порядке. Неперезаписанные buffers передаются как есть. После End выхода из поиска DWORD P+1ea0=1. Этот note layout согласован с полной пересылкой16 слотов в player UpdateClientData (analysis/server-player-client-update/contract.md); именно первая строка отмечает занятость.

После успешной первой ветви, даже если activator не player или factory не дал P: если V.fuser1 **ordered equal0.0**, записывает1.0; NaN/ненулевые значения не меняются (UCOMISS/LAHF/TEST44/JP). fuser1 обновляется после всех сообщений, не перед ними.

Ветвь ошибки: iuser1=0 до A.virtuald0. Если получен P, Computer на A.pev.edict: BYTE текущий iuser1, BYTE(userComparison!=0), BYTE(passwordComparison!=0), BYTE0, STRING code. Затем P+1ea0=1. Нет FireTargets, выдачи AddNote или очистки fuser1. Следовательно неверный ввод может сбросить ранее успешный login; следующая успешная попытка снова пройдёт target/note ветвь, а сохранённый fuser1 попадёт в сообщение.

Все обычные ветви заканчиваются V.body=(V.iuser1!=0)+1. Body зависит от актуального значения после callbacks. Ни входной Use, ни CheckLogin не содержат MessageID guard, отката при удалении entity/callback или собственного включения/выключения движения.

Окно caller10019efd..10019f76: ClientCommand сравнивает команду "computercheck", получает P, находит **первый** classname "cof_computer", читает Cmd_Argv(2), затем Cmd_Argv(1), получает private через100185c0 и вызывает CheckLogin(P,arg1,arg2), ECX=factory result. В окне нет проверки argc, дистанции, соответствия недавно открытому компьютеру или результата последней factory; общие входные gates ClientCommand остаются в отдельной карточке. Полный dispatcher этим окном не объявлен разобранным.

## Границы и следующий маршрут

Этот пакет закрывает собственные factory/export/Spawn/Precache/Save/Restore/Use/CheckLogin CCofComputer. Client UI decoder, фактическое воспроизведение keyboard/logon/deny, генераторы четырёх integers P+235c..2368, CPasswordNote10083120 и прочие writers/consumers P+1ea0 остаются отдельными задачами. Копии записок и входные команды не равны всей системе управления. Флаг крови10222eec не исследован этим пакетом и остаётся в очереди. Никаких утверждений о полном восстановлении игры или совпадении runtime поведения.
