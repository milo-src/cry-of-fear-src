# PASS115 — подключение, имя, модели кооператива и ClientKill

Статический анализ оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых тел из сохранённого C, каждое сверено целиком с native ASM; пять уже известных helpers сохранены как support, без повторного увеличения счётчика. Игра не запускалась, переносов в игру и изменений ресурсов нет.

Сначала читать `analysis/server-rules-bootstrap/contract.md`: rules global10222ee4, SP vtable101de3b0, MP vtable101d608c. Конкретный player vtable101a4da8. `analysis/server-fullpack/evidence.json` связывает native V=edict+80h: netname1d4, health164, flags1a8, pContainingEntity20c, fuser4264. Адреса и offsets здесь hex, обычные числа/секунды — decimal. Слова «кооператив»/MP в названиях не добавляют проверку globals.coop в тела, где её нет.

### Связи и оставшиеся границы

DLL table102119f8: slot15 ClientConnect1001cc70, slot17 ClientKill1001cef0, slot20 ClientUserInfoChanged1001d870, slot48 InconsistentFile1001e570. Rules slot34: SP100fc170 / MP100c7640; slot6c: SP100c79d0 / MP100c79e0. Player slot6c→Killed100e59f0 (другой receiver и другая таблица, не путать с rules6c). `evidence.json` сохраняет реальные pointer bytes, API slot names, switch data, литералы и импорт SteamUserStats по IAT101a11a4.

После этого пакета остаются engine userinfo validation, maximum name length, принятие соединения/время появления private data, lobby/Steam API implementation, consumers MPModel/SayText, producers world+e0/e4/e8/ec и player+22e8, а также полная multiplayer death/revive ветка. Проверки ниже статические, не воспроизведение подключения/смерти. Ранний справочник называл связь VoiceGameMgr_ResetClientState10001310 с подключением предположительной; native прямой вызов MP100c7640 здесь закрывает именно эту связь. Остальные части voice lifecycle не объявляются восстановленными; прежняя карточка сохранена как историческая.

## 0x1001cc70 — ClientConnect_DelegateRulesAndPreserveResult

DLL callback передаёт четыре аргумента `(edict,name,address,rejectReason)` в текущие rules.virtual34 и возвращает его EAX без изменения. Несмотря на void в saved C, native wrapper сохраняет результат BOOL для движка.

Аргументы pushed в обратном порядке из EBP+14/10/0c/08; ECX=[10222ee4], EAX=[ECX], CALL[EAX+34], POP EBP, RET. Четыре stack args снимает thiscall receiver. Нет проверок rulesNULL, edictNULL, лимита игроков, ban/password или буфера отказа в wrapper. SP target100fc170 принимает всегда; MP100c7640 выполняет собственную проверку и reset voice. Эти правила не заменяют проверки соединения на стороне движка.

## 0x100fc170 — CHalfLifeRules_ClientConnected_Accept

Singleplayer реализация rules.virtual34 возвращает полный EAX=1 и снимает16байт аргументов. Тело состоит ровно из `MOV EAX,1; RET 10h`.

Не читает this или аргументы, не заполняет rejectReason, не сбрасывает voice state и не меняет entity flags. Принадлежность слоту доказана vtable101de3b0+34; это не предположение по похожему stub.

## 0x100c7640 — CHalfLifeMultiplay_ClientConnected_FilteredFourPlayerLimit

MP rules.virtual34 отклоняет подключение, если CountClientsWithZeroFuser4 возвращает не меньше4; до решения обращается к SteamUserStats. При разрешении снимает FL_NOTARGET у ненулевого edict, вызывает reset voice state и возвращает1.

Сначала CALL1010a470(), сохранить count в EDI. Этот уже разобранный helper перечисляет signed1..globals.maxClients через10119680, учитывает только nonNULL private, чьё pev.fuser4+264 ordered равно0; не проверяет health/IsPlayer и не является простым подсчётом всех сетевых соединений. Затем импорт SteamUserStats() по101a11a4; если первый result ненулевой, вызвать импорт ещё раз, ECX=второй result, вызвать его virtual00 без аргументов. Второй result отдельно наNULL не проверяется; return игнорируется. Название метода virtual00 и эффекты Steam здесь не установлены. Проверка count выполняется после Steam-вызовов по прежнему снимку count.

Signed count>=4: скопировать ровно31байт из101d6298 в rejectReason:16+8+4+2+1; текст в CP1251 «Сервер полон (макс. 4 игрока)» с завершающими нулями. EAX=0, RET10h. Буфер и NULL не проверяются, name/address не используются. Count<4: если edict!=NULL, flags[edict+228]&=ffffff7fh (снять FL_NOTARGET80h); затем даже приNULL вызвать10001310(edict), ECX предварительно10223788, и вернуть EAX1/RET10h. Сам helper входной ECX не использует, получает IndexOfEdict и без range guard ставит request-bit(index−1), обнуляет по32bits две cached rows. Наличие локального NULL guard перед flags не означает безопасное принятиеNULL: helper вызывается всё равно.

## 0x1001cef0 — ClientKill_OneSecondGateAndKilledDispatch

DLL callback команды самоубийства ограничивает повторный вход float-полем P+22e8, устанавливает health=0 и вызывает player.virtual6c с `(own entvars,1)`. Прямого применения damage или обычной проверки alive в этом теле нет.

V=argument edict+80; E=V.pContainingEntity+20c. При E==NULL вызвать PEntityOfEntOffset(0); при егоNULL выбрать P=NULL, иначе P=[E+7c]. После этого без NULL guard читать float[P+22e8]. Сравнение COMISS с G.time[10223188]+0 и JA1001cf51: return только при ordered deadline>time. Equality, меньший deadline и unordered NaN при masked invalid exception проходят дальше; формула saved C `deadline<=time` неверно скрывает unordered ветку. При unmasked invalid exception исполнение может прерваться.

На проходе записывает P+22e8=float32(time+1.0), V.health164=rawDWORD0, затем thiscall ECX=P, Killed(V,1), RET wrapper без аргументного immediate. Два args снимает player receiver. P.vtable6c конкретного101a4da8→100e59f0, описанного в прежнем player-death разборе; он может передать управление multiplayer virtual254. Нет прямой записи frags, scoreboard, stamina или respawn здесь. Поле22e8 — подтверждённый deadline этого callback, не утверждение, что у него нет других writers/readers.

## 0x1001d870 — ClientUserInfoChanged_SanitizeNameNotifyAndRules

DLL callback при наличии private data обрабатывает смену непустого существующего имени: обрезает новое имя до255байт, заменяет каждый `%` пробелом, записывает userinfo, отправляет SayText и логирует смену. Затем при любом исходе проверки имени передаёт player и infobuffer в rules.virtual6c.

Если edict+7c==0 — немедленно к epilogue, включая отсутствие rules callback. Иначе oldname string-index=[edict+254] (native V.netname1d4): при0 либо пустом stringBase+index пропустить rename до rules. Получить InfoKeyValue(info,"name"), сравнить через1000aba0(old,new), который возвращает1 при побайтовом case-sensitive равенстве. При равенстве также сразу rules. При отличии ещё раз запросить name; вызвать _strncpy1016f700(local256,new,255), принудительно local[255]=0; пройти доNUL и заменить byte25h→20h. Это ограничение байтов, не Unicode-кодовых точек. Нет удаления кавычек, backslash или управляющих символов в этом теле.

SetClientKeyValue(IndexOfEdict(edict),info,"name",local): первый engine callback получает только edict; оставшиеся заранее pushed arguments принадлежат setter, вопреки saved C. Затем вновь получить name из InfoKeyValue и через уже разобранный unbounded formatter1001f160 сформировать во втором stack256 `* %s changed name to %s\n` с текущим old netname и возвращённым newname. MessageBegin(MSG_ALL=2,SayText ID10226518,NULL,NULL), WriteByte(IndexOfEdict(edict)), WriteString(formatted), MessageEnd. Индекс отправителя — изменившийся edict; не индекс каждого получателя. Прямой записи V.netname нет, поэтому возможное обновление oldname setter-ом — внешняя engine семантика. Ограничение255 на local новое имя не доказывает безопасность итогового formatted256: старое имя/префикс тоже занимают место, formatter sizeUINTMAX.

Logging: если global10222ee8!=0, UTIL_LogPrintf10119200(`"%s<%i><%s><%s>" changed name to "%s"\n`,old,GetPlayerUserId(edict),GetPlayerAuthId(edict),InfoKeyValue(info,"model"),InfoKeyValue(info,"name")). Порядок вычисления справа налево: name→model→auth→userid→old. Если global==0, четвёртая placeholder `%i` получает ещё один GetPlayerUserId(edict): name→userid(for fourth)→auth→userid(for second)→old. Это два отдельных вызова, не закэшированный ID. Значение global не превращается здесь в доказанный teamplay режим. Обе ветки используют fixed format и unbounded logger из прежнего разбора.

В финале snapshot vptr=[rules] сохраняется в ESI, info заранее pushed; CALL100125e0(edict+80) получает/создаёт player, затем ECX заново=[10222ee4], push returned player, CALL[snapshotVptr+6c](player,info). Factory не принимает info, оно остаётся аргументом последующего thiscall. У factory нет безопасной общей NULL fallback; private data к началу callback ненулевые, но lifetime callbacks/модификаций отдельно не доказан. В теле нет проверки NULL rules или return status rules. Cookie epilogue не превращает промежуточные string writes в bounded операции.

## 0x100c79d0 — CHalfLifeRules_ClientUserInfoChanged_NoOp

Singleplayer rules.virtual6c ничего не делает и снимает два stack arguments: полное тело `RET 8` по100c79d0..d2.

Не читает player/info/this и не нормализует EAX. Общая обработка имени в DLL1001d870 выполняется до этого stub, поэтому no-op singleplayer rules не означает отсутствия rename notifications.

## 0x100c79e0 — CHalfLifeMultiplay_ClientUserInfoChanged_ForceSlotModel

MP rules.virtual6c принудительно назначает model userinfo по найденному клиентскому индексу игрока: slots1..4 используют police1..police4 либо map world overrides; прочие совпавшие slots используют literal police1. При изменении отправляет владельцу пустое сообщение MPModel. Не использует name для выбора модели и не проверяет globals.coop.

Thiscall два stack args(P,info), RET8; ECX rules в теле не используется. Сначала borrowed requestedModel=InfoKeyValue(info,"model") и savedIndex=IndexOfEdict(P.pev.pContainingEntity). На стеке четыре256байт буфера, каждый инициализируется только8байтами policeN+NUL, прочий хвост не очищается. World=[10223190] и globals сначала снимки; если world!=NULL и его string-index+e0/e4/e8/ec ненулевой, соответствующую строку из global stringBase+index копируют в буфер доNUL без ограничения256. Ненулевой индекс, указывающий на пустую строку, заменяет default на пустую строку. Имена map key/все writers этих полей в этом пакете ещё не закрыты.

Цикл signed i=1..текущий maxClients: resolve10119680(i), пропуститьNULL или result!=P. Для совпадения выбрать буфер i1..4; switch table100c7d2c содержит targets100c7b6f,100c7bb0,100c7bf1,100c7c39. Default literal101d6610="police1", который НЕ использует override первого слота. Сравнение requestedModel с выбранной строкой побайтовое и чувствительно к регистру; inline loops возвращают0 при равенстве. При равенстве продолжить enumeration (не немедленный return); при отсутствии совпадения P вообще не менять model. После каждой итерации globals/maxClients перечитываются. RequestedModel pointer и savedIndex повторно не запрашиваются после resolver callbacks.

При отличии строки: SetClientKeyValue(savedIndex,GetInfoKeyBuffer(current P.pev.edict),"model",chosen). GetInfoKeyBuffer получает только edict; key/chosen уже лежат на стеке для setter. Затем MessageBegin(1,ID102266bc,0,current P.pev.edict), MessageEnd, немедленный выход. Нет payload WriteByte/String, не передаётся номер модели в сообщении: регистратор100e69c1..de связывает ID с "MPModel", declared size0. Нет прямого SetModel/ModelIndex, reload/resend цикл после setter или проверки его результата. Модель на клиенте и её загрузка — отдельный downstream, пока не закрыт.

## 0x1001e570 — InconsistentFile_EnforceOnlyExactOne

DLL callback file consistency возвращает отказ1 и заполняет текст причины только когда CVarGetFloat("mp_consistency") после округления в float32 ordered точно равен1.0. Любое другое значение, включая0,2 и NaN, возвращает0 без изменения disconnect buffer.

Native x87 result сохраняется FSTP float32, UCOMISS с literal1.0, LAHF/TEST AH,44h/JNP ведёт к enforcement только при ordered equality. При enforcement1001f160(disconnect_message,"Server is enforcing file consistency for %s\n",filename), результат formatter игнорируется, EAX=1. При остальных вариантах EAX=0. Player аргумент не читается, filename/buffer/length не проверяются. Форматтер unbounded, поэтому из stock SDK комментария о256байт нельзя выводить локальную проверку размера. Возврат1 сообщает движку решение; сама функция не отключает сетевое соединение напрямую.
