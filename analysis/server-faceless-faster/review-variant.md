# PASS276 — независимая проверка CFacelessV

Проверены `audit-variant.md`, `audit-variant.json`, `fixtures_variant.py` и `fixtures_variant.md`. Ошибок, требующих изменения поведения или границ пакета, не найдено. Это проверка статических свидетельств и ограниченного интерпретатора; оригинальная DLL не исполнялась.

Оригинал: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

## Объём независимой проверки

Полностью прочитаны native и canonical C четырёх наиболее существенных тел: IgnoreConditions `1003a310`, Killed `1003a380`, TakeDamage `1003a920`, TraceAttack `1003ab10`. Для всех 15 диапазонов JSON независимо проверены отображение PE, native bytes/hash и hash сохранённого C: 3120 bytes. Также проверены все 36 raw pins. Это не заявление о повторном полном семантическом чтении остальных 11 тел: их полный первичный разбор принадлежит автору отчёта.

Полностью прочитан код ограниченных fixtures. Повторный запуск дал PASS: 2647 cases, 42352 interpreted steps, все 264 инструкции выбранных 10 тел / 913 bytes. Проверки RET включают pop return address и immediate cleanup; сохранённые регистры, stack canary и ESP проверяются. Импорты, helpers, RNG и cvar явно подменены. Пять крупных тел, отсутствующих в этом subset, не получают от него динамического покрытия.

## Подтверждённые существенные детали

- CFacelessV непосредственно наследует CBaseMonster. Нельзя переносить сюда поведение CFaceless только из сходства имени.
- Killed сначала проверяет memory latch `80h`; первые bodygroup, killer counters и award предшествуют записи latch. Drop gate читает `pev.iuser1+248`. Create получает `item_key`, `inventoryitems/valve.txt`, attachment origin, **globalVector10222f34**, current owner edict и ноль. Attachment angles не передаются. Literal-minus-string-pool пересчитывается после Create. Даже Create NULL приводит к свежей записи iuser1=1. После sound/owner notification/virtual callback pev перечитывается; health NaN не попадает под ordered health<-99 обнуление. Повторный Killed ограничен уже разобранным constant-false ShouldGib, без выдуманной base Killed или Remove.
- TraceAttack обрабатывает hitgroup1 одним вызовом Sparks и одним head sound. Zero damage хранится в переиспользованном stack slot исходного trace pointer `[EBP+1c]`; сам pointer сохраняется в ESI. После callbacks scratch читается заново, поэтому его возможная мутация влияет на damage, но не заменяет cached trace. Это отличается от CFaster с двойными effects для group1. Последующая base TraceAttack получает Vector по значению: семь DWORD, RET28.
- TakeDamage использует точное `bits == 2`, не битовую маску. Направление и force считаются до уменьшения damage. После DamageForce свежий `[EBP+10]` участвует в double-умножении на 0.3 с float32 результатом; это не snapshot до helper. Затем IsAlive и свежий waiting flag управляют PainSound, base получает полный набор аргументов и его EAX сохраняется; RET16.
- IgnoreConditions: activity1e добавляет mask300 только при ordered deadline>=now; NaN не проходит. Activity1a/1b меняет deadline только при ordered now>deadline; равенство и NaN не меняют его. Base mask сохраняется.

Два уточнения свежести чтений — damage после DamageForce и scratch после Sparks/head sound — были переданы автору и добавлены им в собственный отчёт до окончательной заморозки. Чужие файлы, исторические пакеты, каталог и игровые ресурсы этим review не изменялись. Новых REVIEW или процентов восстановления review не добавляет.
