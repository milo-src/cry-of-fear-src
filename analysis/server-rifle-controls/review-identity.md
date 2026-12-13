# PASS285 — independent identity peer

Вердикт: расхождений не найдено. Полностью прочитаны canonical C и оригинальные native тела ItemInfo10066260, getter100685a0, export100685c0 и ранее REVIEW factory10065db0. Primary:3 тела /124 байта /25 инструкций. Factory support:92 байта /35 инструкций, без нового credit. Прочитаны весь audit-identity.md, capture_identity.py и fixtures_identity.py; авторские файлы не изменены.

## Независимая PE-проверка

Другой проверяющий код самостоятельно отобразил PE32 оригинального `hl.dll`, сверил SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 и все63 raw pins. Свежий bounded objdump каждого из20 сохранённых native ranges совпал с bytes и instruction arrays; проверены SHA20 canonical C и5 support dependencies. Это проверка привязки всех ranges, не утверждение о полном семантическом разборе всех20 данным peer.

COL101fb788/TD1021d8a4/CHD101fb79c и6 base descriptors подтверждают CRifle с actual CBasePlayerWeapon parent101a7804; parent RTTI прочитан отдельно. Все236 slots совпали с таблицами,17 различий точны. Конец101b7648 начинается `weapons_new/rifle/rifle_fire.wav`, а не дополнительным методом. Seven exports проверены по исходным EAT/name/ordinal arrays, включая weapon_rifle833 и шесть decorated callbacks. Стандартные aim12c/130 унаследованы.

Четыре native own descriptors1021b680, их literal names, offsets106/208/200/204, types12/12/10/15,count1/flags0 независимо совпали. Четырёхбайтовая ширина BOOLEAN serializer не подменяет BYTE-операции gameplay. Поддержка существующих Frame/Primary/Reload/Save/Restore корректно не пересчитана. Явное OPEN для неполного прежнего Frame2577B сохранено; скромный прежний REVIEW hold-breath не объявлен полным восстановлением кадра.

## Семантика и ABI

Factory выделяет210h, записывает vptr101b7470 и pev только после успешного allocation; base constructor и Spawn не вызываются. Existing privateData возвращается целиком. CreateNULL доходит до dereference20c; allocationNULL до store address4. Caller argument заменяется resolved pev либо allocated object; plainRET не очищает его. Native export — только five-byte E9 в этот ранее REVIEW factory.

ItemInfo заранее вычисляет classname+S, затем выполняет12 последовательных DWORD stores с W168=11 между out24 и out20. Literal ammo101b77fc равен `rifle\0`. EAX1/RET4, source dereferences до writes, отсутствие bounds/alias guards соответствуют native. Конкретные aliases out=W140→финальный W168=5 и out=W160→ammo pointer overwritten11 сохранены в отчёте и fixtures.

Getter MOV EAX,1/RET не читает receiver и не меняет flags. Raw consumer100e2410..100e242c действительно вызывает virtual180, затем индексирует [P+EAX*4+2514]. Название InventoryChainIndex не смешано с ItemInfo slot4,position0,id11 или scripted animation.

## Повтор fixtures и пределы

Независимый запуск fixtures_identity.py: **112 случаев /2140 шагов /60 из60 инструкций**,16 ожидаемых NULL-pev fault cases. Прочитаны expected memory/store-order assertions, caller-slot overwrite checks, stack canaries, native RET/RET4 cleanup, getter flags, полная таблица12stores и alias tests. Исполняется модель original decoded instructions; только CreateEntity/PvAllocEntPrivateData mocked.

Fixture сам использует JSON instructions и неизменный VM; исходная byte binding подтверждена отдельно этой PE/new-objdump проверкой и packet capture, а не приписана запуску fixtures. Symbolic low-address writes и sparse-memory faults не являются выполнением DLL. Полная allocator/engine/runtime equivalence, arbitrary invalid pointers, исходный source fidelity и процент компилируемых исходников здесь не доказаны.

## Frozen hashes

- `analysis/server-rifle-controls/capture_identity.py`: `a14d9db2f83ded75cc1dd22baea25d65089fcfe41228a10d1d172b0f0f6f376c`
- `analysis/server-rifle-controls/identity.json`: `bdca0b102bcfc91c296352f1cbfb85d6d84601b25d770d04bc6cdc65e2aab9b1`
- `analysis/server-rifle-controls/fixtures_identity.py`: `10c7d25a0a0a91872fb7ef8917a3e9902a9b53c7561dbf1b58ad7f873a7cb425`
- `analysis/server-rifle-controls/audit-identity.md`: `f857a91855034a492c64016cb570b44e24c1464d9004e40210df03ae86c06149`
