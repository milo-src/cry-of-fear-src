# CFaceless, CFacelessV and CFaster — original server behavior

Static original Cry of Fear server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Fifty previously pending native function records:8732bytes2391instructions. All canonical saved C and full original bodies were read by the authors; independent metadata/behavior reviews are retained beside this contract. No game/resource/source reconstruction changes or DLL execution.

# Navigation and scope

- audit-identity.md/json: factories/exports, true RTTI ancestry and complete virtual tables, inherited persistence.
- audit-faceless.md/json:13own behavior bodies, attacks/sounds/flinch/death/damage/spawn.
- audit-variant.md/json:15own behavior bodies including item_key valve drop and head impacts.
- audit-faster.md/json:16own behavior bodies including class-dependent strike sounds and original double head-hit effects.
- review-identity/faceless/variant/faster.md: independent review findings and corrections.
- fixtures_faceless/variant/faster.py and companion MD:31small complete bodies2622bytes769instructions,3648cases60978steps; explicit external mocks, not runtime equivalence. Thirteen larger behavior bodies5819B and six factories/exports291B are static-only.
- capture.py → write_notes.py → verify.py reproduces pinned byte evidence/cards and checks original PE, every body, fresh REA ranges, raw metadata, function transfers, semantic checkpoints and bounded fixtures.

M means private monster object, V/P=[M+4] means entvars, G=[10223188] globalvars, S=[G+98] string base. Addresses, object offsets, masks and native instruction immediates are hexadecimal; explicit floating point values/counts are decimal. API1022305c is PEntityOfEntOffset, not PEntityOfEntIndex. Evidence includes exact native instructions when decompiler signatures or stack argument staging are misleading.

All three derive directly from CBaseMonster, allocate36c and have145virtual slots. Variant is not derived from Faceless. Save100c1ec0/Restore100c19a0 are inherited; no class-local persistence wrapper/table or own schedule override was found. Existing KillMonster1003cf70 and all shared helpers are support only and never newly counted. No promise of whole-game completeness follows from completion of this local group.

## 0x100393e0 — CFaceless_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFaceless размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[100393e0,1003943c),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at100393ee. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at10039418 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101ae38c at10039428 and object+4=P at1003942e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at10039401; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at10039434, then still writes[EAX+4]=ESI at10039436. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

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

## 0x10039e40 — monster_faceless_ExportFactoryThunk

Экспорт monster_faceless передаёт исходный кадр вызова фабрике CFaceless хвостовым переходом.

Full range[10039e40,10039e45),5bytes1instruction: JMP100393e0. PE export directory independently identifies name monster_faceless,ordinal685,entry10039e40. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.

## 0x10039e50 — CFacelessV_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFacelessV размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[10039e50,10039eac),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at10039e5e. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at10039e88 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101ae5e8 at10039e98 and object+4=P at10039e9e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at10039e71; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at10039ea4, then still writes[EAX+4]=ESI at10039ea6. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

## 0x10039eb0 — CFacelessV_AlertSound

Выбирает один из трёх звуков тревоги faceless с отдельно выбранной высотой тона.

Thiscall без stack args, plain RET. Сначала RandomLong(0,9), pitch=result+95 с DWORD wrap; затем RandomLong(0,2), индекс таблицы10212280. Четыре старших аргумента звукового вызова уже лежат на стеке во время второго RNG, но RNG получает только два аргумента. После RNG свежий M.pev.edict передаётся в100fc9f0(edict,2,sample,1.0f,0.8f,0,pitch), cleanup28 bytes. Таблица содержит faceless_alert10/20/30.wav. Локальной проверки возвращённого RNG index нет; не доказывается distribution или audible output. Sound helper может дополнительно преобразовать volume согласно собственному контракту. Никакого осмысленного bool EAX не задаётся.

## 0x10039f10 — CFacelessV_AttackSound

Воспроизводит один из двух голосовых звуков атаки faceless.

Thiscall(),RET. RandomLong(-5,5)+100 для pitch, затем RandomLong(0,1) для таблицы10212278 (faceless_attack1/2.wav). Семь DWORD100fc9f0 как у AlertSound, channel2. Порядок RNG и staging четырёх последующих аргументов сохраняется; после обоих RNG свежий pev/edict. Этот метод вызывается напрямую HandleAnimEvent после ещё одного RandomLong(0,1), а не безусловно при любом событии.

## 0x10039f70 — CFacelessV_CheckRangeAttack1False

Всегда запрещает первый дальний тип атаки собственным predicate.

Ровно XOR EAX,EAX; RET8. Thiscall с двумя игнорируемыми DWORD (обычные dot/distance по slot contract), полный EAX0. Нет чтения this, FP сравнения или side effects. Сигнатура void(void) в Ghidra не отражает RET8.

## 0x10039f80 — CFacelessV_CheckRangeAttack2False

Всегда запрещает второй дальний тип атаки собственным predicate.

Та же отдельная реализация XOR EAX,EAX; RET8, два игнорируемых аргумента. Это отдельное тело, не alias первого. Полный EAX0; никакого обновления cooldown.

## 0x10039f90 — CFacelessV_Classify

Возвращает нестандартный classification override, если он задан, иначе native class7.

Thiscall(),RET. Единственный DWORD M+350 читается в ECX; EAX=7; TEST/CMOVNE выбирает любой nonzero DWORD override, включая отрицательные значения. Нет нормализации или внешних calls. Class7 не превращается здесь в team/friendlyfire predicate.

## 0x10039fb0 — CFacelessV_HandleAnimEvent

Обрабатывает три ближних удара с разными направлениями толчка, звуком попадания либо промаха и необязательным голосом атаки.

Thiscall(eventPointer),RET4. Читает event DWORD без NULL guard. События1/2/3 обрабатываются локально; все остальные передают исходный pointer в100bf310(M,event), затем немедленно возвращаются. Нет проверки иных полей event.

Каждый local event вызывает прямой10087950(M,55.0f,CVTTSS2SI(skillFloat),4,0,0): ровно пять DWORD, RET20 helper. Для1/2 skill slot102267b4, для3 slot102267b8. CVTTSS2SI truncates toward zero; NaN/overflow при masked invalid даёт integer-indefinite80000000, не saturating conversion. Helper возвращает hit private, а не bool нанесённого урона; см. server-monster-melee-geometry. Неизменный helper может вернуть hit и при неположительном damage.

NULL hit выбирает miss sound. NonNULL всегда выбирает strike sound, даже если его flags не позволяют локальный толчок. При lowBYTE hit.V.flags&28h (FL_CLIENT|FL_MONSTER) локально:

| event | punchangle | velocity update |
|---|---|---|
|1|z=-18, затем x=5|V.velocity -= G.v_right*100|
|2|z=+18, затем x=5|V.velocity += G.v_right*100|
|3|только x=5, z/y сохраняются|V.velocity -= G.v_forward*100|

Для1/2 между записями punch.z и punch.x повторно читается hit.pev; затем ещё раз перед velocity. Basis берётся из текущего G, который мог измениться внутри melee helper. Не делается отдельный MakeVectors. Все component multiply/add/sub — f32; XY сохраняются одним QWORD, затем Z отдельным DWORD. Нет velocity clamp/ground/alive guard. Hit private сохранён только до этих действий; нет lifetime validation.

Strike: RandomLong(-5,5)+100, затем RandomLong(0,2), таблица10212294 fist_strike1/2/3.wav. Miss: тот же pitch, затем RandomLong(0,1), таблица102122a0 fist_miss1/2.wav. После RNG свежий ownV.edict;100fc9f0(edict,1,sample,1.0f,0.8f,0,pitch). Затем ещё RandomLong(0,1); любой полный nonzero вызывает прямой10039f10(M). Никаких health/stamina/player-only gates в caller нет. При sound/RNG callbacks нет rollback.

## 0x1003a210 — CFacelessV_HeadImpactSound

Выбирает один из четырёх звуков удара по голове faster, используемых защищённой головой этого варианта.

Thiscall(),RET; nonvirtual helper вызывается TraceAttack. RandomLong(0,3), unsigned index<=3; отрицательный или слишком большой mock/result выходит без второго RNG и без звука. Таблица четырёх targets1003a2f8 находится ПОСЛЕ body end1003a2f6 и закреплена отдельно. Каждая допустимая ветвь RandomLong(0,10)+95, затем100fc9f0(fresh ownV.edict,3,corresponding faster_headhit1..4.wav,1.0f,0.8f,0,pitch). Нет guards общего pitch, никакой собственной обработки урона.

## 0x1003a310 — CFacelessV_IgnoreConditions

Дополняет общую маску игнорирования условий во время attack/flinch activity и обновляет отдельный deadline.

Thiscall(),RET, полный EAX. Сначала прямой100bf880(M), его result сохраняется в EDX; только ПОСЛЕ callback читается M.activity+214 и clock/deadline. Activity1e: COMISS(deadline=M368,now), JB пропускает OR при deadline<now ИЛИ unordered. При ordered deadline>=now возвращает baseMask|300h. Равенство входит; NaN не входит. Другие activity: только1a/1b при COMISS(now,deadline), strict ordered now>deadline пишут M368=f32(now+2.0f). При равенстве/NaN запись не выполняется. Остальные activity не читают clock и не пишут deadline. Возвращается исходная baseMask без дополнительных bits на flinch-path. Сравнения не заменены epsilon или универсальным greater-equal. Base helper имеет собственный cinematic callback; mutations activity/deadline/time от него учитываются.

## 0x1003a380 — CFacelessV_KilledAndDropValve

При первой смерти учитывает убийство, скрывает bodygroup и пытается создать ключ-клапан; затем уведомляет owner и завершает обычный monster-death переход.

Thiscall(attackerEntvars,gibPolicy),RET8. Если lowBYTE M.memory2ec&80 уже установлен, вызывает прямой1008ac70(M,gibPolicy). В неизменном бинарнике это always0/RET4, поэтому немедленный return, без bodygroup/counters/drop. Сохранённая true-ветвь вызывает10087940(M), отдельный no-op RET0. SDK gib logic не подставляется.

На первом входе сначала1000eb40(M,group0,value1), затем читает attacker.edict20c без NULL attacker guard. NULL edict→engine PEntityOfEntOffset(0), cell1022305c; NULL результат/private пропускает reward. NonNULL private Q.virtuald0 полный EAX!=0 разрешает INC Q670 при M200&04000000h, иначе INC Q674. DWORD wrap, имена counters не выводятся из соседства. Затем100befc0(M,current own classname+freshS,Q); первый arg helper не использует по старому контракту, reward зависит от его собственных survival gates. Эти callbacks выполняются ДО dead latch, поэтому повторный reentrant Killed здесь не блокируется.

Если свежий V.iuser1+248==0:1000e7c0(M,1,&localOrigin,&localAngles) через GetAttachment. Локальные outputs заранее не обнулены; их координаты полагаются на engine contract. Затем cdecl100179f0("item_key",literal("inventoryitems/valve.txt")-freshS,&localOrigin,&globalVector10222f34,currentOwnEdict,0), шесть DWORD. Не подставлять в качестве angles attachmentAngles: используется именно globalVector. На successful returned private K заново вычисляет literal−freshS→freshKV.message1d8; KV.angles.x=0; повторно KV.angles.z=0; y не меняется. Затем10119320(&freshOwnV.angles) устанавливает basis. FreshG и ownV дают для каждой оси KV.velocity=f32(f32(f32(G.forward*50)+ownVelocity)+f32(G.up*10)), порядок как SSE. Destination KV перечитывается непосредственно перед XY/Z stores. Даже при CreateNULL свежий M.V.iuser1=1; failed drop больше не повторяется обычным следующим Killed. Ненулевой исходный iuser1 пропускает всю попытку без нормализации значения.

После drop (либо skip) M.memory|=80h; cached currentV.edict используется для100fc9f0(channel1,"common/null.wav",1.0,.8,0,100). После sound свежий ownV, M.conditions180|=100h, M.idealState228=8. Raw owner19c либо engine offset0→private; при nonNULL вызывает owner.virtual54(fresh ownV), без IsPlayer/serial/alive gate. Затем снова прямой ShouldGib1008ac70; его constantfalse ведёт дальше, true stub path статически недостижим.

Если freshV.flags lowBYTE&20h: заранее загружает M.vptr, M.Touch7c=0, virtual144(M) BecomeDead, затем freshV. COMISS(-99.0,health), JBE пропускает запись при health>=-99 и unordered; только ordered health<-99 пишет+0.0. В конце M.idealState228=8 ещё раз. Owner callback не обнуляет owner здесь. Нет общей очистки Think, immediate free или undo уже выданного предмета. Возвращаемый EAX не определяется как bool успеха смерти/выдачи.

## 0x1003a620 — CFacelessV_PainSound

С вероятностным gate воспроизводит один из двух звуков боли faceless.

Thiscall(),RET. Сначала RandomLong(0,9)+95 независимо от будущего gate; затем RandomLong(0,5). Signed result>=2 сразу выходит, сохранив уже израсходованный RNG. При result<2 (включая anomalous negative) RandomLong(0,1) индексирует1021228c и вызывает100fc9f0(freshV.edict,2,faceless_pain1/2.wav,1.0,.8,0,pitch). Реальные вероятности определяются внешним RNG, здесь нет timer/debounce.

## 0x1003a690 — CFacelessV_Precache

Предзагружает текущую либо стандартную модель twisterv и полный набор используемых звуков.

Thiscall(),RET. M.V.modelb8 nonzero→freshS+string_t, иначе101ae82c="models/twisterv.mdl";10116990(model). Затем строго пять циклов10116a30: strike3, miss2, attack2, alert3, pain2; таблицы читаются при каждой итерации. Следом четыре отдельные faster_headhit1..4.wav. Итого16 sound requests, model request1. Последние четыре cdecl arguments снимаются вместе16bytes; нет ошибок/rollback по возвратам helpers. Item_key/valve.txt в этом методе отдельно не precached. После выбора model объект больше не читается. Полная загрузка ресурсов и engine effects остаются внешней зависимостью.

## 0x1003a790 — CFacelessV_SetYawSpeed

Берёт yaw-speed из cvar, отбрасывает дробную часть и записывает результат как float.

Thiscall(),RET. CVarGetFloat("cof_monsterhumanyawspeed")→ST0→FSTP float32 local→CVTTSS2SI signed32→CVTDQ2PS float32→freshV.yaw_speed+b0. Именно двукратная конверсия, не прямая запись cvar. При masked invalid NaN/Inf/out-of-range даёт80000000, затем float-2147483648; finite fractional truncation toward zero. Нет ограничения знака/диапазона. Pev перечитывается после cvar callback; не возвращает conversion как bool.

## 0x1003a7d0 — CFacelessV_Spawn

Создаёт humanoid collision hull и исходное состояние варианта twisterv с health из skill-поля только при нулевом map health.

Thiscall(),plainRET; native dynamic stack realignment восстанавливает EBX/EBP/ESI и исходный caller stack. Сначала fresh virtual30(M) Precache. После callback свежий model string_t выбирает SetModel10222f50(current edict,customS+model или models/twisterv.mdl). Затем CVarGetFloat("cof_monsterhumanscale")→FSTP32→CVTTSS2SI int a. Bounds: mins=(float(NEG32(a)),float(NEG32(a)),+0), maxs=(float(a),float(a),72.0). NEG32 INT_MIN остаётся INT_MIN, поэтому invalid conversion не даёт симметричный положительный max. Отрицательный scale не исправляется; int→float через CVTDQ2PS.1011a030(currentV,&mins,&maxs), cdecl3args; cleanup16 также удаляет оставшийся cvar argument.

После bounds freshV.solid10c=3, rereadV.movetype108=4, M.bloodColor31c=f7. Fresh health UCOMISS +0/LAHF/TEST44: только ordered ±0 заменяется raw DWORD float skill102267b0. NaN, Inf, отрицательный и nonzero map health сохраняются. После zero replacement V перечитывается. View_ofs178=(0,0,28), M.fieldOfView208=.5f, M.monsterState224=0, M.capabilities304=340h. Загружает freshvptr перед этими последними тремя stores, затем virtual13c(M) MonsterInit. После callback ничего не перезаписывает. Нет собственной записи max_health, classificationoverride, flinchdeadline368, iuser1 или schedule table. Default zero-init/factory и inherited initializer — отдельные источники их состояния.

## 0x1003a920 — CFacelessV_TakeDamage

Для damageBits, точно равных2, добавляет импульс от центра inflictor и уменьшает передаваемый базовому монстру урон до30%; остальные значения передаются без такого преобразования.

Thiscall(inflictorV,attackerV,floatdamage,DWORDbits),RET16; полный EAX результата прямого1008bc50 сохраняется, несмотря на void Ghidra. Special branch только CMPbits,2 equality, не bits&2. Дляbits3/82 импульса caller нет и effectiveDamage raw inputfloat. Нет entry health/takedamage/immunity guard; они могут находиться ниже.

При exact2 разыменовывает inflictor без NULL guard: delta.axis=f32(ownOrigin.axis-f32(f32(I.absmax.axis+I.absmin.axis)*.5f)). sq=f32(f32(dy*dy)+f32(dx*dx)), затем f32(sq+f32(dz*dz)); расширение до double. UCOMISD(0,sq), только ordered sq<0→1016be90 libm fallback, иначе SQRTSD (включая NaN); length сужается в float32. Только ordered length==±0 даёт(+0,+0,1). Иначе reciprocal=f32(1/length), direction components=f32(delta*reciprocal), включая unordered/Inf. Нет epsilon/finite/safe-normalize guard. Отдельный libm fallback не объявляется полностью восстановленным этим caller.

Прямой10087da0(M,ORIGINALdamage)→ST0→FSTPfloat32 force. Direction сохранён в locals до callback. После него freshownV; velocity.axis=f32(f32(direction.axis*force)+currentVelocity.axis). XY QWORD затем Z DWORD. EffectiveDamage=f32(double(originalDamage)*double0.3), raw constant101a1378; inputstack damage сам caller не изменяет; для умножения1003aa85 перечитывает [EBP+10] ПОСЛЕ DamageForce, а не использует snapshot до helper. Force вычисляется до уменьшения damage и имеет собственные volume/cap правила.

EffectiveDamage сохраняется локально ДО freshvirtualbc(M) IsAlive. Full EAX!=0 и свежий BYTE M1fc==0 разрешают freshvirtual238(M) PainSound. После sound fresh stack attacker/inflictor/bits передаются с сохранённым effectiveDamage в1008bc50(M,...). Результат base возвращается без bool-нормализации. Нет rollback уже добавленного velocity при rejected base damage, callbacks могут менять объект/его pev, base заново выполняет свою политику. Direct helper/callback lifetime revalidation отсутствует.

## 0x1003ab10 — CFacelessV_TraceAttack

Удар по hitgroup1 создаёт sparks и звук головы, но передаёт базовому TraceAttack нулевой урон; остальные hitgroup сохраняют урон.

Thiscall(attackerEntvars,floatdamage,Vector direction BY VALUE,TraceResult*,bits), **семь DWORD/RET28**, не pointer-to-vector ABI. Trace pointer исходно сохраняется в ESI. Без NULL guard читает trace.hitgroup+34; при точном1 записываетfloat+0 во входной stack slot tracePointer, после чего1011a290(&trace.endpos+14) (уже REVIEW Sparks temp-entity sender, НЕ ricochet), затем прямой1003a210(M). Оригинальный tracePointer остаётся в ESI. После sparks/headsound1003ab72 перечитывает scratch[EBP+1c] для effectiveDamage: adversarial callback mutation этого бывшего trace slot меняет damage, но не cached trace pointer. При остальных group raw floatdamage копируется в тот же stack scratchslot.

После callbacks заново читает incoming attacker/direction threeDWORD/bits; trace argument использует cached ESI, даже если callback менял исходный caller tracePointer slot (этот слот уже scratch). Заново собирает семь DWORD для1008c4d0(M,attacker,effectiveDamage,dirX,dirY,dirZ,cachedTrace,bits), затем RET28. Base TraceAttack выполняется и при нулевом damage: это не early return/no effects и не отмена любых downstream hitgroup/blood rules. Нет отдельного alive/armor/type/bitmask guard; sparks/headsound происходят до base.

## 0x1003ab90 — monster_facelessv_ExportFactoryThunk

Экспорт monster_facelessv передаёт исходный кадр вызова фабрике CFacelessV хвостовым переходом.

Full range[1003ab90,1003ab95),5bytes1instruction: JMP10039e50. PE export directory independently identifies name monster_facelessv,ordinal686,entry1003ab90. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.

## 0x1003ca00 — CFaster_GetOrCreatePrivateData

Получает существующие private data либо выделяет объект CFaster размером0x36c и связывает его с entvars; исходные небезопасные ветви сохранены в описании.

Full range[1003ca00,1003ca5c),92bytes35instructions. cdecl(entvars* P), plain RET/fullEAX, preservesESI/EBP. P cached inESI; NULLP calls engineCreateEntity through10222f9c at1003ca0e. NonNULLedict givesP=edict+80. It readsP.edict+20c; existing nonNULLedict.privateData+7c returns unchanged with no type/vptr check and no new initialization. Caller argument slot is reused for temporaryP/allocation; this is not a second output argument.

Otherwise calls PvAllocEntPrivateData through10223044 at1003ca38 with(edict,36c),cdeclcleanup8. On success writes onlyvptr101aee08 at1003ca48 and object+4=P at1003ca4e. No constructor/zeroing/Spawn/MonsterInit/model/sound/deadline initialization is performed in this body. Objectfields36c do not imply their persistence or initial values.

Original failure paths are unsafe: failedCreateEntity still reaches[P+20c] at1003ca21; NULLedict is forwarded toallocator. AllocationNULL setsEAX0 at1003ca54, then still writes[EAX+4]=ESI at1003ca56. ExistingprivateData jumps past this write and returns directly. Ghidra void signature and iRam00000004 pseudocode cannot be used as evidence for safeNULL-return behavior.

## 0x1003ca60 — CFaster::AlertSound

Запрашивает один из двух alert-звуков с изменяемым pitch.

[1003ca60,1003cab2), thiscall без аргументов, RET. RandomLong102230b0(0,9), pitch=low32(result+95); затем отдельный RandomLong(0,1) выбирает указатель102122ac[index]. EmitSound100fc9f0 получает (fresh V.edict,2,name,1.0f,0.8f,0,pitch). Второй RNG имеет ровно два аргумента: четыре уже лежащих ниже слова предназначены EmitSound, а не RandomLong. Первый callback может менять pev; pev читается только после второго RNG. Индекс не ограничивается дополнительно; диапазон — контракт RNG, а не local guard.

## 0x1003cac0 — CFaster::AttackSound

Запрашивает faster/faster_attack.wav с pitch из RandomLong(-5,5)+100.

[1003cac0,1003cb12), thiscall/no args, RET. Второй, сохраняемый в оригинале вызов RandomLong(0,0) индексирует одноэлементную таблицу102122a8. После него fresh V.edict, EmitSound(channel2,volume1,attenuation0.8,flags0,pitch). Этот RNG нельзя удалять как «бесполезный» при сохранении порядка случайных выборок. Отдельных проверок результата sound helper нет.

## 0x1003cb20 — CFaster::CheckRangeAttack1False

Всегда запрещает первую дальнюю атаку.

[1003cb20,1003cb25): XOR EAX,EAX; **RET8**, то есть два аргумента dot/distance по ABI, хотя saved C показывает void parameter list. ECX/аргументы не читаются. Полное EAX=0.

## 0x1003cb30 — CFaster::CheckRangeAttack2False

Всегда запрещает вторую дальнюю атаку.

[1003cb30,1003cb35): XOR EAX,EAX; **RET8**, две неиспользуемые DWORD ячейки. Это отдельное тело/slot, не повторный зачёт предыдущего entry.

## 0x1003cb40 — CFaster::Classify

Возвращает ненулевой raw override m_iClass, иначе значение7.

[1003cb40,1003cb51), thiscall/no args, RET. Читает DWORD M350 в ECX; EAX=7, CMOVNE заменяет EAX на raw поле при любом ненулевом значении, включая отрицательные/неизвестные enum. Никакой нормализации или проверки диапазона нет.

## 0x1003cb60 — CFaster::DeathSound

Запрашивает faster/faster_death.wav с pitch RandomLong(0,9)+95.

[1003cb60,1003cbb2), thiscall/no args, RET. Второй RandomLong(0,0) индексирует102122b4; затем EmitSound(fresh V.edict,channel2,name,1,0.8,0,pitch). Порядок и staged arguments такой же, как AlertSound; ресурсы и изменения общего sound helper не подменяются прямым engine вызовом.

## 0x1003cbc0 — CFaster::HandleAnimationEvent

Обрабатывает три ближних удара, импульс и ударные звуки; остальные event ID передаёт базовому обработчику.

[1003cbc0,1003ce55), thiscall(M,event*), RET4. Читает event.ID один раз; NULL не проверяет. IDs1/2 вызывают10087950(M,55.0f,CVTTSS2SI(float10226810),4,0,0), ID3 использует10226814. Helper имеет **пять** DWORD stack arguments и RET20, возвращает hit private, а не boolean нанесённого damage. Числа damage обрезаются CVTTSS2SI; при masked invalid NaN/overflow дают INT_MIN. Положительность/конечность здесь не проверяется. Прочие IDs вызывают base100bf310(M,event) и сразу завершают метод без собственного RNG/sound.

Ненулевой hit T: если low byte T.pev.flags(+1a8)&28h, изменяет punchangle и velocity. Event1: punch.z(+70)=-18, punch.x(+68)=5, velocity -=100*G.v_right(+40/44/48). Event2: punch.z=+18, punch.x=5, velocity +=100*v_right. Event3: только punch.x=5 и velocity -=100*G.v_forward(+28/2c/30); прежний punch.z сохраняется. Между отдельными punch writes pev перечитывается; до velocity загружаются свежие G и T.pev. Каждый MULSS и ADDSS/SUBSS округляет float32, XY сохраняются MOVQ, Z отдельным store. Этот код не вычисляет basis сам: использует globals после trace/damage helper и его callbacks. Не следует заменить G на заново вычисленные angles.

При hit вызывает T.virtual+50 Classify. Если первый ответ0 — wall sound. Иначе вызывает Classify **второй раз**; только второй ответ1 выбирает wall sound, остальные — flesh sound. Даже второй ответ0 после первого ненулевого попадает в flesh ветку. Flesh: pitch=RandomLong(-5,5)+100, index=RandomLong(0,3), table102122bc four faster_hit1..4. Wall: pitch=RandomLong(-5,5)+60, index=RandomLong(0,1), table102122d0 switchblade_hitwall1/2. Hit==NULL: pitch=RandomLong(-5,5)+100, index=RandomLong(0,0), table102122cc faster_miss. Gate flags28h влияет только на punch/velocity, не на последующую Classify/sound ветку.

Все три sound ветви сходятся в EmitSound(fresh M.pev.edict,channel1,name,1,0.8,0,pitch). Затем RandomLong(0,1), и **любой ненулевой** ответ вызывает own AttackSound1003cac0. Hit/miss не влияет на этот последний gate. После emit argument cleanup объединена с двумя RNG arguments (24h). Индексы таблиц, object lifetime, engine collision и успешность урона дополнительно не проверяются.

## 0x1003ce60 — CFaster::HeadHitSound

Выбирает один из четырёх headhit-звуков и отправляет его по channel3.

[1003ce60,1003cf46), thiscall/no args, RET. RandomLong(0,3), unsigned index>3 выходит без второго RNG/sound; отрицательные DWORD также исключены. Jump table1003cf48 содержит ce80/ceaf/cedb/cf07. Cases0..3 каждый вызывают RandomLong(0,10), прибавляют95 и выбирают literal faster/faster_headhit1..4.wav. Затем fresh V.edict, EmitSound(channel3,volume1,atten0.8,flags0,pitch). Математические вероятности/распределение RNG этим телом не доказываются.

## 0x1003cf60 — CFaster::IgnoreConditions

Расширяет возвращённую базовую маску игнорирования условий битами300h.

[1003cf60,1003cf6b), thiscall/no args, RET. Прямой вызов уже REVIEW100bf880(M), затем полный EAX |=300h. Это **не ObjectCaps**. Base вычисляет hunger/cinematic ignore mask; его callback и EAX сохраняются по существующему контракту. Здесь нет локальных writes или boolean reduction.

## 0x1003cf90 — CFaster::Killed

На первом входе учитывает убийство, фиксирует memory/condition/death state и уведомляет owner; повторный вход пропускает эти эффекты. Отдельная gib-ветвь в данном бинарнике блокируется helper, который всегда возвращает0.

[1003cf90,1003d0f2), thiscall(M,attacker entvars*,gibPolicy), RET8. Проверяет BYTE M2ec&80h. При уже установленном бите вызывает1008ac70(M,gibPolicy); его полный native XOR EAX,EAX;RET4 означает0 при любых параметрах. В теле есть conditional вызов10087940(M) при nonzero, но original1008ac70 до него не допускает; сам10087940 имеет RET0/no-op. Эти support entries не получают новый REVIEW.

Первый вход: attacker pointer не проверен на NULL. Берёт attacker.edict(+20c), приNULL вызывает PEntityOfEntOffset1022305c(0); nonNULL edict→private+7c, затем при private!=NULL virtual+d0. Ненулевой ответ: свежий DWORD M200&04000000h выбирает increment killer+670, иначе killer+674. INC с DWORD wrap. Затем100befc0(M,S+fresh own classname,killer), RET8; его первый argument в existing helper фактически не используется. Award helper сам проверяет survival globals. Memory80 ещё не выставлен во время IsPlayer/award, поэтому они не защищены от повторного входа этим битом.

Затем M2ec |=80h, EmitSound(own edict,1,`common/null.wav`,1,0.8,0,100); после sound fresh V, M180|=100h и M228=8. Из этого V берёт owner edict(+19c); приNULL опять PEntityOfEntOffset(0); valid private получает virtual+54(fresh M.pev), callee RET4. Это уведомление owner, не произвольный target dispatch.

После owner callback1008ac70(M,gibPolicy); для оригинального helper0. Fresh V.flags lowbyte&20h: очищает M7c Touch **до** virtual+144 и после него перечитывает V. Далее COMISS(-99,health): только ordered health<-99 пишет health=0; -99, большие значения и unordered NaN сохраняются при продолжающемся FP execution. В конце M228=8 ещё раз. При повторном входе и original false-gib эта late health/state ветвь не выполняется. Нет собственного вызова KillMonster1003cf70, DeathSound или base Killed в этом теле. Общий helper1003cf70 отдельно вызывает removal10119900(M) и не равен данному Killed.

## 0x1003d100 — CFaster::PainSound

Иногда запрашивает faster/faster_pain.wav, сохраняя исходный порядок RNG.

[1003d100,1003d163), thiscall/no args, RET. Сначала RandomLong(0,9)+95 вычисляет pitch **даже если звук будет пропущен**. Затем RandomLong(0,5), signed result>=2 завершает метод. Иначе RandomLong(0,0) индексирует102122b8 и EmitSound(fresh V.edict,2,name,1,0.8,0,pitch). Signed negative искусственный ответ проходит gate; дополнительного ограничения нет. При корректном диапазоне звучат0/1, но равномерность генератора не доказана.

## 0x1003d170 — CFaster::Precache

Запрашивает модель и полный набор Faster-звуков, включая повторную загрузку death-звука.

[1003d170,1003d27c), thiscall/no args, RET. Ненулевой V.model(+b8) выбирает S+handle, нулевой — literal `models/faster.mdl`101af04c. Вызов10116990, затем независимо от результата21 вызов10116a30: hit1..4; miss; attack; death; alert1/2; death **второй раз**; pain; switchblade_hitwall1/2; headhit1..4; special; step; suicide; metalfall. Точная последовательность: 4+3+2+2+2+8 = **21** sound calls. Массива loops используют текущие pointers при каждой итерации, не snapshot всего набора; таблицы/strings pinned в JSON.

10116990 проверяет внешний файл; failure не вызывает fallback, не прекращает sound precache. 10116a30 — существующий tail engine PrecacheSound. Индексы/ошибки нигде не сохраняются и не проверяются. Пользовательские sounds/model resource contents и реальный playback не установлены этими запросами.

## 0x1003d280 — CFaster::SetYawSpeed

Читает cof_monsterhumanyawspeed, обрезает значение до signed integer и записывает его обратно как float yaw_speed.

[1003d280,1003d2b4), thiscall/no args, RET. Engine CVarGetFloat1022302c(`cof_monsterhumanyawspeed`101aaf1c)→ST0→FSTP float32→CVTTSS2SI→CVTDQ2PS→fresh V.yaw_speed(+b0). Это не прямая запись исходного float. Отрицательные значения сохраняются после truncation; при masked invalid NaN/overflow становятся INT_MIN, затем float(-2147483648). Ни clamp, ни fallback, ни проверки режима движения нет.

## 0x1003d2c0 — CFaster::Spawn

Задаёт модель, размеры по cvar, начальные monster-поля и запускает виртуальную MonsterInit.

[1003d2c0,1003d40b), thiscall/no args, RET; native сохраняет EBX и выравнивает stack16. Сначала virtual+30 Precache; после callback fresh V.model выбирает custom S+handle либо faster.mdl, затем SetModel10222f50(current edict,name). CVarGetFloat(`cof_monsterhumanscale`101aaf80), ST0 округляется float32 и CVTTSS2SI даёт k. Bounds via1011a030(fresh V,mins,maxs): min=(float32(NEG32(k)),same,0), max=(float32(k),same,72). Для INT_MIN NEG32 сохраняет INT_MIN, а не положительное2147483648; проверок finite/sign нет. Scale здесь half-width, не uniform model scale.

После bounds fresh V.solid10c=3, отдельный fresh V.movetype108=4, M31c=247. Только ordered health164==±0 заменяется runtime float1022680c; NaN/ненулевые значения сохраняются. После замены перечитывает V. View_ofs178=(0,0,28), M208=.5, M224=0, M304=340h. Последним fresh virtual+13c(M) MonsterInit; его effects могут изменить эти значения. Нет оснований объявлять их окончательным runtime состоянием. Возвращаемый EAX MonsterInit не является отдельным подтверждённым spawn-success контрактом.

## 0x1003d410 — CFaster::TakeDamage

Для ровно damageBits==2 добавляет направленный импульс и уменьшает передаваемый damage до30%; затем выполняет death-wait callback gate и передаёт обработку базовому monster damage.

[1003d410,1003d5fb), thiscall(M,inflictor V*,attacker V*,damage float,bits), RET16; полный EAX base1008bc50 сохраняется, несмотря на void в C. Условие — **равенство2**, не bits&2. В этой ветке inflictor не проверяется наNULL. Delta = own origin - float32((inflictor.absmax+absmin)*0.5) по каждой оси. Длина: float32(y²+x²+z²) в таком порядке→double sqrt→float32. Ordered negative sum использует CRT1016be90, иначе SQRTSD (включая unordered NaN); полное CRT здесь не восстановлено. Ordered zero length даёт направление(0,0,1), всё остальное, в том числе NaN, проходит reciprocal/MULSS.

10087da0(M,исходный damage) возвращает ST0 force; stored float32, fresh V.velocity +=direction*force в MULSS/ADDSS. Direction сохранён до callback, V читается после. Исходный damage перечитывается из caller stack после force и умножается **в double на literal0.3**101a1378, затем округляется float32. Не заменять на float32 MULSS0.3. Для остальных bits damage просто загружается без этого импульса/scaling.

Вычисленный damage сохраняется локально перед M.virtual+bc IsAlive. При nonzero и свежем BYTE M1fc==0 вызывает fresh virtual+238. Затем читает исходные inflictor/attacker/bits из caller stack заново и делегирует1008bc50(M,inflictor,attacker,локально сохранённый damage,bits). Callback может изменить аргументы и waiting byte; calculated damage не пересчитывается после IsAlive. Базовый damage имеет свои masks, extra impulse, HP/death/schedule ветви — это существующая зависимость, не заменяется этим кратким derived wrapper. Последовательность может содержать дополнительные base callbacks, не только перечисленные здесь.

## 0x1003d600 — CFaster::TraceAttack

Для hitgroup1/8 запрашивает sparks и headhit-звук, подавляет исходный damage и затем всегда вызывает базовый TraceAttack; headgroup1 проходит этот эффект дважды.

[1003d600,1003d688), thiscall(M,first V*,damage,direction Vector12,trace*,bits), **RET28**. Trace pointer сохраняется в ESI, hitgroup DWORD trace+34 читается один раз. Hitgroup1: UTIL_Sparks1011a290(trace+14), HeadHitSound1003ce60(M), затем без нового hitgroup test fallthrough в общий1/8 блок. Этот блок записывает +0 float в caller damage slot[EBP+c] **перед** вторым/единственным Sparks, затем вызывает HeadHitSound. Hitgroup8 пропускает первый блок. Остальные группы собственные effects/damage rewrite пропускают.

Таким образом1 вызывает два sparks и два независимых sound-selection RNG,8 — один; mutation hitgroup первым callback не отменяет fallthrough. Pointer trace сохранён, но компоненты endPos читаются существующим sparks helper по живому указателю между его engine calls. После effects base1008c4d0(M,first,текущий caller damage,текущие три direction DWORD,сохранённый trace,bits), RET28. Damage читается заново после sparks/sound, поэтому callback с доступом к caller slot теоретически может изменить уже записанный0; локальной защиты нет. Последующие base bleed/hitgroup scaling/gore/AddMultiDamage остаются активны даже при0. Нельзя описывать это как полный early-return иммунитет.

## 0x1003d690 — monster_faster_ExportFactoryThunk

Экспорт monster_faster передаёт исходный кадр вызова фабрике CFaster хвостовым переходом.

Full range[1003d690,1003d695),5bytes1instruction: JMP1003ca00. PE export directory independently identifies name monster_faster,ordinal687,entry1003d690. Displacement decoded from original five bytes; no CALL/prologue/ownRET, argument transformation or extra initialization. Factory cdecl/fullEAX and unsafefailure behavior carry through. Expanded saved C repeats factory pseudocode; it is not another native allocation body.
