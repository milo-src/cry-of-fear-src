# PASS283 — независимая проверка группы A

Проверка завершена: фактических расхождений в шести разобранных телах, отчёте и bounded fixtures не найдено. Авторские файлы не изменялись. Оригинальная DLL не загружалась и не исполнялась; игра, ресурсы и центральный каталог не менялись.

Прочитаны полностью canonical C и native каждого из шести тел: Deploy `1006cb70` (135 байт), Holster `1006cd40` (210), ExitIronSights `1006ce20` (716), EnterIronSights `1006d0f0` (747), Precache `1006de40` (187), Spawn `1006e720` (272). Всего **2267 байт / 549 инструкций**. Прочитаны полный capture, JSON, текстовый аудит, весь fixture с оракулами и companion limits.

Независимый разбор заголовков/секций PE подтвердил SHA256 оригинала `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, каждый диапазон и его SHA256. Новый objdump сверен с байтами последовательно до end-exclusive, включая continuation lines; все 549 нормализованных инструкций совпали. Проверены шесть SHA canonical C, все **38 raw pins, 16 dependency hashes и 549 instruction checkpoints**. Подтверждены raw ENTVARS descriptors renderfx/frags/fuser3/vuser2 и локальные vtable slots; полная class identity остаётся отдельной областью parent audit.

Особо сверены следующие условия и границы:

- Deploy преобразует только clip `-666` в ноль и только state `666` в полный DWORD `1`; XOR/SETE исключают сохранение старших байтов. Нормализации предшествуют rules callback; полный EAX общего Deploy передаётся наружу.
- Holster читает owner/time после анимации, а owner/fuser3 повторно после Fade. LAHF/TEST/JP оставляет NaN без очистки и меняет AH остаточного EAX; отчёт не выдаёт этот остаток за стабильный pointer/bool.
- Оба aim тела прочитаны отдельно. Каждый first-nonempty результат вызывает второй свежий lookup; именно второй pointer передаётся conversion, включая ставшую пустой строку. Сохранены порядок ключей, byte-width записи W178, свежие payload/recipient loads, signed CVTDQ2PS серверного zoom и объединённые cdecl stack cleanups.
- Sequence staged до GetModelPtr и остаётся вторым аргументом duration после cleanup единственного engine argument. Время duration reread после helper отличается от snapshot трёх cooldown. Глубокий CRT parser и модель клиента не объявлены восстановленными этими wrappers.
- Precache сохраняет ESI до конца, перечитывает custom handles в native порядке, записывает полный shell model EAX после первого sound PUSH, но до sound CALL. Общий cleanup последних двух model и шести sound arguments равен 32 байтам.
- Spawn сохраняет текущий pev после SetModel в EDX; этот pointer используется для frags и renderfx. COMISS/JBE отправляет NaN в default branch, только ordered exact `-2` устанавливает clip sentinel. Сохранены masked-overflow CVTTSS2SI, SUB-flags loop и недостижимость override при no-progress loop. Завершение — настоящий E9 tail JMP к FallInit, не CALL и не выдуманный RET.

Повторный запуск `python -X utf8 analysis/local/p283_a_fixtures.py`: **PASS — 924 случая / 100821 шаг / все 549 инструкций**. По телам: 289 / 101 / 209 / 210 / 49 / 66. Один Spawn case намеренно ограничен после настоящего backedge; успешный return для него не заявлен. Normal Spawn достигает внешней tail boundary с исходным stack и restored ESI; FallInit моделируется явным mock. Normal RET boundaries проверяют исходный return sentinel, next caller word, preserved registers, cleanup return address и пустой modeled ST0.

Это проверка конкретных decoded инструкций с явными внешними mocks, не запуск DLL и не доказательство всей игры. Полное покрытие адресов не означает исчерпывающий перебор входов. Lookup/CRT conversions, engine messages, animation/model/duration, rules, Deploy, resource precache, Fade и FallInit подменены; parser grammar/locale, реальная доставка сообщений и client rendering не проверялись. Python float64 не моделирует произвольный x87 extended80/control word/MXCSR traps/FTZ/signaling-NaN payload. Произвольные invalid pointers и lifetime safety также не доказаны. Эти ограничения раскрыты автором корректно.

Замороженные SHA256 проверенных файлов:

| Файл | SHA256 |
|---|---|
| p283_a.md | `84ba21ce50dc0b7f16a87708c6aa8df7bb572d4da0ae40160bd553a48f98e9c4` |
| p283_a.json | `c67dd6824bb40a52eb4984a5551710d6131891048c829e52d41a74a6bc842164` |
| p283_a_capture.py | `f7747df3d88e66b9da21b5fc9404bd7fa29803e340e79d24033edd4206e6071c` |
| p283_a_fixtures.py | `bb3a30c6fdb746fe8045e9bcc156337fd12e9944f60ac19e91da661bc37ff4b6` |
| p283_a_fixtures.md | `41bd54e2ab9610ad9cb6cfdba7327c93f4ba81fca2508348d422246600554dd6` |
