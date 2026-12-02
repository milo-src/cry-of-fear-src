# CSpeaker: lifecycle, phrase selection and scheduling

Static original server hl.dll contract, Pass75. SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Ten new primary addresses; ten supporting bodies receive no extra REVIEW credit. [Evidence](evidence.json) retains complete C/ASM ranges, raw RTTI/vtable, PE exports, save descriptors and all12 switch destinations/literals. [Capture](capture.py) and [verifier](verify.py) perform reproducible byte checks with separate PE mapping implementations. Author semantic review; no separate analyst peer. No game execution, source reconstruction or deployment.

Notation: E=private object, V=[E+4], G=[10223188h], S=[G+98h], T=float[10230d78h]. Addresses and offsets hexadecimal; times and numeric values decimal. CSpeaker RTTI inherits CBaseEntity at mdisp0; allocation e0h, vtable101dea6c. Own saved field m_preset at E+dc is FIELD_INTEGER10, count1, flags0, descriptor10218ed8. Other state, including desired deadline E+58 and Think/Use callbacks E+78/+80, belongs to the base. [Parent/scheduler contract](../server-queue-b/contract-parent.md), [save dispatcher](../server-save-dispatch/contract.md), [serializer](../server-serializer/contract.md), [sentence groups](../server-sentence-groups/contract.md), [sound wrappers](../server-ambient-routing/contract.md).

Vtable2c Spawn100fe9d0,30 Precache100fd830,34 KeyValue100fd520,38 Save100fe770,3c Restore100fde70,40 ObjectCaps100fd660. Scheduler slot8=1000e1f0 forwards delay/mode0 to slot4=10017110; slot10=1000d3b0 forwards absoluteTime/mode0 to slotc=100171b0. Think/Use base dispatchers e0=1000e2a0 and e8=1000e2e0 invoke installed callbacks. Prefix71 slots does not assert total vtable extent.

Limits: consumers/producers of T outside these routines are not exhaustively inventoried; T is shared storage, not a per-speaker member. RNG implementation and actual emitted audio are not runtime-verified. Invalid input behavior below is retained from instructions, not exercised. Cross-packet navigation correction: global10223190's owner is already identified as the AssistList sentinel in the parent contract; Pass74's read-only byte scan still has unknown purpose/field names. Its local consumer limitation must not be interpreted as absence of that earlier ownership evidence.

## 0x101004d0 — speaker_EntityExport

Экспорт speaker связывает classname карты с фабрикой CSpeaker. Его нативное тело состоит только из пятибайтового перехода; развёрнутый фабричный псевдокод Ghidra не является дополнительной реализацией внутри этого адреса.

PE named export speaker ordinal745 targets101004d0; E9 rel32 jumps100fc830. Factory accepts a single pev pointer argument and returns with caller-owned stack cleanup. No extra Spawn/Precache call or own state changes in the thunk. Decorated exports ?SpeakerThink@CSpeaker@@QAEXXZ ordinal283 and ?ToggleUse@CSpeaker@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z ordinal335 target the callback bodies directly. All three are direct code exports, not PE forwarders.

## 0x100fc830 — CSpeaker_GetOrCreatePrivateData

Получает существующий private object либо выделяет e0h байт через движок и устанавливает vtable CSpeaker и pev. Не выполняет Spawn и не проверяет класс уже существующего объекта.

cdecl(pev),92 native bytes, RET. NULL pev invokes CreateEntity10222f9c; nonnull returned edict yields pev=edict+80h. Then reads pev.containing_edict20c. If that edict is nonnull and private7c nonnull, returns with EAX=private untouched, no class check. Otherwise calls PvAllocEntPrivateData10223044(edict,e0h). Success writes [E]=101dea6c and [E+4]=pev, returning EAX=E. No explicit preset/deadline/callback initialization; zeroing behavior of engine allocation is not established by this factory.

Failure fidelity: if CreateEntity returnsNULL, native proceeds to read [NULL+20ch]; if allocation returnsNULL, XOR EAX,EAX then writes [EAX+4]=pev. These are unsafe branches, not graceful returns. The saved C's iRam00000004 expression incorrectly entangles the existing-private fast path with the failed-allocation path; the native branch100fc860→100fc889 keeps an existing object unchanged.

## 0x100fe9d0 — CSpeaker_Spawn

Проверяет наличие preset либо строки Level/Sentence, устанавливает SpeakerThink и ToggleUse, сбрасывает прежнее расписание и вызывает Precache. При отсутствии обоих параметров пишет диагностическое сообщение и назначает удаление через0.1 секунды.

thiscall E,205 bytes. Any nonzero presetdc bypasses string validation, including negatives and numbers>12. With preset0, requires V.message1d8!=0 and strlen(S+message)>=1; no sentence-group existence check, no trimming. Valid path sets V.solid10c=0 and freshly fetched V.movetype108=0, writes Think78=100feb00, calls CancelThink10017ad0, writes Use80=100ffea0, then tail-JMP virtual Precache+30. No base Spawn, model assignment, effects rewrite or talk-deadline reset.

Invalid path invokes AlertMessage1022303c severity4, literal101deb94 `SPEAKER with no Level/Sentence! at: %f, %f, %f\n`, origin floats widened to double varargs. Schedules float0.1 via slot8 BEFORE writing Think78=SUB_Remove101028e0. Native stack write100fea4e supplies the argument missing from saved C. Does not install normal callbacks or call Precache on this path.

## 0x100fd830 — CSpeaker_Precache

Назначает первое объявление через случайный интервал5–15 секунд, если не установлен spawnflag1. Сам по себе не кеширует WAV или sentence и не отменяет уже назначенное время при установленном флаге.

thiscall E,56 bytes. Tests V.spawnflags1a4 bit1. Clear: captures E.vtable, calls engine RandomFloat102230b4(5.0f,15.0f), stores x87 return tofloat32 on the stack, invokes captured-vtable slot8 with E as ECX. Set: returns without RNG or scheduling. It does not set Think itself; ordinary Spawn did that and canceled any previous schedule first. Repeated direct Precache with bit1 set preserves an existing deadline. No interpretation as generic resource-loader or random initial delay0..15.

## 0x100fd520 — CSpeaker_KeyValue

Распознаёт только собственный ключ preset, сохраняет результат atoi без ограничения диапазона и выставляет handled. Остальные ключи передаёт базовому обработчику.

thiscall(E,kv),103 bytes, RET4. Inline case-sensitive byte comparison against literal101de6ac "preset". Match calls atoi1016b55e(kv.value+8), writes E+dc, sets kv.handled+c=1. Unknown invokes1000dba0(E,kv) without first clearing handled. Negative/out-of-range presets are stored unchanged and accepted by Spawn's nonzero test; SpeakerThink's actual switch fallback is documented below. No playback/scheduling or value repair here.

## 0x100fe770 — CSpeaker_Save

Сначала сохраняет базовую сущность, затем единственное собственное поле m_preset. Результат собственного сериализатора передаётся вызывающему коду без принудительного преобразования в успешный boolean.

thiscall(E,writer),95 bytes, RET4. Calls10018000 base Save; EAX0 returns immediately. Success chooses owner=S+V.targetname1d0 if string_t!=0, otherwise S+V.classname0, then ECX=writer→1011adc0(owner,"CSpeaker",E,10218ed8,1). Descriptor FIELD_INTEGER10,count1,flags0,offsetdc verified in PE. An empty string at a nonzero targetname offset does not choose classname. Global T is not in this own descriptor; no assertion that its full save/load lifecycle is resolved.

## 0x100fde70 — CSpeaker_Restore

Восстанавливает базовую сущность, затем m_preset по тому же дескриптору CSpeaker. Локально не запускает Precache, SpeakerThink и не сбрасывает общий таймер объявлений.

thiscall(E,reader),49 bytes, RET4. Base Restore10017f30 first; failure returns0 and skips own read. Success ECX=reader→10117010("CSpeaker",E,10218ed8,1), returns helper EAX. No local callback reinstall or explicit scheduling. External restore dispatcher/base processing remains a separate linked contract; do not infer that the overall load pipeline can never invoke Precache.

## 0x100fd660 — CSpeaker_ObjectCaps

Возвращает ноль; при наличии MoveWith parent сначала вызывает его виртуальный ObjectCaps и отбрасывает полученную маску. Этот вызов нельзя удалить только потому, что итоговый результат постоянный.

thiscall E,15 bytes: ECX=[E+14]; if nonnull call parent.vtable+40h; XOR EAX,EAX; RET. No DONT_SAVE flag, no propagation of parent capability bits. Preserves potential parent side effects.

## 0x100feb00 — CSpeaker_SpeakerThink

Выбирает одиночную sentence либо случайную фразу из группы, учитывает общий срок T и задаёт следующее время. Одиночная sentence отменяет расписание; группа планирует повтор через15–135 секунд и записывает общий срок currentTime+5 даже при ошибке выбора.

thiscall E,452 bytes of code plus separately retained48-byte jump table100fecc4. First reads V.health164 and computes volume=f32(double(health)*double0.1), without clamp. Then COMISS(T,G.time)/JB selects playback when T<time OR comparison unordered (masked FP exceptions). Ordered T>=time, including equality, defers: capture E.vtable; RandomFloat(5,10) returns x87 value; FADD freshly read T in x87 precision; FSTP32 argument; invoke captured-vtable slot10 ABSOLUTE scheduler. This is T+random, not currentTime+random and not a relative delay of that sum. Deferred path does not choose sentence, emit, or update T. Future T and NaN must not be simplified using Ghidra's ordinary <= expression.

Playback chooses sample/group: preset0 → S+V.message; preset1..12 uses unsigned switch bounds on wrap32(preset-1), then native jump table. Mapping: 1 C1A0_,2 C1A1_,3 C1A2_,4 C1A3_,5 C1A4_,6 C2A1_,7 C2A2_,8 C2A3_,9 C2A4_,10 C2A5_,11 C3A1_,12 C3A2_. All literals and destination instructions are captured. Valid presets jump directly to group playback. Invalid nonzero preset falls back to saved incoming ECX (the E pointer saved by PUSH ECX at100feb03), then interprets its first byte as a character. It does not choose message, preset1 or NULL. With native CSpeaker vtable101dea6c the first byte is6ch ('l'), so it proceeds as a malformed group-name pointer into the object's bytes. This is an original unsafe behavior, not a desired repaired fallback; no invalid case was run.

For message/default pointer starting '!': calls EmitAmbient101182b0(own edict,&V.origin,pointer,volume,float0.3,flags0,pitch100); then CancelThink10017ad0 and returns. This occurs even if the wrapper cannot resolve the sentence or emits nothing. No new T assignment, no periodic schedule. Ambient wrapper's sentence/HudText behavior remains in the routing packet. A plain message that is a WAV filename is still sent to the group helper unless it starts '!'; no WAV detection occurs here.

Group path calls100fe450(own edict,group,volume,float0.3,flags0,pitch100,channel=-1). The already reviewed helper maps channel-1 to2 for dynamic emission; its return is selected ordinal or failure, not proof of actual sound playback. Negative return adds severity1 AlertMessage with literal101dec24 `Level Design Error!\nSPEAKER has bad sentence group name: %s\n`; this may follow helper's own missing-group warning. Ready==0/helper failure also reaches this diagnostic. Regardless of result, captures vtable, RandomFloat(15,135)→FSTP32→relative slot8, THEN reads fresh G.time and stores T=f32(time+float5.0). Captured vtable precedes RNG; T uses time after scheduling callback. Neither route tests spawnflag1, targetname, current active playback nor an activator. No sentence duration is queried; next interval and shared holdoff are independent of WAV length.

## 0x100ffea0 — CSpeaker_ToggleUse

Переключает расписание speaker по признаку desiredDeadline>0. ON/OFF, соответствующие текущему признаку, ничего не делают; остальные принятые вызовы отменяют расписание либо назначают вызов через0.1 секунды. Уже звучащую реплику напрямую не останавливает.

thiscall(E,activator,caller,type,value),75 bytes, RET16. Activator/caller/value unused. COMISS(E.desired58,float0)/SETA defines active only for ordered positive deadline; zero,negative and NaN are inactive (masked FP exceptions). A positive deadline already in the past is still active; does not compare currentTime or native V.nextthink. TOGGLE3 bypasses duplicate filtering. For all other types: active&&ON1 returns; inactive&&OFF0 returns. Accepted active use calls CancelThink10017ad0, accepted inactive use calls virtual slot8(float0.1). SET2 and unknown enum integers act as toggle here; value never controls pitch or volume. No EmitSound STOP, no change to callback78, presetdc, spawnflags or shared T. A newly scheduled tick can subsequently defer behind T, so Use0.1 is not guaranteed playback0.1.
