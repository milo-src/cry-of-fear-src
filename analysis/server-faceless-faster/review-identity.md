# PASS276 — independent identity review

Вердикт: фактических расхождений в `p276_identity_capture.py`, `audit-identity.json` и шести function sections `audit-identity.md` не найдено. Файлы root не изменялись.

Независимый read-only PE parser заново прочитал исходную DLL, проверил SHA-256, самостоятельно разобрал PE32 headers/sections и сопоставил 87 raw pins. Проверены все 580 vtable slots (435 derived + 145 actual CBaseMonster), COL/type/CHD/base array и все base descriptors, точные границы таблиц и их следующий DWORD. Списки own overrides совпадают полностью: CFaceless 12, CFacelessV 13, CFaster 14. Все три непосредственно наследуют CBaseMonster, а не друг друга. Save 38 и Restore 3c тождественны parent: 100c1ec0 / 100c19a0. Пустой save_tables корректно ограничен отсутствием собственного wrapper/consumed table; не заявляет отсутствие inherited serialization.

Прочитаны все шесть полных native и canonical C тел: три фабрики по 92 байта/35 инструкций и три export thunks по 5 байт/одной инструкции; всего 291 байт / 108 инструкций. Native bytes и native/source hashes совпали. Фабрики cdecl возвращают полный EAX, выделяют 36c, повторно используют существующий private pointer без type check; только новая успешная allocation получает vptr и pev. Создание NULL приводит к dereference +20c, allocation NULL — к записи через 4. Native не содержит constructors, zeroing, Spawn или инициализации deadline. Expanded C у thunk не означает дополнительного allocation body.

PE export directory независимо разрешён: monster_faceless ordinal 685 → 10039e40 → 100393e0; monster_facelessv ordinal 686 → 1003ab90 → 10039e50; monster_faster ordinal 687 → 1003d690 → 1003ca00. Хвостовые JMP сохраняют исходную cdecl frame и её аргумент.

Поле private368 не объявляется persistent; реальные class-local save descriptors не выдуманы. Звуковое имя Faster slot22c в root тексте ограничено выбором файла и не заявляет вызов из Killed. Новых игровых/DLL execution проверок, full-game equivalence или restored-source completion review не утверждает.
