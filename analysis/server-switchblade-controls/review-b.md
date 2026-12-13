# PASS282 — независимый peer review группы B

Вердикт: фактических расхождений не найдено. Полностью прочитаны все три canonical C и оригинальный native Fidget10079560, Frame10079990, Idle1007a440, audit, capture, полный fixture и его ограничения. Чужие файлы не изменялись, capture не запускался для перезаписи JSON; DLL только читалась.

## Независимая привязка

Оригинал SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Собственное отображение PE32 и новый objdump подтвердили все1 716 байт /439 инструкций трёх ranges, native и canonical C hashes. Совпали два raw literal pins,11 dependency pins и58 semantic checkpoints. Vtable identity независимо проверена в companion review: body+114 и19c→1011f640, три собственных метода имеют реальные slots1d4/158/1c4.

## Поведение и ABI

Fidget сохраняет один snapshot времени для трёх future-only JA gates: equality и unordered проходят. Полные DWORD128/140 обязаны быть нулём. Первый RandomLong действительно cdecl(0,599), полный результат50; BYTE178 читается после него. Обе ветви второго RNG получают (0,2), несмотря на потерю аргументов в Ghidra. Группа sequence определяется до этого callback и сохраняется. Native SUB гарантирует нулевой третий animation argument для case2. Записей новых deadlines самим Fidget нет.

Frame до body нормализации сбрасывает state2 лишь при reload0. Signed blood bands и независимое сравнение tracker/actual body сохранены; запись body предшествует sender, после которого owner перечитывается. Начальная скорость затем сохраняется для всех motion predicates и не пересчитывается в loop. Строгие ordered gates, fresh state после jump getter, cached/fresh owner для stop, NaN и последовательные переходы описаны корректно.

Подтверждены особые оригинальные действия: при ненулевом mode jump-start не посылает animation, но запрашивает duration13; stop проигрывает12/15, а duration всегда11. GetModelPtr получает один cdecl DWORD, duration получает model и явный literal sequence, записанный после model callback. Это не player.weaponanim. Half-duration вычисляется через double, полные сроки через float32; разные stores primary/sequence/idle не унифицированы. Финальный общий frame и его полный EAX сохраняются.

Idle содержит два clock calls и constant5.0, без GetModelPtr/duration. Clock callback precedes deadline read; primary/secondary используют один следующий snapshot. После анимации свежий clock и FADD/FSTP меняют только idle. Дополнительные guards reload/suicide/iron/tertiary отсутствуют и не придуманы.

## Fixtures и пределы

Независимый повторный запуск: PASS1 748 случаев /69 863 шага /438 из439 инструкций, Fidget359/Frame999/Idle390. Единственная непокрытая инструкция CALL10079a95 — ordered-negative sqrt CRT path, прочитана статически; входная матрица не выдаёт искусственно подменённый branch за реальную достижимость.

Прочитан весь код модели и oracle. Проверяются точные call arguments и cleanup, owner/mode callback freshness, distinct duration indices, return sentinel, соседний caller DWORD, explicit RET cleanup, nonvolatile registers, ST0 balance и полный EAX общего кадра. External mocks и float64 вместо extended80/control modes ограничены явно; duration mock возвращает float32 согласно ранее доказанному helper. Это не real-engine/runtime/visual parity и не готовая исходная реконструкция.

## Версии проверенных файлов

- `p282_b.md` — `b4e1b126fd25ae2846dfc63bb6dc2ee66a7c6750b823a223ba0f0cd054806e51`
- `p282_b.json` — `7298f016f2262d64da4b7534561aed0e99f2e3b52ce4d6148dde2b3497040898`
- `p282_b_capture.py` — `ac6c02c943af33f25134e8555b252af078150051fe5b46a794a6ca39fe250dd2`
- `p282_b_fixtures.py` — `400a8e684856b10a1457120fb6362b600eb3685f47f2924ed5ebec923e4395b0`
- `p282_b_fixtures.md` — `8fab734399bb2785c1423e9b25e1e8a1e05fb8bc924606e867c68603e8d1a6ac`
