# CCoFSurvivalMode: создание, запуск и таймер

Статический pass33; исходная server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Пять primary полностью сверены с сохранённым C и ограниченным native; поддерживающие тела не получают новых REVIEW. `evidence.json` закрепляет PE ranges, EAT, RTTI, engine API, save descriptors и источники. Выполнение игры не проводилось.

Обозначения: S — объект CCoFSurvivalMode, V — entvars по S+4, G — globalvars через 0x10223188. Имена локальных полей DC..FC описательные, не выдаются за восстановленные debug symbols. Vtable 0x101c3458 и RTTI связывают класс с CPointEntity/CBaseEntity. Save descriptors подтверждают имена entvars; дополнительные поля survival здесь привязаны к native accesses, а не к несуществующей найденной таблице сохранения класса.

## 0x100aa5a0 — CCoFSurvivalMode_ExportFactoryThunk

Экспорт `cof_survivalmode`, ordinal 505, name index 504. Реальное тело ровно пять байтов: `E9 5B 5E FE FF`, без пролога и RET, хвостовой JMP 0x10090400. Сохранённый декомпилятором C показывает развёрнутую фабрику, однако её инструкции не принадлежат этому диапазону. ABI — cdecl с одним entvars* на стеке; cleanup остаётся вызывающему, EAX и обычный RET приходят из цели перехода.

Полный контракт цели уже закрыт в [multiplayer death](../server-player-multiplayer-death/contract.md): при V=NULL вызывается engine CreateEntity; успешный edict даёт V=edict+0x80. Существующий private data возвращается без проверки RTTI и без перезаписи pev. Иначе PvAllocEntPrivateData получает edict и размер 0x100; успешная память получает vtable 0x101c3458 и V в +4. Нет вызова Spawn, сброса DC/DD или таймеров. Нулевой CreateEntity ведёт к unchecked чтению V+0x20c; нулевой allocator — к записи [0+4], а не к безопасному возврату NULL. Нельзя предполагать zero initialization со стороны этой обёртки.

Новая карточка относится только к экспортному thunk; 0x10090400 остаётся ранее разобранной supporting function. Не добавляются независимые constructor/Spawn semantics, проверка типов или обработка allocation failure.

## 0x1009d520 — CCoFSurvivalMode_Spawn

thiscall ECX=S, без стековых аргументов, обычный RET. Сначала вызывается свежий S.virtual+0x30 (у этого класса 0x100991e0 Precache). После возврата заново читается V и передаются два cdecl аргумента `0x10119fe0(S,&V.origin)`; native PUSH/PUSH исправляют неполную сигнатуру saved C. Затем через заново прочитанный V записывается solid+0x10c=0; V повторно читается и effects+0x118 заменяется на 0x80, это не OR с прежними флагами.

Последняя стадия кэширует V и копирует QWORD из 0x10222f34 в V.v_angle+0x74, затем DWORD из 0x10222f3c в V+0x7c. Это v_angle, не angles+0x50. Значения общей изменяемой тройки не объявляются константным нулём. EAX после тела содержит последние загруженные биты Z, а не логический результат Spawn.

Поддержка 0x10119fe0 вызывает virtual+0xd0: конкретная таблица survival ведёт к 0x1000db80, возвращающей ноль, поэтому дополнительная запись в S+0x618 здесь не выполняется. Затем helper заново получает S.pev.edict и вызывает engine SetOrigin с исходным указателем вектора, захваченным до helper. Возможная замена pev внутри callback не меняет этот уже переданный указатель. Нет установки think, Use, запуска таймера, записи DC/DD, сброса счётчиков или глобального флага режима.

## 0x100991e0 — CCoFSurvivalMode_Precache

Тело 12 байтов: PUSH 0x101ca2d4 (`common/survival_timeplus.wav`), CALL 0x10116a30, POP ECX, RET. Совместимо с thiscall virtual+0x30, но this не читается; стековых аргументов нет. Helper после собственного пролога/эпилога хвостом переходит к engine pfnPrecacheSound через 0x10222f4c.

EAX с индексом engine precache передаётся наружу неизменённым; индекс не сохраняется в S и не нормализуется в bool. Это регистрация звука, без EmitSound и без воспроизведения. Доступность файла и ошибки регистрации принадлежат движку. Ресурсы игры не изменялись.

## 0x100a58f0 — CCoFSurvivalMode_UseStartTimer

thiscall ECX=S, RET 0x10. Все четыре обычных аргумента Use (activator, caller, useType, value) игнорируются. Единственный ранний запрет по V.iuser2+0x24c — точное равенство 1; другие ненулевые значения не запрещают запуск. Также нужны ненулевые string_t V.target+0x1cc и V.message+0x1d8. На отказе нет побочных записей. Нет локальной проверки multiplayer, живого игрока или USE_ON.

Успешная ветвь через кэшированный V пишет WORD S+0xdc=0x0101 (DC=DD=1, соседние байты DE/DF сохраняются), S+0xe0=V.message, S+0xe4=V.target, S+0xe8=V.iuser1+0x248, S+0xec=0, V.iuser2=1. E0 — именно message, не netname. Устанавливает S+0x78=0x100a03d0 и вызывает S.virtual+8 с float 0.1 (0x3dcccccd). После callback получает свежий G и пишет глобальный DWORD 0x10222f14=1.

Далее signed цикл client index 1..G.maxClients+0x90; указатель G и предел читаются заново после каждой итерации. Для ненулевого результата 0x10119680(index) посылается Timer: MessageBegin(dest=1,id=[0x102266a4],origin=NULL,recipient=Q.pev.edict), BYTE 1, BYTE 0, BYTE 0, BYTE 0, SHORT свежий S+0xe8, MessageEnd. Helper проверяет допустимый индекс/свободный edict; caller не фильтрует здоровье или observer. Регистрация Timer имеет размер 6: четыре BYTE и один SHORT. Между engine callbacks лимит может измениться; нет атомарного снимка всех recipients.

Критично для повторного запуска: тело НЕ сбрасывает S+0xf0 (deadline), S+0xf4/+0xf8/+0xfc (отображаемое время), V.iuser3+0x250 (completion latch), V.fuser1+0x258 (display deadline), а также глобальный 0x10222f20. Только elapsed EC сбрасывается. После scheduler нет повторной проверки DC/DD, rollback и вызова targets. EAX на выходе не имеет стабильного bool-контракта; наблюдаемое завершение зависит от внешних callbacks и времени жизни S.

## 0x100a03d0 — CCoFSurvivalMode_SurvivalThink

Экспорт `?SurvivalThink@CCoFSurvivalMode@@QAEXXZ`, ordinal 314, name index 312; thiscall ECX=S, аргументов нет, обычный RET. S+0xdc — active byte, +0xdd — running byte, +0xe0 — сохранённый string_t completion target из message, +0xe4 — сохранённый target (этим телом не читается), +0xe8 — signed limit, +0xec — signed elapsed counter, +0xf0 — float next tick, +0xf4/+0xf8/+0xfc — DWORD seconds/minutes/hours. V.iuser3 — completion latch, V.fuser1 — display deadline. Полное имя/владельцы глобального gate 0x10222f20 не установлены: здесь доказана лишь проверка нуля, а не вся pause policy.

Вход требует DC==1. При DD==1 проверяется strict ordered `G.time > V.fuser1`: native COMISS/JBE подавляет display при равенстве, меньшем значении и unordered NaN (при маскированных FP exceptions). При успехе сначала нормализуется УЖЕ имеющееся отображаемое время: если F4==60, F4=0 и F8 увеличивается; если получившееся F8==60, F8=0 и FC увеличивается. Это точные равенства, не >= и не цикл; значения >60 не исправляются. INC имеет DWORD wrap.

Затем broadcast Timer: Begin(dest=2,id=[0x102266a4],origin=NULL,recipient=NULL), BYTE 2, BYTE свежий F4, BYTE свежий F8, BYTE свежий FC, SHORT свежий E8, End. После callbacks заново читается G.time, выполняется float ADDSS 3.0 (0x101a1ea0), результат пишется в свежий V.fuser1. DC повторно проверяется; сброс DC уводит к scheduler. Каждый payload field читается отдельно после предыдущего engine callback. Display и его нормализация происходят ДО one-second increment и до проверки глобального gate; при остановленном этим gate счёте display всё ещё может обновляться.

Далее требуются DD==1 и DWORD[0x10222f20]==0. Если display был пропущен через JBE, используется сохранённый ранее указатель G; если display выполнен либо исходный DD!=1, путь 0x100a04b9 перечитывает G. Сам G.time для tick читается вновь. Второй COMISS/JBE требует strict ordered now>S.F0, включая запрет при равенстве/NaN. ADDSS now+1.0 (0x101a1390) записывает F0 ДО дальнейших ветвлений. Сравнение прежнего EC с E8 signed: EC<E8 идёт в increment, иначе в completion. Ни глобальный gate, ни большие задержки не дают catch-up нескольких секунд за один вызов.

Increment ещё раз проверяет глобальный gate==0; при отказе F0 уже сдвинут. При успехе увеличиваются F4 и сохранённый EC на один; записывается EC и выполняется та же нормализация exact==60 для seconds/minutes. Проверка лимита предшествует increment: EC=limit-1 в этот вызов становится limit, а completion возможен только в следующий due tick. Нулевой/отрицательный signed limit может сразу направить в completion. Нет цикла пропущенных секунд и нет отдельного broadcast после increment.

Completion сначала требует ненулевой 0x10118460(NULL,"player"), затем ненулевой E0 и fresh V.iuser3==0. Поиск player сам по себе не проверяет живого/допустимого survivor. После этих gates DD очищается ДО вызова resolver 0x10118590(NULL,G.stringBase+E0), использующего сохранённый перед очисткой E0 и свежий G. Resolver сначала обрабатывает специальные имена через 0x10118980, затем fallback по targetname; это не только прямой обычный targetname search. При NULL DD остаётся нулём: автоматической повторной попытки в следующих Think нет до внешней записи DD.

При найденной цели fresh V.iuser3 устанавливается в 1 ДО сообщений. Signed цикл 1..fresh G.maxClients посылает каждому ненулевому Q Timer(dest=1): BYTE 0,0,0,0, SHORT 0, End; затем 0x100ea600(Q,1.0) записывает Q+0x2310=0, BYTE Q+0x231c=0, Q+0x2318=1.0, Q+0x2314=1. Из данного setter не выводится весь downstream эффект. Предел цикла и G перечитываются после каждой итерации. Нет alive-фильтра и отката latch при callback.

После цикла заново вычисляется target string из stringBase указателя G, оставшегося от последней проверки maxClients, и СВЕЖЕГО E0. Вызывается 0x10101ff0(targetString,S,S,3,0.0). Это может уже отличаться от имени, проверенного resolver до клиентских callbacks. Локально не выполняются respawn/смена уровня. DC, глобальный 0x10222f14 и think-pointer S+0x78 не очищаются; DD меняется только в описанной ветви, latch ставится до callback целей.

Все нормально завершающиеся пути вызывают свежий S.virtual+8 с float 0.0, включая неактивный/заблокированный timer и успешный completion. Это scheduling helper, НЕ отмена Think. Конкретный 0x1000e1f0 вызывает virtual+4(delay,0), который в обычном пути 0x10017110 прибавляет delay к V.ltime для movetype==7 либо к G.time, устанавливает V.nextthink+0x104 и S+0x58/+0x5c; отдельная linked/flags0x20 ветвь использует очередь. Callbacks могут изменить объект/время жизни; гарантии после удаления и немаскированных FP exceptions не изобретаются. EAX не является объявленным результатом таймера.

## Границы и маршрут продолжения

Закрыты только пять перечисленных локальных тел. Следующие независимые границы: внешние writers survival limit/pause/restart и completion targets, multiplayer deaththink/respawn consumers, revive initiators. Состояние глобального 0x10222f20 и поведение цели не заменяются догадкой по имени; [multiplayer death](../server-player-multiplayer-death/contract.md) остаётся маршрутом к ранее закрытому death producer. Не изменены игра, ресурсы, исходная DLL или центральный каталог.
