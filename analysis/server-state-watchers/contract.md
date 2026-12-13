# State watchers: CStateWatcher и CWatcherCount

PASS271. Статический разбор **18 полных native-тел оригинального server DLL, 1759 байт**. Сопоставлены canonical C/index, исходные bytes/instructions, RTTI, virtual bindings и save metadata. DLL, игра и оригинальные ресурсы не исполнялись и не изменялись. Это контракты поведения для последующего восстановления; готовые собираемые исходники и gameplay equivalence здесь не заявлены. Адреса и смещения — hex; количества, длины и export ordinals — decimal, если не оговорено иначе.

Обозначения: M=this, V=[M+4], G=[10223188], S=[G+98]. Оба класса прямо наследуют CBaseToggle, затем CBaseAnimating, CBaseDelay и CBaseEntity. Правильная база для сравнения — vptr 101a36bc / COL 101f865c / TypeDescriptor 1021c6a4. Полностью сравнены 72 слота каждой таблицы, 144 всего.

| Класс | Размер hex | Vptr | COL | Type descriptor | CHD | Base array | Граница таблицы |
|---|---|---|---|---|---|---|---|
| CStateWatcher | 1c8 | 101e0db0 | 102014f8 | 1021f918 | 1020150c | 1020151c | 101e0ed0 — literal CStateWatcher |
| CWatcherCount | 180 | 101e0f5c | 10201550 | 1021f934 | 10201564 | 10201574 | 101e107c — следующий COL pointer 102015a8 |

Оба CHD содержат пять base records. Собственные StateWatcher slots: Spawn +2c, KeyValue +34, Save +38, Restore +3c, ObjectCaps +40, query +58/+5c, Think +e0. Count owns только Spawn +2c, ObjectCaps +40, query +5c и Think +e0. У Count нет own KeyValue/Save/Restore: inherited bindings 10102480/10102b20/10102890. Ни один класс не переопределяет Use +e8. Evaluator 1010a930 — отдельный nonvirtual helper; он не расширяет vtable.

Собственная StateWatcher save table 10219fc0 содержит три записи; все flags=0. Type IDs здесь decimal: 10 — integer DWORD, 1 — string_t.

| Descriptor | Offset | Exact name | Type | Count |
|---|---|---|---:|---:|
| 10219fc0 | 180 | m_fLogic | 10 | 1 |
| 10219fd0 | 184 | m_cTargets | 10 | 1 |
| 10219fe0 | 188 | m_iTargetName | 1 | 16 |

Массив string handles занимает private offsets 188..1c7. Это не гарантия его инициализации или автоматического ограничения runtime count. Count не имеет собственного save block. Native ENTVARS support отдельно подтверждает pev+168=frags (descriptor 1021add0, type 0), pev+188=impulse (1021ae30, type 10), pev+1ec=noise (1021afc0, type 17). Private +188 и pev+188 — разные поля.

## 0x10107dd0 — CStateWatcher_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CStateWatcher размером 1c8 и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [10107dd0, 10107e2c). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, 1c8), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e0db0 и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 10107df1; NULL от allocator — к записи saved V в [4] на 10107e26. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, logic/watch-list defaults, записи classname, Spawn или scheduling. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x10108af0 — CWatcherCount_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CWatcherCount размером 180 и связывает его с entvars.

cdecl(entvars *V), plain RET, полный EAX; 92 байта [10108af0, 10108b4c). ESI сохраняет V; caller argument slot переиспользуется. При NULL V вызывает CreateEntity 10222f9c(); ненулевой edict преобразуется в V=edict+80. Далее edict=[V+20c]. Готовый edict.private +7c возвращается без проверки типа/vptr и переинициализации. Иначе вызывает PvAllocEntPrivateData 10223044(edict, 180), два cdecl DWORD с cleanup 8, даже если edict равен NULL. При успешном выделении пишет vptr 101e0f5c и object+4=saved V.

NULL от CreateEntity приводит к чтению [20c] на 10108b11; NULL от allocator — к записи saved V в [4] на 10108b46. Путь существующего private object обходит ошибочную запись. Нет constructor/zero-fill, logic/watch-list defaults, записи classname, Spawn или scheduling. Saved C с void/iRam00000004 теряет native result и форму ветвления. Engine allocation attachment и lifetime остаются отдельными зависимостями.

## 0x1010a930 — CStateWatcher_EvaluateWatchedStates

Вычисляет логическое условие по состояниям первых найденных entities для watch-list, пропуская отсутствующие цели.

thiscall(M, context), RET 4; 329 байт [1010a930, 1010aa79), 112 инструкций. Полный EAX на обычном возврате равен 0 или 1. EDI сохраняет M, EBX — signed index, [EBP-8] — движущийся указатель на handle, [EBP-4] — флаг «одна истинная цель уже встречена», изначально 0. На продолжающихся путях EDX явно восстанавливается из этого local flag; итог не зависит от случайного volatile-register value.

При signed count<=0 lookup пропускается. Иначе scan начинается с M+188. Для каждой записи вызывается context-aware 10118500(NULL, S+*watchPointer, current caller context): три cdecl DWORD, cleanup 12. G/S свежие на каждой итерации; context перечитывается из [EBP+8]. Нет guard для нулевого handle, строки, capacity или duplicate. Всегда передаётся NULL previous entity, поэтому учитывается **только первое совпадение каждого имени**, без перечисления всех entities.

NULL result пропускается, а не превращается в false. Ненулевой target получает no-argument virtual +5c с ECX=target. Полный EAX выбирает unsigned state 0..4; контекст watcher этому getter не передаётся. После callback читаются свежие M.pev.spawnflags.

| Target state | Boolean input |
|---:|---|
| 0 | (flags & 0x10) != 0 |
| 1 или 3 | (flags & 0x20) != 0 |
| 2 | (flags & 0x08) == 0 |
| 4 | (flags & 0x80) != 0 |
| Любое другое значение, включая отрицательное | false |

Mask 0x40 не используется. State 4 с mask 0x80 идёт прямо в true-input path без необходимости записать ESI=1. Значения вне unsigned 0..4 не сводятся к low byte. Logic перечитывается после каждого target callback и после loop.

| Logic | При false input | При true input | Конец списка / ни одной найденной цели |
|---:|---|---|---|
| 0 — AND | return 0 | continue | 1 |
| 1 — OR | continue | return 1 | 0 |
| 2 — NAND | return 1 | continue | 0 |
| 3 — NOR | continue | return 0 | 1 |
| 4 — ровно одна | continue | первая: запомнить; вторая: return 0 | remembered flag |
| 5 — не ровно одна | continue | первая: запомнить; вторая: return 1 | inverse remembered flag |
| Другой | continue | continue | 0 |

Таблица описывает неизменённую конфигурацию. Modes 4/5 — **не parity XOR/XNOR**: scan завершается уже на второй true цели. Повторное имя может посчитать ту же entity дважды. Отсутствующие цели не заставляют AND вернуть false или NAND true. Signed нулевой/отрицательный count даёт приведённый empty result.

После каждого input без short-circuit EBX увеличивается, pointer сдвигается на четыре байта, затем EBX сравнивается со свежим signed M+184. Reentrant callbacks могут менять count, последующие handles, logic, flags, context и pev; scan может сократиться или расшириться. Нет enforcement предела 16, iteration cap, повторной проверки lifetime/serial, rollback или snapshot isolation. Map-parser limit не является защитой этого loop.

Три внешние switch tables являются data support, а не дополнительными инструкциями: 1010aa7c states 0..4 → [1010a9c0,1010a9ce,1010a998,1010a9ce,1010a9dc]; 1010aa90 true-input logic 1..5 после DEC/range check → [1010aa45,1010aa1a,1010aa6e,1010a9f0,1010aa00]; 1010aaa4 final logic 0..5 → [1010aa45,1010aa6e,1010aa6e,1010aa45,1010aa53,1010aa5e]. Подробный native порядок закреплён в audit-state.md/.json.

## 0x1010b5b0 — CStateWatcher_GetStateWithContext

Заново вычисляет watch condition с переданным context и преобразует результат в полный state 0 или 2.

thiscall(M, context), RET 4; 22 байта [1010b5b0, 1010b5c6), virtual slot +58. Передаёт caller DWORD в evaluator 1010a930, затем выполняет NEG EAX; SBB EAX,EAX; AND EAX,2. Любой ненулевой evaluator result превращается в 2; ноль — в 0. Сам evaluator на обычном возврате выдаёт 0/1.

Это не чтение cached state: spawnflags mask 0x200 здесь не читается. Каждый вызов может выполнять target lookup, target virtual callbacks и все side effects evaluator. ABI и полный EAX сохраняются; bool/byte-only result был бы неверным контрактом.

## 0x1010b5d0 — CStateWatcher_GetStateWithNullContext

Заново вычисляет watch condition с NULL context и возвращает полный state 0 или 2.

thiscall(M), без аргументов, plain RET; 15 байт [1010b5d0, 1010b5df), virtual slot +5c. Push literal 0 передаёт NULL context в evaluator 1010a930. Затем NEG EAX; SBB EAX,EAX; AND EAX,2 превращает ноль в 0, любой ненулевой result в 2.

Cached spawnflags mask 0x200 не читается. Getter выполняет новое вычисление с lookup/callback effects, а не возвращает состояние последнего Think. Вложенный watcher получает здесь NULL context даже тогда, когда внешний evaluator был вызван с ненулевым context.

## 0x1010b630 — CWatcherCount_GetStateFromFlag200

Возвращает полный state 2 при установленном spawnflags mask 0x200, иначе 0, без подсчёта целей или сравнения threshold.

thiscall(M), без аргументов, plain RET; 16 байт [1010b630, 1010b640), slot +5c. Вычисляет (V.spawnflags >> 8) & 2 и возвращает полный EAX. Не читает count, impulse threshold или initialization latch 0x8000.

Think выставляет mask 0x8000, но не обновляет mask 0x200. Поэтому этот getter нельзя восстанавливать как вычисление count>=threshold или как чтение initialization state.

## 0x1010c9c0 — CStateWatcher_KeyValueLogicOrAppendWatch

Разбирает m_fLogic или добавляет watched name; любой неизвестный ключ сам становится именем цели после удаления suffix от первого #.

thiscall(M, K), RET 4; 382 байта [1010c9c0, 1010cb3e), 134 инструкции. ESI сохраняет M, EDI — K, EBX — исходный K.key. Frame 84h содержит 128-byte buffer [EBP-84] и security cookie [EBP-4]. Два exact NUL-terminated comparisons выполняются inline по два байта за шаг, с учётом регистра, без pointer/length checks или case folding.

Exact m_fLogic (literal 101dfc58): K.value +8 передаётся cdecl parser 1016f5ec, результат x87 ST0 потребляется helper 1013df50, EAX записывается в M+180, затем K.handled +c=1. Это floating-point parse, **не atoi**. Для обычных finite representable inputs conversion отбрасывает дробную часть к нулю; clamp к 0..5 отсутствует. 124-byte conversion helper рассмотрен лишь как bounded support, пока не получает primary REVIEW. Полная atof/locale/overflow, CPU capability и x87 exception semantics не заявлены. Аннотация wchar_t в saved C не доказывает wide-string map input.

Exact m_iszWatch (101e0ee0): проверяется signed count<16. При успехе AllocString 10223054 получает K.value; иначе limit diagnostic и return. Все остальные ключи проходят тот же signed bound, затем 1011a760(cached key, local buffer) удаляет suffix от первого #, а AllocString получает buffer. На fallback K.value игнорируется, даже пустой stem выделяется; base KeyValue не вызывается. Например, m_iszWatch#1 добавляет stem ключа, а не его value. Dedup отсутствует.

Оба append path **перечитывают M+184 после allocation callback**, пишут полный EAX в M+188+4*current count, затем увеличивают DWORD M+184 и выставляют K.handled=1. Count после callback не проверяется повторно. Нулевой allocation result всё равно добавляется. Отрицательный count проходит signed limit и индексирует до массива. Alias/reentrant mutation может изменить index/count перед записью. Helper stripping не принимает capacity: длинный неизвестный key до первого # может переполнить buffer; cookie проверяется после copying/allocation/stores и не заменяет bound.

Limit paths не меняют K.handled. AlertMessage 1022303c получает шесть cdecl DWORD с cleanup 24: (1, format, cached key, S+fresh V.classname, S+fresh V.targetname, 16). Exact-key format 101e0eec: `%s: Too many targets for %s "%s" (limit is %d)\n`; fallback format 101e0f1c добавляет prefix `WARNING - `. Все три return sites проверяют cookie через 1013dbb3. EAX не является документированным success output; явные результаты — fields и handled. Base-field/default initialization из этого wrapper не следует.

## 0x1010e9d0 — CStateWatcher_ObjectCapsSideEffectZero

Вызывает ObjectCaps связанного объекта ради его side effects, но всегда возвращает нулевые caps.

thiscall(M), без аргументов, plain RET; 15 байт [1010e9d0, 1010e9df). M+14 загружается в ECX; при ненулевом pointer вызывается его vptr+40 без stack args. Result игнорируется. Затем XOR EAX,EAX гарантирует полный EAX=0. NULL pointer пропускает callback.

Никакие caps bits связанного объекта не наследуются. Удаление optional virtual call и замена всего тела на return 0 потеряли бы исходные side effects.

## 0x1010ea90 — CWatcherCount_ObjectCapsSideEffectZero

Вызывает ObjectCaps связанного объекта ради его side effects, но всегда возвращает нулевые caps.

thiscall(M), без аргументов, plain RET; 15 байт [1010ea90, 1010ea9f). При ненулевом [M+14] вызывает virtual +40 связанного объекта с ECX=linked object и без stack args. Затем XOR EAX,EAX отбрасывает полный callback result и возвращает 0. NULL linked pointer пропускает callback.

Side effects сохраняются, caps bits не наследуются. Cycle/null-vptr guards отсутствуют; замена всего тела на return 0 потеряла бы поведение optional callback.

## 0x1010f6b0 — CStateWatcher_Restore

После успешного базового Restore восстанавливает три собственных поля CStateWatcher, включая массив из 16 string handles.

thiscall(M, reader), RET 4; 49 байт [1010f6b0, 1010f6e1). ESI сохраняет исходный M. Parent CBaseToggle Restore 10102890(M, original reader) с EAX=0 немедленно завершает wrapper; любое ненулевое значение продолжает выполнение. После parent reader перечитывается из caller slot [EBP+8] в ECX. ReadFields 10117010(block 101e0ed0 «CStateWatcher», M, table 10219fc0, 3) получает четыре stack DWORD с callee cleanup 16. Полный EAX возвращается без bool normalization.

Нет local rollback, Spawn/Think, scheduling restart, watch-list resolution, mode repair или пересчёта состояния. Side effects parent/reader могут сохраниться при отказе. Свежий reader, в отличие от cached writer, отражает ABI; adversarial caller-slot mutation не объявляется поведением реального parent. Shared serializer identity handling и partial failures не гарантируют корректность полного save/load.

## 0x1010fe50 — CStateWatcher_Save

После успешного базового Save записывает три собственных поля CStateWatcher, сохраняя исходный writer receiver.

thiscall(M, writer), RET 4; 95 байт [1010fe50, 1010feaf). ESI сохраняет M, EDI — исходный writer до parent CBaseToggle Save 10102b20. EAX=0 от parent прекращает derived write; любое ненулевое значение продолжает выполнение. Затем свежие M.pev/G/S/targetname +1d0 определяют owner label: ненулевой raw handle даёт S+targetname, нулевой — S+classname +0. Проверяется handle, а не содержимое строки; арифметика modulo 32 без validation. ECX=cached EDI независимо от изменения caller slot. WriteFields 1011adc0(owner label, block 101e0ed0 «CStateWatcher», M, table 10219fc0, 3) получает пять DWORD с callee cleanup 20; возвращается полный EAX.

Owner label — диагностический аргумент, а не дополнительное поле или другое имя блока. Нет нормализации watch-list/mode, вычисления состояния, entity lookup или rollback. Inherited entvars/callback/timer persistence остаётся отдельной. Generic writer может пропускать нулевые поля и нормально возвращать 1 после части diagnostics/overflow; success не доказывает durable whole-save.

## 0x10110ab0 — CStateWatcher_SpawnNonsolidScheduleOutput

Делает watcher nonsolid и назначает первый Think через 0,5 при наличии ненулевого output-target handle.

thiscall(M), без аргументов, plain RET; 39 байт [10110ab0, 10110ad7). Записывает current V.solid +10c=0, затем перечитывает V и проверяет raw target +1cc. Ненулевой handle вызывает свежий vptr.virtual +8(M, raw float 0.5=3f000000); ноль завершает вызов. Даже handle пустой строки запускает scheduling.

Нет parent Spawn, allocation, movetype/effects/state/count initialization или немедленного evaluator. Spawn не вычисляет начальный spawnflags mask 0x200. Scheduler является parent-aware dependency; этот call не доказывает точное число engine frames до выполнения.

## 0x10111240 — CWatcherCount_SpawnNonsolidSchedule

Делает объект nonsolid и безусловно назначает первый Think через scheduler с интервалом 0,5.

thiscall(M), без аргументов, plain RET; 27 байт [10111240, 1011125b). Читает исходный V, подготавливает raw float 0.5=3f000000, записывает V.solid +10c=0 и вызывает текущий virtual +8(M, interval). Callee потребляет четыре байта. Scheduling callback видит уже выполненную solid write; после него записей нет. EAX — побочный callback output.

Нет output-target gate, count initialization, очистки masks 0x200/0x8000, model assignment, InitTrigger или relink. Нельзя подменять отсутствие явной инициализации предположением о zero-fill allocator.

## 0x10112750 — CStateWatcher_ThinkPollAndDispatchEdges

Периодически вычисляет watched condition, обновляет remembered bit и отправляет разрешённые переходы состояния через CBaseDelay output dispatch.

thiscall(M), без аргументов, plain RET; 167 байт [10112750, 101127f7), 59 инструкций. Сначала свежий virtual +8(M, raw float 0.1=3dcccccd). Только **после scheduling** EDI сохраняет old=fresh V.spawnflags &0x200. Evaluator 1010a930(M,NULL) вызывается с одним stack DWORD. Полный EAX задаёт OR/AND mask 0x200 в свежем post-evaluation V, сохраняя остальные bits.

Затем M.pev/flags перечитываются, новое значение mask 0x200 сравнивается с прежним snapshot. Неизменившееся значение завершает вызов. Rising transition подавляется flag 0x02; falling — flag 0x04. Иначе 10102930 вызывается с ECX=M и **тремя stack DWORD** (activator=M, type, value=+0f), callee RET 12. Type=3 при current flag 0x01; иначе rising даёт type 1, falling — type 0. Saved C опускает фактический activator push, поэтому его двухаргументная запись неполна.

Remembered bit записан до suppression checks и dispatch: подавленный переход всё равно обновляет память. Controls читаются после evaluator; scheduler mutation предшествует old snapshot и вычислению. Нет rollback при отказе или mutation в dispatch. Existing CBaseDelay helper сохраняет delay/killtarget и собственную caller semantics; это не прямой target Use. Сам Think не проверяет master, output target или count; после входа планирует себя снова даже при позднем очищении output target. Recursion/lifetime guards отсутствуют.

## 0x10112dd0 — CWatcherCount_ThinkEnumerateAndDispatchCountChanges

Пересчитывает найденные цели, сохраняет count в frags и отправляет первоначальный результат либо события роста/убывания, сохраняя подозрительные исходные условия threshold branches.

thiscall(M), без аргументов, plain RET; 389 байт [10112dd0, 10112f55). ESI сохраняет M, EDI — DWORD counter. Сначала текущий virtual +8(M, raw float 0.1=3dcccccd). Затем cdecl resolver 10118590(NULL, S+fresh V.noise), два аргумента с cleanup 8. Каждый ненулевой result увеличивает EDI с native DWORD wrap, затем передаётся как previous return в следующий 10118590(previous, S+fresh V.noise). V/G/S перечитываются на каждой итерации. Это не context-aware 10118500: activator argument не передаётся.

Нет zero-handle gate, entity dereference, фильтров class/health/state, duplicate guard или traversal cap. Имена могут изменяться после scheduler/resolver callbacks. После завершающего NULL перечитываются V/flags для дальнейшей логики. В самом конце signed EDI преобразуется в float32 и записывается в **свежий** V.frags +168.

Если mask 0x8000 ещё не установлен, он OR-записывается в текущие flags, затем V перечитывается. При отсутствии low-byte mask 0x01 выполняется только final count store. Иначе signed count сравнивается с signed V.impulse +188: count<threshold выбирает netname +1d4, count>=threshold — message +1d8. Latch устанавливается до callback. Callback может его очистить или заменить pev; позднего повторного выставления latch нет. Mask 0x200 не обновляется.

Для последующих наблюдений p — прежний float32 frags, c=float32(signed EDI), q — signed impulse. MOVD/CVTDQ2PS дают c и float32(q). COMISS(c,p)/JBE отправляет ordered c<=p и unordered в следующее сравнение; COMISS(p,c)/JBE подавляет dispatch при equality/unordered. Поэтому NaN в старом frags подавляет events и заменяется final count. Ordered c>p идёт в increasing path; p>c — в decreasing. Infinities следуют обычным comparisons. Float32 rounding может скрыть integer count changes за пределами точной float32 precision; signed conversion следует DWORD wrap.

| Изменение | Optional event и точное условие | Следующий event |
|---|---|---|
| c > p | netname, только если signed count < q **и** p >= float32(q) | noise1 +1f0 |
| p > c | message, только если signed count >= q **и** float32(q) > p | noise2 +1f4 |

Это фактические native inequalities: increasing CMP/JGE затем COMISS(p,float(q))/JB; decreasing CMP/JL затем COMISS(float(q),p)/JBE. При стабильном обычном монотонном signed-int-to-float32 conversion optional условия противоречат enclosing change relation: count<q даёт c<=float(q), несовместимое с c>p>=float(q); count>=q даёт c>=float(q), несовместимое с p>c и float(q)>p. **Нельзя молча обратить comparisons**, чтобы получить предполагаемый threshold crossing. Оба event blocks полностью прочитаны статически; fixtures не создают противоречивые flags для искусственного покрытия. Произвольные hardware faults/изменения FP environment этим выводом не охватываются.

Все sends вызывают cdecl FireTargets 10101ff0(S+selected handle, M, M, type=3 /* TOGGLE */, value=+0f), пять DWORD с cleanup 20. Activator/caller — сам watcher, а не enumerated entity. Нулевой handle не отфильтровывается: S+0 может передаваться. Helper result игнорируется.

Если optional netname/message callback достигнут, он предшествует noise1/noise2, а V перед чтением следующего handle перечитывается. Без optional callback используется прежний V. Каждый send берёт текущие G/S. Final store всегда перечитывает M.pev: callback replacement перенаправляет запись count. Callback frags overwritten локальным counter, но latch/прочие flags сохраняют его изменения. Reentry может видеть old frags при уже установленном initialization latch. Transaction, rollback и lock отсутствуют; scheduling уже выполнено при пустом enumeration, равном count и NaN old frags. Подробные доказательства и ограничения — audit-count.md/.json.

## 0x10115d70 — multi_watcher_ExportFactoryThunk

Экспорт multi_watcher передаёт вызов фабрике 10107dd0 класса CStateWatcher без дополнительной инициализации.

Original ordinal 721 decimal; пять байт [10115d70, 10115d75) `e95b20ffff`, tail JMP 10107dd0. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. Имя экспорта не записывается фабрикой в classname. multi_watcher и watcher — два настоящих alias одной StateWatcher factory; дополнительных различий режима эти thunks не вводят.

## 0x10116000 — watcher_ExportFactoryThunk

Экспорт watcher передаёт вызов фабрике 10107dd0 класса CStateWatcher без дополнительной инициализации.

Original ordinal 806 decimal; пять байт [10116000, 10116005) `e9cb1dffff`, tail JMP 10107dd0. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. Имя экспорта не записывается фабрикой в classname. multi_watcher и watcher — два настоящих alias одной StateWatcher factory; дополнительных различий режима эти thunks не вводят.

## 0x10116010 — watcher_count_ExportFactoryThunk

Экспорт watcher_count передаёт вызов фабрике 10108af0 класса CWatcherCount без дополнительной инициализации.

Original ordinal 807 decimal; пять байт [10116010, 10116015) `e9db2affff`, tail JMP 10108af0. Cdecl entvars input, EAX result и caller cleanup наследуются; собственного RET/Spawn/Think нет. Expanded saved C содержит factory pseudocode, а не дополнительные native instructions. Имя экспорта не записывается фабрикой в classname. multi_watcher и watcher — два настоящих alias одной StateWatcher factory; дополнительных различий режима эти thunks не вводят.

# Проверки и границы доказательства

Пакет закрывает 18 primary bodies, 1759 native байт. Полный static audit сверяет C/index, исходные bytes и disassembly, RTTI, все 144 derived vtable slots, три собственных save descriptors, ENTVARS support и три evaluator jump tables. Наследуемые handlers, serializers, scheduler, target resolvers, delay/output dispatch и key-suffix helper остаются bounded dependencies; прежние REVIEW не пересчитываются.

State fixtures исполняют шесть полных тел, 587 байт: evaluator, оба getters, ObjectCaps, Spawn и Think. Результат: **1845 cases / 143 213 steps / 203 из 203 instructions**. Проверены states и flags, supported/unsupported logic modes, empty/missing/duplicate lists, short-circuit lookup counts, signed count, callback mutations и оба ABI getters. Think исполняет настоящий evaluator как nested native body; проверяются scheduler/dispatch arguments и порядок publication/suppression. Три switch tables закреплены отдельно. Context-aware lookup, target GetState, scheduler, output dispatch и linked caps — явные mocks. KeyValue 382 байта и его floating-point parser/converter остаются **только статическим аудитом**; runtime equivalence engine не заявляется. Детали — fixtures_state.md.

Count fixtures исполняют исходные декодированные инструкции четырёх полных тел: **1635 cases / 110 863 steps / 108 из 132 instructions**. Matrix покрывает initialization, flags, counts, signed thresholds, finite/Inf/NaN прежний count и mutations при scheduler/enumeration/FireTargets. Оставшиеся 24 инструкции — ровно внутренности двух contradictory optional crossing-event blocks; они присутствуют в capture и полностью разобраны статически, но не объявлены исполненными. Полный список gaps и scope находятся в fixtures_count.md.

Virtual scheduler, linked caps, resolver и FireTargets в Count fixtures явно mocked. Реальные engine traversal/targets/scheduling, произвольная reentrancy, MXCSR exception/rounding variations, signaling-NaN traps, precision при миллионах итераций и DWORD wrap не проверены runtime. Ни одна функция target DLL не исполняется. Статический разбор не означает готовые собираемые исходники, полный процент восстановления исходного проекта или gameplay equivalence. Последующее восстановление должно сохранять исходные cardinality modes, fresh evaluation, key fallback и подозрительные inequalities, а не исправлять их без отдельного решения.
