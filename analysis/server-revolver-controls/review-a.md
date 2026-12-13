# PASS284 — независимая проверка группы A

Фактических расхождений не найдено. Прочитаны полностью все шесть canonical C, все native инструкции, полный capture/JSON/аудит, весь fixture с оракулами и companion limits. Авторские файлы не редактировались. DLL не загружалась и не исполнялась; игра, ресурсы и центральный каталог не менялись.

Область: Deploy10063bc0 (198 байт), Holster10063d10 (206), ExitAim10063de0 (648), EnterAim10064070 (679), Precache10064b90 (173), Spawn100657a0 (307): **2211 байт /535 инструкций**.

Независимый mapper PE sections подтвердил оригинал SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, bytes и hashes всех шести ranges. Свежий objdump сверен последовательно с оригиналом, включая continuation lines и end-exclusive. Проверены все canonical source SHA, **58 raw pins, 23 dependencies, 535 exact instruction points**. Для семи scoped REVIEW excerpts дополнительно проверено присутствие в текущем каталоге; остальные16 dependencies сверены по SHA. Полная class RTTI остаётся отдельной root identity областью, без нового credit здесь.

Критические наблюдения подтверждены отдельно:

- Deploy очищает WORD1fc, сохраняя InsertBullet1fe и соседний1ff. Только state666→DWORD1, только clip−666→0. First-deploy latch использует BYTE stride1 с wrapping индексом, после чего body получает текущий clip. Police branch действительно пропускает чтение doctor global; ordinary branch читает его после rules. Общий Deploy возвращает полный EAX.
- Holster безусловно очищает Think78 даже при state0; JE использует flags CMP, сохранённые intervening MOV. Fresh time/owner и поздний fuser3 reset совпадают с native. LAHF меняет AH residual EAX; NaN не очищает fuser3.
- Оба aim тела полностью прочитаны независимо. First nonempty вызывает новый lookup со свежими owner/script/pool; именно второй pointer конвертируется. Сохранены NUL loops, engine argument reuse/cleanup, свежие payload и recipient loads, signed int32→float серверный zoom и BYTE-only aim flag.
- Aim deadlines задаются SHUFPS broadcast и одним MOVUPS16B, без вызова ModelPtr/duration и без второго time snapshot. Sequence выхода17, входа15. Текст корректно не приписывает SIMD store атомарность или четыре отдельные callback boundaries.
- Precache выбирает initial doctor view независимо от поздних rules. Full shell EAX сохраняется в W204 до clip-model callback, после PUSH его аргумента. Четыре последних model и два sound аргумента имеют общий cleanup24 байта; result последнего sound остаётся в EAX.
- Spawn вызывает SetModel до id21, затем берёт cached pev для frags/body. NaN следует default, exact−2 устанавливает clip−666, positive frags проходит CVTTSS2SI. BODY получает текущий clip, kick равен raw4049999a. BYTE107 сохраняет соседние bytes и flags предыдущего CMP. Script loop зависит от SUB flags и может не прогрессировать; override недостижим до выхода. Финальный renderfx использует заново загруженный pev. Завершение — E9 tail FallInit, не CALL/RET.

Повторный запуск `python -X utf8 analysis/local/p284_a_fixtures.py`: **PASS1531 cases /112530 steps /535 из535 инструкций**. По телам870/101/198/199/97/66. Один Spawn case ограничен после настоящего backedge; успешный return для него не заявлен. Проверены explicit external boundaries, restored registers/stack, исходный return sentinel/next caller word и return-address cleanup; tail не получает искусственного primary RET. Native paths/branch predicates выбираются interpreted инструкциями, результаты сравниваются отдельными assertions.

Ограничения раскрыты корректно: все parser/CRT, engine messages, model/animation, rules, общий Deploy, Fade, resources и FallInit — mocks. Config grammar/locale, реальные engine side effects, network/client rendering, FP exception modes и произвольная память/lifetime не проверялись. Полное покрытие535 адресов не означает exhaustive input coverage или восстановление компилируемых исходников. FP использует normal masked assumptions; extended80/alternative rounding/FTZ/signaling NaN payload за границей модели.

Замороженные SHA256:

| Файл | SHA256 |
|---|---|
| p284_a.md | `26e793390eec5bda7d08c742cd22faddf2808624a36f1c82e05dca8e3555e315` |
| p284_a.json | `8cd79c1bc2099bf6be6f1396bf82976e81ef8e2578422ff88a66b43830a7157e` |
| p284_a_capture.py | `cd53a74278d080ecca5b53b882c08c36d483b6cd3dce6c62c69fcaf6abf92d10` |
| p284_a_fixtures.py | `c2ed920bf02fd95e0bbb9b48e6a00cefd9a8c1055d7377adf5706c1e3b529841` |
| p284_a_fixtures.md | `692421561751a3ba984c14f6bbf9508008ac8873338ac8a5e30c0b96820effec` |
