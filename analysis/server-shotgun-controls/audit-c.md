# PASS283 C — CShotgun shell, melee и scripted action

Шесть полных canonical C прочитаны и сопоставлены со всеми оригинальными native инструкциями: **1410 байт /327 инструкций**. `audit-c.json` закрепляет правые исключённые границы, PE bytes/SHA256, полный fresh objdump, source hashes, literal/constant/vtable pins и exact instruction points. Оригинальный `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только читался как данные; целевой код не выполнялся.

W — weapon this; WV=[W+4]; P=[W+160]; V=[P+4]; G=[10223188], S=[G+98]. Адреса и смещения hexadecimal. Native CShotgun vptr101b8e9c: Secondary+1a8=1006e620, scripted start+178=1006e870, stop+17c=1006e9f0. LolShell, ShellInsert и SuicideShot имеют отдельные named exports; полный export/RTTI аудит выполняет root. Поля без доказанного имени обозначены смещением, чтобы не путать weapon/player/pev offsets. Native descriptors отдельно закрепляют V164=health (1021adc0), V260=fuser3 (1021b0a0), W140=m_iSuicideState (1021b218), W144=m_iSuicideButtonsNeeded (1021b228), W148=m_iSuicideButtonsPressed (1021b238), W1b0=m_fEmptyClickTime (1021b428). Три item DWORD имеют type10/count1/flags0; EmptyClickTime type15. Имя fuser3 не устанавливает единую полную семантику special movement state. P21f0 — stamina по существующему analysis/movement/health-stamina.md; локально её списание не добавляется.

Ранее REVIEW helpers повторно не засчитываются: shell sender1011cf70, MeleePushBack100e8b40, named animation100ea240, ScreenShake10119de0, ScreenFade10119c00, localized hint100f3d90, sound wrapper100fc9f0, PlaySFX10116a40. Подтверждены actual Player vptr101a4da8 slots6c→100e59f0 (Killed RET8),104→1000d5a0 (origin+view_ofs hidden output RET4), Shotgun190→1011e4a0 (empty sound) и17c→1006e9f0. Последний target относится к новым телам этого пакета, остальные — support. Engine RandomLong102230b0 связан с copied table10222f48, slot90/offset168h; raw GiveFnptrsToDll и eiface.h закреплены.

## 0x1006dc90 — CShotgun_LolShell

Формирует позицию и скорость временной гильзы из текущих глобальных basis vectors и собственного weapon pev, затем вызывает существующий shell-message sender. Это не создание серверной physics entity и не обновление basis по направлению игрока.

Полное тело `[1006dc90,1006de38)`,424B. Thiscall W, no explicit arguments, plain RET. G читается один раз в EDX, WV один раз в EAX. G+28/2c/30 — forward F, +34/38/3c — right R, +40/44/48 — up U по существующему engine ABI. Здесь нет MakeVectors; отсутствие предшествующего обновления basis не компенсируется. Координаты origin8/c/10, view_ofs178/17c/180 и yaw54 читаются **из WV**, не из [W160].

Все арифметические этапы — MULSS/ADDSS с float32 rounding, без x87/double. Velocity.x=`(U.x*60 + R.x*200) + F.x*40`; y/z=`(R.component*200 + U.component*60) + F.component*40`, с отдельным округлением каждого multiply/add. Порядок первых двух summands x отличается от y/z. Не добавляются weapon/player velocity, random variation, normalization или clamp. Последующая position: x/y сначала view_ofs+origin, z сначала origin+view_ofs; затем +F*45, затем +U*30, также отдельные float32 операции. Basis components для position читаются заново через сохранённый G; между фазами нет внешних callbacks, но единый snapshot всей структуры не создаётся.

На stack заранее PUSH2, затем PUSH DWORD[W200]. Следующий PUSH ECX — только резервирование yaw slot; оно перезаписывается float bits WV.yaw перед call. Реальный cdecl1011cf70 получает `(position*,velocity*,yawBits,modelIndexW200,2)`, cleanup20. W или случайный ECX не являются отдельным аргументом sender. Полный EAX sender остаётся после epilogue/RET. Сам sender передаёт TE_MODEL106 с position/velocity/angle/model и bytes2,25; серверную гильзу не создаёт. Его engine message callbacks и клиентская физика/звук остаются прежней support границей. Поля W/V/P не записываются; NULL/finite/index guards отсутствуют.

## 0x1006e620 — CShotgun_SecondaryAttack_Melee

При допустимых deadlines и состояниях назначает игроку отложенный MeleePushBack, запускает weapon и named player animation, затем ставит три weapon deadlines на now+1. Локального расхода stamina или непосредственного damage здесь нет.

Полное тело `[1006e620,1006e6ea)`,202B; thiscall W/plain RET. Один snapshot now в XMM1 используется для двух COMISS: W1cc против now, затем W1d0 против того же now. Только JA (ordered timer>now) возвращает; equality и unordered NaN проходят, вопреки apparent `<=` в C. Затем независимые guards: DWORD W128!=0, DWORD W140!=0, **BYTE** W178!=0. Старшие bytes W178 не участвуют. Нет clip/ammo/health/rules gate.

Current P загружается после flags. COMISS(0,P21f0)/JAE возвращает при ordered P21f0<=0. Положительные значения и **NaN** проходят, поскольку unordered CF=1 и JAE не берётся. Не требуется минимум15 или любая другая достаточная stamina сумма; само поле здесь не меняется. Ранее REVIEW callback100e8b40 имеет отдельную повторную gate/debit policy.

Сначала player.virtual8(rawfloat3e6b851f≈0.23), один аргумент/RET4. После callback fresh P=[W160] получает Think100e8b40. Затем W.virtual198(18,1,0), RET12; после него снова current P и thiscall100ea240(`shotgun_melee`@101b91ec,0), RET8. Scheduler видит старый Think, а при callback owner mutation scheduling и последующая Think-запись могут относиться к разным P. Named animation использует owner, перечитанный после weapon animation. W78 не записывается.

После всех callbacks fresh G/time, ADDSS1.0, stores строго W1d8→W1d0→W1cc. Все три получают одинаковые bits. EAX после completed path — новый G pointer; early returns оставляют исходный G (после загрузки P в ECX EAX всё ещё G). Звук, sphere search, stamina debit, TakeDamage и impulse принадлежат отложенному MeleePushBack, а не этому wrapper. Они не исполнялись fixtures.

## 0x1006e6f0 — CShotgun_ShellInsert

Добавляет один патрон в clip и вычитает один из owner ammo slot, после чего устанавливает DWORD W1c8=1. Локальных guards clip capacity, доступного ammo или допустимости индекса нет.

Полное тело `[1006e6f0,1006e714)`,36B; thiscall W/plain RET без callee-saved изменений. Сначала EDX=W1dc (ammo index), EAX=W160 (owner), **до** записи clip. Далее INC DWORD W1e4 modulo32; DEC DWORD[EAX+EDX*4+2540] modulo32/address wrap; W1c8=1. Это точный порядок, не atomic transfer. Если ammo адрес alias-ит clip, сначала применяется increment, затем decrement к уже изменённому слову. Индекс может быть отрицательным/вне массива и умножение wrapping32; это не подтверждает безопасность таких указателей. Возвращаемый полный EAX — сохранённый owner, а не clip/ammo/result flag. EDX остаётся исходным индексом, ECX — W. Нет callbacks, звука, Think или timer updates.

## 0x1006e870 — CShotgun_SuicideStart

Запускает scripted sequence: назначает weapon callback, анимацию, визуальные эффекты, hint и случайную panic-реплику. Само это тело не изменяет health и не проверяет наличие патрона; исходное название относится к механике персонажа игры.

Полное тело `[1006e870,1006e9e9)`,377B; thiscall W/plain RET. Никаких собственных health/clip/timer/sprint/rules guards перед началом нет. W.virtual8(4.0f), RET4, вызывается **до** записи W78=1006eae0 (SuicideShot). После scheduler снова прочитан W.vptr; animation19,1,0 вызывается через его198, уже при новом W78. Затем W148=0 и RandomLong(10,15); полный EAX сохраняется в W144 без clamp. Поле W140 этим start не устанавливается и не очищается.

Stack reuse важен: после RandomLong его два cdecl arguments ещё находятся на stack. Они перезаписываются duration2.0/radius1000.0, ещё два DWORD выделяются для amplitude12.0/frequency100.0, затем PUSH currentP.pev.origin pointer. Получается ровно cdecl10119de0(origin*,12,100,2,1000), cleanup20, а не cleanup8 плюс extra20 и не семь параметров Shake. Результат RNG записан до Shake.

Далее stack-local color(float255,0,0), cdecl ScreenFade10119c00(currentP,&color,2.0,0.0,alpha125,flags0), cleanup24. Получатель берётся после Shake. После Fade P перечитывается ещё до cleanup, затем его pev260=10.0f. Далее fresh G/S: wrap32(literal`suicide`@101aeab4−S), current owner получает100f3d90(offset,0), RET8. Это localized ControlHint helper с собственными suppression/slot policies, не direct console text и не named animation; hint may be skipped внутри helper. Локально owner/pev validation отсутствует.

После hint RandomLong(0,2), cleanup8. Exact0→`player/Vocal/Suicide/suicide_panic1.wav`@101aeabc,1→panic2@101aeae4,2→panic3@101aeb0c. Любой иной полный EAX пропускает только реплику: уже выполненные schedule/animation/effects/hint не отменяются. Для result2 SUB ladder оставляет EAX0 и PUSH EAX формирует flags0. Sound100fc9f0(currentP.pev.edict,channel2,path,1.0,0.8,flags0,pitch100), cleanup28; owner берётся свежим после второго RNG. Return EAX на звуковом пути — emitter result; на out-of-range path — wrapping32(RNG−2), не начальный RNG. Нет собственного изменения W1cc/W1d0/W1d8 или отмены callback после sound failure.

## 0x1006e9f0 — CShotgun_SuicideStop

Снимает weapon Think и два state DWORD, отправляет серый fade, условно сбрасывает pev260 и проигрывает возвратную анимацию. После этого отдельно обновляет player и weapon deadlines.

Полное тело `[1006e9f0,1006ead9)`,233B; thiscall W/plain RET. Color local=(128,128,128)float. Fade recipient=currentP берётся до resets; затем W78=0, W148=0, W140=0, после чего ScreenFade10119c00(recipient,&color,.5f,0f,alpha255,flags0), cleanup24. Callback видит уже обнулённые weapon fields. Это не общий CancelThink и не explicit clear pev.nextthink; helper/scheduler для отмены не вызывается.

После fade загрузить fresh P до cleanup, затем V. UCOMISS(V260,10.0)→LAHF→TEST AH,44→JP: запись DWORD V260=0 выполняется **только при ordered exact10.0**. NaN, infinities и все другие значения сохраняются. Используется тот же V, который был загружен для сравнения; перед store нет внешнего call. Следующий W.virtual198(6,1,0), RET12. W78/state могут быть изменены callbacks; после animation они повторно не обнуляются.

После animation fresh G/time + ADDSS1.0, fresh P→P308. Затем **повторное** чтение G/time, ADDSS1.0 и stores W1d8→W1d0→W1cc. При обычном неизменном окружении deadlines совпадут, но native читает время дважды, а не один общий snapshot. NaN/Inf не фильтруются. Final EAX — второй G pointer. W144, W1e4 и W1b0 это тело не изменяет. В частности, extra W1b0=.25 устанавливается empty branch SuicideShot до tail перехода сюда, а не самим Stop.

## 0x1006eae0 — CShotgun_SuicideShot

При любом ненулевом clip обнуляет health владельца, вызывает его death callback и отправляет PlaySFX с position по значению. При exact clip0 проигрывает empty-sound helper, выставляет retry time и хвостовым переходом вызывает scripted Stop.

Полное тело `[1006eae0,1006eb6a)`,138B; thiscall W, обычный RET только в loaded branch; empty branch заканчивается **indirect JMP**. CMP DWORD W1e4,0: отрицательные значения, включая−1/INT_MIN, также входят в loaded branch. Нет alive/rules/sprint/timer guard, ammo расхода или DEC clip.

Loaded: currentP.pev.health164=raw0. Затем **fresh P** и virtual6c(P.pev,1), два DWORD/RET8. Первый аргумент — собственный текущий pev как attacker, второй raw1, а не damage amount или player pointer. Actual Player binding100e59f0 — существующий Killed entry с собственной MP/SP death policy. Нельзя заменить callback простым health store или считать весь death path безусловно одинаковым.

После Killed вновь P=[W160]. PUSH1 (sendToAll), PUSH P (source), SUB ESP,12 резервирует XYZ. PUSH ESP перед virtual104 — **единственный hidden output argument**, callee RET4. Вызов Player104=1000d5a0 заполняет именно эти12 байт как origin+view_ofs. Два уже staged DWORD source/sendToAll не принадлежат vector getter. Source P сохраняется до vector callback; callback, который сменил W160, не меняет этот уже подготовленный source argument. Возвращённый EAX getter здесь не используется как position pointer.

Затем PUSH1, PUSH0, PUSH literal101b920c (`weapons_new/shotgun/shoot.wav`). Реальный cdecl10116a40 получает **восемь DWORD**: `(path,operation0,byteArg1,x,y,z,savedSourceP,sendToAll1)`. Cleanup32 снимает одновременно три новых scalar arguments и ранее staged20 bytes. Канонический C показывает только первые3, это не полный ABI. Sender формирует PlaySFX; MP policy может самостоятельно заменить XYZ через source virtual228. Wrapper не гарантирует доставку, playback, наличие файла или визуальное действие. Return EAX — sender result, без нормализации, clip остаётся исходным.

Empty: вызвать W.virtual190() без args; actual1011e4a0 выбирает empty/noclick sample и очищает свой latch, что остаётся support. После callback fresh G/time, ECX=W, **fresh W.vptr загружен в EAX до timer store**. CVTPS2PD + double0.25@101a1e18 → CVTPD2PS, W1b0. POP ESI восстанавливает caller ESI. Затем JMP DWORD[EAX+17c] с исходным caller return address/stack, не CALL с новым return address. Actual Slot17c=1006e9f0 и полный Stop входит в этот пакет. Произвольные overrides зависят от сохранённого vptr; native не перечитывает vptr после W1b0 store. Нет последующего return/cleanup в исходном entry.

## Bounded проверки

Instruction fixtures: **609 normal-return cases /17556 steps /327 из327 инструкций**. LolShell45, Secondary401, ShellInsert65, Start40, Stop50, SuicideShot8. Empty SuicideShot реально следует decoded tail JMP в decoded Stop, а не заменяется synthetic call/return. Все cases проверяют EBP/EBX/ESI/EDI, ESP, return sentinel и следующий caller DWORD. Float vector oracle учитывает отдельные float32 операции, full-vector shell payload и отсутствие обращения к owner в LolShell. Проверены NaN timers/stamina, independent guards, callbacks before Think publication, owner freshness, wrap/alias ammo updates, reuse RNG stack, hint pool wrapping, ordered10 reset,8DWORD PlaySFX и сохранённый source.

External helpers/engine callbacks заменены explicit mocks; это не runtime тест и не исполнение death/audio/effects. Полный Killed, PlaySFX, melee damage и helper consumers остаются ранее REVIEW support. Не моделируются arbitrary invalid pointers, все alias/async состояния, alternative FP rounding/exceptions, signalling-NaN payload, реальный RNG, asset existence, rendering или network delivery. Full instruction coverage не означает восстановленные компилируемые исходники или полную parity игры. Подробные границы — `fixtures_c.md`.
