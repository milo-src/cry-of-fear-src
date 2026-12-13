# PASS285 A — независимая peer-проверка

Вердикт: **фактических расхождений не найдено**. Проверены frozen пять авторских файлов. Прочитаны целиком все пять canonical C и fresh original objdump: Deploy10065ef0/230B, Fidget10066190/201B, Holster100662e0/457B, Precache10067160/220B, Spawn10067e50/288B — **1 396 B / 335 инструкций**. Семантика сверялась с original native, не только с авторским текстом.

Оригинальный PE только прочитан: SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Независимый inline PE mapper и новый bounded objdump подтвердили каждый native byte, все ranges, source SHA,335 decoded instruction records/points,61 raw pin и29 dependency records (file SHA там, где record содержит файл). Capture-script полностью прочитан, но повторно не запускался, чтобы не перезаписывать frozen JSON. Авторские файлы не изменялись.

## Подтверждённые места риска

- Deploy: только clip−666 сбрасывается; исходный state666 превращается в1 через сохранённый CMP/SETE. Hint вызывается до свежего rules gate. Extension буквально shotgun; police path обходит indexed first-deploy latch; no bounds на P+3f4+W168. Latch ставится до helper и не откатывается при его EAX0. Full EAX результата сохраняется.
- Fidget: time snapshot на три JA gates (1cc/1d0/1d8), equality/unordered проходят;1d4 не участвует. Первый RNG предшествует BYTE178/106, поэтому mutations видны в поздних gates, но ранние gates не повторяются. SUB chain и sequence14/15/16 корректны; собственного deadline store нет.
- Holster: BYTE208 публикуется до animation, double+.5→float32 в fresh owner308; Think/counter clear только при state140!=0. LAHF mask сохраняет NaN fuser3. BYTE106 clear перед прямым PostZoom, без повторного reset после callback. CameraZoom payload именно float666,0,0; HoldBreath destination8,size1. Проверен combined stack cleanup, release sound и late owner reads; последний PV274 — vuser2.x90, не native entvars.fov.
- Precache: точный порядок обязательных13 calls и optional custom/police calls; W20c сохраняет полный shell-model EAX до следующего model helper. POP ESI действительно стоит до rules gate. Последний sound result проходит к RET.
- Spawn: weapon id ещё старый в SetModel; fresh pev после него сохраняется в EDX. Float default/NaN/positive CVTTSS2SI и ordered exact−2 sentinel совпадают с native. BYTE13c, без body copy и BYTE107 write. No-progress script loop настоящий, override W174 доступен лишь после выхода. Renderfx99 использует cached EDX. Последний E9 — tail FallInit, не локальный CALL/RET.

Регистрационные raw fragments independently дизассемблированы: CameraZoom push−1/name101dae3c→RegUserMsg10223074→store102265cc; HoldBreath push1/name101db094→тот же import→store102266c4. Между call и store находятся pushes следующего message, что автор правильно учитывает. Это bounded support, не новое REVIEW всего registration body.

## Fixture review

Прочитан весь interpreter subclass, call mocks, state/event oracle и все cases. Повторный запуск `python -X utf8 analysis/local/p285_a_fixtures.py` дал **PASS 1 372 cases / 49 885 steps /335 из335 инструкций**. Per body:439/573/245/49/66. Один Spawn case намеренно ограничен после действительной backedge при zero script handle; он не считается balanced return. Остальные проверяют return sentinel/ESP/caller canary, nonvolatile registers, FPU depth и полный расход RNG script. Spawn выполняет decoded E9 до explicit FallInit mock, без вымышленного собственного RET.

Oracle покрывает основные gates/NaN/float conversion и callback freshness; внешние calls явно mocked. В частности, PostZoom в Holster fixture не выполняется как собственный native body; его внутренняя семантика принадлежит группе B. Complete address coverage не означает exhaustive game behavior. Нет MXCSR exceptions/DAZ/FTZ/payload proof, resource I/O, native DLL execution, network client/renderer проверки или реконструкции компилируемых исходников.

Existing Frame10066540 остаётся историческим partial REVIEW по breath/stamina, не становится fully reviewed по результату этой проверки пяти lifecycle bodies. Existing helpers не получают новый credit. Game/resources/central catalog/historical packets не менялись.

## Зафиксированные авторские hashes

| Файл | SHA256 |
|---|---|
|p285_a.md|af583609e74ec35a75ab4858d7c03fcd0a21def99730b156325a66031ffdfdbc|
|p285_a.json|ef4482ca3c6694204a00036074b599145c52cc70f080f19d89e0513ebbdfc59a|
|p285_a_capture.py|07812c674a6a1649222d3e34a4e4b4a4d832d42d5770c714a7c99fee9ce3bf7b|
|p285_a_fixtures.py|f6e68d508a9630d8f88f6e462d49e4efa3f25547befa31967401df220fab85fb|
|p285_a_fixtures.md|e65033829bce95f571b36d5a125d9eccb56813fb95239d6612d549bdfc016613|
