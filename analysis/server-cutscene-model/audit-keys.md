## 0x1002b7a0 — CCutsceneModel_KeyValue

Записывает тридцать именованных анимаций cutscene-модели в фиксированные string_t slots. Каждый обработанный ключ, кроме `animation13`, увеличивает общий счётчик назначений; это подтверждённая особенность оригинального native, а не ошибка декомпилятора. Неизвестные ключи передаёт общему KeyValue сущности.

Полностью прочитаны сохранённый C и все **1798 bytes /568 native instructions** `[1002b7a0,1002bea6)`. Original hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; body SHA256 `80d53ce1c33c255e1068ba1d010a8cc44959e9d0581d34586bbe5857a5cbbac9`. Canonical source `decompiled/server/partial-pass/functions/0x1002b7a0.c`, SHA256 `edc1c8afe7a568e6a2dd738a9c8432d2ffcc2dccdee7b5c17565a5ab76f4b6eb`. Перед PASS274 REVIEW этой функции отсутствовал. JSON содержит полный native hex/ASM/instruction list,30 literal byte pins,30 key mappings и95 semantic instruction checkpoints. Анализ статический, DLL/игра не запускались.

### ABI и сравнение ключей

Thiscall: ECX=M, один stack argument K=KeyValueData*, RET4. Сохраняет EBP/EBX/ESI/EDI. M кешируется в ESI, K в EDI, K.key(+4) один раз в EBX по1002b7b0. K.value(+8) читается непосредственно перед выбранным AllocString; K.handled(+c) — DWORD. Нет проверки NULL M/K/key/value, длины строки или валидности указателя. Meaningful boolean return не формируется: на собственной ветке EAX сохраняет AllocString result, включая0; fallback оставляет результат base helper.

Порядок проверок строго animation1→animation2→…→animation30. Первые три используют встроенные побайтовые strcmp-подобные петли: два байта за итерацию, unsigned сравнение, проверка NUL после каждого совпавшего байта, равенство даёт локальный0. Начиная с animation4 cdecl1000aba0(cachedKey,literal),8 bytes caller cleanup; полный ненулевой EAX трактуется как совпадение. Existing REVIEW определяет1000aba0 как точное case-sensitive NUL equality (обычно0/1), не стандартный трёхзначный strcmp. Значение keypointer остаётся кешированным между проверками; содержимое памяти не копируется.

Все тридцать имён буквальные. Нет числового разбора suffix, префиксного совпадения, case folding, trim или leading-zero normalization. `animation01`, `animation31`, `Animation1`, `animation13x` не входят в собственные ветки. Байты после первого NUL сравнение не рассматривает. Значение ключа — имя/строка, не номер studio sequence: здесь не вызывается LookupSequence и не проверяется модель.

### Полная таблица записей

Все30 slots имеют DWORD ширину. Общая формула offset=`108h+4*(N−1)`; таблица ниже также закрепляет фактический native store каждой ветви. Для N1..16 литералы расположены с шагом12bytes начиная101aa048, для N17..30 — с101ac968; разрыв адресов не означает разрыв номеров.

| Ключ | Literal VA | M offset | Native store | INC M188 |
|---|---|---|---|---|
| animation1 | `0x101aa048` | `0x108` | `0x1002b7ea` | `0x1002b7f7` |
| animation2 | `0x101aa054` | `0x10c` | `0x1002b845` | `0x1002b852` |
| animation3 | `0x101aa060` | `0x110` | `0x1002b89b` | `0x1002b8a8` |
| animation4 | `0x101aa06c` | `0x114` | `0x1002b8d3` | `0x1002b8e0` |
| animation5 | `0x101aa078` | `0x118` | `0x1002b90b` | `0x1002b918` |
| animation6 | `0x101aa084` | `0x11c` | `0x1002b943` | `0x1002b950` |
| animation7 | `0x101aa090` | `0x120` | `0x1002b97b` | `0x1002b988` |
| animation8 | `0x101aa09c` | `0x124` | `0x1002b9b3` | `0x1002b9c0` |
| animation9 | `0x101aa0a8` | `0x128` | `0x1002b9eb` | `0x1002b9f8` |
| animation10 | `0x101aa0b4` | `0x12c` | `0x1002ba23` | `0x1002ba30` |
| animation11 | `0x101aa0c0` | `0x130` | `0x1002ba5b` | `0x1002ba68` |
| animation12 | `0x101aa0cc` | `0x134` | `0x1002ba93` | `0x1002baa0` |
| animation13 | `0x101aa0d8` | `0x138` | `0x1002bacb` | **отсутствует** |
| animation14 | `0x101aa0e4` | `0x13c` | `0x1002bafd` | `0x1002bb0a` |
| animation15 | `0x101aa0f0` | `0x140` | `0x1002bb35` | `0x1002bb42` |
| animation16 | `0x101aa0fc` | `0x144` | `0x1002bb6d` | `0x1002bb7a` |
| animation17 | `0x101ac968` | `0x148` | `0x1002bba5` | `0x1002bbb2` |
| animation18 | `0x101ac974` | `0x14c` | `0x1002bbdd` | `0x1002bbea` |
| animation19 | `0x101ac980` | `0x150` | `0x1002bc15` | `0x1002bc22` |
| animation20 | `0x101ac98c` | `0x154` | `0x1002bc4d` | `0x1002bc5a` |
| animation21 | `0x101ac998` | `0x158` | `0x1002bc85` | `0x1002bc92` |
| animation22 | `0x101ac9a4` | `0x15c` | `0x1002bcbd` | `0x1002bcca` |
| animation23 | `0x101ac9b0` | `0x160` | `0x1002bcf5` | `0x1002bd02` |
| animation24 | `0x101ac9bc` | `0x164` | `0x1002bd2d` | `0x1002bd3a` |
| animation25 | `0x101ac9c8` | `0x168` | `0x1002bd65` | `0x1002bd72` |
| animation26 | `0x101ac9d4` | `0x16c` | `0x1002bd9d` | `0x1002bdaa` |
| animation27 | `0x101ac9e0` | `0x170` | `0x1002bdd5` | `0x1002bde2` |
| animation28 | `0x101ac9ec` | `0x174` | `0x1002be0d` | `0x1002be1a` |
| animation29 | `0x101ac9f8` | `0x178` | `0x1002be45` | `0x1002be52` |
| animation30 | `0x101aca04` | `0x17c` | `0x1002be7d` | `0x1002be8a` |

### Порядок side effects и исключение animation13

На каждом совпадении: прочитать K.value → cdecl engine AllocString через актуальную callback cell10223054 с одним DWORD → caller cleanup4 → записать EAX в выбранный M slot → K.handled=1 → для N!=13 выполнить `INC DWORD PTR [M+188]` → эпилог/RET4. Нет проверки результата AllocString;0 также сохраняется, ключ признаётся обработанным, счётчик обычной ветви увеличивается. Это доказательство поведения caller при return0, не утверждение, что всякий реальный отказ engine безопасно возвращает0.

Конкретная ветвь13: сравнение1002bab3; false→1002badf следующая animation14; success push value1002babf, AllocString1002bac2, store M138 по1002bacb, handled1 по1002bad1, **непосредственный POP EDI1002bad8** и RET4 по1002badc. Между handled и return нет ни INC, ни перехода к общему increment. Соседние ветви12/14 содержат INC по1002baa0/1002bb0a. Полный native содержит ровно29 таких increment instructions. Добавлять счётчик для13 при восстановлении означало бы менять поведение оригинала.

M и K остаются исходными pointers после внешнего вызова. Slot/handled/counter не кешируются как прежние значения перед AllocString: slot перезаписывается EAX, handled перезаписывается1, INC читает текущее DWORD M188 после callback и предшествующих записей. Callback mutation fixtures иллюстрируют эту последовательность, но не утверждают, что штатный AllocString обязательно повторно входит в сущность. Ключевое сравнение1000aba0 само является уже разобранным чистым byte helper, не произвольным реальным callback.

### Дубликаты, gaps, wrap и aliasing

При обычных непересекающихся M/K и без сторонних изменений полей счётчик — прежнее значение плюс количество принятых назначений **кроме13**, по модулю2^32. Он не является числом уникальных заполненных slots и не вычисляется как максимальный N. Повтор animation1 три раза даёт три increment и последнее значение в M108; повтор13 не меняет счётчик. Только animation30 из исходного count0 даёт count1, записывает M17c и не заполняет slots1..29. Все30 различных ключей один раз дают29, независимо от порядка; пропуск13 сам по себе не уменьшает этот итог. Нет cap30, проверки count, сброса всего массива, счётчика/текущей позиции или удаления прежней pooled string. `ffffffff+1→0`, `7fffffff+1→80000000` — именно DWORD INC, не saturating arithmetic.

Native также не проверяет пересечение K с M: если K.handled расположен на M188, запись handled1 предшествует INC и итог равен2, а для13 —1; если handled совпадает с выбранным slot, финальное значение slot будет1, а не AllocString EAX. Это граничные проверки порядка машинных записей, не заявленная нормальная компоновка engine KeyValueData. Invalid pointer читается/пишется без собственного recovery. Дальнейший playback и использование count зависят от других методов; этот разбор не утверждает, что пустые/переполненные slots безопасно проигрываются.

### Unknown fallback и зависимости

После тридцати несовпадений1002be97 PUSH K,1002be98 ECX=M,1002be9a CALL1000dba0, затем эпилог и RET4. Вызов thiscall с одним argument и собственной cleanup4; внешний wrapper дополнительно снимает только свой исходный K при return. Перед base нет принудительного handled0, после base его результат/handled не перезаписываются. Собственные animation slots/count в fallback не меняются **самим wrapper**; inherited helper имеет отдельные writes.

Existing REVIEW1000dba0 CBaseEntity_KeyValueExtensions: movewith→pooled string M18, skill→integer M60, style→integer M64; неизвестный inherited key→handled0. Это не полный ENTVARS parser и не CBaseDelay_KeyValue. Ссылки: `decompiled/server/partial-pass/functions/0x1000dba0.c`, `0x1000aba0.c`, `analysis/graphics/server-effects.md`. Нового REVIEW для этих helper нет. Native AllocString cell10223054 согласуется с закреплённым enginefuncs ABI; engine allocation/lifetime не разворачиваются в эту функцию.

### Бounded native fixtures и пределы

`fixtures_keys.py`: **802 cases /226784 decoded steps /all568 instructions**; hashes PE/body сверяются до интерпретации. Все30 keys/offsets, counters0/1/29/30/INTMAX/INTMIN/ffffffff, AllocString returns0/nonzero/ffffffff, порядок сравнения/записей, fallback, повторные/редкие/обратные назначения, byte aliases и RET4 stack/nonvolatile sentinel checks. Native inline comparisons исполняются интерпретатором; StringEqualsBytes, AllocString и inherited parser — явно замещённые границы. Не тестируются target execution, engine allocator, настоящий base parser, модель/анимационный playback или runtime parity. Полное instruction coverage не означает покрытие всех входов/неопределённого поведения. Подробности и команда воспроизведения — `fixtures_keys.md`.
