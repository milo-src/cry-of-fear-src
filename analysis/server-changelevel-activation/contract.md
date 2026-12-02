# ChangeLevel activation and CFireAndDie — original server, pass92

Статический разбор исходного `hl.dll` SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. REA/Ghidra C сопоставлен с полными native ranges, RTTI, engine API slots и сериализуемыми полями. Это описание наблюдаемого машинного кода, не восстановленные компилируемые исходники и не проверка фактического путешествия между картами. Игру не запускали и не меняли. `capture.py` воспроизводит evidence, `verify.py` независимо отображает PE sections и сверяет байты; это не второй аналитик.

Обозначения: E — CChangeLevel; F — CFireAndDie; P — private object игрока, найденного по engine index 1; V = object+4 — entvars; G = *(0x10223188) — globals; rules = *(0x10222ee4). Смещения шестнадцатеричные. Full EAX отличаем от AL, порядок callbacks от конечного состояния, engine edict от его private object. Восемь primary ниже; остальные 16 C — уже разобранные зависимости, не восемь плюс четырнадцать новых функций. Связанные материалы: `server-changelevel-lifecycle`, `server-transition-selection`, `server-queue-b/contract-extra.md`, `server-queue-a/contract-global.md`, `server-button-dispatch`, `server-parent-tree`, `server-inventory-release`.

## 0x10109d40 — CChangeLevel_ChangeLevelNow_original

Основная активация перехода: проверяет rules, подавляет повтор в тот же момент времени, проверяет игрока с индексом 1 в transition volume, при необходимости создаёт CFireAndDie, запускает локальные цели и вызывает engine ChangeLevel. Это thiscall E, один stack argument activator, RET4; отдельный успешный bool-return не установлен.

Порядок до событий: если rules != NULL и full-EAX rules.virtual24 != 0, сразу выход без изменения времени. В concrete CHalfLifeRules slot24 = 100fc420 возвращает 0; CHalfLifeMultiplay slot24 = 100c90a0 возвращает 1. Далее G.time сравнивается с E.V.dmgtime+1e8 через UCOMISS/LAHF/TEST AH,44/JNP. Только ordered equality подавляет вызов (включая +0/-0); unequal и unordered проходят, если FP exception не прерывает выполнение. G.time записывается в dmgtime ДО поиска игрока и проверки объёма. Поэтому отказ по объёму тоже подавляет повторную попытку с тем же временем. Не переносить эту запись на успешный конец.

Engine slot72 PEntityOfEntIndex(1) выбирает игрока независимо от activator. Только NULL edict вызывает fallback slot69 PEntityOfEntOffset(0); ненулевой edict с NULL private не вызывает fallback. P = edict.private+7c либо NULL, после чего без предварительной проверки P вызывается InTransitionVolume1010b9c0(P,E+1a0). Этот helper читает vptr: NULL P не означает безопасный отказ. Нулевой результат volume вызывает AlertMessage(2,"Player isn't in the transition volume %s, aborting\n",landmark) и выход; dmgtime уже изменён, следующие эффекты ещё не выполнены.

После успешного volume: если P != NULL и P.virtuald0 != 0, DWORD P+4c8 получает 1337 (0x539). Native PLAYER save descriptor называет поле m_iPlayerSaveLock, INTEGER. В RTTI CBasePlayer slotd0 указывает на 100135b0; здесь доказан потребитель результата, но не полный жизненный цикл блокировки, её сброс или все пользователи. Проверки IsAlive здесь нет. Если E.m_changeTarget+1c0 ненулевой, factory10107890(NULL) создаёт F. При ненулевом результате: F.V.target+1cc = changeTarget, F.m_flDelay+dc получает без преобразования биты E.m_changeTargetDelay+1c4, F.V.origin копируется из P.V.origin, затем DispatchSpawn100167d0(F.V.edict+20c). Его результат не проверяется. Проверка NULL F у caller не устраняет аварийные пути самой factory. P снова не проверяется перед origin. Вызова F.Precache в этом участке нет.

Затем E.m_szMapName+180 копируется до NUL в глобальный буфер 10231014 без локального ограничения длины. У соседнего landmark-буфера адрес 10231034; расстояние 32 байта не доказывает безопасную обработку длинных строк. EHANDLE assignment10017740 получает ECX=E+e4 и исходный activator. UseTargets10102930 вызывается с ECX=E, activator, USE_TOGGLE=3, value=0.0f. Это три stack arguments, не потерянный аргумент из псевдокода. Карта скопирована ДО callback целей; содержимое landmark читается ПОСЛЕ. Callbacks могут изменить сущность/глобальные буферы; защитной копии всего состояния, rollback и гарантии lifetime здесь нет.

После UseTargets обнуляется лишь первый BYTE 10231034. FindLandmark1010ada0(E+1a0) ищет edict. Только ненулевой edict с ненулевым результатом slot70 EntOffsetOfPEntity позволяет скопировать landmark-имя до NUL и установить G.vecLandmarkOffset+a0..a8 из edict.origin+88..90. При отсутствии landmark или offset==0 строка остаётся пустой, старый vecLandmarkOffset не очищается. И при таком исходе выполняются AlertMessage(1,"CHANGE LEVEL: %s %s\n",mapBuffer,landmarkBuffer) и slot6 pfnChangeLevel(mapBuffer,landmarkBuffer). Оба аргумента — ненулевые указатели на буферы, даже если landmark пуст; не подменять вторым аргументом NULL. Результат engine-вызова не проверяется.

Native anchors: 10109d4f rules gate; 10109d72 equality guard, 10109d86 time write; 10109d8e/9c index/fallback API; 10109db9 volume; 10109df1 save-lock write; 10109e06 factory, 10109e52 DispatchSpawn; 10109e7e EHANDLE, 10109e90 UseTargets; 10109e96 byte clear, 10109e9d FindLandmark, 10109eac EntOffset; 10109edb/ee9 landmark offset stores; 10109f10 engine ChangeLevel. Список переносимых сущностей строится отдельно, см. PASS90. Этот вызов не доказывает загрузку следующей карты или перенос всех сущностей.

## 0x10107890 — CFireAndDie_GetClassPtr_factory

Factory CFireAndDie: принимает entvars* либо NULL, использует private data существующего edict или выделяет 0xec байт и ставит vptr101e2538 и object+4=entvars. Возвращает указатель в EAX; Ghidra void и артефакт iRam00000004 не являются корректным интерфейсом.

При NULL argument вызывается engine slot21 CreateEntity; успешный edict преобразуется в entvars по +80. Затем читается entvars.edict+20c и private+7c. Готовый ненулевой private возвращается без RTTI/type check и без перестройки vptr. Если private отсутствует, slot63 PvAllocEntPrivateData(edict,0xec). В успешной ветке только vptr и +4 записываются локально; zero initialization, m_flDelay, killtarget, activator и прочие поля зависят от allocator/lifecycle, а не от явных stores factory.

Ошибки не выправлять в описании оригинала: CreateEntity==NULL оставляет entvars=NULL, затем следует чтение +20c; allocator==NULL переходит к EAX=0 и записи [EAX+4]=entvars. NULL-return convention для этого пути не доказан, он аварийный. Factory сама не вызывает Spawn, Precache или scheduler. RTTI на vptr подтверждает CFireAndDie и наследование без корректировки this; extent vtable здесь только до нужного слота e8, не объявление общего количества методов.

## 0x101106f0 — CFireAndDie_Spawn_classname_only

CFireAndDie virtual2c Spawn устанавливает только entvars.classname в строковый индекс "fireanddie". Всё тело — 22 байта; вызовов scheduler, Precache или установки member Think здесь нет.

Индекс вычисляется как 0x101e2654 минус текущий G.pStringBase+98, затем записывается в [F.V+0]. Engine AllocString не вызывается. Нет локальной очистки target/delay/activator, настройки solid/movetype или nextthink. При создании из ChangeLevel поля target/delay/origin уже записаны caller до DispatchSpawn. Зависимости и обычные проверки DispatchSpawn остаются отдельным уровнем; имя метода Spawn не означает выполнения Precache в этом конкретном теле.

## 0x1010eeb0 — CFireAndDie_Precache_schedule_saved_delay

CFireAndDie virtual30 Precache передаёт текущий float F.m_flDelay+dc в virtual8. Это точка назначения отложенного Think при восстановлении, а не загрузчик ресурсов. Двадцать байт native кода не содержат ресурсных API или обнуления задержки.

Конкретная vtable связывает virtual8 с1000e1f0, который вызывает свежий virtual4(delay,0); он равен10017110. В простой ветке без move-with/дочерних связей и flags20 helper вычисляет float32(baseTime+delay), пишет V.nextthink+104, object+58/+5c. BaseTime — V.ltime+100 при movetype7, иначе G.time. В сложной ветке пишет desired+58 и вызывает parent-tree helpers10018090/100c4880; поэтому нельзя обещать один и тот же nextthink-store при всех состояниях. Отрицательные и NaN значения не clamp-ятся в Precache; фактическое время engine dispatch здесь не наблюдали.

Связь с Restore: DispatchRestore10016c80 на native anchor10016ea1 вызывает ObjectCaps virtual40 и проверяет результат маской4; при установленном бите вызываются Restore virtual3c и Spawn virtual2c, иначе Restore virtual3c и Precache virtual30 (10016ec4..ecb). CFireAndDie ObjectCaps всегда80 или82, поэтому bit4 отсутствует. Его concrete Restore10102850 наследует CBaseDelay, восстанавливающий в том числе m_flDelay. Dispatcher не проверяет возвращённое Restore значение перед Precache. Это объясняет scheduling после прохождения этого restore-пути; не означает, что каждая сущность обязательно была сохранена/перенесена или что произвольный callback не поменяет vptr.

Think используется через virtuale0=10111c00, а не требует записи member pointer+78. DispatchThink10016a30 проверяет edict/private и tail-jump virtuale0; его предупреждение DORMANT не блокирует dispatch. Последовательность создания, отбора для переноса и восстановления описана отдельными контрактами, условия PVS/admission нельзя пропускать.

## 0x1010e960 — CFireAndDie_ObjectCaps_force_transition_parent_mask

CFireAndDie ObjectCaps возвращает full EAX: без m_pMoveWith+14 — 0x82; с родителем — (parent.virtual40() & 2) | 0x80. Наследуется только бит2, а не полный набор родительских возможностей.

Parent callback действительно вызывается и может иметь побочные эффекты; его результат фильтруется после возвращения. Биты4 и80000000 никогда не выходят из этой функции. Сериализуемое имя m_pMoveWith подтверждено BASE descriptor. FORCE_TRANSITION80 заставляет InTransitionVolume1010b9c0 принять сущность до обычного объёмного теста. Однако это не отменяет более ранние условия BuildChangeList10109f30: достижимость в PVS и admission по MOVEABLE/GLOBAL. При отсутствии родителя result82 даёт MOVEABLE20000000; при родителе без bit2 result80 сам по себе такого admission не даёт. Не утверждать, что FORCE_TRANSITION автоматически переносит любой F.

Native тело32 байта: чтение parent, optional virtual40, AND2, OR80; no-parent константа2 затем OR80. В сочетании с DispatchRestore маска4 всегда нулевая, поэтому concrete lifecycle выбирает Precache, описанный выше.

## 0x10111c00 — CFireAndDie_Think_use_self_then_remove

CFireAndDie virtuale0 Think вызывает CBaseDelay::UseTargets10102930 с this=F, activator=F, useType3, value0.0f, затем cleanup10119900(F). Сам Think не возвращает исходного игрока в качестве activator и не сбрасывает m_flDelay перед обработкой целей.

Native сохраняет F в ESI, кладёт три stack arguments, вызывает UseTargets и после его возврата передаёт тот же сохранённый F в cdecl cleanup. Это пометка/cleanup removal по ранее разобранному контракту, не прямой engine RemoveEntity в этих30 байтах. Срок фактического удаления, повторный dispatch движком и эффекты сторонних targets отдельно; здесь нет rollback, установки следующего Think или проверки, что callback оставил F живым.

Важное следствие уже разобранного UseTargets: если target или killtarget непустой и текущее m_flDelay не ordered zero (включая unordered при продолжении FP), создаётся временный CBaseDelay с classname "DelayedUse". Он планируется через virtual8 с повторно прочитанным delay, получает member Think10101ee0, useType в V.button+184, target/killtarget и EHANDLE activator=F. Его собственный m_flDelay явно обнуляется. Поэтому при сохранённой ненулевой задержке возможны ДВЕ стадии планирования: Precache F, затем DelayedUse. Это не гарантия ровно2*d секунд: учитываются callbacks, изменение delay, timebase и дискретизация engine frames. Убирать вторую стадию ради сходства с предполагаемым SDK-исходником было бы неподтверждённым изменением оригинала.

После создания DelayedUse исходный F идёт в cleanup. Поздний DelayThink10101ee0 разрешает EHANDLE через10017790, вызывает UseTargets с сохранённым useType/value0 и удаляет временный edict через engine RemoveEntity. Activator не гарантированно живой F или игрок: getter10017790 вызывает10017ba0: NULL edict или несовпадение сохранённого serial с edict+4 дают NULL, иначе возвращается edict.private+7c. Сам флаг удаления getter не проверяет, поэтому одна пометка removal ещё не доказывает NULL activator. Здесь граница — конкретная runtime последовательность удаления и target callbacks; статическая цепочка не подменяет её наблюдением. Если target/killtarget пусты, UseTargets сразу выходит; если delay ordered zero, цели обрабатываются непосредственно до cleanup F.

## 0x100fc420 — CHalfLifeRules_IsDeathmatch_false_slot24

Concrete CHalfLifeRules virtual24 возвращает full EAX=0: XOR EAX,EAX; RET. На пути ChangeLevelNow это разрешает продолжение после rules gate.

RTTI owner CHalfLifeRules и native slot24=100fc420 проверены. IsDeathmatch — предложенное семантическое имя по последовательности методов и consumer, не найденный original symbol и не утверждение точного совпадения смещений SDK-vtable; решающий контракт здесь — постоянный ноль и вызывающий consumer10109d40. Нет чтения this, cvars, coop или global mode, нет побочных записей. Это не доказательство значения произвольного rules override или установщика глобального rules-pointer.

## 0x100c90a0 — CHalfLifeMultiplay_IsDeathmatch_true_slot24

Concrete CHalfLifeMultiplay virtual24 возвращает full EAX=1: MOV EAX,1; RET. ChangeLevelNow при этом возвращается до dmgtime, выбора игрока, события и engine ChangeLevel.

RTTI owner CHalfLifeMultiplay и native slot24=100c90a0 проверены, IsDeathmatch — предложенное семантическое имя по consumer и последовательности методов рядом с IsMultiplayer; точное смещение нельзя брать из SDK-vtable без native проверки. Это безусловная константа без чтения coop/cvars. Не обобщать на все переходы multiplayer: запрещён именно исследованный ChangeLevelNow при этом concrete rules object; альтернативные callers engine API, замены rules и прочие механизмы требуют отдельного разбора.
