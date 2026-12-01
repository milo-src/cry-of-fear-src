# Вычисления calc_position, calc_velocity, calc_ratio и векторные диапазоны

Четыре полных локальных тела оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны сохранённые C и соответствующий native ASM; [capture.py](capture.py) сохраняет 12 C hashes, 13 полных машинных диапазонов, API slots и данные в [evidence.json](evidence.json). 19-byte numeric wrapper не имеет отдельного сохранённого C и не считается новым REVIEW. DLL не запускалась. Авторский semantic review дополнен отдельным PE mapper; независимая проверка другим аналитиком этим пакетом не заявляется.

Адреса, offsets и slots — hex; количества и float values — decimal. `M` — private object, `V=[M+4]`, `G=[10223188]`, `S=[G+98]`. Имена предложены для навигации и подтверждены diagnostics/связями; исходные C++ имена не восстановлены.

## Общий контекст

Три resolver проверяют только первый BYTE строки: ASCII `0`..`9` либо `-` выбирают numeric branch. Сравнения JL/JLE signed; другие значения, включая high-bit bytes, идут в lookup. Нет trim, NULL guard или предварительной проверки полной числовой грамматики. Начальные `+`, `.`, ASCIIspace и NUL не numeric. Вход вроде `1target` направляется numeric helper независимо от последующих символов.

Lookup вызывает `10118500(NULL,expression,context)`. Полное support тело сравнивает точное case-sensitive `*locus`; для этого имени и start=NULL возвращает context без engine enumeration, включая NULL. При других именах передаёт `10118590(NULL,expression)`, который пробует special resolver и затем обычный targetname lookup. Детальная рекурсия alias/group и engine search policy остаются в [targets](../server-targets/contract.md). Произвольный контекст не обязан быть player. Ветвь start!=NULL у support сравнивает signed edict offsets через EntOffsetOfPEntity; эти три primary всегда передают start=NULL.

Динамические slots `18/1c/20` соответствуют вычислению позиции, скорости и ratio. Raw CPointEntity vtable101a249c содержит соответственно `1000d450/1000d480/1000d470`: первые два sequential-copy origin/velocity в output с EAX=output и RET8, третий FLDZ/RET4. Идентичность класса и inherited defaults уже закреплена в [entity defaults](../server-entity-defaults/contract.md). Эти defaults не подменяют overrides найденных объектов: virtual dispatch сохраняется, исходные context arguments передаются даже когда concrete default их игнорирует.

API initializer100b4aa0 копирует144 DWORD в10222f48 и сохраняет G. По enginefuncs:1022303c=AlertMessage(slot61),10223060=EntOffsetOfPEntity(slot70),102230b4=RandomFloat(slot91). Реальное поведение engine callbacks не исполнялось.

## 0x100b8110 — CalcPosition_ResolveVectorOrEntity

Вычисляет позицию из byte-строки либо через virtual18 найденной сущности; при неуспехе пишет diagnostic и копирует глобальный fallback vector.

Полное тело207 bytes, cdecl `(out,diagnosticOwner,context,expression)`, RET без cleanup; EAX=исходный out. Numeric branch вызывает1011a590(&scratch,expression), затем тремя MOVSS копирует scratch в out. Это копирование float bits без дополнительной арифметики. Diagnostic owner на успешных ветвях не читается. Числовой результат не проверяется на finite, диапазон или успешность conversion.

В lookup branch при nonNULL result вызывает result.virtual18(out,context) с ECX=result. Return callback игнорируется: после него восстанавливается сохранённый out в EAX. Не выполняет самостоятельное прибавление origin, нормализацию или проверку classname. Callback может иметь собственные side effects, precision и handling context.

При NULL lookup сначала читает owner.V, затем S; AlertMessage(4,format,S+V.classname00,S+V.targetname1d0,expression). Формат101d2ba8 содержит `has bad or missing calc_position value`; точная строка сохранена в evidence.json. После Alert последовательно читает10222f34,10222f38,10222f3c и пишет out[0..2]. Нет проверки owner/out наNULL; ранее успешный lookup мог позволять NULL diagnosticOwner. Последовательные loads/stores допускают aliasing: более ранняя запись out может изменить позднее чтение глобала. После diagnostics значения перечитываются, не фиксируются до callback.

Глобальный vector находится в zero-filled virtual хвосте .data, вне raw bytes файла. Это доказывает loader initial zero, но не постоянный runtime zero. Поэтому не заменять native последовательность unconditional memset(out,0,12).

## 0x100b8240 — CalcVelocity_ResolveVectorOrEntity

Вычисляет вектор скорости тем же numeric/lookup протоколом, вызывая virtual1c и используя отдельный diagnostic calc_velocity.

Полное тело207 bytes, cdecl `(out,diagnosticOwner,context,expression)`, RET, EAX=out. Тело проверено отдельно: первый BYTE gate, numeric1011a590(&scratch,expression), sequential MOVSS в out; lookup10118500(NULL,expression,context), ECX=result, virtual1c(out,context), затем EAX=сохранённый out. Никакого умножения на frametime, скорости движения игрока или нормализации здесь нет.

NULL lookup вызывает AlertMessage4 с format101d2be0, classname/targetname owner и исходной строкой; затем sequential копирует те же изменяемые globals10222f34..3c. Порядок чтений, NULL/aliasing границы и loader initial zero совпадают с position resolver; это подтверждено собственным ASM, а не только похожим C. Возвращает out даже после диагностической ветви, не отдельный success flag.

## 0x100b81e0 — CalcRatio_ResolveScalarOrEntity

Возвращает scalar через x87: numeric conversion с явным округлением до float либо результат virtual20 найденной сущности; при отсутствии цели возвращает FLDZ.

Полное тело94 bytes, cdecl `(context,expression)`, RET. Native читает BYTE[expression], поэтому Ghidra wchar_t* не подтверждается. Numeric branch вызывает1016f5ec(expression); FSTP DWORD[EBP+c] округляет результат и перезаписывает собственный stack argument slot expression, затем FLD того же DWORD возвращает через ST0. Буфер строки не изменяется. Signed zero, NaN и exceptions следуют x87 operation; собственного clamp или default для invalid text нет.

Lookup10118500(NULL,expression,context) при успехе вызывает virtual20(context) с ECX=result и возвращает его ST0 без локального FSTP32. Таким образом numeric и virtual branches не обязаны давать одинаковую precision. EAX не является числовым scalar return. При NULL вызывает AlertMessage(4,format101d2c18,expression), затем FLDZ; нет owner argument, classname/targetname diagnostic или чтения global fallback vector.

Wrapper1016f5ec — ровно19 bytes: cdecl(expression) передаёт(expression,NULL) в1016da44 и возвращает ST0 без собственной float store. Полная CRT грамматика, locale, errno и overflow semantics не исследованы этим пакетом. Название FID_conflict__atof не даёт основания заменять указатель на wide string.

## 0x1011a590 — ParseVector_WithOptionalRandomRange

Читает до трёх числовых компонентов из byte-строки и при специальном суффиксе выбирает три случайных значения между нижним и вторым вектором.

Полное тело297 bytes, cdecl `(out,source)`, RET; meaningful EAX return не установлен. Копирует source вместе сNUL в локальный128-byte buffer [EBP-84..EBP-5] без проверки длины. Stack cookie лежит EBP-4 и проверяется через1013dbb3 на обоих обычных выходах; mismatch передаёт управление1013dc4f. Это не bounds check перед копированием. NULL source/out также локально не проверяются; ошибочные inputs не исправляются в документации.

Сначала index=0, cursor=buffer. На каждой итерации1016f5ec(cursor) и FSTP32 в out[index], затем scanner движется по одному BYTE доNUL либо первого ASCIIspace20. При space cursor увеличивается ровно на один byte за разделитель, index++, и если index<3 снова conversion. Последовательные пробелы не схлопываются; tab не разделитель scanner, хотя conversion может трактовать его по своим правилам. При NUL на index0/1 остальные компоненты заполняются DWORD+0. Conversion вызывается даже для пустой строки; значение первого результата определяется внешним parser. Не заменять на обычный whitespace split или предварительное обнуление всего vector.

Если index>=2, проверяет bytes от текущего cursor: точные `.` `.` ASCIIspace. После двух dots передаёт cursor+2, то есть указатель НА пробел, в plain vector helper1011a6c0(&upper,cursor+2). Этот helper также использует unbounded128-byte copy, однобайтовый scanner и тот же parser, но не random suffix. Leading space намеренно сохраняется native вызовом. Для строки `1 2 3 .. 4 5 6` указатели трёх conversion верхнего helper проходят по суффиксам ` 4 5 6`, `4 5 6`, `5 6`. Это трасса scanner, а не утверждение о числовых результатах неизвестного CRT parser.

При совпадении суффикса ровно три RandomFloat(lower[i],upper[i]), порядок X,Y,Z. Аргументы передаются какfloat DWORD; каждый ST0 result сохраняется черезFSTP32. Точный native порядок: после callback X сначала загружаются upperY и текущий lowerY, затем сохраняется resultX; после callback Y сначала upperZ/lowerZ, затем resultY; после callback Z сохраняется resultZ. При callbacks, меняющих память, эти чтения не следует объявлять одновременным snapshot всех lower components. Границы не сортируются, не clamp, NaN и equal bounds отдельно не проверяются. При несовпадении суффикса ранее записанный vector остаётся, произвольный хвост не валидируется.

## Границы и следующий разбор

Все четыре полных primary C/native прочитаны. Восемь support C/native прочитаны локально, deeper alias and defaults policy переиспользуется по hash-pinned contracts. Диагностические строки, API binding, три default slot и loader-zero граница подтверждаются raw PE. Не заявлены полное множество callers, все overrides calc entities, фактическое исполнение engine/CRT, distributions RNG или source/runtime parity. Следующие связи: CalcPosition concrete callback100b8310 и остальные calc entities; их семантика не выводится автоматически из этих wrappers.
