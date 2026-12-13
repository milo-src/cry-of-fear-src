# PASS277 — Flashlight / Flare identity и соседние ammo helpers

Оригинальная server hl.dll: SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны все семь назначенных полных C/native тел: **129 байт / 45 инструкций**. `audit-identity.json` содержит native/C hashes, полное ASM, 45 точных instruction anchors, 150 raw pins, экспортные записи и ранее разобранные зависимости. `p277_identity_capture.py` выполняет только чтение PE и objdump; DLL не загружается и не исполняется. Адреса и смещения ниже hex, длины и количества — decimal.

# Точное владение и наследование

`CFlashlight` имеет vptr `101af2bc`, COL `101fa464`, размер allocation `1f8`. Actual parent vptr `101a7804` принадлежит `CBasePlayerWeapon`, а не другому оружию с похожими методами. Обе таблицы содержат 118 слотов. Flashlight заканчивается на `101af494` (следующий DWORD начинает строку), parent — на `101a79dc` (следующий COL pointer). RTTI chain: CFlashlight → CBasePlayerWeapon → CBasePlayerItem → CBaseAnimating → CBaseDelay → CBaseEntity; base PMD и имена закреплены raw records.

Полное сравнение даёт ровно 12 own overrides: `2c→1003ff10`, `30→1003fc70`, `13c→1003f780`, `144→1003f670`, `14c→1003f800`, `158→1003f850`, `180→100402a0`, `1a4→1003fce0`, `1a8→1003fd30`, `1c0→1003fd20`, `1c4→10040210`, `1d4→1003f6c0`. Inherited scheduler +8 = `1011f680`; animation +198 = `1011f5d0`. Own TurnOn/TurnOff direct helpers `10040190` / `10040110` уже разобраны и не добавляют новый credit.

`CFlare` имеет vptr `101a7bbc`, COL `101f9050`, allocation `200` в уже REVIEW фабрике `100186e0`. Это другой прямой наследник того же CBasePlayerWeapon. Таблица из 118 слотов заканчивается на `101a7d94` (следующий COL). Отличия от Weapon: `2c→1003ee20`, `30→1003e950`, `38→1011f200`, `3c→1011ea60`, `13c→1003dc00`, `144→1003d6a0`, `14c→1003dc60`, `158→1003df70`, `1a4→1003e9f0`, `1a8→1003ebf0`, `1c4→1003f470`, `1cc→1001ec70`, `1d4→1003d940`. Эти связи не превращают уже REVIEW тела в новые primary.

Важно: `1003f5f0` и `1003fc60` принадлежат **CBasePlayerAmmo**, а не CFlashlight. Actual RTTI vptr `101af198`, COL `101fa418`, TypeDescriptor `1021d190`; прямой parent CBaseEntity actual vptr `101a2360`, 71 слот. Ammo имеет 72 слота до `101af2b8`, где находится COL pointer следующего Flashlight. В общих 71 слотах изменены `2c→1011f7d0`, `38→1011ed20`, `3c→1011e720`, `40→1003fc60`, `f0→1011e5a0`; добавленный слот `11c→1003f5f0`. Полностью проверены 497 entries пяти таблиц (118+118+118+72+71), а не только выбранные prefix.

# Persistence и поля

Flashlight не добавляет own Save/Restore wrappers: слоты 38/3c унаследованы `1011ede0` / `1011e7a0`. Это не означает отсутствия сохранения: inherited native Weapon table `1021b328` содержит 27 records, Item table `1021b188` — 26. Обе таблицы и все имена здесь raw-pinned как support, без повторного REVIEW. В частности `W+1f4` носит точное имя **m_iDefaultAmmo**, type 10 INTEGER; нельзя переименовать его в battery только по соседству flashlight-кода. `W+128` — m_iSprintState, `W+140` — m_iSuicideState, `W+160` — m_pPlayer, `W+168` — m_iId. Timer fields +1cc/+1d0/+1d8 — native TIME type 15. Повторяющиеся Item descriptors m_iSprintIdleAnim1 по +158 с типами 10 и 15 сохранены как есть.

Flare own persistence уже разобрана в `server-flare-descriptor-save`: Save `1011f200`, Restore `1011ea60`, table `1021b820`, три records count1/flags0: m_bThrowing +1f8/type12, m_fNextBurnTime +1fc/type15, m_bThrown +1f9/type12. Native serializer type12 имеет DWORD-контракт, поэтому диапазоны первых/третьих bool полей перекрываются с соседними байтами; не заменять эти descriptors неперекрывающимися bool8. Это support действующего контракта, а не новый разбор serializer.

Ammo own persistence использует уже REVIEW Save `1011ed20`, Restore `1011e720` и table `1021b4d8`: единственный record `m_iCurrCaps`, object+dc, type10 INTEGER, count1, flags0. Ammo caps+dc нельзя смешивать с Item caps+108 или полем weapon объекта по тому же числовому смещению.

# Граница flare helper 1003e780

Адрес `1003e780` отсутствует во всей CFlare vtable. Exact LE32 pointer scan всех raw PE sections не обнаружил ни одной ссылки. Это ограниченное отрицательное свидетельство: оно не доказывает dead code, отсутствие вычисляемых указателей или всех внешних callers. По одному сходству с последовательностью Particle-пакетов Spawn нельзя назначить этому helper slot или утверждать, что Spawn его вызывает. Его собственные 451 байт разбирает root отдельно; здесь только identity boundary.

## 0x1003f520 — weapon_flare_ExportFactoryThunk

Экспорт weapon_flare хвостовым переходом передаёт исходный аргумент уже разобранной фабрике CFlare.

Полное тело `[1003f520,1003f525)` — пять байт, одна инструкция `JMP 100186e0`. PE export ordinal 818 независимо прочитан из directory и закреплён вместе с name/ordinal/function-RVA cells. Нет собственного CALL, RET, преобразования аргумента, Spawn или инициализации эффектов. Сохраняются cdecl(entvars*) и полный EAX фабрики. Сохранённый C разворачивает factory pseudocode, но это не дополнительное native allocation тело.

Actual support factory `100186e0` выделяет 200 байт и ставит vptr101a7bbc только на новой успешной allocation. Уже существующий private pointer возвращается без проверки RTTI. Ошибочные CreateEntity/allocator paths остаются небезопасными по ранее подтверждённому контракту; export не исправляет их. Фабрика не учитывается повторно.

## 0x1003f530 — CFlashlight_GetOrCreatePrivateData

Возвращает существующий private object либо выделяет CFlashlight размером 0x1f8 и связывает его с entvars.

Полный диапазон `[1003f530,1003f58c)`, 92 байта / 35 инструкций. ABI cdecl(entvars*), обычный RET и полный pointer EAX; ESI/EBP сохраняются. Входной P кэшируется в ESI. При NULL вызывает engine CreateEntity через `[10222f9c]`; ненулевой edict превращается в P=edict+80. Затем P.edict+20c и edict.private+7c: ненулевой private возвращается без проверки класса, vptr, размера и без нового initialization.

Иначе cdecl PvAllocEntPrivateData через `[10223044]` получает `(edict,1f8)`, cleanup8. При успехе пишутся только vptr `101af2bc` и object+4 = сохранённый P. Caller argument slot переиспользуется под промежуточный P/allocation, но это не дополнительный output-аргумент. Constructor, memset, Spawn, модель, звуки, default ammo и таймеры самим телом не инициализируются.

При неудаче CreateEntity остаётся NULL P, далее читается `[P+20c]`. NULL edict передаётся allocator. При NULL allocation EAX явно обнуляется, после чего выполняется запись `[EAX+4]=ESI` на `1003f586`. Нормальная ветка existing private перескакивает эту запись. Ghidra void/iRam00000004 не оправдывают описание безопасного NULL-return.

## 0x1003f5f0 — CBasePlayerAmmo_AddAmmo_ConstantSuccess

Базовый ammo callback возвращает успех, не выдавая боеприпасов и не обращаясь к объектам.

Полное тело `[1003f5f0,1003f5f8)`: `MOV EAX,1; RET 4`. Один stack argument игнорируется, ECX не читается, flags не меняются. Возвращается полный DWORD1, а не только AL. Actual CBasePlayerAmmo slot11c связывает функцию с AddAmmo; она не является Flashlight predicate.

Роль подтверждена ранее разобранным native DefaultTouch `1011c5e0`: сначала O.virtuald0, resolve player и допуск `ammo.pev.iuser4==1` либо Use bit0x20 в `(button | released | pressed)`. Затем `1011c63e PUSH EDI` передаёт исходный O, receiver — ammo, `CALL [vtable+11c]`; `TEST EAX,EAX` выбирает success/failure disposition. Поэтому константа1 разрешает success-путь только после caller gates; сама не проверяет player, reserve или capacity и не прибавляет ammo. Дальнейшие respawn/remove решения принадлежат caller/правилам. Здесь повторно не засчитывается полный DefaultTouch.

## 0x1003fc60 — CBasePlayerAmmo_ObjectCaps_StoredOrTransitionBit

Возвращает сохранённые caps боеприпаса с принудительно установленным bit0x02, не изменяя само поле.

Полное тело `[1003fc60,1003fc6a)`: `MOV EAX,[ECX+dc]; OR EAX,2; RET`. Thiscall без stack arguments. Все остальные 31 бита сохраняются, включая старший; результат не нормализуется в bool, object+dc не записывается. NULL receiver не защищён. OR изменяет flags, поэтому no-op semantics на flags здесь не заявляются.

Actual Ammo slot40 и native descriptor1021b4d8 доказывают ObjectCaps и имя m_iCurrCaps. Тот же адрес используется другими ammo tables, в том числе CGlockAmmo; ownership не эксклюзивен. Числовой mask2 соответствует SDK имени FCAP_ACROSS_TRANSITION в закреплённом `external/hlsdk-portable/dlls/cbase.h`; само тело доказывает OR2, а не успешное выполнение перехода карты. В ранее разобранном ammo lifecycle поле может хранить2 или10, но getter сохраняет любые raw bits; нельзя заменить его выдачей одного фиксированного набора capabilities.

## 0x1003fd20 — CFlashlight_Reload_NoOp

Собственный Reload slot Flashlight ничего не делает и не определяет новый результат.

Полный диапазон `[1003fd20,1003fd23)` — единственная инструкция `RET 0`. Actual slot1c0 отличается от Weapon parent и соответствует reload callback в существующих weapon contracts. Ни ECX, ни память, ни stack arguments не читаются; EAX, ST0 и flags не изменяются. Это не boolean false и не нормализованный статус успешной перезарядки. Callee не снимает дополнительные аргументы, кроме return address. Название callback не означает наличие механики reload у фонаря.

## 0x100402a0 — CFlashlight_InventorySlot_One

Всегда выбирает inventory chain с индексом 1.

Полное тело `[100402a0,100402a6)`: `MOV EAX,1; RET`. Receiver, память, input EAX и аргументы игнорируются; flags сохраняются. Это actual Flashlight slot180, не boolean CanDrop или CanDeploy.

Native consumer `100e2410` после `CALL [vtable+180]` на `100e241f` использует полный EAX в `[player+eax*4+2514]`. Уже разобранные WeaponBox `1011d350` / `1011e390` аналогично используют этот slot для отдельной цепочки box. Следовательно значение1 имеет доказанный смысл индекса, а не только truthiness. Сам getter не ищет и не вставляет предмет, не задаёт HUD position, не выдаёт оружие и не проверяет bounds.

## 0x100402c0 — weapon_flashlight_ExportFactoryThunk

Экспорт weapon_flashlight передаёт исходный кадр вызова фабрике CFlashlight без дополнительной логики.

Полное тело `[100402c0,100402c5)` — `JMP 1003f530`, пять байт / одна инструкция. PE export ordinal819 подтверждён оригинальными name/ordinal/function-RVA records. Cdecl argument и полный EAX, reuse/allocation branches и unsafe failures наследуются от фабрики. Expanded saved C не добавляет собственный allocation, Spawn, включение света или network effects.

# Проверки и пределы

Bounded fixtures для четырёх малых тел (`1003f5f0`, `1003fc60`, `1003fd20`, `100402a0`) исполняют все их **27 байт / 8 инструкций**, включая точный RET/RET4/RET0 stack cleanup: **142 случая / 330 шагов / 8 из 8 инструкций**. Проверены полный EAX, no-op сохранность, отсутствие memory writes, все одиночные bits и их дополнения для caps, arbitrary ignored receivers/arguments. Это original decoded instructions из JSON через SHA-pinned interpreter, а не перевод C. Новая фабрика и оба export thunks имеют полный статический разбор, но не заявляются fixture-executed.

RTTI identity не доказывает безопасность существующих private pointers. Подтверждённые save tables не означают идеальный roundtrip при перекрывающихся полях. Внешние engine dispatch, actual DLL execution, runtime игры и процент восстановленных компилируемых исходников здесь не проверялись. Исторические пакеты, каталог и игровые ресурсы не изменялись.
