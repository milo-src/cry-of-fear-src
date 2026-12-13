# PASS276 — CFaceless: полный статический разбор 13 методов

Источник: оригинальная server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны все полные native тела и соответствующие сохранённые C-файлы: **13 тел, 2415 байт, 651 инструкция**. Точные диапазоны, native/C SHA, дизассемблирование, 127 instruction anchors, 27 raw pins, таблицы звуков и ссылки на ранее разобранные зависимости находятся в `audit-faceless.json`. Адреса и смещения ниже шестнадцатеричные; числовые параметры явно указаны обычными десятичными значениями, где это существенно. M — private object; P = [M+4] — entvars; G = [10223188]. DLL не исполнялась.

RTTI и вся таблица, независимо подтверждённые identity-аудитом root: `CFaceless` непосредственно наследует `CBaseMonster`; vptr `101ae38c`, 145 слотов до `101ae5d0`, parent vptr `101a4a3c`. Собственные слоты: `2c→10039b00`, `30→100399f0`, `50→10039520`, `64→10039c50`, `6c→10039810`, `11c→10039540`, `170→10039500`, `174→10039510`, `1c0→10039ac0`, `1dc→100397a0`, `230→10039440`, `238→10039980`. AttackSound `100394a0` — прямой невиртуальный helper. Save `100c1ec0` и Restore `100c19a0` унаследованы без новых собственных wrappers; они не получают повторный credit. Имена двух constant-zero слотов ниже оставлены адресными: их вызов и RET 8 доказаны независимо от предполагаемых SDK-названий.

## 0x10039440 — CFaceless::AlertSound

Выбирает одну из трёх тревожных реплик и передаёт её в звуковой канал 2 со случайной высотой тона.

Thiscall без аргументов, обычный RET. Первый engine RandomLong через `[102230b0]` получает ровно `(0,9)`; pitch = EAX + 95 с 32-битным переполнением. Второй получает ровно `(0,2)` и индексирует таблицу `10212250`: `faceless/faceless_alert10.wav`, `faceless/faceless_alert20.wav`, `faceless/faceless_alert30.wav`. Между RNG на стек уже помещены четыре будущих аргумента EmitSound; это не дополнительные аргументы RNG, несмотря на потерянную границу вызова в C.

После второго RNG заново читаются M.pev и P.edict+20c. Cdecl `100fc9f0` получает семь аргументов `(edict,2,sample,1.0,0.8,0,pitch)`; caller удаляет 1c байт. Индекс не ограничивается повторно; собственный нормализованный status отсутствует.

## 0x100394a0 — CFaceless::AttackSound

Проигрывает одну из двух атакующих реплик в канале 2.

Thiscall(), RET. Та же точная двухаргументная RNG / семиаргументная sound ABI, что у AlertSound, но pitch = RandomLong(-5,5) + 100, а sample = table `10212248` по RandomLong(0,1): `faceless/faceless_attack1.wav` или `faceless/faceless_attack2.wav`. M сохраняется в ESI, edict извлекается из свежего pev после второго RNG. Не является отдельным vtable override.

## 0x10039500 — CFaceless::Virtual170_ConstantFalse

Всегда возвращает полный EAX = 0, игнорируя два DWORD аргумента.

Полное тело — `XOR EAX,EAX; RET 8`. ECX и память объекта не читаются. Это собственный слот 170; название конкретной игровой проверки не выводится только из SDK-порядка слотов.

## 0x10039510 — CFaceless::Virtual174_ConstantFalse

Второй собственный слот проверки также всегда возвращает полный ноль.

Тело идентично по смыслу: `XOR EAX,EAX; RET 8`; два аргумента и receiver игнорируются. Это отдельный адрес и слот 174, а не новый вариант реализации первого тела.

## 0x10039520 — CFaceless::Classify

Возвращает пользовательский class override из M+350, а при нулевом override — класс 7.

Thiscall(), RET. DWORD читается один раз; `CMOVNE` переносит его в EAX полностью. Отрицательные и прочие ненулевые значения не нормализуются, не ограничиваются и не заменяются классом по умолчанию.

## 0x10039540 — CFaceless::HandleAnimEvent

Обрабатывает три события ближней атаки: наносит урон, добавляет ударный импульс и выбирает звук попадания или промаха.

Thiscall(event*), RET 4. Event ID читается из первого DWORD без NULL-проверки. Все ID кроме 1, 2, 3 передаются родителю `100bf310(M,event)`; ничего дополнительно не воспроизводится.

Для каждого из трёх событий direct helper `10087950` получает пять stack-аргументов `(55.0f,intDamage,4,0,0)` и receiver M. Damage получается через `CVTTSS2SI` из global float `102267b4` для событий 1/2 или `102267b8` для события 3: truncation к нулю, а при masked invalid — INT_MIN. Helper уже разобран отдельно как TraceHullMeleeAndDamage; он может вернуть private hit даже без применённого положительного урона. Здесь его ненулевой результат выбирает strike, нулевой — miss.

Если hit существует и low byte свежего hit.pev.flags содержит mask 0x28, событие 1 пишет punchangle.z = -18 и punchangle.x = 5, затем вычитает из velocity свежий G.v_right * 100. Событие 2 пишет z = +18 и x = 5, прибавляя G.v_right * 100. Событие 3 пишет только punchangle.x = 5 и вычитает G.v_forward * 100; прежнее z не трогает. G и hit.pev перечитываются после trace helper. Собственного MakeVectors здесь нет. Операции выполняются в float32, без нормализации или clamp; xy записываются через MOVQ, z отдельно.

Для strike выбирается table `10212264` (fist_strike1/2/3.wav) по RNG(0,2); для miss — `10212270` (fist_miss1/2.wav) по RNG(0,1). В обоих случаях сначала RNG(-5,5) вычисляет pitch + 100. Caller вместе удаляет четыре RNG DWORD, затем передаёт EmitSound `(freshOwnEdict,1,sample,1.0,0.8,0,pitch)`. После sound вызывается ещё RNG(0,1), пока семь sound-аргументов ещё находятся на стеке; cleanup 24 hex удаляет все девять DWORD. Полный ненулевой результат последнего RNG вызывает AttackSound, нулевой пропускает. Это не нормализованный boolean return и не гарантия распределения случайности внешнего RNG.

## 0x100397a0 — CFaceless::IgnoreConditions

Дополняет родительскую маску игнорируемых условий во время определённой activity и обновляет отдельный deadline при двух других activities.

Thiscall(), RET. Сначала вызывается `100bf880(M)`, полный EAX сохраняется в EDX; только после этого читаются свежие activity M+214, deadline M+368 и G.time. Для activity 1e ordered deadline >= time добавляет mask 0x300 к результату. Equality входит в эту ветку; unordered сравнение даёт CF и уходит через JB, не добавляя mask.

Для activities 1a/1b только strict ordered time > deadline заменяет M+368 на float32(time + 2.0). Equality, меньшее время и NaN не обновляют deadline. Прочие activities не меняют ни deadline, ни родительскую маску. Сама маска возвращается полностью, а не записывается в conditions объекта. Изменения состояния внутри родительского callback видны последующим свежим чтениям.

## 0x10039810 — CFaceless::Killed

Выполняет собственную последовательность начисления убийства, отключения звука, уведомления owner и подготовки трупа.

Thiscall(attackerP*,gibPolicy), RET 8. Если low byte M+2ec уже содержит 0x80, вызывается только `1008ac70(M,gibPolicy)` и условно `10087940(M)`. Реальные ранее разобранные тела этих helpers: первый всегда возвращает 0 с RET 4, второй — пустой RET. Поэтому положительная gib-ветка в оригинальной прямой цепочке недостижима; caller всё равно сохраняет этот conditional path.

При первом входе attackerP разыменовывается без NULL-проверки; его edict+20c при NULL заменяется engine PEntityOfEntOffset(0). Ненулевой edict с ненулевым private+7c проходит virtual d0; полный ненулевой EAX означает player. В зависимости от M+200 mask 0x04000000 увеличивается DWORD killer+670 либо killer+674 с переполнением. Затем `100befc0(M, fresh classname string, killer)` получает два stack-аргумента. У helper первый аргумент не используется, но caller его действительно передаёт. Killed bit ещё не выставлен во время этого callback; ранний reentry может повторить эту часть.

Далее P сохраняется перед OR M+2ec,0x80; именно этот P даёт edict для EmitSound `(edict,1,common/null.wav,1.0,0.8,0,100)`. После sound читается свежий P, ставятся M+180 mask 0x100 и M+228 = 8. Owner edict берётся из этого P+19c, с тем же fallback PEntityOfEntOffset(0); ненулевой owner private получает virtual54(fresh M.pev). NULL owner/private пропускает уведомление.

После повторного ShouldGib (реально false) проверяется low byte свежих P.flags & 0x20. При наличии бита M+7c очищается и вызывается own virtual144, затем P перечитывается. Без бита используется прежний P. Только ordered health < -99 заменяется нулём; health == -99 и NaN сохраняются. В конце M+228 снова равен 8. Прямого BaseKilled нет; владение и lifetime attacker/owner не проверяются.

## 0x10039980 — CFaceless::PainSound

Иногда воспроизводит одну из двух реплик боли, всегда сначала расходуя RNG высоты тона и RNG допуска.

Thiscall(), RET. Первый RNG(0,9) даёт pitch + 95, второй RNG(0,5) проверяется signed сравнением с 2. При результате >= 2 sound отсутствует; отрицательный counterfactual результат проходит, поскольку native использует JGE. При результате < 2 третий RNG(0,1) выбирает `faceless/faceless_pain1.wav` или `faceless/faceless_pain2.wav` из `1021225c`. EmitSound получает свежий own edict, channel 2, volume 1, attenuation 0.8, flags 0 и заранее вычисленный pitch. Собственного cooldown нет.

## 0x100399f0 — CFaceless::Precache

Запрашивает precache выбранной модели и двенадцати фиксированных звуков Faceless.

Thiscall(), RET. Нулевой P.model выбирает `models/faceless.mdl`, ненулевой — строку S + model offset; затем cdecl model helper `10116990`. Результат игнорируется. После него проходят пять циклов: strike 3, miss 2, attack 2, alert 3, pain 2 — именно в этом порядке. Каждый следующий pointer таблицы загружается заново перед cdecl sound helper `10116a30`, cleanup 4. Ошибка/результат отдельного helper не останавливают следующие запросы. `common/null.wav` в собственный список не входит; смысл проверок файлов model helper остаётся в ранее разобранном контракте зависимости.

## 0x10039ac0 — CFaceless::SetYawSpeed

Устанавливает yaw_speed из cvar cof_monsterhumanyawspeed, предварительно отбрасывая дробную часть через signed integer conversion.

Thiscall(), RET. Engine CVarGetFloat через `[1022302c]` возвращает значение в x87 ST0. FSTP сначала округляет его в float32 local, затем CVTTSS2SI даёт signed int32, MOVD/CVTDQ2PS снова превращает его в float32. Только после вызова и преобразований читается свежий M.pev, куда пишется yaw_speed+b0. Это не прямое копирование cvar float: дробные значения trunc к нулю, masked NaN/Inf/out-of-range дают INT_MIN и затем float -2147483648. Нет переключения по activity, abs или clamp.

## 0x10039b00 — CFaceless::Spawn

Инициализирует модель, размер collision hull, параметры здоровья и базовые monster-поля, затем вызывает inherited MonsterInit slot.

Thiscall(), RET; собственный пролог выравнивает стек и сохраняет nonvolatile registers. Сначала virtual30 Precache, затем свежий P.model выбирает пользовательскую или стандартную модель и engine SetModel получает свежий edict. Cvar `cof_monsterhumanscale` проходит x87→float32→CVTTSS2SI. Полученный signed n становится maxs=(float(n),float(n),72), а mins=(float(NEG32(n)),float(NEG32(n)),0). Отрицательные/аномальные значения не ограничиваются; NEG INT_MIN переполняется обратно в INT_MIN. SetSize `1011a030(fresh P,&mins,&maxs)` вызывается, пока cvar-аргумент ещё лежит на стеке; combined cleanup 10 hex.

После SetSize ставятся P.solid+10c = 3, P.movetype+108 = 4 и M+31c = 247. Только ordered P.health+164 == ±0 копирует raw float global `102267b0`; ненулевое, отрицательное и NaN здоровье сохраняется. В ветке записи P затем перечитывается. P.view_ofs+178/+17c = 0, +180 = 28; M+208 = 0.5, M+224 = 0, M+304 = 0x340. Завершение — вызов virtual13c с receiver M. Own deadline M+368 здесь не инициализируется; обязанности родителя не приписываются этому телу.

## 0x10039c50 — CFaceless::TakeDamage

Для damage bits, в точности равных 2, добавляет специальный импульс и уменьшает передаваемый родителю урон; остальные типы проходят без этих преобразований.

Thiscall(inflictorP*,attackerP*,damage,bits), RET 16; сохраняется полный EAX родительского TakeDamage, хотя сохранённый C теряет return type. Сравнение bits == 2 проверяет весь DWORD, а не наличие одного флага. В специальной ветке inflictorP разыменовывается без NULL guard.

Направление равно victim.origin - (inflictor.absmax + inflictor.absmin) * 0.5 с отдельными float32 add/mul/sub. Квадраты суммируются y² + x², затем z²; сумма расширяется в double для sqrt. Только ordered negative sum идёт в CRT `1016be90`, остальные, включая NaN, — SQRTSD; результат сужается в float32. Ordered нулевая длина выбирает (0,0,1); ненулевая или NaN идёт через reciprocal float32 и умножение компонентов.

`10087da0(M,original incoming damage)` возвращает force в ST0, который сужается в float32. Направление переживает вызов в locals; velocity свежего M.pev увеличивается на direction * force, xy одной MOVQ и z отдельной записью. После force callback исходный caller damage перечитывается, расширяется в double, умножается на точный native double 0.3 и лишь затем сужается в float32. Подмена этой последовательности на MULSS с float 0.3 не эквивалентна.

Выбранный damage сохраняется локально перед virtual bc (IsAlive). При полном ненулевом EAX и свежем byte M+1fc == 0 вызывается virtual238 (PainSound). Затем `1008bc50` получает receiver M, заново прочитанные caller inflictor/attacker/bits и уже сохранённый damage. Изменения caller arguments внешними callbacks поэтому по-разному влияют на damage и остальные аргументы. Родитель может дополнительно вызывать собственные реакции/impulse; wrapper не устраняет их и не проверяет takedamage до своего импульса.

# Границы проверки

Описаны все исходные инструкции всех 13 тел; повреждённые типы и пропущенные аргументы сохранённого C исправляются только на уровне доказательного контракта. Формулы FP предполагают обычные masked exceptions и nearest rounding; внешние engine callbacks, RNG распределение, реальное проигрывание звуков, рендер, игровой runtime и полная эквивалентность восстановленной игры здесь не проверялись. Формальные fixtures, если приложены, исполняют только выбранные оригинальные декодированные инструкции с явно заменёнными внешними вызовами и не расширяют эти границы.

Fixtures: `fixtures_faceless.py` / `.md` — 867 случаев, 14 892 шага, все 192 инструкции девяти полных тел (640 байт). Четыре больших тела (1775 байт / 459 инструкций) имеют полный статический разбор, но не заявляются исполненными в этих fixtures.

Уточнение engine ABI: GiveFnptrsToDll `100b4aa0` копирует 144 DWORD в `10222f48`; `[1022305c]` = slot 69, `pfnPEntityOfEntOffset`, по `external/hlsdk-portable/engine/eiface.h`. Это не PEntityOfEntIndex (slot 72). Оба fallback-вызова Killed сохраняют именно offset semantics.
