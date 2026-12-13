# PASS273 — поведение кооперативной двери

Полностью прочитаны сохранённый C и original native девяти primary bodies: **2022 байта, 672 инструкции**. Это статический контракт, не восстановленные собираемые исходники и не проверка игры. `audit-callbacks.json` сохраняет полные bytes/ASM/C hashes, literal bytes, constants и semantic_points. Независимая PE-разметка сверяет каждый байт objdump с исходным DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `p273_callbacks_capture.py` воспроизводит доказательства без загрузки DLL.

Обозначения: M — исходный this, V=[M+4], G=[10223188], S=[G+98], A — activator. Адреса и offsets — hex. Lifecycle native descriptors10212540 подтверждают:100=m_bDisabled,104=m_iNewLevelDoorSound,108=m_bSilentRoom,10c=pWalkEnt,110=m_sMusic,114=m_sLockedBy,118=m_sLockedMsg,11c=m_sUnlockedMsg,120=m_sProperTarget,124=m_sUseUnlock,128=m_fNextUse,12c=m_iMusicFadeOut,130=m_iMusicFadeIn. Все count1/flags0; bool descriptors100/108 имеют type12 DWORD serialization, но эти runtime accesses — BYTE. Пять запрошенных supporting callees уже имеют REVIEW и не пересчитываются:10118460,100125e0,100ea5c0,100ea600,100deff0. Их полные native/C повторно проверены и сохранены как support.

## 0x1004aca0 — CInterDoorCoopChangeLevel_ChangeLevelThink

Передаёт текущий pev.message как имя новой карты в engine ChangeLevel без дополнительных условий.

33 байта [1004aca0,1004acc1), thiscall без stack args, plain RET. Загружает исходный V, читает message+1d8, прибавляет текущий S modulo32 и вызывает cell10222f60 с двумя cdecl DWORD `(mapString,NULL)`, cleanup8. Нулевой handle не отфильтровывается: передаётся S+0, а не NULL. Нет проверки пустоты, допустимости карты, player/master/owner, callback clearing, retry или установки game-over state. EAX — побочный engine result, не bool success.

Идентичность API подтверждают existing ABI evidence `server-changelevel-activation/evidence.json` и `server-coop-gameover/evidence.json`: engine table10222f48, slot6=offset18→pfnChangeLevel10222f60. Прототип в `external/hlsdk-portable/engine/eiface.h`: два const char pointers.

Setup связан с уже REVIEW1004c100 CInterDoorCoopChangeLevel::Use: после собственных gates/player preparation он пишет M.Think+78=1004aca0 **до** virtual+8(2.0f). Сам callback ничего из тех gates не повторяет. Это связь с предыдущим полным контрактом, не новая review-кредитная единица.

## 0x1004ace0 — CInterDoorCoop_EndGameFirstPlayerCommand

Находит первого player и передаёт ему команду перехода на карту меню.

43 байта [1004ace0,1004ad0b), no stack args, plain RET; входной ECX/this вообще не читается. Cdecl10118460(NULL, literal101a2130=`player`), cleanup8. Если полный EAX равен0, выходит. Иначе читает returned object.pev.edict+20c и вызывает свежую cell10222fec `(edict,literal101b0cb8)`, cleanup8. Exact command bytes: `map c_game_menu1\n\0`. Это **ClientCommand**, table slot41/offseta4, не ServerCommand и не прямой ChangeLevel.

Нет перечисления всех игроков, IsPlayer/connected/alive check, null pev/edict guard или использования owner двери. Берётся первый результат engine classname search. Доставка/исполнение команды клиентом и успех map change вне wrapper. На null lookup EAX остаётся0; на send — побочный engine output, без нормализации.

В EndSequence1004ad10 demo-target ветка сначала отправляет ProFont, затем virtual+8(2.0f), **после scheduler** ставит M.Think=1004ace0 и вызывает QueueMusicStop(1.0f). Последовательность отличается от ChangeLevelThink setup. Полный EndSequence принадлежит отдельному аудиту parent.

## 0x1004acd0 — CInterDoorCoop_SetDisabledByte

Записывает младший байт переданного значения в private поле100 без нормализации к bool.

16 байт [1004acd0,1004ace0), thiscall(M, DWORD), RET4. `MOV AL,[EBP+8]; MOV BYTE[M+100],AL`; нет чтения/сохранения прежнего значения, scheduling или validation. Значение100h записывает0; ffffffff записываетff. EAX upper24 bits остаются входными, поэтому полный EAX не является bool-результатом. Use позже проверяет byte100 на ненулевость.

## 0x1004b0e0 — CInterDoorCoop_IsLockedDWORD

Возвращает точный полный0/1 по ненулевому DWORD private114.

12 байт [1004b0e0,1004b0ec), thiscall без args, plain RET. XOR EAX,EAX; CMP DWORD[M+114],EAX; SETNE AL. Это полный DWORD gate, не low-byte и не signed-positive condition:100h и отрицательные значения считаются locked. Нет master lookup, callback или изменения lock.

## 0x1004b7d0 — CInterDoorCoop_SelectAnimationByName

Выбирает sequence по имени, при необходимости сбрасывает frame; при неуспехе пишет исходную diagnostic строку и sequence0.

121 байт [1004b7d0,1004b849), thiscall(M,name), RET4. Сохраняет M в ESI и вызывает thiscall1000e9b0(M,name), один callee-cleaned DWORD. После lookup перечитывает V. Signed result>=0 допускается: если V.sequence12c отличается от result **или** DWORD M+fc равен0, пишет frame134 raw0 и перечитывает V; затем пишет sequence=result и вызывает1000e9e0(M) ResetSequenceInfo. Даже unchanged looping sequence получает ResetSequenceInfo; frame в таком случае сохраняется. Null model behavior и lookup naming — existing helper boundaries, не отдельная локальная проверка.

Signed result<=-1 вызывает fresh engine AlertMessage1022303c(2,format101a988c,S+current V.classname,caller name), четыре cdecl DWORD, cleanup16. Exact format `%s has no sequence named:%f\n` содержит **%f**, хотя фактический последний аргумент — pointer DWORD; эту несовместимость нельзя молча исправлять в реверсе. После callback перечитывает M.pev и пишет sequence0; frame не очищает и ResetSequenceInfo не вызывает. Caller name перечитывается из caller stack на error path; lookup/alert могут изменять память. EAX не success contract.

## 0x1004b850 — CInterDoorCoop_ScanMonstersAndRepositionAnchor

Обходит entities около найденного destination, но после фильтра монстра перемещает объект, полученный от самого destination, а не очередного кандидата.

430 байт [1004b850,1004b9fe), thiscall без args, plain RET. Через cdecl10118590(NULL,S+V.target1cc) находит только первый anchor T и сохраняет его в stack local. Handle0 заранее не блокируется. Null T завершает вызов. Далее cdecl101186b0(previous,&fresh T.pev.origin,1024.0f raw44800000), три DWORD с cleanup12, перечисляет sphere candidates E. Радиус постоянный; pointer origin берётся заново для каждой итерации. В wrapper нет distance recheck, iteration cap, exclusion self или lifetime/serial проверки.

Для каждого E сохраняет current E.pev.classname handle в EDI; handle0 пропускается. Inline exact case-sensitive сравнение строки, полученной через E.pev.edict+80, исключает `monster_spitter`101b0df0. В этом преобразовании null edict даёт вычисленный pointer0, который затем разыменовывается: это не безопасный null skip. Затем cdecl1013f5f0(cachedClassname+cachedS,`monster_`101a60d8) требует ненулевой substring match; **не обязательно prefix**. После этого fresh E.pev.edict classname exact compare исключает `monster_generic`101a60e4. String pool и edict freshness разных проверок не следует унифицировать.

Затем E.virtual+bc() должен дать полный ненулевой EAX. **Следующий virtual+78 вызывается с ECX=T, сохранённым anchor**, а не E. Его result R проверяется на null. Читается private vector R+1e4..1ec и сравнивается покомпонентно с mutable shared vector10222f34..3c. UCOMISS/LAHF/TEST AH,44h/JP считает unequal **или unordered NaN** причиной выполнить cdecl10119fe0(R,&R+1e4), cleanup8. Только все три ordered-equal компонента подавляют SetOrigin. Это не сравнение исключительно с literal нулями: shared vector может меняться.

При неизменённом anchor несколько подходящих candidates могут многократно переместить один и тот же R. Loop continuation использует E как previous, fresh T.pev.origin как центр; callback может сдвинуть дальнейшую область поиска. Candidate virtual+bc и anchor virtual+78 имеют отдельные polymorphic contracts; этот wrapper не доказывает, что returned R всегда E или безопасен. Исходный странный receiver не заменять предполагаемым исправлением.

## 0x1004bb90 — CInterDoorCoop_BeginSequence

Подготавливает владельца двери и временную модель игрока, ограничивает управление, настраивает music state и планирует EndSequence.

691 байт [1004bb90,1004be43), thiscall без args, plain RET. M сохраняется в ESI. Загружает V.owner19c edict; если null либо owner.private7c null, пишет owner=0 в ранее загруженный V и выходит. Иначе вызывает cdecl100125e0(ownerPrivate.pev), сохраняет result P в EDI. При resultNULL выходит без очистки owner. Helper является existing CBasePlayer factory/reuse, а не dynamic_cast или IsPlayer check; unsafe allocation failure остается его контрактом.

Пишет BYTE P+1ea4=1 (известный ранний damage-rejection gate), затем SelectAnimation(M,`door_open`101b11ac). После него fresh V.angles pointer передаёт cdecl10119320 MakeVectors, cleanup4. После callback свежие G.forward(+28/+2c/+30) и V.origin дают local O = float32(origin - float32(forward*16.0f)), отдельно по компонентам. Это local snapshot; NaN/Inf не фильтруются.

Если M+10c отсутствует, вызывает10017950(`env_model`101b11b8,&O,&current V.angles,current V.edict), четыре cdecl args; сохраняет полный returned pointer в M+10c. Null creation не отменяет дальнейшие sound/player/music/scheduling действия. Для ненулевой модели (новой или прежней): SetModel10222f50(model.edict,`models/player.mdl`101a8464); затем10119fe0(current M+10c,&O). Обе группы args снимаются вместе16 байт. Затем fresh model.pev.origin.z +=36.0f, **без второго SetOrigin в этом теле**; BYTE controller140..143 последовательно устанавливаются7f, с повторными model/pev reads. В model angles копируется shared vector10222f34..3c, затем yaw54 заменяется текущим door yaw. На current model вызывается100c20c0(`door`101b11c4), thiscall один arg. Поздние field writes используют fresh M+10c, а не сохранённый pointer до engine callbacks; lifetime guard после callback нет.

При ненулевом current V.noise1ec вызывает100fc9f0(P.current pev.edict,channel0,S+noise,1.0f,0.8f,flags0,pitch100), семь cdecl DWORD. Затем100deff0(P,0) запрещает control; после него OR P.hideHUD2500 с9 и fresh P.pev.flags1a8 с80h. Существующий control helper также касается fall-freeze state; это не только установка одного bit.

Music logic использует current P.path2310, BYTE M+108, desired M+110 и fade M+12c:

| Условия | Действия |
|---|---|
| P.path==0, desired==0 | Ничего |
| P.path==0, desired!=0 | Только записать P.path=desired, **без pending/play helper** |
| P.path!=0, stopByte==0, desired==0 | Ничего |
| P.path!=0, stopByte!=0 | QueueMusicStop(fade), exact ordered fade==-1 заменяется1; затем fresh desired→P.path даже если0 |
| P.path!=0, stopByte==0, desired!=0 | QueueMusicStop(fade), exact ordered fade==-1 заменяется+0; затем fresh desired→P.path |

UCOMISS/LAHF mask44 делает подстановку только при ordered equality с-1.0f; NaN и иные значения передаются без исправления. QueueMusicStop пишет path0/loop0/stopFade/pending1; последующая запись desired поверх path означает, что downstream PostThink может интерпретировать queued state как play, а не stop. Нельзя заменить это простым независимым stop/play FIFO.

В конце вызывает1004b850(M), затем свежий virtual+8(M,3.0f), **после scheduler** пишет M.Think78=1004ad10 EndSequence. Нет rollback, owner cleanup в успешном BeginSequence, немедленного EndSequence или повторной проверки owner/player после callbacks.

## 0x1004be50 — CInterDoorCoop_UnlockForActivator

При ненулевом activator проигрывает разрешённые unlock feedback, очищает lock и locked message и ставит cooldown.

170 байт [1004be50,1004befa), thiscall(M,A), RET4. A==NULL — полный no-op. При current V.noise3+1f8!=0 вызывает100fc9f0(current V.edict,4,S+noise3,1.0f,0.8f,0,100). Затем заново читает M+11c; если ненулевой, ProFont10119810(caller-slot A,S+message,5,0). Caller slot перечитывается после sound callback, а не заранее кешируется.

После feedback независимо от их результатов пишет DWORD M+114=0 и M+118=0; unlocked message11c сохраняет. Затем fresh G.time+1.0f через ADDSS записывает M+128. Нет проверки IsPlayer, прежнего lock, disabled byte, cooldown или master. При callbacks lock ещё старый; mutation lock/lockedMessage перезаписывается поздними zeros, новый G/time используется для deadline. Результат EAX побочный, не bool.

## 0x1004bf00 — CInterDoorCoop_UseUnlockPeerOrBegin

Обрабатывает использование двери: проверяет player и cooldown, может снять lock с связанной inter_door либо показать отказ/занятость или запустить собственную sequence.

506 байт [1004bf00,1004c0fa), thiscall(M,activator,caller,useType,value), **RET16**. Saved C показывает только реально читаемый activator, остальные три DWORD игнорируются. ESI=M, EDI=original A, stack128 message buffer и cookie. Последовательность ранних gates: A!=NULL; fresh A.virtual+d0() full EAX!=0; BYTE M+100==0; COMISS(M.deadline128,G.time)/JA. Последний отказывает только при ordered deadline>time, equality и unordered NaN допускаются. Ранний отказ не ставит cooldown, но cookie проверяется всегда.

Если M+124 ненулевой, ищет10118590(NULL,S+handle). Null result либо неуспех1000aaf0(found.pev,`inter_door`101b0c84) переходят к обычной собственной ветке, сохраняя124. При exact classname match вызывает10049650(found.pev), factory/reuse CInterDoorCoop: при новом allocation устанавливается её vptr, существующие private data возвращаются без проверки типа. Ненулевой returned peer с IsLocked(peer)!=0 получает Unlock(peer,original A). Затем **при любом результате factory/lock в этой recognized-class ветке** очищает own M+124=0, переходит к общему fresh cooldown и не начинает собственную sequence в этом Use. Classname gate остаётся exact inter_door, несмотря на CInterDoorCoop factory; это не RTTI-проверка и не проверка lock текущего M. Callback mutation124 перезаписывается zero.

Обычная ветка читает current V.owner. Ненулевой owner приводит к прямому dereference owner.private→pev.netname без null-private guard. Формирует через unbounded1001f160 local128 и literal101b0c90: cp1251 «Не получитс`, пока %s пользуетс` этим» (в raw string сохранены backtick-байты вместо предполагаемых букв; authoritative bytes в JSON). Затем ProFont(original A,buffer,5,0); cleanup28 включает12 formatter+16 ProFont args. Owner не проверяется на alive/connected/IsPlayer; возможный переполненный текст не ограничивается128, cookie не заменяет bound.

При owner==NULL второй раз вызывает A.virtual+d0. Только этот повторный ненулевой result вместе с M+104!=0 и ненулевым100125e0(A.current pev) разрешает запись fresh M+104 в P.g_iDoorSound5ec. **Отказ второго IsPlayer не прекращает собственную door operation**: дальше всегда IsLocked(M). Если locked, optional fresh M+118 отправляется ProFont(A,S+handle,5,0), затем fresh V.noise2+1f4 может вызвать звук на door edict/channel4,1.0,0.8,0,100. При unlocked читает fresh A.pev.edict, пишет current M.pev.owner и вызывает BeginSequence(M).

После любой неранней ветки fresh G.time+1.0f→M+128 через ADDSS. Поэтому busy/locked/peer-unlock/failed BeginSequence тоже throttled; callback изменения deadline затираются, а время читается после действий. Перед запуском owner установлен, но раннего cooldown publication нет; reentrant callback может увидеть еще старый deadline. Нет useType semantics, master gate, rollback или lifetime/serial protection. Native order, оба IsPlayer calls, peer consumption и late cooldown следует сохранять отдельно от будущих исправлений.

# Supporting helper boundaries

10118460 — cdecl(start DLL object,classname), передаёт10118480(start,`classname`,value), возвращая EAX. EndGame начинает сNULL и не запрашивает следующий result. 100125e0 — cdecl(entvars) existing-private reuse или allocation281c с CBasePlayer vptr101a4da8; не type-safe cast. Allocation failure native может писать по адресу4; callers' null branch не превращает всю factory в безопасную.

100ea5c0 — thiscall(P,path,loopDWORD,fade), RET12: raw path2310, normalized loopBYTE231c, fade bits2320, pendingDWORD2314=1. 100ea600 — thiscall(P,fade), RET4: path2310=0, loopBYTE=0, stopFade2318=arg, pending2314=1; playFade2320 сохраняется. Это один mutable queued slot, не синхронное воспроизведение и не FIFO. Consumer100ead70 и backend описаны в существующем music protocol; никаких новых review points им не начислено.

100deff0 — thiscall(P,enabledDWORD), RET4. Ноль OR FL_FROZEN1000 в fresh pev.flags и копирует mutable shared vector10222f34..3c в velocity; ненулевой снимает1000 без восстановления скорости. Если BYTE P+1ed0 былненулевым, очищает его и DWORD falling time1ecc, иначе deadline сохраняет. Не изменяет HUD или flag80 — это собственные writes Begin/EndSequence.

Engine names подтверждены existing table mapping и header: ChangeLevel10222f60/slot6, ClientCommand10222fec/slot41, SetModel10222f50/slot2, AlertMessage1022303c/slot61. Это boundary identity, не аудит реальной реализации engine. SetOrigin10119fe0, target/sphere resolvers, sequence lookup/reset, sound и ProFont сохраняют отдельные существующие контракты. В частности existing sphere wrapper101186b0 возвращает private pointer только одного следующего edict и не пропускает пустое private data: такой NULL может завершить внешний scan, даже если движок имеет дальнейшие совпадения. Данные world/strings/model/player lifetime не проверены runtime.

# Проверки и границы

`fixtures_callbacks.py`: **150 cases /2712 steps /66 из66 instructions**, пять полных небольших тел225B: ChangeLevelThink, EndGame, setter, lock getter и animation selector. Native bytes сверены с независимой PE-разметкой, исторический subset VM закреплён SHA256. Проверены pointer wrapping/нулевые handles, первый player lookup, engine-cell mutation, полный EAX и raw low byte, отрицательные lookup results, looping/frame behavior, fresh pev после callbacks и RET/RET4. Engine/find/animation/alert calls явно mocked. Четыре больших behavior bodies1797B остаются **только полным статическим аудитом**, не заявленным instruction-fixture coverage. DLL/игра не исполнялись, runtime equivalence не заявлена.
