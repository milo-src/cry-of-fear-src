# CTriggerOnSight: выбор наблюдателя, проверка видимости и смена состояния

PASS266. Восемь существующих C-файлов оригинального server DLL; все полные машинные тела прочитаны,1369 байт. Selector10115b30 включает две раздельные canonical ranges, обе учтены. Независимые native-аудиты lifecycle, visibility, control и selector устанавливают ABI, FP-сравнения и callback order. Это статический анализ, не готовые собираемые исходники или проверка всей игры. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись.

M=this trigger,V=[M+4],G=[10223188],S=[G+98],O=observer private,T=target private. Адреса/смещения hex; export ordinal decimal. Factory10108670 выделяетec и пишетvptr101e2f58. COL10201d38/type1021fbe8 `.?AVCTriggerOnSight@@`,CHD10201d4c/BCA10201d5c count3: OnSight→CBaseDelay→CBaseEntity. Все71 слота сравнены с CBaseDelay101a3478: только+2c Spawn10110f80,+40 Caps1010ea50,+5c State1010b600,+e0 Think101129a0 отличаются. После11ch байт идёт строка101e3074, не метод. Нет собственных KV/Save/Restore/Use: inherited101023c0/10102ac0/10102850 и sharedUse остаются прежними зависимостями.

Названия полей сверены с оригинальными ENTVARS descriptors, а не с отличающимся portable SDK layout: health164 (descriptor1021adc0/name101e52c4),frags168 (1021add0/name101e52cc),max_health1b4 (1021aee0/name101e5370),spawnflags1a4 (1021aea0/name101e5350),target1cc (1021af40),noise1ec (1021afc0),noise1@1f0 (1021afd0). Этот trigger переиспользует frags как дальность,max_health как угол и health как cosine threshold. Это не изменение здоровья игрока.

## 0x10108670 — CTriggerOnSight_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CTriggerOnSight размеромec и привязывает его к entvars. Не вызывает Spawn или проверку видимости.

cdecl(entvars*V),plain RET,EAX=object;92 байта10108670..101086cc exclusive. ESI сохраняет V. NULL вход вызывает CreateEntity10222f9c,index21 decimal,без аргументов; nonNULL edict→V=edict+80h. Затем edict=[V+20c]; nonNULL private7c возвращается без проверки класса/vptr, перепривязки или новых записей. Иначе PvAllocEntPrivateData10223044(edict,ec),два cdecl аргумента/cleanup8,включая NULL edict. Success пишет vptr101e2f58 и object+4=savedV; caller argument slot переиспользован для V/result.

CreateEntityNULL приводит к чтению[20c] на10108691;allocationNULL→EAX0 и запись V в[4] на101086c6. Это не safe return0. Ghidra iRam00000004 ошибочно объединяет existing-private path с плохой записью; native existing branch возвращается без неё. Нет constructor/base constructor,zero-fill,classname/angle/default flag initialization или Spawn. Engine attachment и lifetime остаются внешним контрактом.

## 0x10109a20 — CTriggerOnSight_TestObserverTargetVisibility

Проверяет ограничение дальности, горизонтальный угол обзора и при необходимости TraceLine между глазом наблюдателя и origin цели. Возвращает ровно0 либо1.

thiscall(M,O,T),RET8;534 байта10109a20..10109c36 exclusive. EDI/ESI/EBX сохраняют M/O/T; native выравнивает ESP на8 и выделяет54h locals, восстанавливая исходные frame/registers. Нет общих NULL/pev guards, alive/player/team/enemy/class/relationship checks или target mutation.

Range: исходный V.frags168 пропускает расчёт только при ordered ±0 через UCOMISS/LAHF/TESTAH44/JNP. Любое другое значение, включаяnegative/Inf/NaN, включает gate. Origin delta=O.origin−T.origin; SUBSS/MULSS float32, сумма строго f32(f32(dy²+dx²)+dz²). Promote double; при ordered negative sum branch1016be90 sqrt, иначе SQRTSD; narrowfloat32. Затем fresh M.pev.frags и COMISS(distance,range)/JA отвергает только ordered distance>range; equality проходит, unorderedNaN не отвергается при masked exceptions. Frags0 отключает range,не требует co-location. Нет hypot rescale/overflow guard; f32 squares могут статьInf.

FOV: COMISS(360.0,currentV.max_health1b4)/JBE пропускает весь блок при field>=360 или unorderedNaN. Ordered field<360,включая−Inf/−1, входит. Сначала cache health164 threshold; затем cdecl10119320(&observer.pev.angles50),один указатель→existing engine MakeVectors10222f94. Используются entity angles,не v_angle/trigger angles. После callback O.pev/T.pev перечитываются, threshold остаётся snapshot до special−1 branch.

НаправлениеXY=T.origin−O.origin, Z игнорируется. Float32 squared sum dx²+dy²→double sqrt→float32 length. Ordered ±0 length даёт normalXY=(0,0); иначе reciprocal float32 и multiply каждого компонента, включаяNaN. Dot=f32(f32(freshG.forwardY2c*normY)+f32(freshG.forwardX28*normX)). Forward XY не нормализуется повторно, поэтому pitch влияет на magnitude. Dot сохранён до следующего callback. Fresh M.pev.max_health ordered exactly−1 вызывает O.virtual78(); NULL→0,иначе H+208 threshold. H не обязан быть O. Любое другое значение,включаяNaN,использует cached health. Outer FOV gate после callbacks не пересчитывается.

COMISS(threshold,dot)/JAE отвергает ordered threshold>=dot: обычное условие строго dot>threshold,equality не проходит. UnorderedNaN dot/threshold проходит данный gate; замена на `if (!(dot > threshold))` меняет оригинал. Нет clamp/epsilon. После range/FOV fresh spawnflags lowBYTE bit1 даёт immediate1 без eyequery/trace; flag1 не обходил предыдущие gates.

Для trace до eye callback подготовлены captured target.pev.origin+8 pointer и observer.pev.containingedict20c,mode1/glass1 и local TraceResult. O.virtual100 получает ровно один hidden outputvec pointer,calleeRET4; returned EAX используется как start pointer,не обязательно scratch. Ghidra неверно включает подготовленные пять TraceLine slots в eye-call. Затем cdecl1011a820(returnedStart,capturedEndpoint,1,1,capturedIgnoreEdict,&trace),шесть DWORD/cleanup18h. Existing server-event-effects bridge задаёт engine TraceLine flags101h. End — target origin,не eye/center; captured pointer/edict не заменяются при eye callback,но память по указателю может измениться.

После trace COMISS(1.0,trace.fraction10)/JBE возвращает1 для orderedfraction>=1 или unorderedNaN. При orderedfraction<1 свежий T.pev.containingedict сравнивается с trace.pHit30; equal→1,иначе0. ОбаNULL также equal; нет allsolid/startsolid/water/endpos/hitgroup/normal checks или fraction clamp. Все описания NaN предполагают masked SSE exceptions; arbitraryMXCSR/DAZ/FTZ,signalingNaN/unmasked faults и libm internals не доказаны. Existing server-calc-position и server-event-effects описывают eye-return ABI и trace bridge; support не засчитывается заново.

## 0x1010b600 — CTriggerOnSight_GetState

Возвращает активное состояние2 либо0: вычисляет текущую видимость в динамическом режиме10000h или читает cached latch8000h.

thiscall/no-stack-args,plain RET;36 байт1010b600..1010b624 exclusive. Читает V=[M+4],snapshot spawnflags1a4. При bit10000h вызывает selector10115b30(thisM),затем NEG/SBB/AND2 превращает полный EAX0 в0,любой nonzero в2,включая100/80000000/ffffffff. Иначе selector не вызывается: logical SHR0eh (14 бит)/AND2 возвращает2 при bit8000h,иначе0.

Нет scheduling,FireTargets или local latch write. Selector side effects возможны; flags после него не перечитываются. Return2 не Boolean1. Нет NULL pev guard. Этот slot+5c отличается от Use/Think; запрос cached состояния сам не выполняет переходов.

## 0x1010ea50 — CTriggerOnSight_ObjectCaps

Вызывает ObjectCaps связанного объекта M+14, если тот существует, и возвращает0 независимо от его результата.

thiscall/no-stack-args,plain RET;15 байт1010ea50..1010ea5f exclusive. ECX=[M+14]; nonNULL вызывает fresh virtual+40 на linked receiver,затем XOR EAX,EAX. Callback side effects сохраняются,capability mask отбрасывается. Нет OR/AND,DONT_SAVE,self-cycle/null-vptr guard или чтений M после callback. Тип и lifetime linked объекта этим телом не определяются; это не чистый constant-zero stub.

## 0x10110f80 — CTriggerOnSight_SpawnConfigurePollingAndCone

При отсутствии обоих edge targets включает динамический query-mode10000h; иначе планирует Think через1.0. Для положительного max_health вычисляет cosine половины угла и сохраняет в health.

thiscall/no-stack-args,plain RET;115 байт10110f80..10110ff3 exclusive. Initial V.target1cc==0 AND V.noise1ec==0→OR spawnflags1a4,10000h,без scheduling. Иначе fresh virtual+8(1.0f bits3f800000) с thisM. Уже установленный10000h на этом пути не очищается; m_pfnThink локально не назначается. Concrete1000e1f0→virtual4=10017110(delay,0),existing parent-aware relative scheduler; это не безусловное globals.time+1.

После branch/callback fresh M.pev сохранён в ESI. COMISS(V.max_health1b4,+0.0)/JBE оставляет health164 без изменения при ≤0 или unorderedNaN в masked mode. PositiveInf проходит,nofinitecheck/clamp. Ordered positive: MULSS0.5f first,затем lowlane double promotion,MULSD doubleπ,DIVSD180.0,cos1016bb00 через XMM0→XMM0,CVTSD2SS и store capturedV.health164. Explicit rounding formula float32(cos((double(float32(angle*0.5f))*pi)/180.0)). Native constants101a1370 zero,101a1dd8 half,101a13a0π,101a13a8 180.0.

Scheduler может изменить M.pev до fresh capture; после cos используется capturedV. Нет stack arg/x87 cos return или проверки ошибки. Ghidra untyped call оставляет dVar3 похожим на угол,но native сохраняет именно returned cosine. CRT identity независимо установлена server-pm-foundation через fallbackFCOS/строкуcos; полная CRT FP-correctness не переоткрывается. Original ENTVARS descriptors однозначно задают outputhealth164,inputmax_health1b4; frags168 — отдельная дальность,не output.

## 0x101129a0 — CTriggerOnSight_ThinkPollAndDispatchEdges

Планирует очередную проверку, получает состояние видимости и при смене latch8000h вызывает edge-specific target и общий ON/OFF target. Latch изменяется после обоих dispatch.

thiscall/no-stack-args,plain RET;244 байта101129a0..10112a94 exclusive. ESI сохраняет M. Сначала fresh M.virtual8(floatbits3dcccccd≈0.1),затем ECX=M selector10115b30. Always scheduler→selector,даже без событий; bit10000h Think не проверяет. После selector fresh M.pev.spawnflags; sensed=fullEAX!=0,latched=bit8000h.

Если sensed==latched,никаких local events/latch writes. Rising false→true: FireTargets10101ff0(S+V.target1cc,M,M,3,+0.0f),затем FireTargets(freshS+freshV.noise1@1f0,M,M,1,+0.0f),затем freshV.spawnflags OR8000h. Falling true→false: сначала S+V.noise1ec с UseType3,потом fresh noise1@1f0 с UseType0,затем freshV.spawnflags ANDffff7fffh.3/1/0=TOGGLE/ON/OFF по existing use enum. Activator и caller — сам triggerM,не увиденный observer/target. Floatpayload rawDWORD0.

Каждый FireTargets имеет пять cdecl DWORD. После первого ADDESP10h убирает четыре,оставляя/reusing value slot; после второго ADDESP14h закрывает баланс. Это не четырёхаргументный ABI. Первый name использует текущие pev/pool после selector; второй name после первого dispatch перечитывает ownpev/G/S; final latch после второго dispatch снова перечитывает pev/flags и сохраняет прочие bits. Изменения callbacks не отменяют второй dispatch и не заставляют повторять selector.

Сам Think не изменяет latch до завершения обоих callbacks; при отсутствии их собственных изменений оба видят прежнее значение. Reentry до final write возможен,noin-progress/depth guard или guaranteed once-only delivery. Нет emptyhandle guard,FireTargets resultcheck,delay/killtarget handling или rollback. Parent-aware scheduling не гарантирует точные10Hz,eventualThink или безопасную deletion. EAX incidental. Existing server-targets определяет alias/prefix/enumeration downstream; exact supplied args не равны обещанию реакции каждого получателя.

## 0x10115b30 — CTriggerOnSight_SelectObserverAndAnyVisibleTarget

Выбирает одного наблюдателя и проверяет trigger либо кандидатов по message. Именованные кандидаты имеют приоритет над classname; любой видимый кандидат завершает поиск.

thiscall/no-stack-args,plain RET;две полные ranges10115b30..10115c2b и10115c30..10115c7d exclusive,328 байт/115 instructions. Пять alignment bytes между ranges не включены. M=ESI,observer=EBX,candidate=EDI сохраняются. Initial ownpev.netname1d4 nonzero→10118590(NULL,S+netname) один раз; NULLresult сразу0,без player fallback. Zerohandle→10118460(NULL,literal101a2130 player) один раз. Missing defaultplayer вызывает AlertMessage1022303c(4,literal101e3074) и возвращает0 независимо от callbackEAX. Не fixedindex1 и не observer enumeration.

После observer callback fresh ownpev.message1d8. Rawhandle0→predicate10109a20(thisM,observer,M),calleeRET8,полный EAX наружу без нормализации. Nonzero message сначала10118590(NULL,S+message). Если namedresult существует,перебираются только named results: каждый fullEAXnonzero predicate→1; после false freshpev/message/G/S→10118590(previous,currentName). Named exhaustion→0,никогда classname fallback.

Только initial namedNULL переходит к freshmessage/G/S и10118460(NULL,S+message); второй zero-handle gate отсутствует,даже если callback обнулил message. Classresults перебираются тем же образом через10118460(previous,fresh-current-message); anypredicate nonzero→1,exhausted→0. Невидимые именованные объекты скрывают matching classname candidates. В target enumeration success нормализуется1,в selftarget branch native просто передаёт predicateEAX.

Lookup ABI cdecl2DWORD/cleanup8;predicate thiscall2DWORD/RET8. Savedobserver/M/currentcandidate переживают callbacks; ownpev/pool/message читаются свежими на указанных границах. Pointer+handle addition modulo32. Нет activation/locus argument,type/life/self/range gate здесь,limit/cycle guard или list snapshot. Callback может менять query text в ходе enumeration. Resolver10118590/10118460 semantics остаются existing server-targets; geometry — отдельный predicate. Нет target firing или state writes в selector,кроме возможных внешних side effects.

## 0x10115f60 — trigger_onsight_ExportFactoryThunk

Экспорт trigger_onsight передаёт создание entity фабрике CTriggerOnSight. Сам по себе не проверяет видимость и не активирует targets.

Оригинальная export directory:ordinal792 decimal,VA10115f60. Пять байт10115f60..10115f65 exclusive,E9 0B 27 FF FF,tail JMP10108670. Cdecl entvars input/resultEAX/caller cleanup наследуются от factory; отдельного RET/Spawn/Think нет. Expanded Ghidra C не вторая allocation implementation; original failure paths остаются в связанном factory contract.

# Доказательства и оставшиеся границы

Original-byte capture, canonical C/index, RTTI71-slot comparison, экспорт, native ENTVARS descriptors и FP constants закреплены в evidence. Independent audit-lifecycle/control/visibility/selector разделяют полный собственный body и внешние helpers. Parent scheduler,FireTargets,lookup,MakeVectors,eye-position,trace bridge,CRT и generic persistence не засчитываются повторно. Отсутствие собственной Save/Restore не означает отсутствия inherited persistence для base/entvars.

Control fixtures:210 cases/4530 decoded steps/all79 instructions; query returns0/2,fullEAX,exact args,late latch,callback mutation,stack/RET и preserved registers. Selector fixtures:53 cases/2556 steps/all115 instructions обеих ranges; name/class priority,missingobserver,raw self-result,loops,fresh fields/wrap и stack ABI. Эти проверки исполняют сохранённые инструкции с явными внешними mocks,не DLL. NEG flags в control fixture реализованы локально для native NEG instruction; frozen VM не изменён. Полные engine callbacks,actual recursive reentry,FP environment/CRT,real traceworld иruntime parity не следуют из этих fixtures.

Visibility fixtures:321 cases/22788 decoded steps/147 из149 instructions. Два exceptional libm CALL sites10109a96/10109b2b для отрицательной суммы квадратов не достигнуты естественными входами; статически прочитаны, но не заявляются исполненными. Проверяются range/FOV границы и masked-NaN,точное FP округление,MakeVectors/monster/eye callbacks,returned eye pointer,captured trace endpoint против fresh hit entity,flags и stack/RET8. CRT/engine implementations остаются mocks; это не трассировка настоящей карты.

Сохранённые NaN branches и allocator faults — наблюдения оригинала,не обещание безопасности malformed inputs. Здесь нет восстановления всей игры или визуальной проверки. Процент REVIEW — охват разбора сохранённого декомпилята,не доля готовых собираемых исходников.
