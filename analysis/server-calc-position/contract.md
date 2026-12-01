# CCalcPosition: создание и вычисление позиции

Три полных тела original server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [capture.py](capture.py) сохраняет8 C hashes и8 полных native ranges, RTTI, virtual slots, switch, ENTVARS descriptors и export в [evidence.json](evidence.json). Все primary и пять support C/native прочитаны. Авторский semantic review дополнен отдельным PE mapper; другой независимый аналитик этот пакет не проверял. Только статический реверс, без исполнения DLL и изменения игры.

Адреса/offsets/slots — hex; количества и числовые значения — decimal. `M` — private object, `V=[M+4]`, `G=[10223188]`, `S=[G+98]`. `f32` — округление отдельной операции ADDSS/MULSS; формулы сохраняют native grouping, не исходное C++ написание.

## Владение, зависимости и границы

Factory устанавливает vtable101d2eac. Raw COL offset0, RTTI `.?AVCCalcPosition@@`, base chain CCalcPosition→CPointEntity→CBaseEntity; все base mdisp0. Сохранены71 slot до118 включительно, slot18=100b8310, slot100=1000d5f0. Это численная привязка текущей таблицы, не доказательство отсутствия других таблиц или дополнительных классов.

Общие expression resolvers разобраны в [calculation resolvers](../server-calculation-resolvers/contract.md), lookup policy — [targets](../server-targets/contract.md), inherited EyePosition/defaults — [entity defaults](../server-entity-defaults/contract.md), attachment bridge — [studio controls](../server-studio-controls/contract.md). Они не подменяют динамический dispatch найденного target. API initializer100b4aa0 и enginefuncs binding подтверждают CreateEntity(slot21), PvAllocEntPrivateData(slot63), GetAttachment(slot85), RandomFloat(slot91).

## 0x100b7db0 — CalcPosition_Factory_PrivateData

Возвращает существующий private object либо выделяет220 bytes для CCalcPosition и связывает его с entvars, сохраняя исходные ошибочные NULL paths.

Полное тело92 bytes, cdecl(V), RET, EAX=object. При NULL V вызывает CreateEntity10222f9c; только nonNULL результат преобразуется вV=edict+80. Далее без общей NULL проверки читает V.edict20c. Если edict nonNULL и private[edict+7c] nonNULL, сразу возвращает этот EAX; type, allocation size, vtable и жизненный цикл не проверяются.

Иначе вызывает PvAllocEntPrivateData(edict,0xdc). При успехе пишет vtable101d2eac вobject0 иV вobject4, возвращает allocation pointer. Локального конструктора, zero-fill, Precache или Spawn нет. При CreateEntity failure сохраняется чтениеNULL+20c; при allocation failure XOR EAX,EAX и записьV поNULL+4. Нельзя объявлять эти ветви безопасным return0. Неудачный Ghidra iRam00000004 не используется как замена native control flow.

## 0x100b9fc0 — CalcPosition_ExportFactory

Экспорт calc_position непосредственно передаёт управление factory100b7db0 без собственного создания объекта.

Полное тело5 bytes, JMP100b7db0. PE export ordinal398, entry100b9fc0. Сохраняет cdecl stack argument и return address; EAX возвращает factory. Развёрнутое C повторяет factory, но native не содержит второй constructor, allocation или проверок. Этот export не подтверждает, какие карты и scripts фактически создают объект.

## 0x100b8310 — CalcPosition_EvaluateByImpulse

Возвращает позицию выбранного target с вычисленным offset, выбирая origin, глаз, границы модели, attachment либо случайную точку по impulse.

Полное тело1099 bytes, thiscall(M,out,context), все завершения RET8 иEAX=out. Сначала10118500(NULL,S+M.V.netname1d4,context); полученный target сохраняется вEBX без NULL guard. Затем независимо от результата и будущего режима вызывает100b8240(&offset,M,context,freshS+freshM.V.message1d8). После callback заново читает M.V.impulse188. Таким образом offset resolver, включая его diagnostics/random effects, выполняется даже при отсутствующем target. Каждая поздняя ветвь разыменовывает target непосредственно или в support helper; безопасный fallback приNULL не реализован.

Switch использует unsigned(impulse−1)<=8 и raw9-DWORD table100b875c: 1→837b,2→83bf,3→8439,4→84c3,5→853d,6→8585,7→85cd,8→8615,9→865d (все с префиксом100b). Остальные DWORD, включая0/отрицательные, идут default8721. Impulse не кешируется до callbacks. ENTVARS descriptors подтверждают netname1d4, message1d8, impulse188, origin08, minsdc иmaxse8. Используются local mins/maxs, не absmin/absmax; вращение bounds поangles не выполняется.

Режим1: target.virtual100(&scratch), ECX=target. Затем загружает все XYZ через возвращённый EAX pointer; он не обязан совпадать с переданным scratch. После трёх loads выполняет f32(component+offset[i]) и writes outXYZ. Default1000d5f0 возвращает f32(view_ofs+origin) последовательными операциями иRET4; другие target overrides сохраняют собственную семантику. NULL return callback не проверяется.

Режимы2/3/4: обозначивT=target.V иO=offset, дляX/Y пишет f32(f32(f32(T.maxs[i]+T.mins[i])*0.5)+f32(T.origin[i]+O[i])). Float0.5 подтверждён raw3f000000. ДляZ режим2 пишет f32(f32(originZ+OZ)+maxsZ), режим3 ту же center formula, чтоX/Y, режим4 f32(f32(originZ+OZ)+minsZ). Не переставлять grouping в((center+origin)+offset): промежуточные округления различаются. Нет normalizing/clamp и world placement trace.

Порядок чтений режимов2..4 существенен при overlapping out/T: originY+OY загружается до записиoutX, но boundsY читаются после; originZ+OZ загружается доoutY, но boundsZ после. Используется cachedT, а не новый target.V на каждую компоненту. Поэтому формулы описывают численные operations, но не гарантируют atomic snapshot всего vector при aliasing.

Режимы5..8: вызывают1000e7c0(target,index0..3,&attachmentOrigin,&attachmentAngles). Полный support bridge thiscall/RET12 передаёт target.V.edict и эти три аргумента engine GetAttachment1022309c. Angles output не используется. Origin scratch заранее не обнуляется, success не проверяется; затем sequential f32(attachmentOrigin[i]+O[i]) вout. Поведение engine при неправильном model/index, а также реальные attachment data не доказаны; запасная origin позиция не добавлена.

Режим9: три RandomFloat(T.mins[i],T.maxs[i]) в порядкеX/Y/Z. После каждого callback target.V перечитывается для следующей оси, послеZ ещё раз дляorigin. КаждыйST0 сужаетсяFSTP32: X сохраняется в собственный stack slot context[EBP+c], Y вlocal[EBP-4], Z вlocal[EBP-8]. Context pointee этим store не изменяется. Затем sequential out[i]=f32(f32(T.origin[i]+O[i])+random[i]). Нет sort/clamp границ, проверкиfinite/NaN или утверждения о распределении engine RNG. Origin читается после последнего callback, не до трёх random calls.

Default: sequential out[i]=f32(T.origin[i]+O[i]), EAX=out/RET8. Вdefault иrandom следующий origin читается после предыдущей записиout, что важно при aliasing. Ни одна ветвь не вызывает SetOrigin, SetSize или изменение target position; callback вычисляет output. Оригинальные resource availability, runtime lifetime target и concurrency/reentrancy гарантий из статического кода не следуют.

## Остаточные вопросы

Три локальных тела установлены; вся семья calc entities этим не закрыта. Следуют calc_ratio, calc_velocity, conditional/vector consumers и их state/lifecycle. Полный CRT parser, engine attachment failure semantics, RandomFloat distribution и реальные map inputs остаются за пределами данного пакета. Авторские имена и static contracts не являются компилируемыми оригинальными исходниками или runtime parity certificate.
