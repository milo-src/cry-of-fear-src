# CBreakable / CPushable — создание, перемещение и ресурсы

Pass62. Только статический разбор оригинального server `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых адресов; 19 сохранённых C и 19 проверенных диапазонов ASM. Поддерживающие Save/Use/Touch не получают отдельного REVIEW в этом пакете. Игра не запускалась; соответствие поведения восстановленной реализации здесь не проверяется.

Навигация: [сырые доказательства](evidence.json), [карточки каталога](notes.json), [проверка](verify.py). Материальные ударные звуки: [выбор и precache](../server-gib-shooter-lifecycle/contract.md), [воспроизведение](../server-gib-collision/contract.md). Общий формат save descriptors: [сериализация](../server-serializer/contract.md). Родительская связь: [parent tree](../server-parent-tree/contract.md).

Обозначения: E — объект ящика/разрушаемого блока; V = `[E+4]` — entvars; O — воздействующий объект; G = `[10223188]`; S = `[G+98]` — строковая база. Смещения hex. `f32` — округление до binary32 после операции; ordered-сравнение исключает NaN.

RTTI подтверждает CBreakable → CBaseDelay → CBaseEntity и CPushable → CBreakable → CBaseDelay → CBaseEntity; все mdisp=0. Vtable `101cb060`/`101cb3ec`: +30 Precache `100ad400`/`100ad5b0`, +40 ObjectCaps `100ad3d0`/`100ad3e0`. Для следующего прохода: +2c Spawn `100ad910`/`100adac0`, +34 KeyValue `100acb90`/`100ace50`, +38 Save `100ad850`/`100ad8b0`, +3c Restore `100ad7d0`/`100ad810`; CPushable +e4 Touch `100adea0`, +e8 Use `100ae060`. Снимок первых 71 слота не определяет полный размер vtable.

Таблица CBreakable `10214528` содержит 10 записей: `m_Material` ec/type10, `m_Explosion` f0/type10, `m_angle` f8/type0, `m_iszGibModel` fc/type1, `m_iszSpawnObject` 100/type1, `m_iRespawnTime` 104/type10, `m_iInitialHealth` 108/type10, `m_iInitialRenderAmt` 10c/type10, `m_iInitialRenderMode` 110/type10, `m_iszWhenHit` 118/type1. Во всех count=1/flags=0. Таблица CPushable `102145c8`: `m_maxSpeed` 120/type0 и `m_soundTime` 124/type15, также count=1/flags=0. Поля f4 (индекс модели) и 11c (последний индекс звука) отсутствуют именно в этих собственных таблицах; это не утверждение о всех побочных механизмах сохранения. В ENTVARS `flags` 1a8 имеет descriptor type0, хотя Move проверяет его побитово; не исправлять тип дескриптора на основании SDK.

Открытая очередь: перечисленные Spawn/KeyValue/Save/Restore/Touch/Use, повреждение, разрушение, возрождение, engine collision и фактическое воспроизведение звука. Capture поддержки не равен завершённому разбору этой очереди.

## 0x100abfc0 — CBreakable_Factory

Создаёт private data CBreakable размером 0x11c либо возвращает уже привязанный объект; 92 байта native-кода, cdecl(entvars*), результат в EAX.

Если вход V=NULL, вызывает CreateEntity через 10222f9c и при успехе берёт edict+80. Затем читает V+20c; существующий edict+7c возвращается без проверки класса, vtable или повторной инициализации. Иначе вызывает PvAllocEntPrivateData(edict,0x11c) через 10223044. При успехе записывает только vtable 101cb060 и V в объект+4. Нулевое заполнение, Spawn, загрузка ресурсов и собственные поля здесь не инициализируются явно.

Отказы не являются аккуратным NULL-return: после неудачного CreateEntity будет чтение NULL+20c, после неудачного allocation ветка 100ac014 обнуляет EAX и пишет V по адресу EAX+4. Артефакты Ghidra `iRam00000004`/возврат void нельзя переносить буквально вместо native control flow и результата EAX.

## 0x100ac020 — CPushable_Factory

Создаёт private data CPushable размером 0x128 либо возвращает существующую привязку; 92 байта, cdecl(entvars*), результат EAX.

Порядок такой же, как у CBreakable_Factory: необязательный CreateEntity, чтение V+20c и edict+7c, затем allocation. Отличаются размер 0x128 и vtable 101cb3ec. В successful allocation пишутся только vtable и объект+4=V; maxSpeed, soundTime и lastSound здесь явно не задаются. Existing-private ветка ничего не перезаписывает и не проверяет RTTI.

Сохраняются те же небезопасные ветки NULL: чтение V+20c при провале создания и запись по NULL+4 при провале allocation. Функция не вызывает конструктор CBreakable отдельным вызовом, Spawn или Precache.

## 0x100ae110 — func_breakable_ExportThunk

PE export func_breakable (ordinal 572) — только пятибайтовый JMP в CBreakable_Factory 100abfc0.

Байты `e9 ab de ff ff` передают исходный стек без собственного prologue/epilogue. Развёрнутое тело фабрики в C декомпиляции — результат обработки thunk; это не второй экземпляр фабричной логики и не второй allocation. Отдельный REVIEW нужен для маршрута map classname → export → factory.

## 0x100ae120 — func_pushable_ExportThunk

PE export func_pushable (ordinal 589) — пятибайтовый JMP в CPushable_Factory 100ac020.

Байты `e9 fb de ff ff`; стек и результат EAX принадлежат вызываемой фабрике. Не путать развёрнутую Ghidra C-декомпиляцию с фактическим размером thunk и не добавлять второй Spawn/constructor.

## 0x100ad150 — CPushable_Move

Передаёт скорость воздействующего объекта ящику, различает толкание/перетаскивание и регулирует звук движения; thiscall(O*,int push), RET8, 637 байт. Это физика перемещаемого предмета, а не PM_Move игрока.

На входе сохраняет O.V в EDI до любых virtual callbacks; O=NULL не проверяется. Если O.flags&0x200, groundentity ненулевой и groundentity+80 равен текущему E.V, действует отдельная ветка стоящего сверху объекта. При signed E.waterlevel>0 и signed E.watertype>-17 выполняет только `E.vz=f32(double(O.vz)*double(0.1)+double(E.vz))`. Затем всегда возвращается, в том числе если водные условия не выполнены: нет horizontal transfer, IsPlayer, ограничения скорости или звука.

Иначе вызывает O.virtual+d0 (IsPlayer). Для игрока push!=0 требует хотя бы один бит 0x28 в младшем байте сохранённого O.V.button: IN_FORWARD=8 или IN_USE=32. На земле O.flags&0x200 коэффициент равен float1. В воздухе нужны текущие E.waterlevel>=1 и E.watertype>-17; коэффициент равен float0.1 (cdcccc3d), иначе return. Для неигрового объекта коэффициент float0.25, без проверки кнопок и воды. При push==0 коэффициент преобразуется в double, умножается на double0.5 и округляется обратно во float. Имеет значение только zero/nonzero аргумента, а не строго 0/1.

Далее последовательно по X, затем Y записывает `E.v = f32(f32(O.v*factor)+E.v)`; O.V остаётся снимком входного указателя, E.V перечитывается. На этой ветке Z не изменяется. Защиты от O==E нет. Горизонтальная длина L вычисляется из полученных X/Y: float-квадраты и float-сумма, double sqrt, округление L во float. При ordered отрицательной сумме вместо SQRTSD вызывается CRT 1016be90; для NaN остаётся аппаратная sqrt-ветка.

Ограничение скорости действует только при push!=0 и ordered L>E.maxSpeed(+120). X берётся из снимка до ограничения, умножается на загруженный maxSpeed и делится на L; Y и maxSpeed читаются заново, затем та же последовательность float multiply/divide. Равенство и NaN пропускают cap. Нет проверки maxSpeed на положительность/конечность: отрицательный предел при нулевой длине может привести к 0/0. Сохранённая L после ограничения не пересчитывается.

Для неигрового объекта на этом всё. Для игрока новые E.vx/vy копируются DWORD-записями в исходный O.V, Z не копируется. Затем берётся снимок G.time, float-вычитание E.soundTime(+124) и double-сравнение результата с точным сохранённым double0.7 (666666666666e63f). Только ordered delta>0.7 разрешает звук; равенство и NaN возвращают. При разрешении soundTime сразу получает снимок time, ещё до RNG/звукового callback.

Если прежняя, до cap, L ordered>0 и текущий E.flags&0x200, вызывается RandomLong(0,2), индекс сохраняется в E+11c, затем sound helper 100fc9f0 получает edict, channel1, pushbox[index], volume float0.5, attenuation float0.8, flags0, pitch100. Иначе используется старый E+11c и тот же helper с volume0, attenuation0, flags0x20, pitch100 — остановка последнего звука. Массив 1021451c содержит debris/pushbox1.wav, pushbox2.wav, pushbox3.wav. Bounds check индекса отсутствует; даже stop-ветка ждёт того же таймера. Sound pointer выбирается перед свежим чтением E.V/edict; RNG callback может менять состояние.

Связь аргумента подтверждена поддерживающими native callers: Touch100adea0 исключает classname, равный worldspawn, и вызывает Move(other,1); Use100ae060 вызывает Move(activator,0) для движущегося игрока при отсутствии spawnflags0x200. Неигровой/NULL activator у Use идёт в отдельный breakable callback при spawnflags0x80. Эти callers пока только поддерживают интерпретацию push; их полные контракты остаются в очереди.

## 0x100ad3d0 — CBreakable_ObjectCaps

Возвращает нулевую маску возможностей; 15 байт, thiscall без stack args, слот vtable+40.

Перед возвратом читает E+14 (parent); если ненулевой, вызывает parent.virtual+40 с ECX=parent. Возвращённая маска родителя отбрасывается, затем XOR EAX,EAX. Побочный эффект callback сохраняется. Не заменять на чистый return0 и не объединять маски с parent.

## 0x100ad3e0 — CPushable_ObjectCaps

Возвращает ровно 0x10, соответствующее FCAP_CONTINUOUS_USE; 18 байт, слот vtable+40.

Как CBreakable, сначала при E+14!=NULL вызывает parent.virtual+40, затем безусловно перезаписывает EAX=0x10. Нет OR с родительскими flags, проверки spawnflags или наследования иных возможностей. Имя бита сверено с cbase.h; исходное значение подтверждается native immediate.

## 0x100ad400 — CBreakable_Precache

По материалу загружает звуки разрушения и модель обломков, затем ресурсы необязательного spawn object; 382 байта. Пользовательская модель заменяет стандартную модель, но не отменяет предшествующую загрузку звуков.

Материал E+ec выбирает unsigned switch0..8 через 100ad580. Точные ветки по raw table и строкам: 0/7 → glassgibs.mdl и bustglass1/2.wav; 1 → woodgibs.mdl и bustcrate1/2.wav; 2 → metalplategibs.mdl и bustmetal1/2.wav; 3 → fleshgibs.mdl и bustflesh1/2.wav; 4 → cindergibs.mdl и bustconcrete1/2.wav; 5 → ceilinggibs.mdl и bustceiling.wav; 6 → computergibs.mdl, сперва buttons/spark5.wav и spark6.wav, затем debris/bustmetal1.wav и bustmetal2.wav; 8 → rockgibs.mdl и bustconcrete1/2.wav. Все модели имеют префикс models/, все bust-звуки debris/. Каждый звук проходит SafePrecacheSound10116a30 в указанном порядке. Не определять соответствие материала по порядку физических basic blocks: glass находится 100ad495, wood100ad41e, flesh100ad43f.

Для значения вне0..8, включая отрицательное, default100ad521 загружает ESI из [ebp-4]. Это входной ECX, сохранённый PUSH ECX в100ad403, то есть указатель this, а не NULL и не неинициализированный local. При отсутствии custom model этот указатель позже попадёт в SafePrecacheModel как char*. Не придумывать корректный default-модельный путь вместо такого поведения оригинала.

После switch заново читает E.material и вызывает MaterialPrecache100ad0b0 для ударных звуков; значение может отличаться от первоначального после callbacks. Затем ненулевой E.m_iszGibModel(+fc) заменяет выбранный путь на S+string_t. Вызывает SafePrecacheModel10116990. После возврата сначала читает E.m_iszSpawnObject(+100) в ECX, затем сохраняет EAX в E+f4, включая нулевой результат. Если предварительно загруженный spawn string ненулевой, вызывает10119790(S+string_t). Нет SetModel или Spawn самого разрушаемого блока.

Поддерживающий10119790 создаёт временную named entity, вызывает её virtual Precache(+30), когда private data доступен, и удаляет исходный edict. При NULL edict или EntOffsetOfPEntity==0 выдаёт ошибку и возвращается; ветка ненулевого edict с нулевым offset не достигает удаления. Полное восстановление engine allocator/precache и resource existence этим пакетом не заявляется.

## 0x100ad5b0 — CPushable_Precache

Всегда загружает три звука перемещения, затем при spawnflags0x80 выполняет CBreakable_Precache; 61 байт, слот vtable+30.

Цикл читает указатели массива 1021451c, 10214520, 10214524 и вызывает SafePrecacheSound10116a30 по одному в порядке pushbox1/2/3.wav. Следующий указатель читается после предыдущего callback. Конец массива — 10214528, начало следующей таблицы данных, а не четвёртый звук.

После трёх вызовов заново получает E.V и проверяет младший byte spawnflags+1a4&0x80. При нуле возвращается; иначе восстанавливает регистры и делает tail JMP100ad400 с ECX=E. Загрузки breakable-модели/звуков для обычного неразрушаемого pushable в этом теле нет.
