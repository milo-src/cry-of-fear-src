# PASS280 — независимая проверка группы B

Проверены все десять полных canonical C и оригинальных native bodies группы B: Restore `1011e960`, `1011e9a0`, `1011e9e0`, `1011eae0`, `1011eb20`; Save `1011f080`, `1011f0e0`, `1011f140`, `1011f2c0`, `1011f320`. Каждый диапазон прочитан отдельно, без замены чтения аналогией. Всего **720 байт / 300 инструкций**. Прочитаны полный `audit-b.md`, capture script, JSON, fixture script и описание ограничений. Фактических расхождений не найдено.

## Независимая сверка доказательств

Оригинальный PE прочитан только как данные; SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` совпал. Отдельный PE32 mapper сверил все body bytes и SHA256, затем свежий objdump воспроизвёл все 300 instruction records. Сверены точные canonical C ranges и десять source hashes, **47 raw pins, 7 dependencies, 100 instruction points и все 10 descriptors** пяти таблиц. Capture автора прочитан, но при review не запускался, чтобы не переписывать его frozen JSON.

Native metadata независимо подтверждает CM16 vptr `101b2264`: Save+38→`1011f2c0`, Restore+3c→`1011eae0`, COL `101facfc`, TD `1021d530`. Для CMobile vptr `101b26c8`: Save+38→`1011f320`, Restore+3c→`1011eb20`, COL `101fada8`, TD `1021d55c`. Обе RTTI цепочки действительно содержат собственный класс, CBasePlayerWeapon, CBasePlayerItem, CBaseAnimating, CBaseDelay, CBaseEntity. Проверены COL→TD/CHD, CHD→base array, все шесть записей каждой цепочки и точные mangled strings. Полный vtable extent в этих материалах не заявляется.

Для CCSFlashbang, CCSG3SG1 и CCSM4A1 положительно подтверждены section literals и references на таблицы внутри обоих тел каждой пары. Отдельный поиск в исходном PE подтвердил отсутствие точных LE32 entry pointers всех шести методов и указанных class RTTI spellings. Ограничение «section-only identity» корректно: эти поиски не доказывают недостижимость или отсутствие вычисляемой runtime связи.

## ABI, порядок и поля

Во всех Restore сохранён исходный this, parent получает исходный caller context; после ненулевого полного EAX reader заново берётся из `[EBP+8]`. Во всех Save writer кешируется до parent и используется после него, даже если caller slot изменён. Parent failure прекращает own block; descriptor/generic result возвращается полным EAX без bool normalization. RET4 и четыре/пять generic arguments соответствуют native. Ghidra `void` действительно скрывает результат.

Во всех Save свежие чтения после parent идут V→G→targetname→S, а classname читается только при точном нуле targetname. Ненулевой handle не проверяется как строка; сумма wrap32, ownerLabel не заменяет blockName. Между этими обычными чтениями нет внешнего вызова. Ни один wrapper не добавляет own-field writes, fixup или rollback.

Все десять descriptor names, offsets, types, count1 и flags0 совпадают с PE. Type12 обрабатывается общим serializer как raw DWORD, а не BYTE. Для CM16 это сохраняет все четыре байта `[200,204)`, несмотря на BYTE gameplay доступы PASS279. У CMobile Disabled `[1f9,1fd)` и WaitingToFix `[1f8,1fc)` действительно перекрываются в `[1f9,1fc)`; PhoneCall `[204,208)` отдельно. У Flashbang четыре поля расположены в descriptor order primed/thrown/throw-time/redraw-time; их четырёхбайтовые интервалы не перекрываются. Документ не подменяет исходный layout независимыми bool и не обещает, что overlap автоматически портит каждый штатный coherent snapshot.

## Fixtures и пределы

Fixture script полностью прочитан и независимо выполнен: **PASS, 700 случаев / 14 050 шагов / все 300 инструкций**, по 70 случаев на каждый wrapper. Проверены full-EAX forwarding, обе Save label branches, high-bit/wrapping offsets, mocked mutation caller slot/V/G, отсутствие wrapper NULL-context guard, сохранение внешних изменений после отказа, callee-saved регистры, return sentinel и следующий caller DWORD после actual RET4.

Файл fixtures сам закрепляет immutable VM и исполняет instruction records JSON, а привязку JSON к PE возлагает на capture/packet verifier. Это ограничение явно описано; независимая PE/objdump сверка выше его покрывает для данного review. Четыре external calls заменены явными mocks. Полное исполнение parent/generic serializer, wire format, реальная обработка NULL, overlap replay, file I/O и runtime class construction этим fixture не доказаны. Не обнаружено заявления о полном восстановлении исходников или runtime parity.

Итог: группа B согласована с original native и заявленными пределами. Авторские frozen файлы, исторические пакеты, центральный каталог и игровые ресурсы во время review не изменялись.
