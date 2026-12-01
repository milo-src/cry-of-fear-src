# CCalcVelocityPath: разность позиций, обработка длины и TraceLine

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полностью прочитаны три primary C/native body; сохранены семь support captures. Контракт описывает вычисление вектора, не реализацию игровой физики. Запуска игры, восстановления компилируемых исходников и runtime equivalence здесь нет.

## Быстрый маршрут

`calc_velocity_path` 100b9ff0 → factory 100b7ed0 → vtable 101d320c slot 1c → evaluator 100b8b50. Обозначения: M — calculator object, V=*(M+4), G=*10223188, S=*(G+98), C — входной context, out — адрес трёх float, A — исходная позиция. Все адреса/ABI x86. `f32` обозначает отдельное округление в исходной FP-среде, а не произвольное вещественное вычисление.

Native descriptors подтверждают: target +1cc — expression начальной позиции; noise +1ec — scalar factor; netname +1d4 — expression второй позиции/вектора; armorvalue +1c0 — float selector источника; health +164 — float selector обработки длины; frags +168 — float selector трассировки. Это повторное использование entvars, а не система здоровья/брони игрока.

Основания: [capture и raw bindings](evidence.json), [извлечение](capture.py), [независимая PE-проверка](verify.py). Зависимости: [resolvers](../server-calculation-resolvers/contract.md), [CRT sqrt boundary](../server-calc-subvelocity/contract.md), [TraceLine wrapper](../server-event-effects/contract.md), [base methods](../server-entity-defaults/contract.md). Псевдокод Ghidra недостаточен для ABI, float conversions и порядка обращений к памяти.

## 0x100b7ed0 — CCalcVelocityPath_CreatePrivate

Создаёт private object CCalcVelocityPath: cdecl(V), EAX=object, native body 92 байта. Размер private data dc (220 байт); новый объект получает vtable 101d320c и V в +4. Существующий edict private pointer возвращается без проверки класса или размера.

NULL V сначала передаётся через CreateEntity, engine slot 21 (10222f9c), с успешным преобразованием edict+80. Затем читает edict из V+20c и private object из edict+7c. Если private object отсутствует, PvAllocEntPrivateData, slot 63 (10223044), получает edict и dc. Нет локального zero-fill, отдельного конструктора или установки выражений/selector defaults.

Исходные failure paths не сглажены: failed CreateEntity оставляет чтение NULL+20c; failed allocation приводит к записи V по NULL+4. Успешный существующий private pointer возвращается ранним EAX-путём; Ghidra iRam00000004 не следует копировать как нормальную C-логику.

RTTI: CCalcVelocityPath → CPointEntity → CBaseEntity, base offsets нулевые. Сохранены 71 virtual slot. Evaluator занимает 1c; Spawn 2c→10102c40 задаёт только solid=0; KeyValue 34→1000dba0 — базовый обработчик. Следовательно, имя класса не доказывает наличие defaults «factor=1», «нормализовать» или «трассировать»: эти записи в локальной фабрике/Spawn отсутствуют.

## 0x100b9ff0 — calc_velocity_path_ExportThunk

PE export calc_velocity_path, ordinal 401: пятибайтовый JMP 100b7ed0, байты e9 db de ff ff. Сохраняет входной ABI и результат фабрики, не создаёт вторую сущность.

Полный фабричный псевдокод в C-файле export — раскрытие перехода декомпилятором. Export directory, ordinal/name/address и реальный native range проверяются отдельно. Native результат EAX и failure paths определяются фабрикой, а не сигнатурой void из Ghidra.

## 0x100b8b50 — CCalcVelocityPath_Evaluate

Вычисляет направление между двумя разрешёнными позициями либо получает готовый vector expression, преобразует его длину, умножает на scalar factor и при необходимости ограничивает TraceLine. Thiscall, ECX=M, stack(out,C), RET 8, EAX=out. Native body 749 байт; ESP выравнивается на 16.

Сначала P=100b8110 разрешает A в локальный буфер: P(&A,M,C,S+M.V.target). После callback заново читает M.V/S и вызывает R=100b81e0(C,S+M.V.noise); ST0 сохраняется FSTP32 в factor. Затем заново читает M.V, CVTTSS2SI преобразует armorvalue в int с усечением к нулю. NaN и переполнение при обычных masked exceptions дают sentinel 80000000, а не произвольный C cast; unmasked FP exceptions остаются свойством исходной FP-среды.

Source mode 0: P(&B,M,C,S+V.netname), затем out=(B−A) отдельными SUBSS. Используется возвращённый resolver указатель EAX; X/Y/Z загружаются до записей out. Результат X/Y записывается одним MOVQ, затем Z отдельным DWORD. Source mode 1: Q=100b8240(&B,M,C,S+V.netname), все три значения копируются из возвращённого EAX, тоже X/Y затем Z. Остальные integer modes не разрешают netname и вообще не инициализируют out на этом шаге: дальнейшая обработка читает прежние значения caller buffer. Например armorvalue −0.5 после CVTT выбирает mode 0, а 1.5 выбирает mode 1. В отличие от CCalcSubVelocity context C здесь не заменяется найденной целью.

После возможного callback и записей source в out выполняется свежий V=*(M+4), сохраняемый в EDI до конца расчёта. UCOMISS health,0; LAHF; TEST AH,44; JNP пропускает length stage только для ordered ±0. Для NaN и любого ненулевого float вычисляет L: отдельные квадраты X/Y/Z и left-associated float ADDSS, расширение float-суммы в double, SQRTSD и сужение длины в float. Ordered отрицательная сумма направляется в 1016be90; unordered проходит SQRTSD. CRT branch сохранён, но его transitive error handlers не объявляются восстановленными данным пакетом.

До sqrt сохраняет исходный X из out в локальном aligned XMM scratch. После sqrt заново читает health из того же сохранённого V, применяет CVTTSS2SI, проверяет unsigned(mode−1)<=3 и raw switch 100b8e40. Mode 1 (100b8cc1): каждый компонент делится на L отдельным DIVSS. Mode 2 (100b8cde): сначала L=f32(L*L), затем та же ветка деления. Mode 3 (100b8ce4): D=f32(f32(L*L)*L), затем компоненты делятся на D. Mode 4 (100b8d13): каждый компонент умножается на L. Другие modes оставляют out на этом шаге неизменным, хотя длина уже вычислена. Так, health=0.5 вызывает вычисление длины, но integer mode 0 ничего не записывает. Health=NaN тоже не означает пропуск самого sqrt stage.

Length stage не имеет zero-length fallback или epsilon. Нулевой вектор в режимах 1..3 участвует в делении на ноль, обычно порождая NaN; нельзя подставить (0,0,1) из соседнего CCalcSubVelocity. Используются прямые DIVSS компонентов, а не умножение на общий reciprocal. Для mode 2/3 надо сохранять порядок float-умножений, не заменять его pow или double вычислением. Исходный X берётся из scratch до sqrt; Y/Z перечитываются из out после него. В normal path между этими чтениями нет callbacks; возможный CRT error path оставляет различие порядка существенным.

После length stage загружает X/Y/Z из out и factor из локального float. Вычисляет Y*factor, Z*factor, X*factor отдельными MULSS; перед записью результата читает frags из сохранённого V. Далее записывает X/Y через MOVQ и Z через DWORD. Проверка frags против нуля была выполнена до этих stores, а EFLAGS сохраняются до LAHF. Поэтому alias out на frags не меняет уже прочитанное решение. Но frags прочитан после предыдущих length stores: нельзя переносить это чтение в начало evaluator. Аналогично V кэшируется после source stores, а не на входе всей функции.

Ordered frags=±0 возвращает уже масштабированный out без trace. Для остальных значений, включая NaN, применяется CVTTSS2SI: mode 2 даёт (ignoreMonsters=1, ignoreGlass=0), mode 3 — (0,1), mode 4 — (0,0), все прочие modes — (1,1). В частности ненулевые дроби с trunc(mode)=0 и NaN с masked-invalid sentinel идут в default (1,1). Engine flag соответственно равен 1, 100h, 0 или 101h; это не bitmask исходного frags.

Строит endpoint E[i]=f32(out[i]+A[i]) в локальном буфере; operand order — сначала out, затем A. Вызывает 1011a820(&A,&E,ignoreMonsters,ignoreGlass,NULL,&tr). Trace wrapper cdecl, native 51 байт, собирает ((arg3==1)?1:0)|((arg4!=0)?100h:0) и вызывает engine TraceLine slot 31 (10222fc4) с пятью аргументами start,end,flags,skipEdict,result. NULL skipEdict означает отсутствие явно исключённой сущности; context C и M как ignore entity не передаются. Термины ignoreMonsters/ignoreGlass соответствуют SDK enum; реальная collision policy engine здесь не реконструирована.

Локальный TraceResult не обнуляется. После callback без проверки return value, fraction, allsolid, startsolid, hit entity или hitgroup читает только tr.vecEndPos (+14/+18/+1c). В x86 SDK это позиция после четырёх int и одного float. Возвращаемый вектор заменяется на f32(tr.end−A) отдельными SUBSS; X/Y одним MOVQ, Z отдельным DWORD. Это ограничение длины/направления по endpoint trace, не скольжение, отскок или движение сущности. Не домножать результат повторно на factor и не использовать trace_fraction вместо реального endpoint subtraction.

Все resolver calls получают M как diagnostic owner там, где он предусмотрен ABI, и неизменный C как context. Ошибки выражений сохраняют поведение ранее разобранных resolvers. Нет общей валидации out, конечности float, bounds коэффициента или безопасного default для неизвестного source mode. Места перечитывания V/S и чтения flags зафиксированы для восстановления callback и alias поведения, а не для обещания корректности при недопустимых указателях.

## Проверки и границы

Пакет хранит десять C-файлов и десять полных ASM ranges, RTTI/71 slot, шесть ENTVARS descriptors, четыре switch entries, три engine API bindings и PE export. Только три primary получают новые REVIEW. Полные support captures дают проверяемые native границы, но не закрывают автоматически их transitive зависимости. Отдельная PE-реализация сверяет bytes/ranges/fields и ключевые branch/ABI anchors; это не второй аналитик и не runtime тест.

Далее: CCalcVelocityPolar, factory 100b7f30, export 100ba000; evaluator необходимо установить по native vtable. Locus classes остаются самостоятельными задачами. Никаких изменений ресурсов или кода игры этот пакет не вносит.
