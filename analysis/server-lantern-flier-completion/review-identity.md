# PASS278 — independent identity review

Проверены `audit-identity.md/.json` и capture. Полностью прочитаны четыре canonical C и native тела:109 bytes /40 instructions. Семантических ошибок не найдено. Файлы root не изменялись, DLL не исполнялась.

Независимый PE parser проверил исходный SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`,100 raw pins с hashes, все primary bytes/native hashes/C hashes и повторно декодированный точный instruction list. Независимо разобраны обе RTTI/COL/CHD/base arrays и все236 slots с границами; пересчитаны все11 отличий CLantern от actual CBasePlayerWeapon. Проверены53 inherited save records, их native names, types, offsets, counts и flags. Export directory разрешена независимо: weapon_lantern ordinal824→10050ad0, E9 target10050050.

Подтверждены существенные границы:

- CLantern vptr101b2024, allocation1f8, actual parent101a7804; собственных Primary+1a4 и Reload+1c0 overrides нет. Нельзя автоматически назначить Lantern Flashlight toggle или отдельный no-op Reload. Save/Restore остаются inherited1011ede0/1011e7a0.
- Factory10050050 возвращает existing private без RTTI/size checks; успешный allocation пишет только vptr/pev. CreateEntity NULL ведёт к дальнейшему `[P+20c]` при P0. Allocator NULL ведёт к EAX0 и store[EAX+4]=ESI на100500a6. Это не safe NULL-return. Полный EAX, cached ESI и reused caller argument slot описаны верно. Expanded thunk C не означает второе native allocation тело.
- ShouldWeaponIdle10050940 и InventorySlot10050ac0 оба MOV EAX,1/RET, но их роли различны. Bounded native1011da74..1011da95 полностью прочитан: после virtual1cc/TEST EAX идёт отдельное сравнение idW168==11h перед virtual1c4. Lantern Spawn/ItemInfo записывают10decimal=0ah. Поэтому constant true не доказывает достижимость Idle через этот generic action tail.
- Inventory slot180 действительно используется как полный индекс: bounded caller100e2410..100e242c уже независимо прочитан в PASS277 и его raw fragment снова закреплён/проверен здесь. Имена getter не следует превращать в CanDrop или CanDeploy.
- W1f4 native m_iDefaultAmmo и остальные inherited names сохранены. Повторяющиеся/перекрывающиеся descriptors не «исправлены»; tables остаются support-only, без повторного REVIEW сериализаторов.

Для этих четырёх identity bodies отдельные fixtures в scope не заявлены. Подтверждение относится к статическому чтению и raw/ABI/metadata связям. Bounded caller snippets не заменяют полный повторный разбор generic frame, не доказывают все callers и не дают runtime/source equivalence. Нового primary credit сверх четырёх назначенных тел этот review не создаёт.
