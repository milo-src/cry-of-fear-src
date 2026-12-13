# PASS279 — независимая проверка трёх CM16 frame bodies

Проверены все сохранённые C и все оригинальные инструкции трёх тел: `10051540..10051c61`, `10052c50..10052d0b`, `10052d20..10052dee` (правые границы исключены). Всего **2218 байт / 517 инструкций**. Прочитаны полный `audit-frame.md`, JSON, capture, fixture script и описание ограничений. Семантических расхождений с native после уточнения вводного описания поля W200 не обнаружено.

## Независимая привязка доказательств

Оригинальный серверный PE прочитан как данные; SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` совпал. Отдельный PE32 mapper сверил все три полных диапазона с `native_hex` и SHA256 JSON. Свежий objdump независимо воспроизвёл все 517 instruction records. Дополнительно сверены 8 raw pins, SHA256 всех трёх canonical C и пяти dependency files, все 78 semantic points. Результат PASS. Сам DLL не загружался и не исполнялся.

## Существенные проверенные детали

- ItemPostFrame сначала сбрасывает состояние 2 при отсутствии reload. Pending reload использует один снимок now для четырёх JA gates; равенство и masked NaN проходят. Выход из прицеливания оставляет request для следующего кадра, а reload очищает его перед callback.
- Блоки suicide, jump, motion start, loop и stop выполняются последовательно. Callback раннего блока может открыть последующий блок. Signed count, wrap32, порядок RNG, преобразования signed EAX в float32, аргументы shake/sound и объединённый cleanup подтверждены непосредственно инструкциями.
- Начальная скорость и EDI-owner сохраняются отдельно от свежих чтений владельца. Motion loop повторно измеряет скорость, но не заменяет исходный local speed для stop. Только ordered zero подавляет loop animation; masked NaN проходит этот второй gate. Строгие deadlines исключают равенство и NaN.
- После motion animation аргумент sequence помещается на стек до GetModelPtr. Изменение поля внутри этого callback не меняет уже сохранённый аргумент duration. GetModelPtr получает один аргумент, duration — два. Каждый ST0 duration сохраняется в float32; штатный helper уже возвращает float32 через FLD. Произвольная дополнительная точность mock не объявляется свойством настоящего helper.
- Half-duration для attack deadlines вычисляется через double, тогда как idle motion-start использует отдельный float32 multiply/add. Порядок fresh clock reads и secondary-before-primary stores сохранён. Каждый нормальный путь заканчивается общим frame callback, чей полный EAX остаётся результатом.
- SecondaryAttack проверяет low-byte pressed mask 0x40, допускает NaN в future-only timer gates, отдельно обрабатывает ordered zero cvar и перечитывает aim byte после cvar callback. BYTE write предшествует virtual dispatch.
- ToggleBurst сохраняет прежний младший байт W200 до animation callback и после callback нормализует именно его снимок в 0/1; старшие байты сохраняются. В этом методе нет tertiary/reload gate. Чтения now для атак и idle отдельные.

Уточнение автора применено до итоговой заморозки: native descriptor `type12/count1` именует W200 как `b_BurstMode`, а ширина BYTE чтений/записей доказывается самими телами. Ширина сериализации больше не выводится из этих операций.

## Повторное исполнение ограниченных fixtures

Полный fixture script прочитан, затем независимо выполнен: **PASS, 629 случаев / 54 075 шагов / 515 из 517 инструкций**. Распределение: ItemPostFrame 539, SecondaryAttack 66, ToggleBurst 24. Проверки включают фактические instruction branches, callbacks с явными mocks, byte preservation, callee-saved регистры, return sentinel, обычный RET и следующий caller DWORD. Скрипт сам проверяет SHA256 исходного DLL, PE mapping, каждый ASM byte и используемые FP constants перед интерпретацией.

Неподняты только CRT call sites `10051826` и `10051b22`: ordered negative сумма квадратов не возникает из предусмотренных обычных конечных значений, infinity и masked NaN. Оба пути полностью прочитаны статически. Модель не доказывает немаскированные FP исключения, signalling-NaN payload, все режимы MXCSR/x87, настоящие side effects engine callbacks или продолжение общего frame handler. Покрытие 515/517 не представляется полным runtime доказательством либо процентом восстановленных исходников.

Итог: доказательства и описание границ согласованы; остающихся фактических замечаний нет. Авторские исторические пакеты, центральный каталог и игровые ресурсы не изменялись.
