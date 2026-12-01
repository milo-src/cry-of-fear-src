# CCalcRatio: арифметика, границы и исходные циклы

Три полных тела original server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [capture.py](capture.py) сохраняет 7 C hashes,7 native ranges, RTTI, virtual slots, ENTVARS fields и export в [evidence.json](evidence.json). Все primary C/native прочитаны; четыре support тела также прочитаны. Авторский semantic review дополнен отдельным PE mapper; второй независимый аналитик не заявляется. Игра и DLL не запускались.

Адреса/offsets/slots — hex, количества и float values — decimal. `M` — private object, `V=[M+4]`, `G=[10223188]`, `S=[G+98]`, `R(context,text)` — resolver100b81e0 из [calculation resolvers](../server-calculation-resolvers/contract.md). `f32` обозначает отдельное округление до float. Все unordered/NaN paths ниже предполагают продолжение исполнения после FP instruction; исключения могут прервать его.

## Владение и настройка

Vtable101d2fcc, RTTI `.?AVCCalcRatio@@`, COL offset0, hierarchy CCalcRatio→CPointEntity→CBaseEntity; base mdisp0. Из сохранённых 71 slots собственный evaluator20=100b8780. Slot2c=10102c40: полное 14-byte Spawn тело только пишет V.solid10c=0 и RET. Оно не устанавливает expression strings, множитель, границы или frags. Slot34=1000dba0 — общий KeyValue: movewith→AllocString→M18, skill→numeric helper→M60, style→numeric helper→M64; handled1 для этих ключей, иначе 0. Отдельной calc-specific нормализации или defaults в этом virtual методе нет. Нельзя выводить реальные значения map inputs из zero-filled предположений о factory.

Прежние [entity defaults](../server-entity-defaults/contract.md), [target lookup](../server-targets/contract.md) и описание общего KeyValue в [pendulum lifecycle](../server-pendulum-lifecycle/contract.md) остаются каноническими для своих границ. Полные engine key dispatch, Save/Restore и реальные настройки карт здесь заново не аттестованы. API initializer100b4aa0 подтверждает CreateEntity21, PvAllocEntPrivateData63 и AllocString67.

## 0x100b7e10 — CalcRatio_Factory_PrivateData

Возвращает существующий private object либо выделяет 220 bytes для CCalcRatio и записывает concrete vtable/entvars, сохраняя исходные NULL dereferences.

Полное тело 92 bytes, cdecl(V), RET, EAX=object. При NULL V вызывает CreateEntity10222f9c; только nonNULL результат даёт V=edict+80. Затем без общего guard читает V.edict20c. Если edict nonNULL и private[edict+7c] nonNULL, возвращает этот EAX без проверки класса, vtable или размера. Иначе вызывает PvAllocEntPrivateData(edict,0xdc); успех пишет vtable101d2fcc и object4=V. Локального constructor, zero-fill, Precache или Spawn нет.

CreateEntity failure сохраняет чтение NULL+20c. Allocation failure выполняет XOR EAX,EAX и storeV по NULL+4. Это не безопасный return0. Ошибочные iRam00000004 конструкции Ghidra не заменяют подтверждённые native paths. Реальное содержимое allocator memory и дальнейший engine lifecycle не проверялись.

## 0x100b9fd0 — CalcRatio_ExportFactory

Экспорт calc_ratio передаёт управление factory100b7e10 с исходным stack argument и return address.

Ровно 5 bytes: JMP100b7e10. PE export ordinal399. Собственного stack frame, allocation, дополнительного constructor и cleanup нет; EAX приходит из factory. Повтор factory в сохранённом C — развёртка декомпилятора, не второе машинное тело. Наличие export не доказывает runtime использование на конкретных картах.

## 0x100b8780 — CalcRatio_EvaluateTransformAndBounds

Вычисляет scalar по expression strings, преобразует его и применяет нижнюю/верхнюю границы с исходными режимами clamp, wrap или асимметричного отражения.

Полное тело 568 bytes, thiscall(M,context), RET4, результат ST0. Ghidra объявляет stack argument float, но native сохраняет его DWORD в ESI и передаёт как context во все R calls. Исходный stack slot[EBP+8] затем используется как float temporary; pointee context этим store не изменяется. EAX не является числовым return.

Сначала R(context,S+V.target1cc). После callback перечитывает V и FSTP32 сохраняет x в stack argument. Из этого V читает impulse188:1→SUBSS(1,x),2→XORPS sign mask80000000,3→DIVSS(1,x),остальные→identity. Для mode2 меняется именно sign bit, включая signed zero и NaN payload; это не арифметическое 0−x. One constant101a1390=1.0f и 128-bit mask101a13e0 сохранены raw. Деление на zero, finite и NaN не проверяются локально.

Далее из V, прочитанного после первого callback, берёт netname1d4 и freshS; выполняет R(context,netname). FADD с float32x в memory использует возвращённый ST0 helper, затем FSTP32 снова сохраняет x. Перед этим store уже подготавливает freshV.message1d8 и freshS для третьего R. После R(context,message) перечитывает V, выполняет FMUL с float32x, затем FSTP32 в x. Сохраняются отдельные add/multiply roundings; helper ST0 до операции не следует заранее сужать или заменять всё FMA/SSE expression.

V.noise1ec задаёт optional lower expression: offset0 означает отсутствие. При nonzero R(context,S+noise),FSTP32→L; после callback fresh V.noise1(1f0) задаёт upper. Без lower upper берётся из V после multiplier callback. При nonzero upper R(context,S+noise1),FSTP32→U. Наличие bounds определяется string offset, не значением scalar. Native descriptors: noise/noise1 type17, target/netname/message type1, impulse type10, frags168 type0float. Все calls для имеющихся bounds происходят до in-range проверки x.

Если обеих границ нет, возвращает FLD32 x. Только lower: COMISS x,L; JA возвращает x лишь для ordered x>L; иначе L, включая unordered. Только upper: COMISS U,x; JBE возвращает U при ordered U<=x либо unordered; иначе x. Эти NaN paths отличаются от обычного C сравнения и не заменяются generic min/max без сверки.

При обоих bounds быстрый return x допускает только ordered x>=L и ordered U>=x. Вне этого условия свежий V.frags168 конвертируется CVTTSS2SI в mode с усечением к нулю. Mode0 — clamp, 1 — wrap, 2 — bounce, прочие — lower-only policy. Invalid/out-of-range conversion при masked exception даёт integer indefinite80000000 и идёт в other branch; unmasked exception может прервать исполнение. Само frags не переписывается. Не трактовать float bits как integer режим без conversion.

Mode0: COMISS L,x; JA возвращает L лишь при ordered L>x; иначе U, включая unordered. Bounds не сортируются. Неизвестный mode после initial range gate возвращает x лишь при ordered x>L, иначе L; upper далее игнорируется. Поэтому unknown mode не эквивалентен mode0.

Mode1 wrap: если ordered L>x, один раз SUBSS вычисляет delta=f32(U−L), затем цикл x=f32(x+delta), пока ordered L>x. Store x в stack выполняется только после выхода из нижнего цикла. Затем, если ordered x>U, снова SUBSS delta и цикл x=f32(x−delta), пока ordered x>U. JBE checks пропускают ветвь либо заканчивают её при unordered. Нет iteration cap, width validation, finite guard или fmod. При L=U=0, x=1 верхний цикл вычитает 0 без выхода; при очень малой delta округление также может не изменять x. Это статический вывод из native branch, не проверенный запуском зависшей игры.

Mode2 bounce: на 100b88d6, если ordered L>x, вычисляет f32(f32(U+L)−x), сохраняет x и повторяет loop. Иначе COMISS x,U; JBE возвращает x для ordered x<=U либо unordered. Для ordered x>U ещё раз проверяет L>x, затем вычисляет f32(f32(U+U)−x), сохраняет x и повторяет loop. Нижняя формула именно U+L−x, не 2L−x. Нет сортировки границ или ограничителя итераций. L=U=0, x=1 циклически даёт −1,+1. Не заменять на стандартный ping-pong helper.

Каждый обычный выход загружает float32 x/L/U в ST0. Callback expressions, G/S и M.V могут меняться между R calls; ESI сохраняет исходный context. Ни одна ветвь не пишет результат в entity field, не вызывает FireTargets и не ограничивает рекурсивное обращение R к другим calc entities. Engine scheduling, recursion/lifetime, CRT grammar и реальные map inputs остаются внешними границами.

## Что остаётся

Локальные factory/export/evaluator установлены. Это не закрывает остальные calc classes, все callers, настройку карт, engine callbacks или runtime parity. Следующие связанные области: CCalcSubVelocity, CCalcVelocityPath, CCalcVelocityPolar и locus consumers. Найденные native дефекты не исправляются в этом статическом документе.
