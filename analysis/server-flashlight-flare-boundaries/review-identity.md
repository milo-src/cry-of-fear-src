# PASS277 — независимая проверка identity/ammo boundaries

Проверены `audit-identity.md`, JSON, capture и fixtures. Все семь primary C и native тел прочитаны полностью:129 bytes /45 instructions. Ошибок в identity, ABI, полях или описанных unsafe paths не найдено. Исходная DLL не исполнялась, файлы автора не менялись.

Независимый PE parser закрепил SHA256 оригинала `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Проверены все150 raw pins с hashes, семь primary raw/hash/C hash и точный повторный objdump instruction list, пять RTTI/COL/CHD/base arrays,497 vtable entries с границами и полным пересчётом parent deltas,57 native save records с именами/типами/offset/count/flags. Export directory независимо разрешён: weapon_flare ordinal818→1003f520→tail100186e0; weapon_flashlight ordinal819→100402c0→tail1003f530.

## Существенные выводы

- CFlashlight101af2bc и CFlare101a7bbc — два прямых наследника actual CBasePlayerWeapon101a7804, по118 slots. Подтверждены12 Flashlight overrides. Ammo101af198 непосредственно наследует CBaseEntity101a2360:72 против71 slots. Поэтому AddAmmo1003f5f0 (+11c) и ObjectCaps1003fc60 (+40) относятся к Ammo, не Flashlight; соседство адресов не меняет ownership. Общие helpers могут встречаться и в других ammo tables.
- Flashlight slot180→100402a0 возвращает полный индекс1, не bool predicate. Полностью прочитан bounded native consumer100e2410..100e242c: CALL virtual180 непосредственно предшествует `[player+eax*4+2514]`. Дополнительные WeaponBox interpretations сверены с существующими REVIEW, без нового полного разбора этих callers.
- AddAmmo1003f5f0 — MOV EAX,1/RET4 без memory access. Прочитан bounded DefaultTouch1011c5e0..1011c649: player/Use gates предшествуют PUSH исходного O и CALL ammo.virtual11c; затем полный TEST EAX. Константный успех не равен самостоятельной выдаче ammo.
- Native Weapon record именует W1f4 именно m_iDefaultAmmo, type10 INTEGER. Flashlight наследует Weapon/Item serialization. Flare three-field descriptors сохраняют перекрывающиеся type12/count1 offsets1f8/1f9 и TIME1fc; fixture или review не превращает их в bool8. Ammo m_iCurrCaps — собственное dc, не Item108.
- Factory1003f530 кэширует входной entvars в ESI. Existing private возвращается без RTTI или initialization. Новый allocation1f8 пишет только vptr101af2bc и pev. При CreateEntity NULL последующий `[NULL+20c]` остаётся; при allocation NULL EAX0 далее участвует в `[EAX+4]=ESI`. Нельзя описывать failure как safe NULL return. Оба exports — единственные E9 tail jumps, а не expanded allocation из Ghidra C.
- Reload1003fd20 — RET0 без нового EAX; InventorySlot100402a0 — MOV EAX,1/RET. ObjectCaps1003fc60 возвращает полный `[this+dc]|2`, без записи поля; OR меняет flags. Все cleanup формы подтверждены native.

## Fixtures и пределы

Повторный запуск: PASS142 cases /330 steps /all8 instructions четырёх выбранных тел,27 bytes. Проверяются точные RET/RET4/RET0 формы, sentinel и ESP cleanup, полный EAX, прочие регистры, отсутствие writes и caps bit matrix. Factory и exports не включены в этот instruction subset; их полный native/C audit остаётся статическим. Runner берёт instructions из JSON и закрепляет immutable VM hash; standalone не перечитывает PE, поэтому общий packet должен сохранять capture/verify evidence linkage (здесь выполнено независимо).

RTTI, таблицы и raw pointer scan не доказывают reachable callers или runtime correctness. Отсутствие1003e780 во всей Flare vtable подтверждено; полный LE32-negative scan в этом review повторно не запускался и не расширяется до отсутствия вычисляемых callers. Existing Save/Restore, CFlare factory, serializers и inventory consumers остаются support-only: новый credit им не добавлен. Проверка не вносит изменений в игру, каталог или исторические пакеты.
