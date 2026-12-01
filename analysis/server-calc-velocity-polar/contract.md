# CCalcVelocityPolar и bridge VecToAngles

Статический разбор server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Четыре primary C/native body прочитаны полностью. Описано оригинальное вычисление направления и длины; запуск игры и восстановление компилируемых исходников не заявляются.

## Навигация

Export 100ba000 → factory 100b7f30 → vtable 101d332c slot 1c → evaluator 100b8e50 → vector resolver / VecToAngles 1011a8d0 / MakeVectors 10119320. `M` — объект, `V=*(M+4)`, `G=*10223188`, `S=*(G+98)`, `C` — context. `f32` означает исходную отдельную float-операцию в текущей FP-среде. Предложенные имена аналитические; ABI относится к оригинальному x86.

Основания: [C/native hashes и bindings](evidence.json), [capture](capture.py), [независимая PE-проверка](verify.py). Зависимости: [resolvers](../server-calculation-resolvers/contract.md), [MakeVectors и CRT sqrt boundary](../server-calc-subvelocity/contract.md), [point/base methods](../server-entity-defaults/contract.md). Пять ENTVARS descriptors: angles +50, spawnflags +1a4, netname +1d4, message +1d8, noise +1ec. Сохранены 71 virtual slot и engine API slots 10/19/21/63.

## 0x100b7f30 — CCalcVelocityPolar_CreatePrivate

Фабрика CCalcVelocityPolar: cdecl(V), EAX=object, 92 native байта. Выделяет dc/220 байт private data, записывает vtable 101d332c и V в +4; существующий edict private pointer возвращает без проверки его класса или размера.

Для NULL V вызывает CreateEntity, slot 21 (10222f9c), при успехе V=edict+80. Читает edict из V+20c, затем private pointer из edict+7c. При отсутствии private object вызывает PvAllocEntPrivateData, slot 63 (10223044), с edict и dc. Локального zero-fill, отдельного конструктора или defaults выражений нет. Failed CreateEntity приводит к чтению NULL+20c; failed allocation — к записи V по NULL+4, как в соседних фабриках. Псевдокод Ghidra iRam00000004 не является корректной высокоуровневой заменой этой ветки.

RTTI подтверждает CCalcVelocityPolar → CPointEntity → CBaseEntity с нулевыми base offsets. Slot 1c равен 100b8e50, Spawn slot 2c→10102c40 задаёт только solid=0, KeyValue slot 34→1000dba0 — базовый обработчик. Нельзя приписывать фабрике настройку factor=1, нормализацию или установку исходного направления.

## 0x100ba000 — calc_velocity_polar_ExportThunk

PE export calc_velocity_polar, ordinal 402, состоит из JMP 100b7f30 длиной 5 байт: e9 2b df ff ff. Передаёт входной ABI и результат фабрики, не создавая второй объект.

Раскрытая фабрика в C-псевдокоде export не означает отдельное тело native constructor. Export name/ordinal/address и opcode захвачены отдельно. EAX и failure paths определяются фабрикой, несмотря на void в декомпилированной сигнатуре.

## 0x100b8e50 — CCalcVelocityPolar_Evaluate

Поворачивает vector expression на angles калькулятора, задаёт длину через scalar expression и добавляет vector offset. Thiscall, ECX=M, stack(out,C), RET 8, EAX=out, 385 native байт. ESP выравнивается на 8; Ghidra ошибочно показывает void return.

Первым вызывает Q=100b8240(&D,M,C,S+M.V.netname), получая исходный вектор D в локальном буфере; возвращаемый EAX этого resolver не используется. Затем сохраняет V=*(M+4) в ESI и вызывает 1011a8d0(&A,&D). Из возвращённого EAX читает три угла. Вычисляет A'=f32(V.angles+A) отдельными ADDSS: Y и Z, затем X, с V.angles первым операндом. V сохранён до VecToAngles callback и не перечитывается для этих трёх полей. Поэтому callback, меняющий M.V, не переводит angle loads на новый V.

После сложения углов заново читает M.V/S и вызывает Q(&offset,M,C,S+message). Затем ещё раз перечитывает M.V/S, вызывает R=100b81e0(C,S+noise), сужает ST0 до float через FSTP32 в factor. Все выражения используют входной C, а M остаётся diagnostic owner vector resolver. Порядок netname → VecToAngles → angles addition → message → noise нельзя переставлять: resolver и engine callbacks могут иметь побочные эффекты.

После scalar callback читает свежий M.V и проверяет только маску 1 младшего BYTE spawnflags. Если она установлена, magnitude=factor. Если не установлена, вычисляет длину сохранённого D: отдельные MULSS y*y и x*x, ADDSS x²+y², отдельные z*z и ADDSS; расширяет float-сумму в double; ordered sum<0 идёт в 1016be90, остальные случаи, включая unordered, через SQRTSD. CVTSD2SS сужает длину и MULSS вычисляет magnitude=f32(length*factor), именно length первым операндом. Это сохранение длины при отсутствии флага, а не нормализация через деление. Маска 2 локально не проверяется и не инвертирует Z.

У нулевого D нет собственного fallback направления, а также нет epsilon, clamp или проверки конечности. Направление нулевого/NaN вектора определяет engine VecToAngles; локальные формулы этого не раскрывают. При сохранении длины нулевой D умножает factor на ноль, с исходными FP-правилами для signed zero, infinity и NaN. CRT support 1016be90 захвачен полностью, но его error helpers остаются границей, описанной отдельно в CCalcSubVelocity.

Передаёт адрес локального A' в 10119320, который выполняет JMP [10222f94], engine slot 19 MakeVectors. После callback заново читает G и кэширует его pointer в ECX. Для каждой координаты последовательно читает G.v_forward (+28/+2c/+30), делает MULSS forward[i]*magnitude, ADDSS с локальным offset[i], затем MOVSS в out[i]. Это последовательные чтения и записи, а не заранее снятый snapshot всего forward. При перекрытии out с ещё не прочитанным полем G более ранняя запись может менять последующее чтение. Между координатами pointer G не перечитывается из глобальной ячейки.

Общий normal-path результат: MakeVectors(VecToAngles(D)+M.angles).forward * magnitude + offset, с указанными границами callback и float rounding. Локально нет коррекции знака pitch, нормализации/оборачивания углов, собственной тригонометрии, трассировки или движения сущности. Не заменять последовательность engine calls на предполагаемый quaternion/rotation matrix: точную конвенцию задаёт оригинальный engine.

## 0x1011a8d0 — VectorAngles_CopyEngineResult

Bridge VecToAngles: cdecl(out,inputVector), обычный RET, EAX=out на успешном cookie path. Native body 83 байта. Передаёт inputVector и адрес локального scratch в engine pfnVecToAngles, slot 10 (10222f70), затем последовательно копирует три float из scratch в out.

Это не локальное вычисление atan2 и не запись engine напрямую в caller out. Scratch из трёх float предварительно не инициализируется; return value callback не проверяется. X/Y/Z читаются и записываются через MOVSS в исходном порядке. Source vector не читается повторно после callback, поэтому обычный случай inputVector==out не затирает ещё не обработанный input внутри bridge; поведение engine на самом входе остаётся отдельной границей. NULL/bounds checks отсутствуют.

Prologue сохраняет cookie=*1021baf4 XOR EBP в EBP−4. После callback загружает его, восстанавливает XOR с EBP в ECX, выполняет все три output stores и вызывает 1013dbb3. Сохранённый 17-байтовый support сравнивает ECX с глобальным cookie и на совпадении возвращает, не меняя EAX. Поэтому native EAX, заданный out до stores, остаётся возвращаемым указателем. При mismatch helper делает tail JMP 1013dc4f; его transitive failure policy здесь не восстановлена. В частности output stores происходят до cookie failure check, а не после него.

## Границы и следующий маршрут

Пакет содержит 11 C-файлов/11 полных ASM ranges и четыре новые primary карточки. Support captures, включая security-cookie check, не засчитываются отдельными новыми REVIEW. Авторский semantic review дополнен PE mapping, реализованным независимо от capture; второй аналитик и runtime проверка не заявляются. Заголовки SDK подтверждают имя callbacks и layout globalvars, но не их engine implementation.

Далее locus classes: factory CLocusAlias 100b7f90/export 100ba010 и CLocusBeam 100b7ff0/export 100ba020. Их evaluator/ownership нужно устанавливать по собственным RTTI/vtables. Этот пакет не переносит на них статус разбора.
