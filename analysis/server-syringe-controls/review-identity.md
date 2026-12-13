# PASS281 — независимый review CSyringe identity

Прочитаны все полные canonical C и оригинальные ASM трёх новых identity bodies: factory `1007a4e0..1007a53c`, getter `1007b5f0..1007b5f6`, export `1007b7a0..1007b7a5` (правые границы исключены). Всего **103 байта / 38 инструкций**. Прочитаны capture, identity JSON, весь audit и fixture script root. DLL не загружался и не исполнялся; авторские файлы при review не изменялись.

## Независимая PE/metadata сверка

SHA256 исходного PE `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` совпал. Отдельный PE32 mapper сверил все 25 raw pins и native bytes всех 12 retained ranges; для трёх identity bodies независимо вызван свежий objdump и сверены все 38 instruction records. Проверены source/support hashes. Полный ручной semantic review остальных девяти тел этим документом не заявляется.

Сверены все **236 slots** CSyringe и actual parent CBasePlayerWeapon, ровно12 differences, включая Holster+14c, Secondary+1a8 и getter+1cc. Таблица CSyringe заканчивается после118 slots; непосредственно дальше начинается model-path literal. COL→TD/CHD, шесть base descriptors, их PMD/attributes и точные RTTI names совпадают с JSON. По исходным PE export arrays независимо подтверждены `weapon_syringe`, ordinal837, target1007b7a0. Native E9 thunk имеет ровно5 байт и передаёт управление factory; расширенный Ghidra C не превращается в дополнительное native тело.

## Поведение и обнаруженное уточнение

Factory использует cached pev в ESI, выделяет200h, пишет vptr101bbb70 и object.pev. Existing private возвращается без проверки класса и без записи объекту. CreateEntityNULL приводит к незащищённому чтению20ch, allocatorNULL — к записи по адресу4 после XOR EAX; эти unsafe пути правильно сохранены. Getter MOV EAX,1 / RET не читает объект и относится к slot1cc, а не inventory180. Полный extent callgraph getter не выводится из одного common-frame consumer.

В первоначальном audit отсутствовало существенное caller-frame side effect фабрики. О нём сообщено root: `[EBP+8]` записывается исходным pev на1007a4e7, resolved pev после CreateEntity на1007a4fe и allocator result на1007a521. Поэтому existing-private branch оставляет в caller argument slot pev, allocation branch — allocated pointer, включая0 при отказе. Это не запись объекту и не дополнительный callee-cleanup; native RET остаётся cdecl plain RET. Уточнение должно сохраняться в итоговом контракте.

## Проверки модели и границы

Root fixture независимо выполнен: **76 случаев / 1348 шагов / 38 из38 инструкций**, включая16 missing-pev read cases. Явные external mocks — CreateEntity и PvAllocEntPrivateData; обращение по адресу4 записывается символически. Это не реальный engine fault/lifetime test.

Дополнительный read-only probe на **48 normal factory/thunk paths** подтвердил вышеописанное содержимое caller argument slot, actual plain-RET stack effect и сохранность следующего caller DWORD. Предыдущий fixture проверял ESP до RET и сохранность регистров, но не эту mutation; сама его проверка не давала ложного результата, её покрытие не охватывало весь caller-frame ABI.

Остальные изученные утверждения audit, metadata и fixture limits соответствуют native. Root добавил точный caller-slot paragraph и assertions caller slot / соседнего DWORD / actual RET effect. Исправления прочитаны; повторный запуск снова дал76/1348/all38. Замечание закрыто, оставшихся фактических расхождений нет. Исторические пакеты, каталог и ресурсы игры не изменялись.

Проверенная итоговая редакция:

- `audit-identity.md` SHA256 `e0644cd93153b8640afa82dd2b9f1ad301d2f1493ea2f4b88005c004679fe2ad`.
- `fixtures_identity.py` SHA256 `9e5f851bd28b77d6489867a9a0736ff277c035a62ad17dd8e5e37111d539ed09`.
