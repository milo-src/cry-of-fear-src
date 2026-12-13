# PASS294 — связи эффекта Stranger с игроком

Статический supporting audit, **0 новых REVIEW**. Оригинальный `hl.dll` SHA256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` только прочитан.
Основное тело `100e2560..100e2a26` (1222 байта, 304 инструкции) и canonical C прочитаны;
его полный контракт и статические проверки принадлежат основному пакету; fixtures
исполнения не созданы. Здесь закреплены связи,
а не объявлено полное восстановление PostThink, игрока либо визуального результата.

## Вход из игрока и включение Stranger

| Связь | Доказательство | Граница вывода |
|---|---|---|
| CBasePlayer | Factory `100125e0` выделяет `0x281c`, пишет vptr `101a4da8`; COL `101f8a7c` → type descriptor `1021c818`, имя `.?AVCBasePlayer@@` | Factory переиспользует существующий private pointer без RTTI cast; не доказательство типа произвольного аргумента |
| PostThink | Player vtable `+250` → `100ead70`; его пролог `100ead8c MOV EDI,ECX`; локально `100ee754 MOV ECX,EDI`, `100ee756 CALL100e2560` | Прочитаны пролог и непосредственное окно вызова, не все пути огромного PostThink; прежний частичный статус сохранён |
| Alive / damage | Player vtable `+bc` → `10013560`, `+64` → `100f6030` | Alive перечитан полностью; TakeDamage используется как прежний scoped dependency, не новая полная проверка |
| Producer | Полное прежнее тело Stranger Think `100762b0`, 96 байт: после отдельных handle разрешений/IsPlayer/factory, `100762f7 CMP BYTE[player+1f04],0`; при нуле `10076300 MOV BYTE[player+1f04],1`; затем tail-JMP `100c0430` | Повторные handle разрешения могут вернуть разные объекты; no-NULL guard на промежуточном private и отсутствие повторного IsPlayer сохраняются |
| Consumer | `100e2582` требует ненулевой BYTE[player+1f04]; `100e2979` очищает его, когда поиск не нашёл подходящего Stranger | Поле теперь связано с данным proximity/pulse handler; это предложенное поведенческое имя, не восстановленное авторское имя поля |

Сохранённый baseline4451 содержит прежнюю честную запись Think «consumer неизвестен».
Эта запись неизменна в `prior_reviews.txt`; текущий audit устанавливает дополнительную
связь и не переписывает исторические доказательства. Saved C `100ead70` содержит
прямой `FUN_100e2560()` (строка 1943 в закреплённом файле).

Exact-target overlapping scan E8/E9 rel32 по file-backed PE sections дал один кандидат
`100ee756`, независимо подтверждённый корректным окном CALL. DWORD равный `100e2560`
не найден. Это **не** доказательство единственности всех возможных callers: computed,
indirect и runtime references не исключены; необследованные участки PostThink не закрыты.

## Помощники и ABI

`101186b0`, cdecl(startPrivate, originPointer, radiusFloat), plain RET: startNULL
становится edictNULL; иначе берёт `start.pev.edict(+20c)`. Вызывает engine pointer
`10222f88` с radius/origin/start. Ненулевой edict проверяется через engine
`10223060`, затем возвращается `edict+7c`. Это **одна** попытка поиска: NULL private
превращается в NULL и завершает цикл вызывающего, внутреннего пропуска таких объектов нет.
Геометрический критерий engine sphere query здесь не раскрыт. Primary передаёт радиус250
и свежую позицию игрока, startNULL сначала и прошлый private при продолжении.

`10017790`, thiscall(handle), plain RET: `10017ba0` получает pointer/serial из
handle и возвращает edict только при pointer!=NULL и совпадении `[edict+4]` с
`[handle+4]`. После этого читается private `[edict+7c]`; он вправе быть NULL.
Не очищает handle, не проверяет lifetime/free/private validity. Primary разрешает
Stranger enemy-handle `+184` и сравнивает возвращённый private с самим игроком.

`10119c00`, cdecl(recipient, RGBVectorPointer, durationFloat, holdFloat, alpha, flags):
строит локальные16 байт вызовом `10119cc0`, затем `10119d40`. Plain RET, stack cleanup
принадлежит caller. Builder выполняется даже при recipientNULL. Полные тела обоих
помощников перечитаны: duration/hold идут через `101166d0(value,4096)` и uint16,
сохраняются float32; RGB truncate→lowBYTE; alpha lowBYTE; flags rawDWORD.
Write требует recipient!=NULL и ненулевой полный EAX virtual+d4; отправляет
MessageBegin(1, ScreenFadeID[10226720], NULL, recipient.pev.edict), три SHORT и
четыре BYTE, затем tail MessageEnd. Conversion helper101166d0 — прежний dependency,
не новый полный native audit здесь. Primary даёт чёрный RGB, duration0.5,
hold1, alpha64/96/128/192 и flags0; клиентский blending этим не доказывается.

`100fc9f0`, cdecl(edict, channel, sample, volume, attenuation, flags, pitch), plain RET:
при BYTE10226489!=0 масштабирует volume через double0.25→float32, кроме **pointer**
равного literal101a8e8c `player/morphine_dream.wav`. Не string comparison.
Если sample начинается `!`, выполняет resolver100fe300; при failure печатает,
иначе передаёт разрешённое имя в engine10222fbc; только sentence-путь затем
вызывает1011a220(originalSample,edict+88). Для обычного heartbeat нет resolver
и дополнительного1011a220. Primary передаёт channel0, volume1, attenuation0.8,
flags0, pitch100 и буквальный ресурс **`stranger/st_hearbeat.wav`** (именно такая
орфография в оригинале). Поэтому слышимая громкость может стать0.25; нельзя
приравнивать исходный аргумент1 к окончательной engine-громкости при global gate.

`10013560`, конкретный Player Alive: `pev.deadflag(+174)==0 && pev.health(+164)>0`,
полный результат0/1; unordered/NaN сравнение здоровья не проходит. Основной вызов
по virtual+bc остаётся виртуальным, эти сведения относятся к закреплённому CBasePlayer.

## Skill producer, состояния и общая переменная

`100afc74 PUSH101cdfc0` → `100afc79 CALL100fc6c0` →
`100afc7e FSTP DWORD10226830`. Literal — **`sk_stranger_damage`**. Это окно внутри
прежнего RefreshSkillData100af810; полный Refresh не переанализируется здесь.
Прежний100fc6c0 строит baseName+decimal index[10226728], читает engine cvar и
возвращает ST0; FSTP сужает в float32. Никакое конкретное значение ресурса/default
не утверждается. Primary свежо читает10226830 в `100e2a06` перед virtual+64.

| Поле/глобаль | Прямо подтверждённые операции primary | Ограничение |
|---|---|---|
| Player BYTE+1f04 | Ненулевой gate; clear0 при отсутствии подходящего кандидата | Producer выше; остальные writers не заявлены исчерпанными |
| Player BYTE+1ea4 | Ненулевое значение немедленно исключает обработку | По прежнему TakeDamage тоже guard; оригинальное имя не назначено |
| Player FLOAT+1f00 | Сравнения `now > deadline`; запись now+1/.75/.5/.25 по distance bands | Первый путь ADDSS1, остальные double addition→float32; equality/NaN не проходят ordered gate |
| BYTE10226474 | Общий gate, установка1 при pulse, clear0 **после** sound callback | Это один адрес глобально, не поле игрока. Потенциальное межигровое взаимодействие подтверждено общим storage, сценарий в игре не воспроизводился |
| Stranger BYTE+180 mask20 / BYTE+9 | Исключающие проверки перед признанием кандидата | Здесь закреплены offsets/маска, без нового полного восстановления этих состояний |
| FLOAT10226830 | Свежий аргумент величины урона | Полученный skill damage ещё проходит конкретный Player TakeDamage; не гарантирует равный decrement HP |

Подходящим считается живой объект с exact classname `monster_stranger`, ненулевым
результатом virtual78, enemy-private==player и пройденными двумя byte gates.
BH «найден» ставится **до** distance bands: нулевая/NaN/out-of-band дистанция может
сохранить BYTE1f04, не запустив pulse. Общий gate10226474 и локальный BL предотвращают
более одного нового pulse за данный вызов. Fade для подходящей distance band не
зависит от того, разрешён ли новый pulse cooldown-ом. Отложенный heartbeat проверяет
строгое now>deadline и общий gate; это не прямое одновременное действие с установкой.

При BL!=0 primary отдельно дважды вызывает engine entity-offset0 lookup, каждый
результат переводится в entvars (+80, либо NULL). Первый используется как attacker,
второй как inflictor; затем virtual+64 получает `(secondWorld, firstWorld, skill, 0)`.
Не заменять эти callbacks одной cached выборкой и не приписывать damage непосредственному
Stranger attacker. Callback side effects и конечные HP/armor/results принадлежат
отдельным контрактам; реальный gameplay/звук/экран здесь не запускались.

## Воспроизводимость и границы

`support_capture.py` читает оригинальный PE и закреплённые canonical C, использует
immutable selected `prior_reviews.txt`, а не текущий изменяемый каталог. Stdout-only
JSON: `raw`, `ranges`, `dependencies`, `prior_reviews`, `identity`, `callers`,
`skill_binding`, `field_links`, `counts`. 41 raw pins, 20 dependencies, 15 prior
snapshots; 13 ranges — десять полных support bodies и три частичных окна. Source
SHA256 сохранены и для неполностью разобранных зависимостей; сам факт hash не
объявляет их полноценно разобранными. Native/source primary закреплены root capture.

Проверка: exact byte-for-byte stdout replay совпал с `support.json`; отдельный PE
mapper подтвердил все41 pins и13 ranges (984 байта / 321 инструкция), source hashes
и все15 snapshots сверены с frozen baseline4451. SHA256/size/mtime24 зависимостей,
оригинала и собственных артефактов не менялись при replay.

Нет новых fixtures в supporting task, DLL не исполнялась, original/resources/game,
старые пакеты и центральный каталог не изменены. Ограничения engine callbacks,
переиспользования factory private, partial PostThink, непросмотренных иных writers
и source/decompiler ABI сохранены явно. Основной PASS294 может дать REVIEW только
самому100e2560 после своего полного audit, а не всему перечисленному графу.
