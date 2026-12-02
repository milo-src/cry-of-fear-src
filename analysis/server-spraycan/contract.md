# CSprayCan: impulse201 → creation → frame trace → TE_PLAYERDECAL

Пять полных primary:100da1a0,100f4c30,100f66c0,101196c0,100e2a60. Оригинальный hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; статические сохранённые C, native ASM и raw PE records. 12 C/12 ASM включают семь уже разобранных helpers как support. DLL не запускался. Никакого переноса в игру.

Карта цепи: player ImpulseCommands100e2a60 → factory100da1a0(NULL) → InitializeFromPlayer100f4c30(player.pev) → scheduler virtual8 → CSprayCan.virtuale0 Think100f66c0 → custom101196c0 либо ordinary101180b0 → UTIL_Remove10119900. Связь custom frame count с PlayerCustomization/setter/getter: `analysis/server-player-ammo-customization/contract.md`. Обычные decal variants: `analysis/server-monster-death/contract.md`; сетевые encoder widths: `analysis/graphics/engine-wire-contract.md`; PlayerUse перед dispatch: `analysis/server-player-use-revive/contract.md`.

Сохранённые ENTVARS descriptors подтверждают origin+8, angles+50, v_angle+74, model+b8, frame+134, takedamage+170, view_ofs+178, impulse+188, owner+19c, flags+1a8,targetname+1d0. Значения P+2664 (next decal deadline) и P+1ea0 (общий запрет в данном caller) именуются по поведению; debug-имена не восстановлены. TraceResult ABI: fraction+10,endpos+14..1c,hit-edict+30. Динамические defaults и глобалы не следует подменять зафиксированными значениями из PE-файла.

## 0x100da1a0 — GetClassPtr_CSprayCan_DC

Сdecl(entvars*) factory возвращает existing private либо выделяетDCh байт и устанавливает CSprayCan vtable101db614, pev+4. При NULL entvars вызывает engine CreateEntity и использует edict+80. Не выполняет Spawn/Initialize/Think сам.

Native100da1c1 читает entvars.containing-edict+20c; existing private edict+7c возвращается без проверки класса и без перезаписиvtable/pev. Иначе PvAllocEntPrivateData(edict,0xdc); успешная ветвь пишет только vtable и pev. Остальные поля/zero initialization этим телом не доказаны. Неуспешный CreateEntity оставляет entvarsNULL и ведёт к разыменованию+20c; allocation failure XOR EAX,EAX и запись [EAX+4]=entvars. Нет graceful NULL-return guarantee. RET, аргумент очищает caller.

Raw MSVC RTTI: CSprayCan→CBaseEntity, mdisp0. Зафиксирован prefix59slots, не полный размерvtable. Slot8→1000e1f0 (relative scheduling wrapper), slot4→10017110, slote0→100f66c0. Think задан virtual override, initializer не обязан писать entity+78 callback. Вызов из impulse201 native100e2e7e сохраняет возвращённый EAX как ECX и непосредственно вызывает100f4c30 с player.pev; результата factory наNULL не проверяет.

## 0x100f4c30 — CSprayCan_InitializeFromPlayer_FixedHeight32

Thiscall can с аргументом player.entvars*, RET4: пишет can.origin=(player.origin.x+0.0f,player.origin.y+0.0f,player.origin.z+32.0f), копирует player.v_angle в can.angles, owner=player.edict, frame=0.0f и вызывает virtual8(0.1f).

Все координаты вычисляются SSE float32: ADDSS к x/y с положительным нулём сохраняется в контракте, а не заменяется безусловным bit-copy; z использует rawfloat101a9728=32.0. Angles копируются raw8+4байта. Это фиксированная высота32, не player.view_ofs и не фактический eye position при приседании. Origin меняется прямыми stores, engine SetOrigin здесь отсутствует. Ни classname, model, movetype, solid, size, звук, texture frame count, ни отдельный Think pointer не устанавливаются.

Сначала fields, затем virtual8; float delay bits3dcccccd. Slot8 wrapper1000e1f0 передаёт(delay,0) в virtual4; native scheduler10017110 имеет RET8 и выбирает global time либо pev.ltime для movetype7, с отдельной ветвью parent/monster. Поэтому это запрос относительногоThink, не доказанное выполнение ровно через100ms. Утверждение зависит от живого engine и исходных полей; factory не доказывает их нулевое состояние. Поддерживающие helpers не добавляют новых REVIEW в этом пакете.

## 0x100f66c0 — CSprayCan_Think_TraceAndAdvanceCustomFrames

Thiscall can, RET: заново получает frame-count из owner.private через100dff60, строит луч длиной128 по сохранённым can.angles от can.origin, затем наносит обычную декальordinal10 при count=-1 либо custom player decal с текущим frame. После terminal frame просит удаление; в любом нормальном пути затем снова вызывает scheduler(0.1f).

Owner берётся из can.pev+19c; при NULL owner или owner.private+7c==NULL count=-1, иначе ECX=owner.private→getter, полный DWORD сохраняется в EBX. Engine IndexOfEdict вызывается затем безусловно с ранее прочитанным owner, включаяNULL. Getter lookup не валидирует serial/free/class. В данном теле нет защитного раннего выхода на потерянного владельца. Полный player index сохраняется до подготовки луча.

MakeVectors10119320(&can.pev.angles) tail-calls engine slot19; engine меняет gpGlobals.forward. Endpoint=origin+forward*128.0f (MULSS/ADDSS), TraceLine1011a800(start,end,1,текущий can.pev.owner,&trace). Helper сводит третий аргумент к(arg==1), effective ignore-monsters=1; skip owner заново читается перед trace. Ни can.origin, ни can.angles не обновляются из движущегося игрока. При этом frame-count перечитывается от владельца на каждомThink, то есть число кадров может измениться между вызовами.

Count=-1: вызывает101180b0(trace,10), затем10119900(can) независимо от того, отправил ли ordinary helper сообщение (например, fraction==1 даёт no-op). Custom path: CVTTSS2SI(can.frame) передаётся в101196c0(trace,playerIndex,frameInt,1). После возврата заново читает can.pev.frame, сохраняет float32(frame+1) и проверяет ПРЕЖНЕЕ frame>=float32(wrap32(count-1)); при ordered >= вызывает Remove. COMISS/JB при unordered пропускает удаление, если FP exceptions маскированы. Увеличение и удаление происходят независимо от того, custom helper отослал ли сообщение или trace промахнулся.

При начальном frame0, стабильном countN из1..7 и обычных конечныхfloat очередные вызовы используют кадры0..N-1, на последнем запрашивают удаление. Это символическая последовательность, не гарантированное число доставленных decal packets. Для изменённого owner count или испорченного frame это предположение неверно. Никаких дополнительных frame bounds здесь нет; CVTTSS2SI усечённый signed result, masked invalid может дать80000000.

После обоих путей native100f67d1..dd вызывает can.virtual8(0.1), в том числе после Remove. Helper10119900 выполняет свою cleanup-логику, OR FL_KILLME40000000 и targetname=0; это не прямое освобождение объекта в рассматриваемом теле. Отложенное engine removal, callbacks cleanup и отмена следующегоThink должны сохраняться как внешняя граница. Нельзя исправлять порядок на ранний return после удаления без отдельного решения при восстановлении.

## 0x101196c0 — UTIL_PlayerDecalTrace_CustomOrLookupIndex

Cdecl(trace*,playerIndex,decalOrFrame,customFlag), RET: формирует MSG_BROADCAST/SVC_TEMPENTITY23 с TE_PLAYERDECAL112. При customFlag!=0 использует переданный int напрямую; при0 сначала разрешает ordinal через DWORD[1021b944+8*ordinal] и отбрасывает отрицательные ordinal/resolved index. Ordered fraction==1 всегда означает no-op; unordered проходит при masked exceptions.

Native101196c3 CMP[EBP+14],0 и JNE101196e4 обходят table lookup при любом ненулевом customFlag. Сам customFlag не передаётся по сети. Для обычного пути нет верхнего bounds tableIndex. Для custom пути нет проверки знака или диапазона frame; память таблицы вообще не читается. TraceNULL не проверяется. Проверка fraction использует UCOMISS1.0, LAHF, TEST AH44, JNP→return; это именно equality с исключениемNaN, не fraction>=1.

Точный порядок API: MessageBegin(0,23,NULL,NULL); WriteByte(112); WriteByte(playerIndex); WriteCoord(trace.endpos.x),y,z; IndexOfEdict(trace.hit); CWDE (sign extend LOW16 результата); WriteShort(entityIndex16); WriteByte(decalOrFrame); tail JMP MessageEnd. При стандартном encoder это11payload bytes без engine message header:1+1+6+2+1. Player index и decal/frame идутBYTE, hit indexSHORT; нет clamp, model index, surface normal, customFlag или resource filename в payload. Хвостовой JMP не jumptable, хотя Ghidra пометил warning.

В отличие от ordinary101180b0, этот helper не проверяет hit.private.virtualc0 и не меняет тип на world/decalhigh. IndexOfEdict вызывается даже при NULL hit. Отрицательный/слишком большой custom frame просто передаётся WriteByte; настоящий визуальный результат зависит от client/engine resource resolution. Реальная доставка unreliable broadcast не проверялась.

## 0x100e2a60 — CBasePlayer_ImpulseCommands_MapGuardsUseAndSpray

Thiscall P, RET: пропускает обработку на четырёх служебных картах или при P+1ea0!=0; иначе сначала вызывает PlayerUse100ea630, затем обрабатывает текущий pev.impulse. Native switch содержит99 Logo,100 diagnostics,201 spray,204 helper100dfb80; все остальные значения идут100dc0d0. После обработанной ветви impulse обнуляется.

Точные case-sensitive map guards: c_server_settings, c_difficulty_settings, c_loadgame, c_video_stress_test, сравнение с gpGlobals.mapname+stringbase. Ранний возврат на этих картах и при P+1ea0!=0 НЕ обнуляет impulse и не вызывает PlayerUse. В остальных случаях ECX=P→PlayerUse, затем заново получаетP.pev и читает impulse. Поэтому callback/use может изменить значение до switch. Ноль также идёт default, локального early-return для impulse0 нет. Байт-таблица100e2ef0 содержит106 селекторов для99..204, DWORD-таблица100e2edc содержит5targets; unsigned range-check отправляет за пределами этого диапазона вdefault. Это подтверждённые raw jump records, не предположение по Ghidra switch.

99: использует общий global102264e0 как message ID и состояние переключения Logo. Если старыйID0, RegUserMsg("Logo",1), stores returnedID, отправляет MSG_ONE(player) BYTE1. Иначе отправляет BYTE0 со старым ID, затем обнуляет global. Нет проверки ошибки регистрации; при returnedID0 всё равно отправляет BYTE1 и оставляетID0. Это глобальное состояние модуля, не per-player flag. В обоих случаях сбрасывает impulse; mode1 вытекает из прежнегоID0, а не из результата регистрации.

100: MakeVectors(P.v_angle), eye=origin+view_ofs, end=eye+forward*128, TraceLine(ignore-monsters1,skip P.edict). Если hit-edictNULL или ordered float[hit+1f0]==0, диагностик нет. Offset hit+1f0 соответствует hit.entvars.takedamage+170 при edict.entvars+80; unordered float проходит. При ненуле prints Classname и Model, но аргументы берутся из P.pev, НЕ из hit. Затем проверяет P.pev.flags&20h и при установке печатает "+++ Has monster flag". Эта необычная source-object связь подтверждается MOV[EDI+4] после trace. Порядок/receiver не заменять предполагаемой диагностикой цели.

201: сначала COMISS P+2664,globaltime; JA запрещает только ordered deadline>time. Equality, менее и unordered проходят при masked FP exceptions — Ghidra выражение <= неполно дляNaN. Строит новый eye trace128 с player.v_angle; ordered fraction==1 прекращает без создания, NaN проходит. При проходе сначала пишет deadline=float32(now+DWORDfloat102146bc), затем factory(NULL) и InitializeFromPlayer(player.pev), безNULL проверки, после чего impulse=0. Global102146bc — value внутри cvar102146b0: name decalfrequency, default string"30",flags4; PE value0 — значение на диске до runtime initialization, а не доказанная текущая задержка30/0 секунд. Верхнего/нижнего ограничения cvar здесь нет. Deadline обновляется до allocation и не откатывается при failure.

Первичный тест использует eye origin+view_ofs; фактический can initializer использует origin.z+32. Точка попадания первого trace не передаётся объекту и не закрепляется: Think трассирует заново со своего fixed pose. Нет теста can-spray texture, owner custom count или типа brush перед factory. При miss/cooldown обычный tail тоже обнуляет impulse.

204: ECX=P→100dfb80(), затем перечитываетpev и сбрасываетimpulse. Default: ECX=P→100dc0d0(original current impulse), затем аналогичный reset; содержимое обоих helpers здесь не объявляется восстановленным. Большие external PlayerUse/cheat callbacks могут делать дополнительные действия; локальный dispatcher не является полным описанием всех команд или их доступности. Поиск всех upstream callers и происхождения P+1ea0 остаётся открытым.
