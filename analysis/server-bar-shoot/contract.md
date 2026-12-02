# CBarShoot — impacts and warning voice

Pass200: seven previously unreviewed CBarShoot entries. Full saved C read against original server native ranges; four full support C/native bodies, plus the 19-byte numeric-parser wrapper. Original hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. No game execution, deployment or original-resource changes. Evidence.json pins literal tables, RTTI, virtual slots, field descriptors and export ordinal.

## 0x10021900 — CBarShoot_GetOrCreatePrivateData

Фабрика CBarShoot: переиспользует existing private либо выделяет0xec bytes и назначает vptr/pev.

Cdecl(entvars*), plain RET; EAX — existing/new private pointer при нормальном завершении. ECX не является входным this. Если входNULL, engine CreateEntity10222f9c; при nonNULL edict взять edict+80 как entvars. При отказе CreateEntity ESI остаётсяNULL, далее всё равно читается [ESI+20c]: безопасного fail-return нет. V.edict20c nonNULL и edict.private7c nonNULL → немедленный возврат существующего EAX без проверки RTTI/класса, повторной инициализации или записи pev.

Иначе AllocEntPrivateData10223044(edict,0xec). NonNULL result: DWORD[result]=101aa498, DWORD[result+4]=V, return result. Никаких собственных memset/constructor-полей/timers/health/Spawn здесь нет. RTTI COL101f93c4 у table101aa498 даёт .?AVCBarShoot@@. При allocatorNULL native XOR EAX,EAX; MOV[EAX+4],ESI — попытка записи по4, а не корректная обработка ошибки. Ghidra iRam00000004 отражает этот путь, но ошибочно скрывает EAX-return во всех нормальных путях.

## 0x10021960 — CBarShoot_ClassifyNone

Virtual50 возвращает полный EAX0: XOR EAX,EAX; RET.

ECX и stack args не читаются. Slot50 table101aa498 подтверждён raw PE; это Classify/CLASS_NONE по общей class ABI, не boolean alive/CanTakeDamage. Никаких побочных эффектов и вызовов нет.

## 0x10021970 — CBarShoot_ObjectCapsSuppressAfterMoveWith

Virtual40 вызывает ObjectCaps родительского m_pMoveWith при его наличии, но всегда возвращает0.

ECX сначала заменяется DWORD[this+14]; native BASE descriptor даёт имя m_pMoveWith. Если nonNULL, вызвать его virtual40 без stack args и игнорировать EAX. Затем XOR EAX,EAX; RET, в том числе при NULL parent. Это не наследование caps и не bitmask-AND результата parent. Callback побочные эффекты сохраняются; тип/ownership/recursion/cycle/lifetime не проверяются. Slot40/ABI закреплены table/header; сохранённое C корректно показывает ignored return.

## 0x10021980 — CBarShoot_PrecacheVoiceAndRicochet

Precache вызывает engine sound precache для шести warning samples и рикошета.

This/pev не читаются. Сначала i=0,4,...,20, адреса DWORD[10211fa4+i] → cdecl10116a30; после каждого cleanup4, unsigned i<18h loop. Затем отдельный10116a30("doc_ai/bar_ricochet.wav"@101aa5b4). Полный wrapper10116a30 — prologue/epilogue и tail JMP10222f4c (PrecacheSound), не неизвестная jumptable. Семь запросов, результаты не проверяются и не сохраняются; новых samples или модели этот метод не создаёт. Список закреплён в таблице ниже.

## 0x100219b0 — CBarShoot_Spawn

Spawn задаёт brush-solid, push movement, damage enable, начальный cooldown и номер предыдущей реплики.

ECX=this→ESI. Сначала this.virtual30 Precache (concrete10021980); затем после callback заново this.pev перед каждой записью: FLOAT takedamage170=1.0, DWORD solid10c=4(SOLID_BSP), movetype108=7(MOVETYPE_PUSH), raw teleport_time1b8=fresh globals.time, FLOAT frags168=−1.0. Имена entvars доказаны native save descriptors; frags используется как previous sample index, а teleport_time как voice deadline, не счёт убийств или телепортация в этой логике.

В конце engine SetModel10222f50(current V.edict,G.stringBase98+V.modelb8); return ignored. Вызов SetModel оставляет spatial/model эффекты engine, не заменяется простым присвоением modelindex. Здесь нет установки health, classname, origin, собственного Think/Touch/Use, очистки message или последующего таймера. Начальный deadline=now и strict TraceAttack gate означают, что совпадающее время первого попадания не запускает voice. Generic inherited damage/save methods остаются отдельной границей.

## 0x10021a30 — CBarShoot_TraceAttackRicochetAndWarning

TraceAttack всегда посылает искры и рикошет, затем по cooldown выбирает неповторяющуюся warning реплику для объекта из message.

ECX=this→EBX, native RET1ch снимает7 DWORD: attackerPev, damage float, direction Vector BY VALUE(3 DWORD), TraceResult*, damageMask. Из них фактически читается только шестой DWORD[EBP+1c] — trace pointer; endPos=trace+14h сохраняется вEDI. Saved C без аргументов/in_stack18 не является пригодной ABI-декларацией. Локальных guards NULL trace, fraction/startsolid/allsolid, attacker, damage amount/mask или normal нет. Этот override НЕ вызывает base TraceAttack, Clear/Apply/AddMultiDamage, TakeDamage или health decrement. Это утверждение о данном override, а не о неуязвимости объекта ко всем внешним damage paths.

Сначала1011a290(trace.endPos): MessageBegin(MSG_PVS4,SVC_TEMPENTITY23,origin*,NULL), byte TE_SPARKS9, WriteCoord x/y/z, tail MessageEnd. Helper читает координаты между engine callbacks, не создавая начальный Vector snapshot. Затем PEntityOfEntOffset1022305c(0)→saved world edict, RandomLong(-10,10)→pitch+100. EmitAmbientSound wrapper101182b0(worldEdict,trace.endPos,"doc_ai/bar_ricochet.wav",1.5,attenuation0,flags0,pitch). World edict не проверяется наNULL. Эта позиция может отличаться от координат предыдущих искр при внешней mutation trace между callbacks.

Full ambient wrapper копирует origin xyz перед проверкой sample. Фиксированный sample не начинается'!', поэтому непосредственно engine EmitAmbientSound10222fc0 получает pointer на snapshot, остальные7 arguments без clamp. Полный общий helper также содержит !sentence resolver100fe300 и HudText1011a220, но для данного literal они не выполняются; их внутренности остаются ранее описанной границей. Global quarter-volume из обычного100fc9f0 к этому ambient helper не приписывается. Рикошет/искры запускаются при КАЖДОМ входе независимо от voice cooldown.

Только после ambient прочитать fresh G.time и current V.teleport_time; COMISS now,deadline/JBE завершает voice часть при now<=deadline ИЛИ NaN любого операнда. Нужен strict ordered now>deadline. Затем RandomLong(0,5), сохранить integer ESI, CVTDQ2PS→float32; сравнить с current V.frags через UCOMISS/LAHF/TEST44. Ordered equality повторяет RNG без лимита попыток. NaN frags не считается равенством. Когда результат отличается, записать float32 index в V.frags ДО поиска recipient; valid engine RNG предполагается, local bounds-check index отсутствует.

Затем заново V.message1d8 (string_t). Ноль →return, deadline не обновляется, уже выбранный previous index остаётся. Иначе Entity_FindBySpecialNameOrLiteralTargetname10118590(startNULL,G.stringBase+message): сначала10118980 special/group/alias resolver, приNULL —10118480(NULL,"targetname",name). Первый nonNULL result сохраняется вEDI. Это не поиск classname, не проверка Doctor/player, не перебор всех адресатов и не FireTargets. NULL result также оставляет изменённый frags и прежний deadline. Подробный engine/name поиск см. server-targets.

При найденном recipient взять строку duration из10211f8c[index] и вызвать1016f5ec. Прочитанный19-byte wrapper передаёт(input,0) в1016da44 и возвращает; Ghidra пометил call atof, но wide-pointer annotation не соответствует ASCII literals. Полная locale/ошибочная-input реализация parser1016da44 НЕ разобрана этим packet. Важно сохранить сам вызов и его x87 ST0 result, а не подменить таймер длиной WAV или безусловно выбранным float.

После parser fresh now(float32) расширяется CVTPS2PD и сохраняется double scratch; x87 FADD double(now) прибавляет к ST0 parser result, FSTP сужает float32, затем сохраняет в cached current V.teleport_time. Нет clamp/finite guard или parser error check. Clock перечитывается ПОСЛЕ target lookup/parser, и initial time gate для нового deadline не переиспользуется. Deadline записан ДО sound. Затем EmitSound100fc9f0(recipient.currentV.edict,channel2,voiceTable[index],1.0,0.8,flags0,pitch100); object class/type/lifetime не перепроверяются. Return sound/факт слышимости не проверяются, rollback deadline отсутствует.

Связанные таблицы по индексам0..5 (raw ASCII duration, raw sample): 0="4.5"/doc_ai/be_careful_dont_make_me_angry.wav; 1="4.0"/doc_ai/dont_make_me_angry.wav; 2="2.5"/doc_ai/simon_stop.wav; 3="2.0"/doc_ai/stop.wav; 4="2.5"/doc_ai/stop_doing_that.wav; 5="3.0"/doc_ai/what_u_doin.wav. Duration и voice tables раздельны; index сохраняется через callbacks. Pointer на"2.5" общий для2/4, samples разные. Числа описывают вход parser, а не измеренную длительность звука.

## 0x10021b70 — cof_barshoot_ExportThunk

Named PE export cof_barshoot, ordinal409, состоит из JMP10021900.

Native диапазон ровно5 bytes. Повторно показанное Ghidra тело фабрики — развёрнутый thunk, не вторая реализация или повторный Spawn. Cdecl input/return наследуются фабрикой; thunk не добавляет аргументы, NULL-guards или classname. Export даёт engine point of entry, а реальный dispatch Spawn отдельно использует virtual2c.

# Cross-links and queue after Pass200

Снята повторная задача по уже найденным прямым writers P2538: Player_RequestItemByClassname100f1a50 и RequestLastItem100f1c20 описаны в server-inventory-release; RequestWeaponSwitch100f5e50 — server-rules-next-weapon. Их pending flag/P2538 соединяются с consumer PostThink100edfb4..100ee067 из server-player-knockdown. Это связь трёх найденных прямых записей, не доказательство отсутствия alias/indirect/save-restore writers. Старые REVIEW не переписываются и повторно не засчитываются.

Closed only seven listed CBarShoot entries; inherited callbacks, numeric parser internals, engine sounds/TE client realization and map authoring remain separate. CBoat lifecycle/BoatThink/Embark/Disembark next nearby unreviewed class; other PostThink ranges/action-mode writers and thousands of corpus entries remain. Ordinary game resources unchanged.
