# PASS283 C — независимая peer review

**Итог: фактических расхождений не найдено.** Все шесть canonical C и все оригинальные native инструкции независимо прочитаны: 1410B /327 instructions. Авторские файлы не изменены; target DLL/игра не исполнялись. Проверка не добавляет новый REVIEW/primary credit.

Отдельный PE32 mapper проверил SHA исходного hl.dll, все шесть native ranges/bytes/SHA, canonical C SHA, повторный bounded objdump и равенство всех327 instruction records; подтверждены34 raw pins и20 dependency source hashes. Статический текст сопоставлен с нативными ветвлениями, load/store ordering и существующими helper contracts.

Подтверждённое:

- LolShell использует weapon.pev, не player.pev; исходные global F/R/U без MakeVectors. Velocity.x суммирует U60+R200 перед F40, y/z — R200+U60 перед F40; float32 по каждому шагу. PUSH ECX перезаписывается yaw, и sender получает ровно пять DWORD.
- Secondary timer JA пропускает unordered, а stamina COMISS(0,stamina)/JAE отклоняет ordered<=0 и допускает NaN. Scheduler вызывается до публикации Think; owner перечитывается после него и после animation. Named thiscall RET8, затем три одинаковых deadline stores в порядке idle/secondary/primary.
- ShellInsert сохраняет owner/index до INC clip; DEC адреса ammo может alias-ить clip. Доступность/reserve/capacity не проверяются; wrap/невалидный индекс не объявлены безопасными.
- Start вызывает schedule до W78, full animation ABI, переиспользует два RNG аргумента как два последних Shake аргумента. Exact hint pool offset wrap и panic choice ladder сохранены. W140 непосредственно не меняется. Stop reset до Fade; только ordered exact fuser3=10 очищается, время player/weapon читается отдельно.
- Loaded SuicideShot принимает любое nonzero clip, store health перед Killed(P.pev,1). Vector104 получает hidden out RET4 и сохраняет staged source/sendToAll. PlaySFX полный8DWORD. Empty ветвь вычисляет double0.25 deadline, сохраняет fresh vptr до timer store, POP ESI и original indirect tail JMP17c ведёт в decoded Stop с тем же caller return address.
- Native descriptors health164/fuser3 260 и weapon item state/threshold/count/emptyclicktime совпадают с raw pins. Полнота исходного Player Killed/PlaySFX/physics не выводится из caller fixture.

Fixture script и capture script прочитаны полностью; тестовые оракулы сравнивают поля, аргументы/порядок events и состояние стека, а не только отсутствие исключений. Независимый повторный запуск: **609 cases /17556 decoded steps /327 of327**, uncovered []. Разделение45/401/65/40/50/8 совпало. Проверка native RET сохраняет return sentinel, восстанавливает callee-saved регистры/ESP и явно снимает return DWORD; next caller word неизменен. Empty tail реально интерпретируется по captured target, не подменён generic function model.

Limits отражены корректно: explicit external mocks, bounded FP model, отсутствие runtime/network/audio/asset parity, произвольных invalid-pointer/async/alias proof. Единственный проверенный alias намеренно конкретный. Полное instruction coverage не равно восстановленным source files или всем состояниям игры. Дополнительных обязательных исправлений не требуется.

## Зафиксированная версия файлов

- `p283_c.md`: `1d7f668857916b7f4978032329ed93edb9075577941f0b006bb66e4561708768`
- `p283_c.json`: `6feaf5ec9fedb96183b4ae3df97bf105ba97377b3d422b2cab7a3830dd319993`
- `p283_c_capture.py`: `3b985ee979d9b002f008e18f19c179ab1c40c63d7d4f69548a4a1ea842735f78`
- `p283_c_fixtures.py`: `246ffe8e0c1234b57e64d97cf6e227d7b914d2e758d69eadb150adbee12df6b5`
- `p283_c_fixtures.md`: `25d589199721d62ac7333cb0714b196ce271c6e333e395cf043fdc25249b8151`
