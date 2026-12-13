# PASS278 — CFlier: звук и вспомогательные расчёты полёта

Полностью прочитаны пять canonical C и пять оригинальных native тел: 867 байт, 242 инструкции. Исходный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Анализ статический, DLL не исполнялась. Предлагаемые имена описывают доказанное поведение, а не восстановленные debug symbols. `M` — private object, `V=[M+4]`, `G=[10223188]`; смещения — hexadecimal. Все числа в формулах — decimal. `f32` обозначает округление отдельной SSE операции до float32; результат x87 отдельно отмечен.

Существующий lifecycle contract, native RTTI и полный ограниченный массив из 145 virtual slots по 101afb7c подтверждают класс **CFlier**, экспортируемый как `monster_nerd`. Ни один из пяти адресов не присутствует в этой vtable: это direct helpers. Названия ресурсов `flygare` и `faster` не меняют принадлежность класса. Factory, экспорт, вызывающие методы, MakeVectors/LookupSequence и общая sound wrapper уже REVIEW; они используются как зависимости и повторно не засчитываются. Capture содержит точные C SHA, byte SHA, все инструкции, таблицы и шесть direct CALL sites в полных известных consumers.

## 0x10040460 — CFlier_AttackSound

Выбирает один из двух звуков атаки и передаёт свежий edict в общую звуковую обёртку. Это полный thiscall без stack arguments, plain RET, с сохранением ESI; собственного bool результата нет.

Сначала engine RandomLong через [102230b0] получает ровно `(95,105)`. Полный EAX сохраняется как pitch без добавления 95. Подготовка trailing sound arguments на стеке предшествует второму RandomLong, которому передаются **только `(0,1)`**. Аргументы громкости и pitch, ошибочно слитые декомпилятором с RNG, не являются его входами.

Полный результат второго RNG индексирует mutable DWORD table 102122f4: исходно `flygare/flygare_attack1.wav` и `flygare/flygare_attack2.wav`. Проверки индекса нет. После второго callback перечитываются V и V.edict20c. Вызов cdecl 100fc9f0 имеет семь аргументов `(edict,2,sample,1.0f,0.8f,0,pitch)`, затем cleanup1c. Условий health, cooldown или единственного проигрывания здесь нет. EAX после wrapper не нормализуется; реально слышимая громкость зависит от уже разобранной общей wrapper/engine policy.

Доказанный caller: HandleAnimationEvent10040a40, CALL10040b49 в событии 2, после расчёта шумового направления и до создания spit. Caller не превращает этот helper в virtual override.

## 0x100407d0 — CFlier_CalculateFlightSpeedDelta

Вычисляет ограниченное изменение скорости из свежего M.f0 и направления. Thiscall имеет три stack DWORD `(ignoredSpeed,desiredSpeed,direction*)`, RET0c и float результат в ST0. Первый аргумент вообще не читается; saved C теряет часть ABI.

Сначала `d=f32(desiredSpeed−M.f0)` через SUBSS; d записывается поверх второго caller argument. Если d строго положителен, читается direction.z: при z<0 **или unordered/NaN** коэффициент 60, иначе 100. Затем `cap=f32(f32(z*k)+100)`. Cap записывается поверх третьего аргумента, заменяя direction pointer. Возвращается d только при ordered cap>d; иначе cap, включая равенство и NaN cap. Обе ветви FLD читают уже округлённый float32 из caller slots.

Если d не положителен, второй COMISS(0,d)/JBE возвращает **FLDZ, положительный ноль**, когда d равен ±0 либо NaN. Direction при этом не разыменовывается и его stack slot не перезаписывается. Только ordered d<0 доходит до `cap=f32(f32(z*50)−150)`, также записываемого вместо указателя. При d<=cap или unordered cap возвращается cap; иначе d. Это не симметричный clamp, не умножение на frameTime и не гарантия положительной итоговой скорости. NULL direction не защищён в ветвях, где требуется z.

EAX не является результатом, внешних вызовов нет. Доказанный consumer100411a0 вызывает helper по100416f3: передаёт старое значение скорости первым аргументом, но callee всё равно вычитает непосредственно M.f0. Сам caller прибавляет ST0 к ранее сохранённой скорости и округляет итог отдельным FSTP32; эти действия не находятся внутри данного helper.

## 0x10040870 — CFlier_CalculateDesiredFlightSpeed

Возвращает целевую скорость по расстоянию и вертикальной компоненте направления. Два stack аргумента `(distance,direction*)`, RET8, результат ST0; ECX не читается. Из одного тела нельзя различить исходное объявление static/stdcall и thiscall с неиспользуемым this.

Сравнение COMISS(128,distance)/JBE выбирает короткую ветвь только для ordered distance<128: FLD float32 100 и возврат без чтения direction. Равенство 128, большие значения, +Inf и NaN distance выбирают дальнюю ветвь. Там z=direction.z переписывает первый caller argument и загружается FLD. Для z<0 либо NaN выбирается коэффициент 600, для остальных z — 100. Результат — **x87 `400−z*k`**, через FMUL DWORD и FSUBR DWORD. Финального FSTP32 внутри helper нет; нельзя заменить его SSE формулой с обязательным промежуточным округлением.

При z=±0 получается 400, при большом положительном z возможна отрицательная скорость; clamping и finite checks отсутствуют. NaN distance сам по себе не становится результатом: он только направляет выполнение к чтению z. NaN z даёт NaN результат. Pointer не проверяется. Доказанный consumer100411a0 вызывает helper по100416d8, затем уже у себя округляет ST0 до float32 для передачи следующему helper100407d0.

## 0x10040f50 — CFlier_LookupFlightDirectionSequence

Выбирает имя анимационной последовательности по проекциям собственного вектора движения на текущие basis vectors и возвращает полный индекс LookupSequence через EAX. Thiscall без stack arguments, plain RET, сохранение ESI. Saved C ошибочно представляет return как void.

Сначала cdecl10119240 получает `&V.angles50`. Его существующий контракт копирует angles, инвертирует только sign bit pitch и вызывает engine MakeVectors. После этого callback заново читаются G и собственный вектор `(M.3ac,M.3b0,M.3b4)`. Это не V.velocity. В G forward расположен28..30, **up34..3c, right40..48**. Для каждого dot произведения округляются MULSS отдельно, затем порядок сложения точно `f32(f32(y*basis.y+x*basis.x)+z*basis.z)`. Нельзя переставлять слагаемые или подменять FMA. Модуль получается битовой маской7fffffff из101a1f80.

Forward выбирается только когда |F| строго ordered больше и |R|, и |U|. Тогда F>0 даёт `forward`, иначе `backward`. Если forward не выбран, right выбирается только при ordered |R|>|U|; R>0 даёт `right`, иначе `left`. Все равенства и unordered сравнения идут по JBE дальше: равные F/R при меньшем U выбирают right, равные R/U доходят до вертикального пути. На вертикальном пути U>0 даёт `up`; иначе перечитывается V.deadflag174: ненулевое значение выбирает **`fall`**, ноль — **`down`**. Нулевой вектор поэтому не означает idle. NaN не нормализуется; точный маршрут определяется последовательностью ordered сравнений.

Каждая ветвь вызывает thiscall1000e9b0(M,literal) с RET4 у callee. Полный EAX, в том числе0,−1 либо иной индекс, возвращается без изменения. Тело само не устанавливает sequence/frame/activity, не нормализует направление и не перемещает entity. Известные direct calls:1004173a внутри MoveExecute10041710 и10041c43 внутри SetActivity10041c20; именно внешние consumers интерпретируют индекс и изменяют анимацию.

## 0x100410a0 — CFlier_PlayHitgroup8ImpactSound

Выбирает один из четырёх звуков удара и запрашивает его воспроизведение на канале3. Thiscall без stack arguments, plain RET, сохраняет ESI. Связь с hitgroup8 подтверждена caller, а не угадана по названию WAV.

Первый engine RandomLong получает `(0,3)`. Native unsigned CMP EAX,3 / JA пропускает весь sound path для любого результата вне0..3, включая отрицательные signed значения. Таблица из четырёх DWORD по10041188 ведёт на100410c0/100410ef/1004111b/10041147. Она расположена после тела и отдельно pinned как данные.

Каждая ветвь запрашивает второй RandomLong `(0,10)`, прибавляет95 modulo2^32 и использует соответственно `faster/faster_headhit1.wav` .. `faster/faster_headhit4.wav`. После RNG заново читается V.edict20c. Семь аргументов 100fc9f0: `(edict,3,literal,1.0f,0.8f,0,pitch)`, cleanup1c. Нет cooldown, записи damage/state, защиты NULL и проверки результата sound wrapper. EAX не превращается в bool: ранняя ветвь оставляет значение первого RNG, обычная — результат внешнего вызова.

Доказанный caller TraceAttack100424c0 при trace.hitgroup==8 сначала вызывает spark helper1011a290, затем CALL100424e6 на этот sound helper и продолжает существующий damage path. Название `headhit` само по себе не доказывает анатомическое назначение hitgroup8. Реальное воспроизведение, uniform RNG и наличие ресурсов не проверялись.

# Границы доказательства

Пять полных native тел покрыты статическим аудитом. Оригинальные consumer/helper contracts используются без нового REVIEW кредита. Подробные таблицы и C/native SHA находятся в audit-nerd.json; capture читает исходный PE и не исполняет его. Восстановление компилируемых исходников, runtime parity, анимационный asset mapping, engine RNG/MakeVectors и звук остаются отдельными проверками.

# Инструкционные проверки

Оригинальные декодированные инструкции пяти тел прошли bounded fixtures: **1 528 cases / 42 069 steps / 242 of 242 instructions**. Проверены все branches и RET cleanup, RNG/sound ABI, NaN/Inf/±0, caller-slot overwrites, строгие ties и callback freshness. Внешние engine calls явно mocked. Точность x87 ограничена выбранными exact-representable finite probes и masked NaN ветвями; полная аппаратная FP или runtime parity не заявлена. Подробные границы — в fixtures_nerd.md.
