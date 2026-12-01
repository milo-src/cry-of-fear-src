# CCalcSubVelocity: направление, нормализация и выражения

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Пять основных сохранённых C-файлов сверены с полными native bodies. Это контракты поведения для последующего восстановления; игра не запускалась и готовые исходники не заявлены.

## Навигация и обозначения

`M` — объект калькулятора, `V = *(M+4)` — entvars; `G = *0x10223188`, `S = *(G+0x98)` — строковая база. `T` — найденная сущность, `out` — три float. Адреса и смещения относятся к x86 оригиналу. `f32` означает отдельное округление до float при выполнении указанной SSE-операции; результат зависит от исходного состояния FP, включая MXCSR. Все предложенные имена — аналитические.

Маршрут: export `100b9fe0` → factory `100b7e70` → vtable `101d30ec`, slot `1c` → evaluator `100b89e0` → либо angle helper `100b91a0`, либо adjustment `100b9020`. Angle helper тоже вызывает adjustment. Эта цепочка вычисляет возвращаемый вектор; сама по себе она не двигает сущность.

Основания: [байты, RTTI, descriptors и export](evidence.json), [извлечение](capture.py), [независимая PE-проверка](verify.py). Зависимости: [разрешение выражений](../server-calculation-resolvers/contract.md), [поиск целей](../server-targets/contract.md), [CalcPosition и attachment origin](../server-calc-position/contract.md), [базовые методы](../server-entity-defaults/contract.md). Заголовки SDK служат для именования таблиц и полей, а не заменяют проверку машинного кода.

## 0x100b7e70 — CCalcSubVelocity_CreatePrivate

Фабрика CCalcSubVelocity: cdecl с одним аргументом entvars, возвращает объект в EAX. Native body — 92 байта. Новый объект получает 220 байт private data, vtable 101d30ec и entvars в поле +4; существующий private object возвращается без проверки класса.

При NULL entvars вызывает engine CreateEntity (slot 21, 10222f9c); при успешном результате использует edict+80. Далее читает edict из V+20c и private pointer из edict+7c. Если private pointer уже ненулевой, возвращает его. Иначе вызывает PvAllocEntPrivateData (slot 63, 10223044) с edict и размером dc; после успешной аллокации записывает только vtable и V. Локального zero-fill, дополнительного конструктора или инициализации expression defaults нет.

Исходные сбои сохраняются в контракте: неудачный CreateEntity при NULL входе оставляет чтение NULL+20c; неудачная аллокация ведёт к записи V по NULL+4. Псевдокод Ghidra с iRam00000004 не является корректной высокоуровневой заменой этой ветки. Успешный ранний возврат не проверяет размер или RTTI найденного private object.

RTTI подтверждает CCalcSubVelocity → CPointEntity → CBaseEntity с нулевым смещением баз. Сохранены 71 virtual slot. Slot 1c равен 100b89e0; Spawn slot 2c равен 10102c40, KeyValue slot 34 равен 1000dba0. Захваченный Spawn задаёт solid=0, но не выставляет здесь коэффициент noise или иной default. Нельзя подставлять множитель 1 только по смыслу имени калькулятора.

## 0x100b9fe0 — calc_subvelocity_ExportThunk

Именованный PE export calc_subvelocity, ordinal 400: native body состоит из пятибайтового JMP 100b7e70. Это переход в фабрику с её ABI и побочными эффектами, а не отдельный конструктор.

Развёрнутый фабричный C-псевдокод в файле export — результат декомпилятора. Байты e9 8b de ff ff, export name/ordinal/address и RTTI фабрики сохранены раздельно; повторно выполнять создание или принимать C-return void за native ABI нельзя.

## 0x100b89e0 — CCalcSubVelocity_Evaluate

Вычисляет вектор по скорости или углам найденной сущности: thiscall, ECX=M, stack(out, context), RET 8, EAX=out. Native body — 322 байта. Сначала ищет T по M.V.netname через 10118500(NULL, S+netname, context), затем выбирает источник по свежему M.V.impulse.

После callback поиска сохраняет T и заново читает M.V. Проверка unsigned(impulse−1)<=7 выбирает восемь записей таблицы 100b8b24. Режим 1 копирует T.V.angles (+50/+54/+58); режим 2 копирует T.V.v_angle (+74/+78/+7c). В обоих случаях вызывает 100b91a0 с ECX=M и пятью DWORD аргументами (out, T, angleX, angleY, angleZ). Копирование вектора идёт по значению, а не передачей адреса поля T.

Режимы 5/6/7/8 вызывают attachment bridge 1000e7c0 с ECX=T, индексом 0/1/2/3, локальными буферами origin и angles. В 100b91a0 передаются именно три значения angles из EBP−c/−8/−4; origin из EBP−18 игнорируется. Буферы предварительно не обнуляются, результат callback не проверяется. Bridge передаёт T.V.edict и аргументы в engine GetAttachment (slot 85, 1022309c), RET c. Расчёт самого attachment остаётся на стороне engine/model. В отличие от CalcPosition этот класс использует ориентацию attachment.

Режимы 3 и 4, а также все значения за пределами 1..8, идут в default 100b8af3: копируют T.V.velocity (+20/+24/+28) и вызывают 100b9020 с (out, T, x, y, z). Таблица режимов: 1→100b8a28, 2→100b8a57, 3/4→100b8af3, 5→100b8a86, 6→100b8acf, 7→100b8adb, 8→100b8ae7. Значения impulse отрицательного знака тоже уходят в default через unsigned range check.

Важная смена контекста: входной context нужен только поиску T. Дальнейшие scalar/vector expressions получают T как context, поэтому *locus разрешается относительно T. Объект M при этом остаётся владельцем выражений и diagnostic owner для vector resolver. NULL T не проверяется ни в одной ветке; нет ограничения на игрока, проверки класса или защиты lifetime. Не добавлять fallback на входной context или нулевой вектор: это изменит оригинальное поведение.

## 0x100b9020 — CCalcSubVelocity_AdjustVector

Преобразует входной вектор по spawnflags, scalar noise и vector message: thiscall, ECX=M, stack(out, context, x, y, z), RET 14, EAX=out. Native body — 373 байта, ESP выравнивается на 8. Ghidra объединяет два float в undefined8 и скрывает часть аргументов vector resolver; native ABI содержит пять DWORD аргументов.

На входе сохраняет V в ESI. Если младший BYTE V.spawnflags (+1a4) содержит маску 1, вычисляет длину: отдельные MULSS y*y и x*x, ADDSS x²+y², отдельные MULSS z*z и ADDSS предыдущая сумма+z². Уже округлённая float-сумма расширяется в double через CVTPS2PD. UCOMISD(0,sum); JA вызывает 1016be90 только при ordered sum<0; иначе SQRTSD, в том числе для unordered. CVTSD2SS сужает длину до float. Для обычных конечных значений сумма квадратов не отрицательна, но машинная ветка оставлена в контракте.

Проверка нулевой длины: UCOMISS length,0; LAHF; TEST AH,44; JP. Только ordered +0/−0 даёт fallback (+0,+0,1). Unordered не считается нулём и идёт в деление. Для ненулевой/неупорядоченной длины inv=f32(1/length), затем X=f32(x*inv), Y=f32(inv*y), Z=f32(z*inv), с таким порядком операндов. Результат переписывается в собственные stack slots x/y/z; не в исходную сущность. Без маски 1 входные DWORD float сохраняются без нормализации.

Затем читает noise (+1ec) из сохранённого на входе V, прибавляет свежий S и вызывает scalar resolver 100b81e0(context, expression). Его ST0 сохраняется через FSTP32 в factor. После этого callback заново читает M.V и S, берёт message (+1d8), вызывает vector resolver 100b8240(&offset, M, context, S+message). Коэффициент и offset не кэшируются между вызовами evaluator; отсутствие настроенной строки не подменяется здесь значением 1 или нулём. Семантика пустой строки и failed lookup описана в контракте resolvers.

После обоих resolvers вычисляет out[i]=f32(f32(argument[i]*factor)+offset[i]) отдельными MULSS/ADDSS, последовательно X, Y, Z. Входные компоненты читаются из своих stack copies; T.V после callback не перечитывается. M.V перечитывается, и маска 2 младшего BYTE spawnflags проверяется в 100b914c до первой записи out. SSE MOVSS/MULSS/ADDSS сохраняют EFLAGS до JE в 100b917f, поэтому даже alias out на поле объекта не меняет уже принятое решение о маске 2.

Если маска 2 установлена, XORPS с маской 101a13e0 меняет sign bit уже вычисленного Z, включая offset, и повторно записывает out[2]. Это не инверсия одного исходного z и не операция 0−Z; различие важно для signed zero и NaN payload. X/Y не инвертируются. Нет trace, SetVelocity, движения или collision response. Pointer validation и защитного ограничения масштаба нет.

Граница CRT: полный support body 1016be90 захвачен и прочитан, но не засчитан отдельным новым REVIEW. При (MXCSR&7f80)!=1f80 либо (x87 CW&7f)!=7f он передаёт double в 10182aa0, сужает ST0 в double и возвращает через XMM0. При обычном FP-режиме неотрицательные значения и −0 идут через SQRTSD; NaN получает quiet bit и код 3f5; отрицательное ненулевое значение получает fff8000000000000 и код 31. Обе error-ветки вызывают 10182587 с тремя одинаковыми указателями на локальный double и затем перечитывают результат в XMM0. Внутренности 10182aa0/10182587, errno, exception handlers и точные CRT side effects здесь не объявляются восстановленными. Обычная ветка sum>=0 их не вызывает.

## 0x100b91a0 — CCalcSubVelocity_AdjustAngles

Преобразует углы через engine MakeVectors и передаёт полученный forward vector в AdjustVector: thiscall, ECX=M, stack(out, context, angleX, angleY, angleZ), RET 14, EAX=исходный out. Native body — 64 байта. Три угловых аргумента отсутствуют в сигнатуре Ghidra, но подтверждены вызывающими участками и LEA EBP+10.

Передаёт адрес собственных stack angle slots в 10119320. Этот шестибайтовый bridge — JMP [10222f94], engine slot 19 pfnMakeVectors. После callback заново читает G и копирует G+28/+2c/+30 по значению в аргументы 100b9020, сохраняя исходные M/out/context. В x86 globalvars_t перед v_forward идут десять 4-байтовых полей; это подтверждает имя и смещение forward. Адрес углов не указывает в поле целевой сущности.

MakeVectors имеет глобальный побочный эффект через engine basis. Формулы, знаки углов, обработка NaN и запись других basis vectors принадлежат реализации engine и не подменяются локальной тригонометрической догадкой. После AdjustVector helper возвращает исходный out из EBP+8; возвращаемое значение вложенного вызова не используется.

## Ограничения и дальнейшая работа

Сохранены 12 C-файлов, 12 полных ASM ranges, RTTI и 71 slot, восемь cases, восемь ENTVARS descriptors, четыре engine API bindings и export. Пять новых карточек относятся только к основным функциям; support captures не увеличивают счётчик. Проверка байтов и ABI не является runtime equivalence или визуальной проверкой. Второй независимый аналитик в этом этапе не заявлен; PE mapping в verify.py реализован отдельно от capture.py.

Следующий класс: CCalcVelocityPath, factory 100b7ed0, evaluator 100b8b50, export 100b9ff0. После него отдельно проверить CCalcVelocityPolar и locus classes. На эти функции данный документ не переносит статус REVIEW.
