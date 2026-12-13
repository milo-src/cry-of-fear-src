# CTriggerCDAudio / CTargetCDAudio: активация трека и команда клиенту

PASS267. Четырнадцать существующих C-файлов оригинального server DLL; все14 полных машинных тел прочитаны,811 байт. Независимые native-аудиты lifecycle,control,activation helpers и dispatcher устанавливают ABI,FP и callback order. Это статический анализ,не готовые собираемые исходники или проверка воспроизведения музыки в игре. DLL,игра и оригинальные ресурсы не исполнялись и не изменялись.

M=this,V=[M+4],G=[10223188],S=[G+98]. Адреса/смещения hex; export ordinals и engine indices явно decimal. Trigger factory10107f50,size180,vptr101e1b24,COL102017fc,type1021fa28 `.?AVCTriggerCDAudio@@`,CHD10201810/BCA10201820 count6: Trigger→CBaseTrigger→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity. Все72 slots сравнены с CBaseTrigger101e1640: только Spawn+2c,Touch+e4,Use+e8 отличаются; после120h идёт строка101e1c44.

Target factory10107e30,sizeDC,vptr101e1c8c,COL10201858,type1021fa48 `.?AVCTargetCDAudio@@`,CHD1020186c/BCA1020187c count3: Target→CPointEntity→CBaseEntity. Все71 slots сравнены с CPointEntity101a249c: только Spawn+2c,KeyValue+34,Think+e0,Use+e8 отличаются. Следующее DWORD после11ch — соседний COL102018a8. Caps1000df40 inherited,не новая запись. Нет собственных Save/Restore у обеих сущностей; generic persistence не закрывается повторно.

Original descriptors устанавливают health164 (1021adc0/name101e52c4),scale148 (1021ad20/name101e5250),solid10c (1021ac90),movetype108 (1021aca0),m_pfnTouch7c (10211850/type0bh=11decimal/name101a5f10). В этих сущностях health переиспользуется для номера трека,scale для radius. M+7c — изменяемый touch-member,а не derived virtualTouch slot.

## 0x10107e30 — CTargetCDAudio_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTargetCDAudio размеромdc и привязывает его к entvars. Не вызывает Spawn или команду музыки.

cdecl(entvars*V),plain RET,EAX=object;92 байта10107e30..10107e8c exclusive. ESI сохраняет V. NULL вход вызывает CreateEntity10222f9c,index21 decimal,noargs; nonNULL edict→V=edict+80h. Edict=[V+20c],nonNULL private7c возвращается без class/vptr check,перепривязки или новых записей. Иначе PvAllocEntPrivateData10223044(edict,dc),два cdecl аргумента/cleanup8,включаяNULL edict. Success пишет vptr101e1c8c и object+4=savedV; caller argument slot переиспользован для V/result.

CreateEntityNULL приводит к чтению[20c] на10107e51;allocationNULL→EAX0 и запись V в[4] на10107e86. Это не safe return0. Ghidra iRam00000004 ошибочно объединяет existing-private path с плохой записью; native existing branch возвращается без неё. Нет constructor/base constructor,zero-fill,track/radius defaults,Spawn или гарантии engine attachment/lifetime.

## 0x10107f50 — CTriggerCDAudio_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerCDAudio размером180 и привязывает его к entvars. Не инициализирует brush и не активирует трек.

cdecl(entvars*V),plain RET,EAX=object;92 байта10107f50..10107fac exclusive. NULL V вызывает CreateEntity10222f9c,noargs; nonNULL edict→V=edict+80h. Существующий private7c от edict=[V+20c] возвращается без type/vptr проверки и записей. Иначе PvAllocEntPrivateData10223044(edict,180),cdecl2/cleanup8; success пишет vptr101e1b24 и object+4=сохранённыйESI V. Caller argument slot изменяется.

CreateEntityNULL оставляет чтение[20c] на10107f71;allocationNULL оставляет запись[4] на10107fa6. Нет безопасной обработки ошибок,конструктора,явной инициализации полей,Spawn/InitTrigger/Touch назначения или dispatch. Существующий объект не проходит через invalid-write branch,несмотря на merged Ghidra C. Native EAX return сохраняется,хотя saved C signature void.

## 0x1010cb40 — CTargetCDAudio_KeyValueRadius

Распознаёт точный ключ radius,преобразует строковое значение в float32 и записывает в pev.scale. Неизвестные ключи передаёт CBaseEntity.

thiscall(M,K),RET4;116 байт1010cb40..1010cbb4 exclusive. EDI сохраняет M,ESI сохраняет K;K+4=key,K+8=value,K+c=handled. Inline full NUL strcmp с literal101c19b0 radius,case-sensitive,без alias/prefix/casefold/NULL guards. Recognized path вызывает cdecl1016f5ec(rawK.value),cleanup4. Existing server-env-sound pins19-byte narrow numeric wrapper(value,NULL)→1016da44; Ghidra wchar_t* не устанавливает wide-string ABI. Полный CRT parser/locale/error handling остаётся внешним.

После callback fresh M.pev вEAX; FSTP DWORD[EBP+8] округляет x87 result доfloat32,перезаписывая caller K argument slot. MOVSS пишет freshpev.scale148; затем originalK+c=1. K вESI переживает stack overwrite; field-before-handled order сохранён. Нет clamp/default/finite/parse-success check,включаяnegative/NaN/Inf. Unknown key вызывает1000dba0(thisM,originalK),calleeRET4 затем ownRET4; это не CBaseDelay handler и handled локально не форсируется. EAX incidental; scheduling/track command отсутствуют.

## 0x1010eaa0 — CTargetCDAudio_PlayTrackThenRemove

Преобразует pev.health в целочисленный трек,вызывает общий dispatcher и после его нормального возврата безусловно запрашивает удаление этой сущности.

thiscall/noargs,plain RET;31 байт1010eaa0..1010eabf exclusive. ESI сохраняетM. Initial V.health164 float→CVTTSS2SI signed32,truncate towardzero:−1.9→−1,.9→0,30.9→30. NaN/Inf/out-of-signed32 range дают80000000 при masked invalid; unmasked faults не моделируются. Нет local clamp/finite/rangecheck. Cdecl1010eac0(convertedDWORD),один аргумент; затем cdecl10119900(savedM),один аргумент. Общийcleanup8 после обоих,не два аргумента removal.

Target не очищает M7c. SavedM остаётся receiver даже при dispatcher mutation pev/volatile registers; health не перечитывается. Dispatcher result/validtrack/recipient/command success не проверяются: если dispatcher вернулся,removal вызывается даже при отказе. Existing UTIL_RemoveWithBossBarCleanup10119900 означает запрос deferred removal,не synchronousfree; support не засчитывается заново. EAX incidental from removal. Нет UseTargets/delay/master/once guard или rollback.

## 0x1010eac0 — CDAudio_DispatchTrackCommandToClientOne

Ищет edict с индексом1 и отправляет ему команду cd pause для−1 либо cd play для треков0..30. При отсутствии edict ничего не отправляет; прочие значения ведут к диагностике.

cdecl(signedTrackDWORD),plain RET;155 байт1010eac0..1010eb5b exclusive. Frame44h содержит64-byte local command buffer и stack cookie=[1021baf4] XOR EBP. Сначала PEntityOfEntIndex10223068(1),cdecl1/cleanup4,edict snapshot вESI. NULL→cookie check/return до rangevalidation,без diagnostic. Нет privateData/player/alive/connected validation и нет выбора activator. Track читается из caller slot после lookup,поэтому callback mutation slot влияет на проверку.

LEA(track+1) modulo32,CMP31unsigned/JA допускает ровно−1..30.−1 вызывает engineClientCommand10222fec(savedEdict,literal101e1c6c cd pause newline),два cdecl аргумента.0..30 вызывает formatter1001f160(local64,literal101e1c78 `cd play %3d\n`,track),три cdecl аргумента; затемClientCommand(savedEdict,localBuffer),два. Общийcleanup14h после formatter+send,не лишние argumentsClientCommand. Decimal field width3,не zero-padding; exact formatting/helper internals — связанная зависимость. Recipient остаётся saved edict после formatter callback; cell ClientCommand10222fec читается свежей после formatter. Track после formatter не перечитывается.

Out-of-range вызывает AlertMessage1022303c(1,literal101e1c44 `TriggerCDAudio - Track %d out of range\n`) с **только двумя фактическими DWORD**. Track vararg для %d отсутствует в native; нельзя молча дописать третий аргумент или объявить диагностическое число корректным. Следующий DWORD — сохранённый caller ESI, а не track. Это исходная variadic mismatch; нельзя моделировать диагностический %d как корректный номер трека. После всех normal paths выполняется security cookie check1013dbb3 и frame restore; cookie mismatch behavior остаётся external. EAX не Boolean результата воспроизведения. Отправленная команда не доказывает принятие/исполнение музыки клиентом.

Ограниченный native engine bridge: исходная engine table01eced18/ClientCommand cell01ecedbc связывает server10222fec с hw.dll01da3f26. Callback форматирует команду в1024-byte buffer, проверяет индекс1..maxClients и завершающий newline/semicolon; передаёт writer01d7e256. Writer при currentclient+2548!=0 пропускает отправку, иначе пишет opcode9 и string. Service record01eae6d4 именует его svc_stufftext и handler01d38bf6. Тот применяет filter01d38bb1 и добавляет принятый текст через01d440eb в command buffer; append может отказаться при переполнении и не исполняет команду синхронно. Фиксированные cd строки проходят описанные проверки формата/filter, но доставку и воспроизведение это не гарантирует.

Регистрация cd в original hw.dll связывает callback01d1fae5 с singleton01eef990 и dispatcher01d2057b. Проверенные bounded branches: play преобразует argument2 и вызывает singleton.virtual8(track,0); pause вызывает singleton.virtual10(). Это engine endpoint, не client.dll PlayMP3 usermessage. Реальные virtual implementations, track-to-file/disc mapping, backend/device/mute и successful playback остаются незакрытыми. Поддерживающие engine ranges не добавляют новых REVIEW records.

## 0x1010eb60 — CTriggerCDAudio_PlayTrackClearTouchThenRemove

Преобразует pev.health в трек,вызывает dispatcher,затем очищает m_pfnTouch и запрашивает удаление trigger.

thiscall/noargs,plain RET;38 байт1010eb60..1010eb86 exclusive. ESI сохраняетM. Initial health164→CVTTSS2SI signed32→cdecl1010eac0(track),как Target helper,с truncation и masked-invalid80000000. После normal dispatcher return пишетDWORD[savedM+7c]=0,затемcdecl10119900(savedM). Общийcleanup8; оба callbacks имеют по одному аргументу. Native descriptor10211850 закрепляет m_pfnTouch7c; виртуальная таблица не изменяется.

Clear происходит после dispatcher,поэтому тот может видеть старый member/reenter доclear; local guard/idempotence/once-only guarantee отсутствует. Dispatcher mutationsM7c перезаписываются0,но removalcallback может изменить member снова; окончательныйzero не гарантируется. Missingplayer/invalidtrack/rejectedcommand не отменяют removal при normalreturn. Нет rollback,FireTargets/UseTargets,delay/master/useType gates. Removal deferred,не immediatefree; EAX incidental.

## 0x10110ae0 — CTargetCDAudio_SpawnConfigureRadiusPolling

Делает point entity несолидной и неподвижной; при положительном radius планирует первую проверку через1.0.

thiscall/noargs,plain RET;60 байт10110ae0..10110b1c exclusive. Порядок:currentpev.solid10c=0;freshpev.movetype108=0;freshpev.scale148 load. Между этими чтениями нет callbacks,но native rereads не сворачиваются при патологическомalias. COMISS(scale,+0)/JBE skips≤0 иunorderedNaN приmaskedinvalid; orderedpositive включая+Inf→fresh virtual8(floatbits3f800000=1.0),ECX=M.

Inherited1000e1f0→virtual4=10017110(delay,0),parent-aware scheduling,не гарантированноеglobals.time+1. Нет CPointEntitySpawn/baseSpawn,InitTrigger,SetModel,no-draw flag,playerlookup,trackdispatch,callback pointer assignment или default radius. EAX incidental; после callback local object write отсутствует. Unmasked SSE invalid наNaN не скрывается утверждением safe skip.

## 0x10110b70 — CTriggerCDAudio_SpawnTailInitTrigger

Передаёт Spawn существующему CBaseTrigger InitTrigger без дополнительных действий класса.

Пять байт10110b70..10110b75 exclusive,E9 0B AF FF FF,tail JMP1010ba80,thiscallM/noargs. Native не содержит отдельного InitTrigger call/RET,track action или callback assignment. Expanded Ghidra pseudocode показывает уже существующий helper,не собственное пятибайтовое тело.

Existing server-trigger-physics/activation contracts: InitTrigger сравниваетangles с writable sharedvector,условноSetMovedir10102b80,solid1/movetype0,SetModel/showtriggers visibility handling. Sharedvector не предполагается literalzero; этот класс не добавляет отдельныеrenderer effects. Helper ужеREVIEW и не пересчитывается; runtime visibility не проверялась.

## 0x10112800 — CTargetCDAudio_ThinkPollClientOneRadius

Проверяет расстояние до edict с индексом1 и активирует трек при попадании в radius. Повторную проверку планирует только если edict найден.

thiscall/noargs,plain RET;163 байта10112800..101128a3 exclusive. EDI сохраняетM,EBXcachededict,ESIpev; alignedESP8/frame/registers восстановлены. PEntityOfEntIndex10223068(1),cdecl1/cleanup4. NULLedict сразуreturn без reschedule/action; не автоматический retry при отсутствии игрока. NonNULL не проверяется какplayer/private/alive/team/class.

Сначала freshM.virtual8(0.5f bits3f000000),parent-aware relative scheduler. ЗатемfreshV=[M+4] snapshotвESI; edictidentity неrelookup,но coordinates edict+88/+8c/+90 читаются послеcallback. Ownorigin V+8/+c/+10. Delta каждого компонентаfloat32; squaresfloat32; суммастрогоf32(f32(dy²+dx²)+dz²). Promote double,UCOMISD(0,sum)/JA calls1016be90 толькоorderednegative; иначеSQRTSD; narrowfloat32. Exceptional negative-square-sum path статически существует,но обычные inputs его не достигают.

Radius читается изcapturedV.scale148. COMISS(radius,distance)/JB skipsorderedradius<distance **илиunorderedNaN**; иначе direct1010eaa0(thissavedM). Equalityвключаетaction; +Inf/+Inf equalityтакжепроходит. Signedzero принимаетнулевуюdistance; отдельногоradius0disable вThink нет. Нетepsilon/clamp/finiteguard/hypotrescale/squaredradius shortcut; f32overflow→Inf возможен. Послеlibm capturedV остаётся source radius. EAX incidental; callback/lookup/scheduler/action internals не являютсяlocal writes. Noexact2Hz/lifetime/deletion guarantee.

## 0x101130e0 — CTriggerCDAudio_TouchPlayerPredicate

Вызывает trigger action при ненулевом IsPlayer-подобном результате у коснувшегося объекта.

thiscall(M,other),RET4;33 байта101130e0..10113101 exclusive. ESI сохраняетM,ECX=other,freshother.virtuald0() безstackargs. ПолныйEAX0 skips; любойnonzero включая100/80000000/ffffffff вызываетdirect1010eb60 сECX=savedM. Other не передаётся action какargument/receiver. Изменения caller slot/volatileECX callback не заменяют savedtrigger.

Нет NULLother/vtableguard: NULLother→attemptedread0,nullvptr→slotreadd0. Нетalive/connected/RTTI/localplayer/once/cooldown check. Nonzero predicate не доказывает живого игрока. SkipEAX0,actionhelperEAX mechanical propagation,не новаяBoolean API. ESI/EBP восстанавливаются; directownwrites отсутствуют. Callbacklifetime остаётся внешним.

## 0x10113b40 — CTargetCDAudio_UsePlayTrack

Любая активация Use вызывает Target action,независимо от activator,типа использования или расстояния.

thiscall(M,activator,caller,useType,floatValue),RET10h;8 байт10113b40..10113b48 exclusive. ActualCALL1010eaa0 затемRET16,неtailJMP. ЧетыреDWORD вообще не читаются; ECX=M unchanged входит вhelper без новыхstackargs. НетON/OFF/TOGGLE distinction,NULL/playeractivator илиradius gate. FullhelperEAX механически сохраняется,ноincidental. Helperdispatch/removal checks описаны отдельно,не отсутствуют лишьпотому,чтоwrapperкороткий.

## 0x10113b50 — CTriggerCDAudio_UsePlayTrack

Любая активация Use вызывает Trigger action без Touch-проверки IsPlayer.

thiscall с четырьмяUseDWORD,RET10h;8 байт10113b50..10113b58 exclusive. ActualCALL1010eb60 затемRET16,неtailthunk. Activator/caller/useType/value ignored; ECX=this сохраняется доhelper,noextraargs. Нет ownON/OFF/TOGGLE,range/player/cooldown gate. HelperвозвращаетincidentalEAX и выполняетотдельноописанныеclear/remove sideeffects; никакойcallbackargument не заменяетthis.

## 0x10115d90 — target_cdaudio_ExportFactoryThunk

Экспорт target_cdaudio передаёт создание point entity фабрике CTargetCDAudio.

Originalexportordinal755 decimal,VA10115d90. Пятьбайт10115d90..10115d95 exclusive,E9 9B 20 FF FF,tailJMP10107e30. Cdeclentvarsinput/resultEAX/callercleanup inherited; нет ownRET/Spawn/Use/dispatch. ExpandedC не втораяallocationimplementation.

## 0x10115e00 — trigger_cdaudio_ExportFactoryThunk

Экспорт trigger_cdaudio передаёт создание brush trigger фабрике CTriggerCDAudio.

Originalexportordinal765 decimal,VA10115e00. Пятьбайт10115e00..10115e05 exclusive,E9 4B 21 FF FF,tailJMP10107f50. Cdeclinput/result/callercleanup inherited; отдельногоRET/Spawn/Touch/action нет. Allocationfailurepaths остаются вfactorycontract.

# Доказательства и оставшиеся границы

Original-byte capture, 14 canonical C/index/ASM, RTTI с полным сравнением 71/72 slots, экспорты, native field descriptors, строки и engine slots закреплены в evidence. Independent audit-lifecycle/control/helpers/bridge отделяют собственные тела от inherited scheduler, InitTrigger, numeric parser, formatter, removal и engine calls. Shared helpers не пересчитываются; отсутствие own persistence не исключает base/entvars serialization.

Control fixtures: 323 cases / 9765 decoded steps / 68 из 69 instructions. Exceptional sqrt CALL1011287c статически прочитан, но не достигнут естественной матрицей. Проверяются full-EAX Touch, malformed read0/d0, ignored Use args/RET16, missing-edict no-reschedule, post-callback coordinates, radius NaN/Inf и frame preservation. Helper fixtures: 108 cases / 1242 steps / all23 instructions; CVTTSS2SI cases, exact args, removal ordering, late clear против Target preserve, callbacks/rewrite и RET.

Dispatcher fixtures: 134 cases / 3970 steps / all58 instructions. Проверяются все accepted tracks, invalid/wrap, missing recipient, width-spaced strings, отсутствующий diagnostic vararg без его форматирования, track read после callback, saved recipient и fresh command cell после formatter, deferred cleanup, cookie ECX и preserved registers/RET. Engine, formatter, scheduler, removal и прочие dependencies явно mocked. DLL не исполняется; эти проверки не являются реальным аудио, сетью или runtime equivalence.

Bounded original hw.dll bridge закрепляет путь ClientCommand → svc_stufftext → command buffer → cd singleton virtual boundary. Его дополнительные ranges являются supporting evidence, не новым engine REVIEW или восстановлением целого аудиодвижка. Shared staging/context и callback lifetime не доказаны безопасными для reentry. Реальные audio assets/backend, доставка, исполнение и воспроизведение остаются отдельной работой.

Native variadic mismatch и allocator faults сохранены как наблюдения оригинала, а не молча исправлены. Arbitrary FP environment и безопасность удаления во время callback не заявляются. Процент REVIEW — охват разбора сохранённого декомпилята, не доля готовых собираемых исходников.
