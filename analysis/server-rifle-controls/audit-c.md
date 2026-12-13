# PASS285 C — CRifle: reload callbacks, brass, melee и scripted controls

Полностью прочитаны семь canonical C и семь native bodies оригинального `hl.dll`: **1 998 байт / 470 инструкций**. SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. PE mapper независимо проверяет каждый байт вывода objdump; JSON сохраняет ranges, source/native hashes, полную дизассемблировку, точные instruction pins, literals, constants, descriptors и опорные REVIEW. DLL не исполнялась, игра и исторические пакеты не менялись.

Обозначения: W — сохранённый receiver оружия; P — текущий `[W+160]`; V — `[W+4]`, если отдельно не указан player pev; G — `[10223188]`. Сложение адресов/целых — modulo32. Все семь методов thiscall ECX=W без stack arguments и с plain RET; пустая ветвь SuicideShot заканчивается настоящим tail JMP в slot17c, с исходным return address.

Native CRifle vptr101b7470: slot1a8→10067d80,178→10067fa0,17c→10068120; inherited8→1011f680,198→1011f5d0,190→1011e4a0. EAT прямо закрепляет DoReload ordinal90, InsertBullet151, RifleEjectBrass252, SuicideShot310. Player vptr101a4da8:6c→100e59f0,104→1000d5a0,228→100e01e0. Это доказательство конкретных original таблиц, не гарантия типа произвольного malformed receiver.

W140/144/148 имеют native имена m_iSuicideState/m_iSuicideButtonsNeeded/m_iSuicideButtonsPressed; W1b0 — m_fEmptyClickTime. W106 — native save field m_bRaised, но gameplay здесь читает BYTE; serializer type12/count1 не означает однобайтовое сохранение. P21f0 — stamina по существующему movement audit; player pev260 — fuser3, без придуманного общего имени состояния. Health — pev164. W104/105 здесь оставлены по смещениям, не переименованы по сходству с другим оружием.

## 0x10065fe0 — CRifle_DoReload

Продолжает поштучную перезарядку, если signed clip меньше пяти, BYTE W105 равен нулю и reserve ненулевой; иначе проигрывает окончание. Само количество патронов этот метод не меняет.

Полный диапазон `[10065fe0,1006618e)` — 430 B. Порядок guard: signed `W1e4<5`; затем BYTE105==0; затем DWORD `[P+2540+4*W1dc]!=0`. Отрицательный reserve проходит, поскольку native проверяет лишь равенство нулю. Отрицательный clip тоже проходит signed comparison. Нет index bounds, InfiniteAmmo, health/ground/water или NULL guards.

Продолжение: cached P, использованный для чтения reserve, получает `100ea240(P,"rifle_reload_insert",0)`. После callback отдельно перечитываются G и P: `P4f4=float32(float64(G.time)+1.5)`. Затем W.virtual198(5,1,0). После него для каждого W1cc/1d0/1d4/1d8 заново загружается G/time и вычисляется `float32(float64(time)+0.83)`; constant double закреплён по101ae0b0. Между четырьмя stores внешних вызовов нет, но native не заменяет эти загрузки единым SIMD snapshot.

Затем W.virtual8(0.3f), и **после возврата scheduler** W78=100664b0 (InsertBullet). Поэтому scheduler видит старый Think, а его собственная запись W78 будет перезаписана. Branch gates после callbacks не повторяются; изменение clip/reserve/BYTE105 не отменяет выбранную ветвь. EAX после scheduler сохраняется через store/pop/RET.

Окончание: W.virtual198(6,1,0); четыре отдельные fresh G/time загрузки и double0.66→float32 в те же deadlines. Загружается свежий P, затем `WORD [W+104]=0` — очищаются ровно104/105, BYTE106 остаётся. После clear вызывается named `rifle_reload_end`,0. Нет локального Think clear или нового schedule. Вызов named может заново поменять flags/Think; это не затирается после возврата. EAX — полный результат последнего named callback, без булевой нормализации.

Обе FP ветви не проверяют finite/NaN, не clamp-ят время и не эквивалентны float32(time)+float32(delta): native сначала расширяет time в double, прибавляет double, затем округляет в float.

## 0x100664b0 — CRifle_InsertBullet

Безусловно переносит один патрон из reserve в clip, обновляет ammo mirrors, проигрывает звук вставки и назначает следующий DoReload через полсекунды.

Полный диапазон `[100664b0,10066531)` — 129 B. До изменения clip захватываются W1dc и P. Затем INC DWORD W1e4 и DEC DWORD `[savedP+2540+4*savedIndex]`, оба wrap32. Нет capacity/reserve/InfiniteAmmo проверки, даже при прямом вызове на нулевом reserve или переполненном clip. После transfer P перечитывается для `100f5eb0(P)`; существующий REVIEW устанавливает TabulateAmmo как обновление14 legacy mirrors, не выдачу патронов.

Engine RandomLong через102230b0 получает (0,10), затем результат+95 modulo32 становится pitch. Owner/pev/edict для звука перечитываются **после RandomLong**. `100fc9f0(edict,1,"weapons/rifle/rifle_insert.wav",1.0f,0.8f,0,pitch)`: путь действительно старый `weapons/rifle`, не заменять на `weapons_new/rifle` по аналогии с fire sound.

Sound call — cdecl с семью DWORD. Native удаляет24 байта, переиспользует оставшийся DWORD под0.5f и вызывает fresh W.virtual8 с RET4. Только после scheduler пишет W78=10065fe0. Это комбинированная очистка стека, не утечка аргумента. Scheduler видит старый Think; его запись W78 перезаписывается DoReload. EAX возвращается от scheduler целиком.

## 0x10067b90 — CRifle_RifleEjectBrass

Формирует position/velocity для сетевой временной гильзы, с условным подавлением по rules и P2814. Полученный через player virtual228 вектор вычисляется, но для position гильзы не используется.

Полный диапазон `[10067b90,10067d7d)` — 493 B. Сначала `10119320(&initialP.pev[74])` — существующий MakeVectors engine thunk. После него P перечитывается и вызывается P.virtual228(&stackVector), один hidden output pointer/RET4. Concrete100e01e0 — player origin+view_ofs. Его результат находится в отдельном local и далее не читается. Даже при подавлении гильзы оба вызова уже выполнены, поэтому у них сохраняются побочные эффекты.

Потом загрузить rules из10222ee4. При NULL либо full EAX!=0 из rules.virtual20 проверить **свежий** P2814: ровно DWORD1 прекращает метод. При nonNULL rules и EAX0 эта field-проверка полностью пропускается. Нет проверки произвольной truthiness P2814:2/−1 не подавляют. Slot20 здесь описан как rules callback, без необходимости подменять условие предполагаемым названием режима.

После gates один раз захватываются свежие G и **оружейный** V=[W4]. Basis F=G28/2c/30, R=G34/38/3c, U=G40/44/48. Velocity.x/y вычисляется как `(R*200 + U*60) + F*40`; z как `(U.z*60 + R.z*200) + F.z*40`. Каждая MULSS/ADDSS округляется в float32. Position.x/y: `((V.view_ofs + V.origin) + F*60) + U*20`; z начинает с `V.origin.z + V.view_ofs.z`. Используются V178/17c/180 и V8/c/10; это не discarded local от player228 и не обязательный снимок позиции игрока.

Затем `1011cf70(&position,&velocity,V54,W20c,1)`, пять cdecl DWORD, caller cleanup14h. W20c — переданный model index; конкретная загрузка shell model в Precache относится к другому автору. Existing helper REVIEW доказывает TEMPENTITY106/message serialization и собственный tail MessageEnd; физика/звук клиентской гильзы вне этого body. EAX shell callback передаётся наружу. При раннем подавлении EAX остаётся свежим P, а не нормализованным false.

Нет RandomFloat, собственного jitter, finite guards, времени/Think reset или health check. Basis/global/owner могут измениться в MakeVectors/virtual228/rules callbacks и затем будут перечитаны указанным порядком. После захвата G/V до shell sender внешних вызовов нет.

## 0x10067d80 — CRifle_SecondaryAttack_Melee

Запускает delayed MeleePushBack на игроке, если проходят три deadline-проверки, состояние оружия и stamina gate. В этом launcher стамина не списывается.

Полный диапазон `[10067d80,10067e46)` — 198 B. G.time захватывается один раз. Последовательно COMISS(W1cc,time)/JA, W1d0/time/JA, W1d4/time/JA: отвергается только ordered deadline>time. Equality проходит; unordered NaN в deadline/time тоже не вызывает JA. Затем DWORD W128==0, DWORD W140==0, BYTE W106==0. W107 не участвует.

Загрузить P; COMISS(0,P21f0)/JAE отвергает ordered stamina<=0. Положительная stamina проходит; **NaN также проходит**, потому что unordered устанавливает CF=1. Нельзя заменить это обычным C `stamina>0` без изменения поведения. Не требуется stamina>=стоимости удара.

Порядок успешной ветви: P.virtual8(0x3e6b851f≈0.23f); перечитать P; записать именно этому P78=100e8b40; fresh W.virtual198(12,1,0); fresh P→100ea240(P,"rifle_melee",0). Scheduler видит прежний Think игрока, и owner mutation внутри scheduler влияет на получателя последующей Think-записи. После named перечитать G/time, ADDSS1.0, SHUFPS broadcast, MOVUPS16 bytes в W1cc/1d0/1d4/1d8. Это один float32 результат на четыре deadlines, без double и без duration lookup.

Existing100e8b40 REVIEW — полная delayed MeleePushBack логика со stamina debit и sphere search; она остаётся support-only, не исполняется в fixture. Здесь не переименовывается другая атака100f9790, применявшаяся револьвером. На успешном RET EAX содержит последний G pointer, на guard returns — фактический оставшийся register, без обещания boolean result.

## 0x10067fa0 — CRifle_ScriptedStart

Запускает scripted suicide sequence: scheduler4s, собственный shot callback, анимация17, счётчик требуемых нажатий и эффекты игрока. Метод не проверяет clip или текущую script-state.

Полный диапазон `[10067fa0,10068119)` — 377 B. W.virtual8(4.0f) вызывается до W78=10068210. Затем W.virtual198(17,1,0), W148=0, RandomLong(10,15), полный результат→W144. W140 этот метод не устанавливает. Calls используют свежие virtual table и owner reads, не один P snapshot.

`10119de0(&freshP.pev.origin,12.0,100.0,2.0,1000.0)`; затем `10119c00(freshP,&(255,0,0),2.0,0.0,125,0)`. После fade fresh P/pev260=10.0f. Затем fresh G.stringbase: `(101aeab4 - stringbase)` modulo32 и fresh P→100f3d90(handle,0), literal `suicide`. Это pool-relative handle, не прямой char pointer в данном helper call.

RandomLong(0,2) выбирает три literal `player/Vocal/Suicide/suicide_panic1/2/3.wav`. EAX0/1/2 запускает EmitSound через свежий player edict: channel2,volume1,attenuation0.8,flags0,pitch100. Другой результат пропускает звук; native дважды вычитает1, поэтому EAX такого выхода равен wrapped исходному результату−2. Helper EAX при обычной sound ветви возвращается целиком. Native переиспользует аргументы первого RNG в ScreenShake packet, но восстанавливает стек полностью.

## 0x10068120 — CRifle_ScriptedStop

Очищает Think и script counters, снимает fuser3 ровно10, проигрывает анимацию1 и выставляет player/weapon deadlines.

Полный диапазон `[10068120,10068209)` — 233 B. Fade arguments захватывают текущий P. Перед самим fade очищаются W78, W148 и W140; W144 не очищается. `ScreenFade(P,(128,128,128),0.5,0,255,0)`. После callback fresh P/pev260 сравнивается с10: UCOMISS+LAHF+TEST AH44+JP выполняет clear только при ordered equality. NaN, infinity, другие значения остаются; ordinary high-level equality здесь совпадает лишь при стандартном masked FP окружении.

Fresh W.virtual198(1,1,0); затем fresh G.time+1 через ADDSS в fresh P308. G/time отдельно перечитываются для второго ADDSS1, общий результат пишется W1d8,1d0,1cc в этом порядке. **W1d4 остаётся прежним**. Нет дополнительного scheduler call; callbacks могут заново изменить Think/state после начальных clears, последующего повторного clear нет. EAX на RET — последняя загрузка G pointer.

## 0x10068210 — CRifle_SuicideShot

При любом ненулевом clip вызывает смерть игрока и rifle fire SFX; при ровно нулевом clip делает empty-click и tail-переход в ScriptedStop. Боезапас здесь не расходуется.

Полный диапазон `[10068210,1006829a)` — 138 B. DWORD W1e4 сравнивается только с0: отрицательные значения тоже идут в loaded branch. First owner/pev.health164=0; затем fresh P получает virtual6c(P.pev,1), два DWORD/RET8. Это original Player.Killed helper, support-only; его последствия могут изменить owner. Не подразумевается damage calculation или trace.

После Killed P снова читается. На стек заранее кладутся P и1, резервируется12-byte vector, и P.virtual104 получает **один hidden output pointer** с RET4. Два уже подготовленных DWORD не являются его дополнительными аргументами. Затем `10116a40("weapons_new/rifle/rifle_fire.wav",0,1,vector.x,vector.y,vector.z,savedP,1)`, восемь DWORD/cdecl cleanup20h. SavedP фиксируется до virtual104; owner change внутри virtual104 не подменяет этот staged SFX recipient. Вектор берётся из hidden output. EAX последнего SFX helper проходит наружу.

Empty branch: W.virtual190(); fresh G.time расширить в double, прибавить0.25, округлить в float32→W1b0. Затем restore ESI и **JMP [fresh captured W.vtable+17c]**; original table ведёт в10068120. Это не CALL с добавочным return address и не локальный RET до Stop. В fixture выполняется настоящее decoded tail path и всё тело Stop. Clip не изменяется ни в одной ветви.

## Поддержка, проверки и пределы

Existing REVIEW Frame10066540 описывает прежде всего breath/stamina branch и прямо не исчерпывает весь метод. Этот пакет не превращает его автоматически в полный аудит. Primary10067260, Reload100678b0, factory и Save/Restore остаются отдельными reviewed dependencies, без нового credit. Состояние полной реконструкции класса не выводится только из текущего количества REVIEW.

Bounded instruction fixtures: **967 cases / 33 062 steps / 470 из470 инструкций**, без uncovered instruction addresses. Проверяются wrap32/count gates, callback mutations, stack reuse, FP ordering/classification, mixed-width flags, exact tail JMP, RET sentinel/ESP/caller canary и preserved nonvolatile registers. Декодированные инструкции исполняются Python-моделью; оригинальный код не вызывается.

Полное address coverage не доказывает все возможные executions. Helpers animation, scheduling, RNG, rules, ammo mirrors, vector production, sound/fade/shake/death/network — explicit mocks; это не end-to-end scheduler, game-state, engine или wire-rendering verification. FP fixture не эмулирует MXCSR exceptions/DAZ/FTZ/NaN payloads и отличные rounding modes. Никаких runtime, visual или rebuilt-source parity заявлений.
