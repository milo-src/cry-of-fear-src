# PASS284 — independent identity peer review

Вердикт: фактических расхождений не найдено. Полностью прочитаны четыре canonical C и все native инструкции factory10063a80, ItemInfo10063c90, getter10065d80 и export10065da0:216 байт /60 инструкций. Прочитаны capture, audit и весь fixture/oracle. Авторские файлы не менялись, capture не запускался для перезаписи; DLL только прочитана.

Собственное PE32 отображение подтвердило SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, все55 raw pins,20 canonical C и5 support hashes, все20 native ranges/byte hashes/ASM hashes. Для четырёх identity тел независимо выполнен свежий objdump и сверены все инструкции. Остальные16 ranges здесь только byte-bound, не новый семантический REVIEW.

Независимо проверены236 slots derived/parent и18 отличий. Actual parent101a7804 разрешён через собственный COL/type literal как CBasePlayerWeapon. Derived vptr101b703c/COL101fb6dc/type1021d870/CHD101fb6f0 дают CRevolver с шестью base descriptors; их PMD/contained/flags совпали. Граница118 slots101b7214 начинает weapon_revolver. Inherited Fidget1d4=1001e060 не посчитан собственным. Оригинальные export name/ordinal/function arrays независимо подтверждают пять exports и ordinals242/244/266/309/832; entity thunkE9 ведёт10063a80.

Пять persistence descriptors1021b590..5d0 независимо прочитаны: type12 m_bReloading1fc, m_bWantToEndReload1fd, m_bInsertBullet1fe; type15 m_flInsertTime200; type10 m_iRotation1f8; count1/flags0. Указанная generic width4 и перекрытия сохраняют существующий serializer contract, не подменяют BYTE/WORD gameplay. Три inherited ITEM descriptors140/144/148 подтверждены отдельно.

Factory native возвращает полный private pointer, выделяет208h, сохраняет caller argument rewrites и unsafe NULL paths20c/4. Existing-private path не переписывает vptr/pev. ItemInfo выполняет11 ordered output DWORD stores и один W168=21, затем EAX1/RET4. Name вычислен до writes; alias output=W140 даёт final W168=5, output=W160 перезаписывает прежний ammo pointer числом21. Maxclip5,slot4,position0,weight5,flags0 и exact literal f0e5e2eeebfce2e5f0e000 проверены. CP1251 чтение отмечено как интерпретация, не доказанная runtime encoding.

Getter180 — MOV EAX1/RET, flags/память/receiver не трогает. Пин28-byte consumer100e2410..100e242c сверяется с PE; его CALL180→[P+EAX*4+2514] подтверждает inventory index, не номер suicide animation. Весь consumer или все callers не заявляются вновь разобранными.

Полный fixture прочитан и повторно выполнен:112 случаев /2140 шагов /60 из60 instructions,16 NULL-pev fault cases. Проверены ordered ItemInfo writes, полная byte memory/aliases, caller-slot mutations, return sentinel/соседний DWORD, actualRET cleanup, nonvolatile и flags. Два allocator/engine mocks явные; symbolic address4 store не является выполнением DLL. Fixture берёт инструкции из JSON; их byte binding обеспечен выполненной независимой проверкой/capture/packet verifier. Нет runtime equivalence или процента восстановленных исходников. Остаточных замечаний нет.

## Зафиксированные файлы

- `analysis/server-revolver-controls/capture_identity.py` — `c2a93950953c2f3453b59084a76769571b57e53b3211556ac5dff2b57dba9a9c`
- `analysis/server-revolver-controls/identity.json` — `8b09182efefd2a6763f6cf39c61398c58d5a9b4ffc2cbf4f995ed0523439cc22`
- `analysis/server-revolver-controls/fixtures_identity.py` — `dda317c544433845bb818dfb97b175502748586cef4b088b56e5dfcfa0ac528c`
- `analysis/server-revolver-controls/audit-identity.md` — `7c5427df86051a296132ae4e1c9a245f82672b4518e1c463c2e27e58764cc7dc`
