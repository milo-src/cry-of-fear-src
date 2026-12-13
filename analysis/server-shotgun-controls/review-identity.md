# PASS283 — independent identity peer review

Вердикт: фактических расхождений не найдено. Прочитаны все четыре полных canonical C и native тела: factory1006ca00, ItemInfo1006ccc0, getter1006ecf0, export1006ed10 — 216 байт /60 инструкций. Полностью прочитаны capture, audit и fixture. Чужие файлы не изменялись, capture не запускался для перезаписи; исходная DLL только прочитана.

Независимое PE32 отображение подтвердило исходный SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, все49 raw pins,20 canonical C hashes,5 support pins и native bytes/hashes всех20 ranges. Дополнительные16 ranges здесь только byte-bound, не новый семантический REVIEW; для четырёх identity тел независимо выполнен свежий objdump и сверены все инструкции.

Все236 derived/parent slots и19 изменений совпали. Actual parent101a7804 дополнительно разрешён через его COL/type name как CBasePlayerWeapon. Derived vptr101b8e9c, COL101fbaac, type1021d998 и CHD101fbac0 подтверждают CShotgun и шесть base descriptors; их PMD/contained/flags сверены. Конец118 slots101b9074 действительно начинается literal weapon_shotgun. Полные исходные export arrays независимо подтверждают четыре имени, ordinals170/267/311/834 и адреса. Factory/export plain RET/tail JMP, размер204h, caller argument rewrites и unsafe NULL paths отражены точно; возвращаемый EAX не теряется из-за Ghidra void.

Четыре native descriptors1021b6c0..6f0: TIME15 m_flNextReload1fc, INTEGER10 m_fInSpecialReload1c8, точный повтор TIME15 m_flNextReload1fc, TIME15 m_flPumpTime1c4; count1/flags0. Дубликат сохранён. Inherited ITEM integer descriptors140/144/148 связаны с suicide state/buttons, не с entvars. Save/Restore и прежние Primary/Reload не пересчитываются.

ItemInfo native выполняет ровно11 output DWORD writes и один W168 write в указанном порядке; classname pointer вычислен до всех stores. Полный EAX1/RET4, ammo literal bytes и aliasing эффекты подтверждены, flags24 действительно записывается0. Getter180 возвращает3, не animation ID: независимо прочитан 28-byte native consumer100e2410..100e242c, CALL180 затем индексирование [P+EAX*4+2514]. Остальная функция consumer не объявлена заново разобранной.

Fixture повторно выполнен:112 случаев /2140 шагов /60 из60 инструкций,16 missing-pev faults. Прочитаны все oracle проверки, ordered ItemInfo writes, полное memory comparison с aliasing, caller sentinel/соседний DWORD, cleanup и nonvolatile сохранение. Только CreateEntity/PvAllocEntPrivateData — explicit mocks; address4 write символический, не исполнение небезопасного original code. Getter проверяет actual RET и сохранение flags; factory return/caller-slot изменения учтены. Fixture получает декодированные инструкции из JSON; их PE binding обеспечивает отдельно выполненная независимая проверка и capture/packet verifier. Это bounded model, не game runtime или компилируемые исходники.

## Проверенные файлы

- `analysis/server-shotgun-controls/capture_identity.py` — `064c23e076740d85be38526cbf065acfadc0cb86848c1affe3f6d3c85a23cfa3`
- `analysis/server-shotgun-controls/identity.json` — `321ec73aee14100cec2ead8e1b94804535074923e13331292f77371a7b92b7e5`
- `analysis/server-shotgun-controls/fixtures_identity.py` — `5df9dffdacc15518cac4da3a7e4a26cab883edacdd33b1ef44777c9622037f4e`
- `analysis/server-shotgun-controls/audit-identity.md` — `f4c16be052934414219fc22913efe7052f77dabf2210b644815b4ab0b7f95b72`
