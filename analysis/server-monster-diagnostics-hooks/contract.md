# Диагностика монстра, доля HP и отдельные пустые hooks

Pass42: ровно8 новых primary, baseline2341 REVIEW /6314 pending. Полные saved C/native восьми primary и9 supports прочитаны; PE hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Это static reverse без запуска игры, изменения исходников или ресурсов.

M=this/ECX, V=*(M+4), G=*(10223188). Адреса, offsets, masks, slots и state values — hex; длины bytes, количества и decimal format вывод — десятичные. RET n описывает pop n bytes входного stack сверх return address, не число аргументов. `f32` — отдельная SSE float32 операция при действующем MXCSR. x87 quotient сохраняет действующий control word, не подменяется SSE арифметикой.

RTTI и sampled vtable ranges CGenericMonster101ce36c(144 slots), CBasePlayer101a4da8(152 slots) подтверждают concrete bindings, не полный список методов/владельцев. Generic slots20→10013260,1b4→100c1700,204→100145a0,22c→100132c0,230→100128f0,234→10013540,238→10014050,23c→10012900. Player делит эти bodies, кроме22c, где его override100ddc60; exact sampled matches находятся в evidence.concrete_primary_bindings. Другие raw LE32 refs не объявляются провереннымиclassowners. После этих8 нет утверждения о полной восстановленнойclass илиигре.

Справочные связи: [shared virtual hooks](../server-monster-shared-hooks/contract.md), [AI decisions](../server-monster-decisions/contract.md), [Generic lifecycle](../server-generic-monster-lifecycle/contract.md), [Squad lifecycle](../server-squad-lifecycle/contract.md). Historical contract/notes сохранены без редактирования.

## Native поля и поддерживающие тела

ENTVARS descriptors подтверждают health164, max_health1b4, yaw_speedb0, classname0, spawnflags1a4. MONSTER descriptors: m_MonsterState224, m_Activity214, m_IdealActivity218, m_iScheduleIndex234, m_flMoveWaitFinished210, m_hEnemy184. M230 — schedule pointer по native support1000afe0 и прежнему ChangeSchedule; отдельно от сохранённогоindex234. Диагностический helper не делает собственных state stores, однако AlertMessage/virtual callbacks допускают побочные эффекты и свежие чтения нельзя кэшировать на весьвывод.

1000afe0 thiscall noargs: signed index234<0→0; иначе читает schedule230 безNULLguard, сравнивает signed index<count(+4); при index>=count→0, иначе EAX=tasksPointer+index*8 modulo32. Pointer/current index берутся заново после schedule-output callback. Это borrowed task row, не выполнениеtask и не проверка всейschedule.

EHANDLE support10017ba0: читает handle.edict и приnonNULL сравнивает edict.serial+4 сhandle.serial+4; mismatch→0, match→edict. 10017780 возвращает fullEAX boolean через NEG/SBB/NEG. 10017790 и100177a0 — отдельные native тела: каждый вызывает serial check, затем возвращает edict.private7c либо0; nonNULLedict не гарантирует nonNULLprivate. Все полные native/C прочитаны; здесь не добавляется проверка object lifetime после enginecallbacks.

Concrete Generic/Player virtual7c=1000df10(XOR EAX,EAX;RET), virtual9c=10013590(fullEAX(M2b8!=0)), virtual168=10013510(MOV EAX,1;RET). Shared helpers уже рассмотрены предыдущимпакетом; это support, не дополнительныеcards. ЗначениеM2b8 используетсякак DWORDpredicate, а не физическая скорость. Иные virtualoverrides могут отличаться.

## 0x10013260 — Monster_GetHealthFraction_IgnoreArg

Возвращает health/max_health через x87 ST0 и очищает один неиспользованный stack DWORD.

Native10013260..10013271,18 bytes. MOV EAX,[M+4];FLD DWORD[V+164];FDIV DWORD[V+1b4];RET4. Входной DWORD не читается. Поэтому Ghidra noargs signature неверна поstack cleanup; EAX incidental=cachedV, не сам quotient. Деление x87 производится после расширения healthfloat32; precision/rounding/exceptions зависят от x87controlword, нет FSTP32 передreturn. Не переписывать как заранее округлённый float32 результат.

Native descriptors подтверждают health иmax_health. Нет проверки max_health0, отрицательных/NaN/infinite значений, clamp0..1, percent*100 либоусловия alive. При нулевомdenominator поведение определяется реальнойx87exception policy; никаких придуманныхfallback1/0. ПриaccessibleV поля читаются одинраз в указанномпорядке. Concrete Generic иPlayer slot20; function не меняет health/maxhealth илиобычныеCPUflags.

## 0x100c1700 — Monster_ReportDiagnosticState

Печатает состояние, activity, schedule/task, enemy, движение и squad-признаки через AlertMessage с исходными callback order и varargs.

Native100c1700..100c199f,672 bytes,thiscall noargs,bareRET. originalM сохраняетсяESI; explicitwrites вегоstate отсутствуют. Все output calls идутengineAlertMessage1022303c спервымDWORD1; имя callback закреплено144-slot GiveFnptrsToDll100b4aa0 иeiface.h. FinalEAX — incidental result последнего AlertMessage, неsuccess boolean. Поведениеdiagnosticcallback/консоли не воспроизводится этимпакетом.

Порядок1: freshG.stringBase98+V.classname0 передаётсяв`%s: `101d5124. Послеcallback freshM224 сравнивается unsigned с8: только0..7 печатает`State: %s, ` сtable102176bc[index]; negativeDWORD и>=8 пропускаются. Точная таблица8имен:0None,1Idle,2Combat,3Alert,4Hunt,5Prone,6Scripted,7Dead. Не менять местамиCombat/Alert поаналогиисдругимSDK.

Порядок2: initial DWORD102111c8 являетсяпервымactivityID. Если0 — весьпоискпропущен. Иначе currentActivityM214 кэшируетсяEDX передциклом; ищется первое совпадение среди пар{DWORDid,char*name} с шагом8. Sentinelid0 прекращаетscan и не являетсясопоставимымactivity. Принайденном берётсяимя102111cc+index*8 ипечатается`Activity %s, `101d5138. НетпроверкиNULLэтогоname, числовогоfallback илиboundedcount вnative. Captured PE содержит76ненулевыхпар IDs1..76 и77-юпару{0,0}; это исходныеданные, ане addedbound/runtime guarantee. CRTformatting остаетсяengineграницей.

Порядок3: freshM230==0 печатает`No Schedule, `101d5170. Иначе schedule.name+10, NULLname заменяетсяliteral`Unknown`101d5148 черезCMOVNE; печать`Schedule %s, `101d5150. Послеэтогоcallback вызывается1000afe0(M), читающий текущийschedule/index заново. Еслиtask!=NULL, формат`Task %d (#%d), `101d5160 получает ДВАint32: *(task+0) иfreshM234 втакомпорядке. Taskdata+4 не печатается. Между первымschedulecheck иhelper нет повторнойNULLпроверкиM230: изменившийschedule callback может привести кnativeNULLdereference, не заменятьsnapshot илиsafehandler.

Порядок4: проверяетEHANDLE&M184 через10017780. Ноль→`No enemy`101d5190. Nonzero→отдельный100177a0 на томжеhandle; возвращённыйprivate безNULLguard разыменовывается доpev/classname. FreshG.stringBase+enemyV.classname идутв`\nEnemy is %s`101d5180. Проверкаserial иполучениеprivate остаютсяотдельнымиreads; validedict сNULLprivate не превращается вsafeNoEnemy. Послеoutputenemy конкретныйresult не сохраняетсядляследующихветок.

Порядок5: freshvptr.virtual9c(M), любойnonzero→печать` Moving `101d519c. Послеcallback freshG.time иM.moveWait210 загружаютсяfloat32. COMISS wait,now;JBE выбирает nextbranch приordered wait<=now И приunordered/NaN, еслиexceptionsmasked. Толькоorderedgreater выполняет SUBSS(wait,now), затемCVTPS2PDlow→double ипередаётровно8байт vararg в`: Stopped for %.2f. `101d51a8. Это double(f32(wait−now)), ане doublewait−doublenow.

JBEветка вызываетfreshvptr.virtual168(M); послеcallback freshM218 сравниваетсясfullEAX. Приравенстве печатает`: In stopped anim. `101d51c0; иначеничего. Concrete Generic/Player168возвращает1, ноhookсравнивает реальныйdynamicreturn. Не переписыватьJBE вC `wait<=now` безNaNветки; unordered проходитвvirtual168, не вStoppedFor. Еслиvirtual9c==0, обаmovingdiagnostics иvirtual168 пропущены.

Порядок6: freshvptr.virtual7c(M)→S кэшируетсяEDI. NULL→пропусквсегоsquadblock. NonNULL:10017780(&S368), еслиfalse печатает`not `101d51d4; затем БЕЗУСЛОВНОпечатает`In Squad, `101d51dc. ПослеэтихAlertcallbacks отдельно10017790(&S368)→leaderprivate. Сравнениеleaderprivate сcachedS; еслинеравны печатает`not `, затем БЕЗУСЛОВНО`Leader.`101d51e8. Неверныйпервыйhandlecheck не прерываетветку и не заменяетвторуюпроверку; реальныестроки могутсочетать`not In Squad, not Leader.`. Литералы не доказываютчленство илиRTTI S. Дляcaptured Generic/Player7c возвращает0, поэтому этаветка требуетдругогоoverride; локальный body сохраняетсяполностьюдлятакогослучая.

Порядок7: печатаетnewline101a84c8. Послеcallback freshV кэшируется: health164 загружаетсяfloat32 ирасширяетсяdouble, затем yaw_speedb0 расширяетсяdouble; `Yaw speed:%3.1f,Health: %3.1f\n`101d51f0 получаетyawDouble первым,healthDouble вторым. Health читаетсяраньшеyaw, хотяформатпоказываетихвобратномпорядке. Enginecallполучаетдва8-bytevarargs, неDWORDfloat; native переиспользует8байт предыдущегоargumentarea ипоследующимADD ESP,0x18 очищает24bytes.

Порядок8: послеcallback freshV.spawnflags lowBYTE&10→печать` PRISONER! `101d5210. Толькоеслиэтотcallback был, V перечитываетсяещёраз. ЗатемDWORDspawnflags&100→` Pre-Disaster! `101d521c. Независимыедваbits, неelse-if. Вконце всегдаnewline. Никакихсобственныхтаймеров, сменыAIstate, HPилиanimation здесьнет, но побочныеэффектыcallbacks инативныеповторныеreads сохранены.

## 0x100145a0 — Monster_Virtual204_NoOp

Пустой hook slot204 возвращается без измененияEAX ибез pop входныхаргументов.

Native100145a0..100145a2,3 bytes C2 00 00,RET0. Generic иPlayer binding204. Нетчтенияthis/stack/memory, stores, callbacks илиarithmeticflags. Это не MOV EAX,0 и не booleanfalse; incomingEAX сохранён. Локальнаяинструкция доказываетcleanup0, анеотсутствиеcallerparameters илиполныйC++prototype. НеобъединятьсдругимиадресамиRET0 толькоиз-заодинаковыхbytes.

## 0x100132c0 — Monster_Virtual22C_NoOp

Пустой concrete Generic hook slot22c сохраняет incomingEAX.

Native100132c0..100132c2,3 bytes C2 00 00,RET0. No reads/writes/calls/flagschanges; stackargumentbytesнеочищаются. Generic22c используетэтотbody, аcaptured Player22c→100ddc60, поэтомуприписыватьпустое поведениеданномуPlayeroverride нельзя. Значениеretval иhigh-levelроль не выдумываются; отсутствиеоперацийнеравнозначноreturn0.

## 0x100128f0 — Monster_Virtual230_NoOp

Пустой hook slot230 сохраняет регистры/flags ивозвращаетсясcleanup0.

Native100128f0..100128f2,3 bytes RET0. Concrete Generic/Player230. Не читаетM/argument, не изменяетmemory, не вызываетbasehook; EAXнеустанавливается. Incomingcallerаргументы, еслиониесть, локальнонеиспользуются. Соседствоадреса10012900 сRET4 не даётодинаковогоABI.

## 0x10013540 — Monster_Virtual234_NoOp

Пустой hook slot234 ничего не пишет и не назначает returnvalue.

Native10013540..10013542,3 bytes C2 00 00,RET0. Generic/Player234. Нетsideeffects, чтенияM/stack, очисткиаргументовилиизмененияCPUflags. ЛокальносохраняетEAX, анеявный0; описаниеимениslot234 не переноситсянаодноимённыйfieldM234 scheduleindex — эторазныепространстваoffsets.

## 0x10014050 — Monster_Virtual238_NoOp

Пустой hook slot238 возвращаетсяснеизменённымEAX.

Native10014050..10014052,3 bytes RET0, Generic/Player238. Не выполняетstatechecks, writes, enginecalls илиизменениеflags. Нативноcleanup0; unknowncallerargsнепрочитаны. Не смешиватьсotheridenticalRET0functions: разныеentrypoints/virtualbindings сохраненывотдельныхcards.

## 0x10012900 — Monster_Virtual23C_IgnoreArg

Пустой hook slot23c очищает один DWORD входногоstack, сохраняяEAX.

Native10012900..10012902,3 bytes C2 04 00,RET4. Generic/Player23c. ЕдинственныйstackDWORD локальнонечитается, ноудаляетсянаreturn. Нет MOV/XOR EAX, поэтомуretvalне0; нетthisreads/memorywrites/flagschanges. ЭтотABI отличаетсяотпятивышеперечисленныхRET0stubs, несмотрянаоднообразныйGhidra `void(void)`. Рольнеиспользованногоаргумента неустановлена.

## Проверки и пределы

Evidence содержитвсе8primary и9fullsupports, полные nativebyte ranges, raw19diagnosticliterals,8statepointers/names,76activitypairs+sentinel, RTTI идваsampledvirtualranges, nativeENTVARS/MONSTER/Genericdescriptors, API144callbackmapping, direct/datarefs иисходныйpendingbaseline. Форматыprintf иvarargs восстановленыизnativepush/storeorder, неизмногозначныхпустыхвызововGhidra.

capture.py, write_notes.py иverify.py воспроизводимы; verifier независимопарситPEчерезstruct ивалидируетполныебайты/таблицы/ABI/пины. Replayфиксируетфактическиеbefore/afterhashes; historicalcontract/notes остаютсяbyte-identical. Это закрытие8локальныхфункций, невсехsharedvirtuals, классов, squadAIилиграфики. EngineAlertMessage/CRTformatting, dynamicoverrides, runtimecallbackeffects иреальнаявидимостьконсоли остаютсяграницейстатическогоразбора.
