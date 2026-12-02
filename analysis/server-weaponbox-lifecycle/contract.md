# CWeaponBox: создание, патроны, подбор и очистка

Статический разбор оригинального hl.dll, SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Полные сохранённые C и native ranges перечислены в evidence.json; capture.py повторяет извлечение без выполнения DLL, verify.py независимо сопоставляет PE bytes. Исполняемая реализация игры не изменяется. Имена CWeaponBox подтверждены RTTI и экспортом Kill. Сохранённый псевдокод не является исходником оригинала.

Обозначения: B — CWeaponBox, V=B+4 — entvars pointer; O — получатель; W — предмет. Native save table задаёт weaponmodel@dc (STRING, 1), m_rgpPlayerItems@e0 (CLASSPTR, 6), m_rgiszAmmo@f8 (STRING, 32), m_rgAmmo@178 (INTEGER, 32), m_cAmmoTypes@1f8 (INTEGER, 1). Это поля объекта, не одноимённые entvars. Vtable 101e614c: Spawn+2c, Precache+30, KeyValue+34, Save+38=1011f560, Restore+3c=1011eca0, Touch+e4. Save/Restore этого класса здесь не закрываются. Частичная таблица CBasePlayer101a4da8 связывает +8c с100daf10, +94 с100e04d0, +bc с10013560, +d0 с100135b0. Префиксы vtable не доказывают полную длину класса.

## 0x1011b470 — CWeaponBox_Factory_ReuseOrAllocate1FC

Создаёт private data CWeaponBox размером 0x1fc либо возвращает уже существующий private pointer edict; существующий класс не проверяет. cdecl(entvars*), полный EAX, обычный RET.

При NULL аргументе вызывает CreateEntity (engine slot21), при успехе V=edict+80. Затем D=V+20c; если D и D+7c ненулевые, возвращает прежний private pointer. Иначе PvAllocEntPrivateData(D,1fc), затем записывает vptr101e614c и V в объект+4. Не вызывает Spawn, не очищает ammo arrays/counter, не задаёт classname. Нулевая инициализация аллокатором здесь не доказана.

Ошибки не превращать в безопасный NULL-return: отказ CreateEntity оставляет NULL V перед чтением V+20c; отказ private allocation ведёт к XOR EAX,EAX и записи V по адресу EAX+4. ESI/EBP восстанавливаются, аргумент убирает вызывающая сторона. Native 1011b470..1011b4cb.

## 0x10120390 — weaponbox_ExportJump_CWeaponBoxFactory

Экспорт weaponbox ordinal841 — пятибайтный JMP1011b470 с сохранением аргументов и соглашения вызова фабрики.

Не отдельный конструктор, Spawn или инициализация инвентаря. Export directory/EAT/name/ordinal и байты E9DBB0FFFF проверяются отдельно. Фактическое поведение и ошибки — в карточке1011b470.

## 0x1011d260 — CWeaponBox_GiveAmmo_NamedSlots

Добавляет патроны в именованные слоты 1..31; thiscall(count, const char* name, maxCarry, int* outSlot), RET10h. Возвращает индекс, -1 при отказе существующего слота или 32 при полном массиве. Не обновляет m_cAmmoTypes.

Поиск идёт с индекса1. Первый пустой name прекращает поиск немедленно: совпадающее имя после дырки не ищется. Непустые имена сравниваются через1017bcbb; default ASCII ветка складывает регистр, другая ветка зависит от CRT locale. Полные comparator ranges сохранены как support, без заявления отдельного восстановленного C файла.

Для совпадения сначала записывает outSlot (если ненулевой), затем delta=signed_min(count, wrap32(maxCarry-old)). При count!=0 и delta<=0 возвращает -1, уже изменив outSlot. Иначе сохраняет wrap32(old+delta), возвращает индекс. При count=0 и old>maxCarry допустимо уменьшение old до maxCarry. Overflow/clamp отсутствуют; signed comparisons и 32-битная арифметика существенны.

В пустой слот записывает count без ограничения maxCarry, включая отрицательные значения; nameID=входной pointer минус текущая stringbase. Не копирует строку и не вызывает AllocString: пригодность pointer/lifetime обязан обеспечить caller. nameID0 снова выглядит пустым. При полном массиве AlertMessage(1,"out of named ammo slots\n") и EAX32; outSlot не изменяется. Индекс0 этим методом не используется, хотя IsEmpty/Touch его проверяют.

## 0x1011d4e0 — CWeaponBox_IsEmpty_HeadsAndNames

Возвращает полный EAX1 только если все шесть голов списков оружия и все 32 идентификатора имён патронов равны нулю; иначе EAX0. thiscall без stack arguments, RET.

Проверяет B+e0..f4, затем B+f8..174, включая ammo index0. Не смотрит количество патронов, m_cAmmoTypes или weaponmodel; не проходит по цепочкам и не проверяет валидность указателей. Имя при нулевом количестве делает контейнер непустым; количество без имени не учитывается. Touch в конце не вызывает эту функцию.

## 0x1011df70 — CWeaponBox_KeyValue_AmmoEntryBudget

Считает входящий key/value записью патронов, пока signed m_cAmmoTypes<32. thiscall(KeyValueData*), RET4; обработанные попытки расходуют счётчик даже при отказе PackAmmo.

kv.value+8 преобразуется1016b55e (обёртка десятичного atoi/atol), kv.key+4 передаётся pfnAllocString slot67. Возвращённый count заранее лежит на стеке для следующего PackAmmo(nameID,count); это НЕ второй аргумент AllocString, несмотря на артефакт декомпиляции. После PackAmmo без проверки EAX увеличивает B+1f8 и пишет kv.handled+c=1. Дубликат, неверное количество, неизвестный ammo type и заполнение реальных слотов не откатывают счётчик.

При signed counter>=32 выводит AlertMessage(1,"WeaponBox too full! only %d ammotypes allowed\n",32), оставляет handled и counter как были, не вызывает base KeyValue. Отрицательный counter проходит signed gate. Бюджет32 попытки не равен31 доступному GiveAmmo слоту. Подробные CRT parsing/overflow зависимости не закрываются этой карточкой.

## 0x1011e330 — CWeaponBox_PackAmmo_ValidateThenIgnoreGiveResult

Проверяет имя и количество, вызывает GiveAmmo, но после вызова всегда возвращает EAX1, независимо от результата внутреннего добавления. thiscall(string_t name,int count), RET8.

Нулевой name даёт AlertMessage(1,"NULL String in PackAmmo!\n") и EAX0. Иначе сначала ItemInfo_MaxAmmoCarryByStringId1011e250(name), даже если count неположительный. max==-1 либо signed count<=0 возвращает0. Затем GiveAmmo(count,currentStringBase+name,max,NULL) и безусловный1; возвращаемые -1/32 игнорируются. Успех PackAmmo не доказывает добавление патронов.

Carry helper уже разобран отдельно: case-sensitive поиск primary/secondary ammo names в32 ItemInfo rows. Это отличное от default case folding GiveAmmo сравнение. Здесь нет аллокации строк или изменения m_cAmmoTypes.

## 0x1011e0f0 — CWeaponBox_Kill_ScheduleContentsThenRemoveBox

Экспорт CWeaponBox::Kill ordinal158 планирует удаление предметов во всех шести цепочках, затем передаёт сам контейнер cleanup10119900. thiscall без аргументов, RET; не немедленное освобождение всех объектов.

Для каждого W загружает его vptr, пишет W.Think+78=101028e0 SUB_Remove, вызывает сохранённый virtual+8 с float0.1. Лишь ПОСЛЕ callback читает W.next+164. Heads и next не очищает; нет защиты от циклов, изменения цепочки или lifetime внутри callback. Нельзя заменить чтение next на кэширование до callback без изменения семантики.

Затем cdecl10119900(B): отдельно разобранная cleanup-цепочка, в том числе отметка FL_KILLME40000000 и сброс targetname; это не inline engine RemoveEntity. Ammo arrays, Touch/Use здесь не очищаются. Поведение virtual scheduler зависит от конкретного W и остаётся внешним контрактом.

## 0x1011e500 — CWeaponBox_Precache_DefaultModel

Передаёт единственный путь models/w_weaponbox.mdl в10116990, затем POP ECX и RET. Не читает индивидуальное поле weaponmodel контейнера.

Обёртка10116990 отдельно разбиралась в world-bootstrap: проверяет resource через engine и precache по своей ветке. Этот метод не гарантирует существование ресурса или успешную загрузку; EAX после вызова побочный результат, не отдельный доказанный boolean API. Размер native тела12 bytes.

## 0x1011f8a0 — CWeaponBox_Spawn_DefaultPhysicsAndModel

Вызывает virtual Precache+30, задаёт movetype6, solid1, renderfx99, передаёт одинаковый shared vector pointer10222f34 для min/max в SetSize1011a030, затем pfnSetModel с models/w_weaponbox.mdl. thiscall без аргументов, RET.

V перечитывается между записями и после callbacks. Два vector arguments поставлены на стек заранее; после SetSize и SetModel суммарно убираются20 bytes. Shared vector находится в writable zero-fill области: доказан адрес, а не неизменное значение (0,0,0) во время игры.

Не инициализирует головы/патроны/counter, не пишет B.weaponmodel, не вызывает DropToFloor или SetOrigin и не назначает Think/Touch/Use локально. Полное состояние после engine calls требует их контрактов; нельзя выводить bounds из default модели.

## 0x1011f950 — CWeaponBox_Touch_AmmoThenDestructiveItemTransfer

Подбирает контейнер только при его FL_ONGROUND200, player/alive получателе и разрешённом Use; сначала передаёт патроны, затем извлекает оружие из шести цепочек. thiscall(other), RET4. Передача не транзакционная, отказ не возвращает состояние назад.

Сначала проверяет B.V.flags, затем O.virtual+d0 и свежий O.virtual+bc, без NULL O guard. Для конкретного CBasePlayer это IsPlayer=1 и deadflag==0 плюс ordered health>0; NaN отклоняется при masked FP exception. Затем требуется B.V.iuser4==1 либо (O.V.button | O.pressed22b0 | O.released22b4)&20. При точном case-sensitive B.V.model==models/weapons/lantern/w_lantern.mdl и наличии у O weapon_lantern (100e2380) весь подбор прерывается до переноса.

Ammo loop проходит все индексы0..31 с непустым name. Сохраняет O.vptr до maxCarry helper1011e250. На стеке заранее оставляет четвёртый аргумент0, затем вызывает virtual+94(count,name,maxCarry,0); для CBasePlayer100e04d0 четвёртый аргумент — BYTE suppressPickupText. Декомпиляция, показывающая только три аргумента, неполна. maxCarry=-1 здесь не отсекается. Name/amount читаются после helper; EAX GiveAmmo полностью игнорируется. После вызова name и amount обнуляются ВСЕГДА, включая отказ и нулевое реально добавленное количество.

Оружие: W=head; head=W.next записывается ДО preflight и AddPlayerItem. Копирует B.weaponmodel в W.strwmodel+10c и W.V.model+b8; B.V.message в W.V.message; W.V.flags |= B.V.flags со всеми битами. Затем this=O вызывает100e2f80(W). При EAX0 выходит из ВСЕЙ Touch: ранее переданные ammo и извлечённый W не восстанавливаются, финальный звук/удаление B не выполняются. Это локальное отсутствие rollback, а не доказанная утечка памяти во всех callback сценариях.

Preflight success вызывает свежий O.virtual+8c(W). Ненулевой EAX вызывает свежий W.virtual+164(O), результат игнорируется. Нулевой EAX не возвращает W в список и не останавливает цикл; duplicate path AddPlayerItem может намеренно вернуть0. Далее head перечитывается из памяти. После всех шести цепочек без IsEmpty/счётчика успешных выдач звучит weapon_get.wav через100fc9f0(O.edict,3,sample,1.0,0.8,0,100), затем B.Touch+7c=0 и10119900(B). Даже изначально пустой допустимый контейнер доходит до этого финала.

Support preflight100e2f80 связывает weapon_ classname/script lookup с100dad40 и сообщением inventoryfull; полный граф инвентаря и возможные побочные эффекты callback требуют своих карточек. Сохранённые contracts inventory-release/drop/item-rules/item-pickup/player-inventory ограничивают интерпретацию. Не заявляется полное восстановление save/restore, всех derived item callbacks, CRT locale или поведения движка.
