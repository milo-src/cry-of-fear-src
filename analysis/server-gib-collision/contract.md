# CGib: сверка уже разобранных callbacks и звук материала

Один новый primary оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`: MaterialImpactSounds_Play100ad0f0. [Evidence](evidence.json) сохраняет 14 C/14 ASM, включая повторную проверку пяти уже разобранных CGib bodies. Эти пять НЕ добавляются в счётчик и НЕ заменяют прежние canonical REVIEW. Игра и ресурсы не изменены, runtime не запускался.

Навигация: [карточка](notes.json), [material selector и precache](../server-gib-shooter-lifecycle/contract.md), [gib deaths/collisions](../server-monster-death/contract.md), [factory и sticky batch](../server-monster-gore-creation/contract.md), [WaitTillLand](../server-monster-senses/contract.md), [fade/remove](../server-entity-fade/contract.md), [AI scent](../server-sound-entity/contract.md). Воспроизведение: `python -X utf8 analysis/server-gib-collision/capture.py`, затем `write_notes.py`, `verify.py` из этой папки.

## Сверка очереди: пять адресов уже закрыты

Текущий план Pass60 ошибочно оставлял эти адреса следующим неразобранным участком. Проверены реальные REVIEW каталога, связанные исторические контракты и полные native bodies; открытый маршрут нужно заменить ссылками, а не создавать повторные карточки.

| Адрес | Уже описанное назначение | Канонический маршрут |
|---|---|---|
| 1002a8e0 | CGib_CreateOrGetPrivate, allocation0xec/vtable101ac480 | server-monster-gore-creation/contract.md |
| 1008ac80 | CGib_SpawnModel, SetModel/zero bounds и callbacks после scheduler | server-monster-death/contract.md |
| 1008c9c0 | CGib_WaitTillLandAndInsertScent, exact velocity equality, deferred removal и AI scent | server-monster-senses/contract.md |
| 100877a0 | CGib_BounceGibTouch, ground damping, blood trace и material sound gate | server-monster-death/contract.md |
| 1008bac0 | CGib_StickyGibTouch, worldspawn trace/orientation и stop movement | server-monster-death/contract.md |

Нативные особенности уже отражены в прежних документах: Bounce проверяет flags&0x200, уменьшает все три velocity на float0.9, обнуляет pitch/roll и соответствующие angular components, сохраняя yaw. Airborne blood attempts расходуются после trace/helper независимо от фактического появления декали. Sound branch material!=9 и RandomLong(0,2)==0 использует MINSD, сохраняющий NaN второго операнда, а не C if с default1. Поэтому Ghidra здесь нельзя считать готовой точной реализацией.

Sticky сравнивает classname с точным `worldspawn`, а не pointer с global world. До чтения other уже назначает SUB_Remove через10 seconds; для иной classname переназначает timer0. Trace endpoint=origin+velocity*32, нормализации velocity нет. Orientation использует отрицательную plane normal даже без отдельного fraction gate в caller; origin к hit point не переносится. WaitTillLand не проверяет ground flag: сравнивает velocity с mutable global vector10222f34..3c по ordered equality всех компонентов. Событие type0x10/volume384/duration25 — AI scent, не слышимый звук. SUB_StartFadeOut1008ac50 по отдельному контракту ставит отложенный SUB_Remove, не доказывает постепенное уменьшение прозрачности.

Подтверждена связь с новыми shooter пакетами: CreateGib10093e40 и CEnvShooter_CreateGibOrShot10093910 вызывают уже разобранный initializer; пути Bounce→100ad0f0→100ad010→100fc9f0 теперь имеют отдельную новую карточку ниже. Материалы, count и const paths берутся из оригинальных таблиц, не из восстановленной игры.

## 0x100ad0f0 — MaterialImpactSounds_Play

По материалу выбирает случайное имя звука из исходной таблицы и вызывает общий sound helper с переданной громкостью и фиксированными channel4/attenuation1/flags0/pitch100.

Полное тело96 bytes, cdecl `(edict* source,int material,float volume)`, RET без callee cleanup; meaningful return value не установлен. Локальный count сначала0. Select100ad010(material,&count) возвращает borrowed array; указатель сохраняется в ESI. Проверяется count!=0, а не signed count>0. Для actual selector допустимы только0/3/6; поэтому отрицательный count из этой таблицы не возникает, хотя caller не содержит отдельного guard.

При count0 сразу возвращает: нет RNG и sound callback. Иначе decrement count для upper bound, RandomLong(0,count-1) `[102230b0]`. После RNG загружает исходный stack volume и array[EAX]; индекс не ограничивает повторно. Список имён читается после callback, не фиксируется как snapshot до RNG. Собственного NULL guard source/array/string нет; успешность engine RNG и borrowed lifetime — внешние границы.

Точный cdecl вызов100fc9f0(source,4,selectedName,volume,float1.0,0,100). Volume передаётся MOVSS без изменения bits, clamping, умножения либо random pitch. Caller Bounce заранее вычисляет его как float(double MINSD(1,abs(velocity.z)/450)*0.8), но сам этот helper принимает любое значение, включая NaN/Inf/negative. Source остаётся исходным stack argument; не заменяется автоматически player/world owner.

По ранее разобранному selector: materials0/6/7 — glass1..3,1 — wood1..3,2 — metal1..3,3 — flesh1/2/3/5/6/7,4/8 — concrete1..3,5/9/вне диапазона — count0. Выбор производится ровно одним RandomLong для непустой таблицы. Пустая таблица не воспроизводит fallback sound. Helper не делает precache, не обновляет cooldown/lastSound, не проверяет ground/velocity и не создаёт AI scent; все эти условия принадлежат конкретным callers. Фактический engine/audio/network результат100fc9f0 не проверялся запуском.

## Следующий подтверждённый маршрут

Пять перечисленных callbacks и sticky batch1008b7a0 уже имеют REVIEW. Оставшиеся соседние тела проверены по каталогу как pending:100ad150 (движение pushable),100ad3d0/100ad3e0 (caps overrides),100ad400/100ad5b0 (precache breakable/pushable). Имена этих новых кандидатов пока навигационные до проверки class RTTI/vtables; они не получают REVIEW за одно чтение C. Дальше нужно пройти их native связи с map keys, lifecycle, save и Use/Touch. Полная physics, аудио и shader/runtime parity не объявляются завершёнными.
