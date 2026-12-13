# PASS284 — independent peer review B

Вердикт: расхождений не найдено. Авторские файлы не изменены. Прочитаны все три canonical C, все 580 исходных native-инструкций, полный аудит, capture и fixture source вместе с независимыми ожидаемыми результатами. DLL не загружалась и не выполнялась.

## Независимая привязка

Исходный PE32 разобран отдельным проверяющим кодом; SHA256 оригинального `hl.dll` — `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Все байты трёх диапазонов и новая bounded-дизассембляция objdump совпали с JSON, включая последовательность адресов и инструкций:

- `[10064320,10064b81)` — ItemPostFrame, 2 145 байт.
- `[10065c10,10065cd8)` — SecondaryAttack/AimToggle, 200 байт.
- `[10065ce0,10065d7d)` — WeaponIdle, 157 байт.

Итого 2 502 байта / 580 инструкций. Отдельно сверены 14 raw pins, SHA трёх canonical C, 20 зависимостей (файлы и точные ранее REVIEW записи), все 65 native checkpoints. Own slot-привязка согласуется с отдельно проверенной identity CRevolver: 158 / 1ac / 1c4. Имена пяти собственных persistence fields и пересечения их четырёхбайтовых интервалов подтверждены оригинальной таблицей 1021b590; игровые BYTE-операции не смешаны с шириной сериализации.

## Семантическая проверка

Frame сохраняет последовательность независимых блоков. Ранний запрос отмены reload меняет BYTE1fd по BYTE1fc и pressed low bit; не вводит gate по clip. Scripted-state2 корректно сохраняет порядок fade, свежего owner, wrap32 счётчика, staged RNG/shake аргументов и звука. Signed threshold и повторное чтение state перед следующей веткой не заменены bool или switch.

Удерживаемый aim использует три strict JBE-гейта и ordered exact-zero cvar, тогда как запрос reload и AimToggle используют future-only JA, допускающий equality и masked NaN. W128==2 не имеет общего сброса. AimToggle читает собственный reload BYTE после cvar callback и публикует нормализованный iron BYTE перед virtual12c/130.

Motion сохраняет первоначальную horizontal speed и позднее отдельно пересчитывает loop speed. Проверены cached EDI, свежие owner/pev, оба отрицательных CRT fallback и stop COMISS(0,savedSpeed)/JB. Jump start использует половину duration для primary; обычный start — полную duration. Jump exit получает фактическую sequence и duration до animation14, сохраняет float32 duration до callback, затем читает время заново. ABI GetModelPtr получает только edict: actual sequence уже staged для последующего двухаргументного duration helper. Повторный loop при отрицательной duration и вход в loop на NaN после UCOMISS сохранены.

Insert tail независим от motion gate. Native кэширует owner/index до очистки BYTE1fe, затем проверяет reserve!=0 и signed clip<5. Clip increment предшествует reserve decrement и может alias его. TabulateAmmo не объявлен выдачей боеприпасов. AmmoX получает WriteByte(index), затем WriteShort(signed clamp reserve 0..254); index и owner перечитываются после разрешённых внешних callback boundaries. Повторной очистки rearmed insert flag нет. Общий frame вызывается безусловно и отдаёт полный EAX.

Idle всегда вызывает global-forward helper до гейтов, проверяет только idle deadline и два состояния. Выбор animation0/16, staged sequence, x87 FADD с fresh now и запись только W1d8 соответствуют native. В отчёте не заявлена недоказанная полноценная autoaim или достижимость dispatcher.

## Повтор fixtures и пределы

Независимый запуск `python -X utf8 analysis/local/p284_b_fixtures.py`: **PASS 1 412 случаев / 106 216 шагов / 578 из 580 инструкций**. Распределение: Frame 1 241, AimToggle 73, Idle 98. Ровно два пропуска — CALL1016be90 по адресам 100646b0 и 1006497e — прочитаны статически и не заявлены выполненными; обычная сумма квадратов float не приводит к отрицательной ветви при принятой masked-FP модели.

Fixture сам независимо проверяет оригинальные bytes и неизменный общий VM, выполняет native branch/stack/memory инструкции. Проверены сохранение nonvolatile регистров, возвратный адрес и соседнее caller-слово, native RET/pop4, полнота RNG scripts, нулевая FPU depth, exact message порядок, callback mutation и alias probes. Ожидаемые результаты заданы отдельными assertions, не повторным вызовом интерпретируемого тела.

Внешние эффекты, движок, duration, cvar, RNG, TabulateAmmo и общий frame явно mocked. Реальное исключение SIMD/x87, payload NaN, FTZ/DAZ, полная 80-bit x87 среда, произвольные невалидные указатели, concurrency и доставка сообщений не проверялись. Это подтверждает ограниченную модель и полный статический разбор трёх тел, а не runtime equivalence игры или процент компилируемых исходников.

## Frozen author hashes

- `p284_b.md`: `91230ebe509a67ba128086e184c59818f9ae3276038d525a4ea00df75bc51574`
- `p284_b.json`: `1a37b24a80a0d5f636cc0810d54056e1914afbd1ada447afbc7abc9b6e7c9034`
- `p284_b_capture.py`: `67e9947efed01063f5a822d9101de4808d261dbc4391044e5259c08a4287a4a1`
- `p284_b_fixtures.py`: `dc75d1d239265e116b1d1132bead01c2e8b858b0f1e213541251ac534a8390c5`
- `p284_b_fixtures.md`: `97b0e84de7299c02b153f908ec6c9a6e34d7e63a6f304dac471632a4f4c6936a`
