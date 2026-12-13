# PASS282 — независимый peer review identity CSwitchblade

Вердикт: native семантика, метаданные и ABI соответствуют оригиналу. Проверены полные шесть canonical C и native тел:10079270,100792d0,10079910,1007a350,1007a4c0,1007a4d0 —118 байт /42 инструкции. Прочитаны capture, audit и весь fixture. Чужие файлы не изменялись, capture не запускался для перезаписи; DLL не загружалась и не исполнялась.

## Независимая PE сверка

Оригинальный SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Собственное отображение PE32 подтвердило37 raw pins, все19 source C pins, четыре support pins и native bytes/hashes всех19 сохранённых ranges. Полная семантическая проверка этого peer ограничена identity6; дополнительные13 ranges здесь только byte-bound, не новый повторный REVIEW. Для identity6 выполнен свежий objdump и прочитаны все инструкции.

Проверены все236 slots derived/parent и ровно16 изменений. Parent101a7804 дополнительно независимо разрешён через его COL/type literal как CBasePlayerWeapon, а не выбран только по адресу в отчёте. Derived vptr101bb808,COL101fc0c4,type1021db8c,CHD101fc0d8 ведут к CSwitchblade и шести указанным bases. Все base descriptors/contained/PMD/flags совпали; граница118 slots101bb9e0 действительно начинается literal weapon_switchblade. Inherited19c1011f640 — WeaponBody. Save/Restore1011f4a0/1011ec20 не пересчитываются.

Оригинальные PE export directory/name/ordinal/function arrays независимо дали BloodFingerprint ordinal21→100792d0, weapon_knife823→1007a4c0, weapon_switchblade836→1007a4d0. Обе последние инструкции E9 ведут10079270, без extra frame. Два native descriptors1021b700/710 соответствуют type12 b_KnifeStance204 и type10 m_iBloodAmount1f8, count1/flags0. Ширина BYTE gameplay не подменяет тип сериализации. Поле P1f08 не получает выдуманного persisted имени.

## Семантические проверки

Factory cdecl и caller-owned argument rewrites сохранены: исходный/разрешённый pev, затем результат allocation. Existing-private branch не вызывает constructor и не переписывает vptr/pev. Allocate208h, отсутствие base constructor, unsafe CreateEntityNULL dereference20c и allocationNULL store4 отражены точно. Возвращается полный private pointer, без нормализации, argument cleanup остаётся caller.

BloodFingerprint — именно трёхбайтовый RET0, не blood producer. Float getter1bc — FLD float0.75 через ST0, без EAX write. Integer getter1cc — MOV EAX1/RET, не inventory slot180 и не float. Native const bits0000403f и slot bindings проверены. Отсутствие runtime caller evidence не скрыто за guessed feature names.

## Fixture повторный запуск и закрытая поправка

Первый и финальный повторные запуски:132 случая /2 062 шага /42 из42 инструкций;24 missing-pev fault cases. Прочитана логика всех ветвей, caller argument canary, cleanup, nonvolatile preservation, low-address symbolic writes и x87 getter с initially empty stack. Внешние CreateEntity/PvAllocEntPrivateData — два явных mocks; instruction binding обеспечивает отдельно проверенный capture/packet verifier, сам fixture не претендует на независимую PE декомпиляцию.

Небольшой пробел первоначального fixture был сообщён root: для ReturnOne RET только считался в trace, без проверки снятия return address. Root добавил проверку plainRET, return sentinel/ESP8000, ESP+=4 и ESP8004/соседний canary. Изменённый код перечитан, финальный запуск повторён успешно с теми же метриками. Замечание закрыто; других расхождений нет.

Это bounded instruction model, не безопасное исполнение опасных native путей, не проверка allocator/engine и не восстановленная компилируемая игра. Реальная исчерпанная x87 stack и exceptions не моделируются; residual EAX не выдаётся за API status.

## Зафиксированные финальные файлы

- `analysis/server-switchblade-controls/capture_identity.py` — `68f34721a3f18fae0893bd3b93724bdfb1d032d2c4e2390503f0291f63b74b89`
- `analysis/server-switchblade-controls/identity.json` — `cd5df32ca60af71781131b8e266fe56c6287a99d759e5ecba0e33d5cc0e128b1`
- `analysis/server-switchblade-controls/fixtures_identity.py` — `6b24654a4438080a3d4e71e3c7dfc030e28c6795a574bc5d431ce56e96750169`
- `analysis/server-switchblade-controls/audit-identity.md` — `49f2aff12b44c5a12c3665f1df2a3102aac4e2c605bc085a89bd1d43d9f3bc05`
