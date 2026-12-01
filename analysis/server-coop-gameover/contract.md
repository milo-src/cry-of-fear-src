# CCoFCoopGameOver: map-trigger завершения кооператива

Pass34, static reverse only. Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Четыре primary прочитаны целиком в saved C и native; все байты диапазонов сверены с PE. Это локальные контракты для восстановления оригинального поведения, не готовая игровая реализация. Игра и ресурсы не запускались и не менялись.

`G` — globalvars через 0x10223188, `P` — объект игрока, `V=P.pev` по P+4. Vtable 0x101ca2f8/COL 0x101fecfc/RTTI `.?AVCCoFCoopGameOver@@` устанавливают CPointEntity/CBaseEntity с нулевым смещением баз. Native slot+0x2c ведёт к Spawn1009ca30, +0xe8 — к Use100a2320. Отсутствие direct E8/E9 callers Use не означает недостижимость: есть адрес в vtable по 0x101ca3e0. Скан прямых инструкций и точных DWORD data refs ограничен статическим PE; косвенный граф не объявляется полным.

## 0x1008f8c0 — CCoFCoopGameOver_GetOrCreatePrivateData

cdecl с одним entvars* V в stack+4, plain RET; EAX при обычном завершении — private object. Входной ECX не используется. Если V==NULL, вызывается engine pfnCreateEntity через 0x10222f9c; при ненулевом edict V=edict+0x80. При NULL edict V остаётся нулём и native читает [V+0x20c], то есть адрес0x20c: безопасного раннего NULL return нет.

Из V.pContainingEntity+0x20c получается E. Если E ненулевой и [E+0x7c] private data ненулевой, функция немедленно возвращает его, прыгая в эпилог 0x1008f919. Этот путь не перезаписывает pev/vtable, не проверяет RTTI/classname/размер объекта. Искажённое saved C с iRam00000004 не даёт оснований приписывать reuse path запись в адрес4.

Если E==NULL или private pointer==NULL, PvAllocEntPrivateData(E,0xdc) через 0x10223044 выделяет 220 bytes (E может быть NULL). Успешная память получает только DWORD+0=0x101ca2f8 и DWORD+4=V. Нет memset, отдельного полного конструктора, Spawn, регистрации classname или самостоятельной записи E.private. Zero initialization, linking и lifetime принадлежат allocator/engine и здесь не доказаны.

При allocator==NULL выполняются XOR EAX,EAX и MOV[EAX+4],ESI: это настоящий unchecked store по адресу4. Обычно путь fault; только если запись каким-либо образом завершится, EAX останется0 перед RET. Это отдельно от NULL CreateEntity read0x20c. Ни одной ветви rollback/RemoveEntity нет. Stack slot аргумента используется как временная запись внутри кадра, cleanup остаётся caller.

## 0x100aa220 — CCoFCoopGameOver_ExportFactoryThunk

PE export `cof_coopgameover`, ordinal428, name index427. Реальное тело ровно5 bytes `E9 9B 56 FE FF`, хвостовой JMP0x1008f8c0. Пролог, allocation и return instructions находятся в целевой фабрике, хотя saved C показывает развёрнутую фабрику под именем экспорта.

Сохраняются cdecl entvars* аргумент и EAX результат/unchecked failure paths фабрики. Нет дополнительного constructor, Spawn, type guard или cleanup. Карточка export отдельно учитывает локальные пять байтов, не считает фабрику вторым независимым исполнением.

## 0x1009ca30 — CCoFCoopGameOver_Spawn

thiscall ECX=S, без стековых аргументов, обычный RET. Тело получает V=[S+4] и вызывает cdecl0x10119fe0(S,&V.origin+8): два PUSH доказывают два аргумента, пропущенных saved C. Затем через заново прочитанный V пишет solid+0x10c=0; опять перечитывает V и ЗАМЕНЯЕТ effects+0x118 на0x80 (не OR).

Helper0x10119fe0 вызывает virtual+0xd0. Конкретный gameover slot указывает на0x1000db80 (XOR EAX,EAX;RET), поэтому дополнительная копия origin в S+0x618 здесь не выполняется. Engine SetOrigin через0x10222fb8 получает свежий S.pev.edict и исходный pointer origin, захваченный перед helper; возможная замена pev внутри callback не меняет этот уже переданный pointer. Имя origin и offsets подтверждены ENTVARS descriptors.

Последний кэшированный V получает QWORD из общего mutable vector0x10222f34 в v_angle+0x74 и DWORD из0x10222f3c в+0x7c. Это не angles+0x50; источник не объявляется константным нулём. EAX после тела содержит последние загруженные биты Z, а не bool. В этом Spawn нет вызова Precache, назначения think/Use, срабатывания game-over, установки movetype или сброса остальных полей.

## 0x100a2320 — CCoFCoopGameOver_Use

Virtual+0xe8 Use, совместимый thiscall, RET0x10. Входной this ECX не читается, четыре stack аргумента activator/caller/useType/value игнорируются. Локально нет guard повторного Use, проверки multiplayer, собственного состояния map-trigger или условия USE_ON. Функция действует на найденные world entities и индексированных игроков, не на поля своего this.

Сначала 0x10118460(NULL,"cof_survivalmode") находит первый объект, затем цикл для каждого найденного объекта S пишет S+0x78=0 и продолжает FindByClassname(S,"cof_survivalmode"). BASE descriptor подтверждает m_pfnThink+0x78. Следующий поиск получает текущий объект, уже с обнулённым think. V.nextthink+0x104, survival DC/DD, display/elapsed counters и globals0x10222f14/20 не очищаются. Это реальное снятие function pointer, отличное от virtual scheduler(0) в [SurvivalThink](../server-survival-lifecycle/contract.md). Поиск использует engine FindEntityByString и проверку edict offset через0x10118480; NULL/недопустимый result завершает перебор, private-less entries helper пропускает. RTTI найденного по classname объекта дополнительно не проверяется.

Затем signed цикл индексов1..G.maxClients+0x90; указатель G и предел заново читаются после каждой итерации. 0x10119680(index) возвращает private pointer только для допустимого индекса и ненулевого/nonfree edict. NULL пропускается. Для P читается fresh V.fuser4+0x264 и сравнивается с +0.0 посредством UCOMISS; LAHF/TEST AH,0x44/JP оставляет только ordered equality: +0.0 и -0.0 проходят, любой ненулевой float и NaN пропускаются (при маскированных FP exceptions). Это не integer-zero test и не обычная проверка false; отдельной alive/deadflag/observer проверки нет.

Для подходящего P сначала загружается G.time, выполняется float ADDSS10.0 из0x101a1ee0. Далее BYTE P+0x1f28=0, BYTE P+0x4e8=1, float P+0x1f24=полученный deadline. После этого G перечитывается и сырые float bits нового G.time копируются в P+0x4ec; DWORD P+0x4f0=10 (целое значение, не float10). Эти пять полей оставлены по offsets: собственных имён в захваченных PLAYER save descriptors для них не найдено. Их последующие consumers не объявляются восстановленными по аналогии с death path.

Затем вызывается thiscall0x100deff0(P,0), callee RET4. Полностью прочитанная поддержка OR-ит V.flags+0x1a8 с0x1000 и копирует общий mutable vector0x10222f34/3c в свежий V.velocity+0x20/+0x28. Это копирование common vector, не доказанная literal zero assignment. Если BYTE P+0x1ed0 ненулевой, очищает его и DWORD P+0x1ecc; при нулевом byte поле1ecc сохраняется. PLAYER descriptors подтверждают m_bShouldFallFreeze+0x1ed0 и m_fFallingTime+0x1ecc. После helper caller заново читает V и OR-ит flags с0x80, сохраняя прочие биты. Это не вызов Killed, не здоровье0, не deadflag и не respawn.

Далее последовательно три адресных сообщения. Перед каждым MessageBegin заново читается P.pev.edict; dest=1, origin=NULL, message ID берётся из отдельного глобала в момент посылки. Первое GreyFade (IDglobal0x1022667c, registered size2): BYTE0, BYTE2, End. Второе Chapter (0x10226658, size-1): WriteString(pointer0x101ca428), WriteString(NULL), End. Первый literal raw bytes `c2fb20efeee3e8e1ebe800` декодируется cp1251 как «Вы погибли». Второй аргумент — именно NULL pointer, а не адрес пустой строки; engine handling NULL является границей.

Третье PlayMP3 (IDglobal0x10226544, size-1): BYTE1, BYTE1, WriteCoord(float+0.0), WriteString("game_over.mp3" по0x101ca434), End. Не WriteLong и не raw float field на wire: используется pfnWriteCoord. MessageBegin/End/Byte/Coord/String привязаны к engine API slots по initializer0x100b4aa0 и eiface.h; registry подтверждает имена/размеры. Документируется фактическая последовательность API, без выдуманной обработки Chapter NULL или декодирования клиента. Ни Timer hide, ни broadcast здесь нет.

После каждого игрока цикл заново получает G/maxClients; callback может изменить предел, pev, global message IDs или список сущностей. Единого snapshot recipients нет, lifetime после engine callbacks локально не проверяется. Повторный Use снова проходит все операции и сбрасывает deadlines подходящих игроков. Нет completion latch, return bool, ChangeLevel, RestartCampaign или возврата survival timer; нормальный EAX содержит последний указатель G, а не счётчик успеха. Исходные порядок и exceptional paths сохранены для восстановления оригинала, не «улучшены».

## Границы и маршрут продолжения

Закрыты четыре локальных тела. [Multiplayer death](../server-player-multiplayer-death/contract.md) — отдельный producer похожих эффектов; [survival lifecycle](../server-survival-lifecycle/contract.md) — producer отключаемого think. CCoFCoopStats::Use100a24b0 уже разобран в [unlock callers](../server-unlock-callers/contract.md), RestartCampaign1009a390 — в [stats lifecycle](../server-stats-lifecycle/contract.md); они не являются новыми pending функциями этого pass. Его отдельные factory/export/Spawn рассматриваются независимо.

За границами этого пакета находятся downstream death-presentation consumers полей1f24/1f28/4e8/4ec/4f0, client GreyFade/Chapter/PlayMP3 semantics, другие restart/revive/map targets и runtime parity. Эти границы не означают, что каждая связанная функция pending: статус следует проверять по каталогу перед новым разбором. Engine allocation, string-NULL behavior и callback lifetime не заменяются догадками. Старые hash-pinned документы/карточки не изменены; актуальные маршруты центрального справочника ведёт интеграция pass34. Сохранённый корпус и число REVIEW не равны полноте исходников всей игры.
