# Player spawn placement and complete Restore body — PASS177

Static original server hl.dll reverse, pinned SHA-256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Three complete primary bodies and three complete support bodies. Two new catalog records plus expansion of the existing partial CBasePlayer_Restore record. No game execution, deployment, source reconstruction or whole-save-system equivalence claim.

P=private player, V=P.pev at+4, selected S is an edict (not private). Its embedded entvars start atS+80. Native descriptors bind origin+8, velocity+20, angles+50, punchangle+68, v_angle+74, fixangle+a0, modelindex+b4, flags+1a8, target+1cc. Therefore S+24c in multiplayer placement means S.entvars.target, not a private player field. Player descriptors bind PreviousOrigin+618, NextDistanceCheckTime+614, NextTimeTakenCheck+438, LowHealth BYTE+43c, LongJump+24ec, JumpHeight+2334 and music state2310/2318/231c/2320.

Rules vtable101de3b0 (CHalfLifeRules) slot60→100af610;101d608c (CHalfLifeMultiplay) slot60→100c8a20; player101a4da8 slot3c→100f14c0. Native RTTI, slot targets and descriptors are pinned. The common placement method does not read ECX but RET4 consumes its one stack parameter; caller/rules binding supports member-method ABI, not cdecl. Selector100df180 remains cdecl and its separate argument cleanup is visible inside both callers.

## 0x100af610 — CGameRules_GetPlayerSpawnSpot_PlaceAndReset

Вызывает оригинальный selector100df180(P), затем применяет выбранную позицию к игроку с добавлением1 поZ, сбрасывает v_angle/velocity/punchangle из shared vector, копирует angles точки, устанавливает fixangle1 и PreviousOrigin. Возвращает исходный selected edict.

Native ABI: stackP, RET4; ECX не читается. В100af61c передаётP в selector и убирает его аргумент ADD ESP,4. S сохраняется вEDX. ПриS!=NULL источник entvars=S+80; приNULL ECX=0 и уже100af63b читает[0+8]. Это не безопасный выход или world fallback внутри helper. Сам selector при неудаче пытается вернуть world edict, но если engine вернётNULL, helper не защищён.

Origin.x/y записываются через float32 ADDSS(source,+0.0), Z через ADDSS(source,+1.0 at101a1390), без trace, floor snap или collision check. Это арифметика, не дословная bitwise copy x/y (важно для signed zero/NaN). Затем каждый следующий V перечитывается: v_angle74..7c=shared10222f34..3c, velocity20..28=shared, angles50..58=selected.entvars.angles, punchangle68..70=shared, fixangle+a0=1. Shared vector в zero-filled PE virtual tail; его runtime immutable-zero статус не доказан, поэтому описание не подменяет загрузки константами.

В конце свежий P.V.origin копируется в P.m_vPreviousOrigin+618/+61c/+620, EAX=S, RET4. В теле нет engineSetOrigin/SetSize, IsPlayer guard, HP/stamina, movetype, health/fall state reset; linked collision state этим телом отдельно не обновляется. Привязка rules slot60 подтверждает назначение, но не означает, что этим методом исчерпывается весь player Spawn.

## 0x100c8a20 — CHalfLifeMultiplay_GetPlayerSpawnSpot_FireTarget

Multiplayer rules override сначала выполняет общий placement100af610(P), затем при rules.IsMultiplayer!=0 и ненулевом target выбранной точки вызывает FireTargets(target,P,P,USE_TOGGLE,0.0). Возвращает тот же selected edict после callbacks.

Thiscall ECX=rules, один stackP, RET4. Сохраняет rules/игрока, вызывает100af610 сP, затем rules.virtual20 на сохранённом rules объекте. Приfalse возвращает S. Приtrue читает S+24c напрямую безNULL guard; это entvars.target1cc при embedded offset80, native field descriptor подтверждает target. Ненулевой string_t разрешается через свежий G.stringbase+98. Стек10101ff0: target string, activator=P, caller=P, useType3, value+0.0; cleanup14h. USE_TOGGLE3 подтверждён локальным SDK enum.

Output идёт после установки позиции/углов/скорости/PreviousOrigin, не до. Callback может менять игрока/точку или удалять сущности; после него S не перевалидируется и возвращается сохранённое значение. Нет own health/deathmatch/master/occupancy checks или проверки успеха output. Восстановление сохранения100f14c0 вызывает selector напрямую и этот rules override не использует, поэтому сам Restore не посылает такой spawn target output.

## 0x100f14c0 — CBasePlayer_Restore_FullPlacementPhysicsAndDeferredState

Полный Restore игрока: inherited monster restore →207 PLAYER fields →optional no-landmark placement →view/model/hull repair →physics keys/jump sync →optional music requeue →global deferred-reposition marker и timers. Расширяет прежний частичный разбор; PLAYER reader failure не отменяет последующие side effects.

Thiscall P, stackreader, RET4. Первым100c19a0(reader) сECX=P; приEAX0 сразу return0. Его собственные side effects описаны в server-monster-state. Иначе10117010 сECX=reader, args("PLAYER",P,table10217fe8,countCFh=207). Сохраняет полный EAX вEBX и возвращает именно его в конце. Между reader и последующим кодом нет gate по результату: даже reader0 продолжает обработку. Native PLAYER table полностью pin-ится как207×16bytes; selected field names отдельно декодированы. Это не доказательство корректности повреждённого save buffer.

Смотрит G+9c pSaveData, затем DWORD+52c fUseLandmark. Предполагает pSaveData ненулевым; локальный 32-bit SAVERESTOREDATA layout (11DWORD header,16 LEVELLIST×80bytes) подтверждает52c и inline szLandmarkName[20] по+530. ПриfUseLandmark==0 AlertMessage(1,"No Landmark:%s\n",&saveData.szLandmarkName), затем cdecl100df180(P): native100f1526 PUSH EDI подтверждает аргумент, потерянный Ghidra-прототипом. Выбранный S используется для origin+(+0,+0,+1), angles изS.entvars и PreviousOrigin из новойпозиции. ПриNULL S есть такие же незащищённые чтения, как в100af610. Нет вызова общего placement helper, поэтому velocity/punchangle/v_angle не сбрасываются этим fallback.

На обеих ветвях затем V.v_angle.z=+0.0, V.angles=V.v_angle целиком, fixangle=1. Следовательно, только что скопированные spawn angles при no-landmark перезаписываются сохранёнными pitch/yaw и roll0 до выхода. В landmark-ветке этот код не пересчитывает origin/PreviousOrigin. P.bloodColor31c=247; global10222ef8 получает текущий V.modelindex+b4 — это копирование индекса, не precache/SetModel. Ветка V.flags&4000h (SDK FL_DUCKING): mins(-16,-16,-18),maxs(16,16,18); иначе mins(-16,-16,-36),maxs(16,16,36). 1011a030(V,mins,maxs) получает триcdeclargs и вызывает engineSetSize(V.edict,mins,maxs); иных hull probes здесь нет.

PhysicsKeyValue engine10223128 вызывается последовательно: hl="1" всегда; slj=DWORD P24ec!=0 ? "1":"0"; low=BYTE P43c!=0 ? "1":"0" только при rules!=NULL и virtual20()==0. ПриNULL rules илиmultiplayer ключlow не сбрасывается здесь. Затем raw CVarGetString(cof_walksteptime/runsteptime/sprintsteptime) передаются ключам asd/bsd/csd соответственно, без локального числового разбора/validation; edict каждого из этих трёх вызовов сохраняется до вызова CVarGetString. После них100f39e0(ECX=P,P2334): повторно записывает m_iJumpHeight, signed long→decimal черезltoa, PhysicsKeyValue("jh",decimal). Это не health helper; здесь нет изменения HP.

Если P.m_strCurrentMp3+2310!=0, QueueMusic100ea5c0(P,path,loop1,fadeIn1.0) записывает pending2314=1, loopBYTE231c=1, fadeIn2320=1.0. Сохранённые loop/fadeIn для повторной доставки заменяются; stopFade2318 не очищается. Приpath0 вызов пропускается, stop не отправляется и pending здесь отдельно не сбрасывается. PLAYER table содержит path,stopFade,loop,playFade, но не pending2314; reader очищает/декодирует поля согласно generic rules, string-path восстанавливается черезAllocString (старые music evidence сохранены). Это deferred protocol state, не восстановление playback cursor аудиосистемы.

Финал: globalfloat10226478=G.time до CVarGetFloat("sv_cheats"); x87 ST0 результата сохраняется какfloat32 в10231f64. После вызова G перечитывается, BYTE10226476=1; свежий G.time однимXMM0 записывается вP.NextDistanceCheckTime614 иNextTimeTakenCheck438. Возвращается сохранённый результатPLAYER reader даже при0. Global pending10226476 затем потребляется PostThink для переноса nearby monsters к original origin (server-postrestore-placement); это не per-player очередь и не немедленный reposition в Restore.

# Remaining boundaries

This packet covers the three listed native bodies, not the entire player Spawn, save serializer, all player PostThink paths, engine linking or runtime equivalence. Prior music notes are retained byte-for-byte as provenance snapshots; this newer canonical Restore card supersedes their partial geometry scope and corrects the old wording that called JumpHeight synchronization a health helper. Evidence references from the previous catalog review are retained. The next work remains other player lifecycle/callback bodies and their original engine contracts.
