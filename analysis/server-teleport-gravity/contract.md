# PASS216 — trigger_teleport, trigger_gravity и сравнение векторов

Статический разбор оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять прежних pending C-записей прочитаны полностью и сопоставлены с полными native bodies; пять уже известных зависимостей включены для проверки связей. Новых исходных C, запуска игры, изменения ресурсов и подтверждения runtime parity нет. Сохранённый C — результат REA/Ghidra12.1.4, не оригинальные исходники.

## 0x10111760 — CTriggerTeleport_Touch_AbsoluteOrLandmarkRelative

TeleportTouch, export317, thiscall(H,T), RET4, полный диапазон10111760..10111bf9. Проверяет FL_CLIENT8/FL_MONSTER20 у сохранённого T.pev, затем master H17c, затем фильтр10109c40(H,сохранённый T.pev), затем ищет назначение по H.pev.target1cc. После успешного назначения ищет опорную сущность по H.pev.message1d8; её наличие выбирает относительный перенос, отсутствие — абсолютный. Поиск10118590 включает специальные имена и fallback targetname; это не только буквальный поиск targetname.

Порядок отказов: исходный V=T.pev; `(V.flags & 0x28)==0` немедленно возвращает, даже если netname или category flags допускают иной объект. Затем Master10119060(H17c,T) должен вернуть ненулевой полный EAX; затем CanTouch10109c40(H,V) должен вернуть ненулевой EAX. Поэтому разрешённые фильтром func_pushable/прочие объекты без CLIENT/MONSTER всё равно сюда не проходят. Master имеет собственные правила missing/special/inverted names из server-targets. Здесь нет локальных проверок T на NULL, здоровья или alive. Поля H.pev перечитываются после вызовов.

Назовём D=Find(0,stringbase+H.pev.target), L=Find(0,stringbase+H.pev.message). D==NULL возвращает без второго поиска и переноса. Второй поиск выполняется даже при message string_t==0: отдельного short-circuit нет; L==NULL означает абсолютную ветку, а не отказ. Не проверяются classname, тип опорной точки, совпадение D/L/T/H, уникальность цели или отсутствие препятствий в назначении. Нельзя добавлять эти условия как будто они были в оригинале.

Абсолютная ветка10111ace: скопировать D.pev.origin в локальный vec3; вызвать T.virtual+d0 (IsPlayer); если неноль, вычесть свежий T.pev.mins.z (e4) из Z; затем добавить float1.0 для всех допущенных T. SetOrigin10119fe0(T,&local) происходит ДО установки angles/velocity. Затем свежие T.pev.angles50..58 получают свежие D.pev.angles. В T.pev.basevelocity2c..34 копируется writable shared vector10222f34/38/3c, затем свежий basevelocity копируется в velocity20..28. Это чтение shared storage, не три непосредственных нулевых константы. Второй прямой IsPlayer(T): если неноль, скопировать D.angles в T.v_angle74..7c и записать свежий T.fixangle=1. При обычном нулевом shared vector это останавливает движение; его неизменность не следует из тела функции.

Относительная ветка10111809: delta=(D.origin−L.origin), каждый компонент float32 SUBSS. Сравнить **L.angles с D.angles**, передав ECX=L.pev+50 и stack arg=D.pev+50 в10108b60. Ghidra скрывает ECX: нельзя читать этот вызов как «углы D ненулевые». Только ordered equality всех трёх компонентов пропускает поворот. Если углы равны, SetOrigin(T,T.currentOrigin+delta) без смещения mins/+1, без изменения velocity/basevelocity/angles/v_angle в этом теле.

При отличающихся углах: dYaw=float32(D.yaw−L.yaw); T.angles.y=float32(dYaw+T.angles.y). Вызывается T.IsPlayer, но native10111887..10111899 не проверяет его результат и не пишет v_angle; вызов нельзя удалить как безвредный, его эффекты неизвестны. В этой ветке нет эквивалента обычного `T.v_angle.y += dYaw`. Получить vecAngles(T.velocity) через1011a8d0, прибавить dYaw к локальному yaw, вызвать MakeVectors10119320. Прочитать свежую скорость T.pev, вычислить length, умножить engine G.forward28/2c/30 на length и записать T.velocity; затем перечитать T.pev и XOR signbit velocity.z. Basevelocity не обнуляется и не поворачивается здесь. Поворот запускается также при отличии только pitch/roll, хотя единственный прибавляемый угол — yaw.

Затем offset=T.currentOrigin−L.currentOrigin (после предыдущих callback). VecToAngles(offset) → MakeVectors(angles) → angles.y+=dYaw → **второй MakeVectors(angles)**. Оба вызова реально присутствуют101119b9/101119d5; первый нельзя молча убрать при восстановлении. Length(offset) и свежий G.forward дают delta.x=(oldDelta.x+forward.x*length)−offset.x; delta.y аналогично; delta.z=(oldDelta.z−forward.z*length)−offset.z. Новое положение — свежий T.origin+delta, передаётся SetOrigin. Сохранять именно этот порядок float32 сложений/вычитаний, а не сводить алгебраически к D.origin+rotatedOffset: для конечной точности и меняющих состояние callback это не тождественная программа. Нет нормализации yaw к360, clamp, проверки конечности или локального ограничения длины.

Арифметика длины: квадраты компонент через MULSS, затем ADDSS. Для скорости порядок `(vx²+vy²)+vz²` (101118dd..101118f0); для offset `(oy²+ox²)+oz²` (101119e9..101119ff). Полученный float32 расширяется до double, при ordered negative вызывается CRT1016be90, иначе SQRTSD; результат сужается до float32. NaN идёт в SQRTSD при продолжающемся FP execution. Компоненты forward умножаются через MULSS; Z скорости инвертируется битовым XOR80000000 (включая знак нуля/NaN). Это не доказательство всей семантики engine VecToAngles/MakeVectors или CRT sqrt.

Обе успешные ветки сходятся10111bb1: **сохранённый в начале V**, а не свежий T.pev, получает flags&=~0x200 (FL_ONGROUND) и fixangle=1; даже не-игрок получает эту запись. Затем FireTargets10101ff0(stringbase+свежий H.pev.noise1ec,T,H,USE_TOGGLE3,0.0). Noise здесь имя цели, не EmitSound; native save metadata всё равно FIELD_SOUNDNAME17. Локальной проверки noise!=0 нет. Вызов происходит после переноса/сброса ONGROUND. Нет установки cooldown, Touch=NULL, удаления H, очистки target или однократного ограничения. Engine spatial linking, Touch повторность/рекурсия и последствия смены T.pev не установлены этим статическим разбором.

SetOrigin dependency10119fe0: cdecl(T,vec), сам вызывает IsPlayer и при ненуле пишет12 байт в T+618..620 перед pfnSetOrigin(T.pev.edict,vec), engine slot28/10222fb8. Поэтому в абсолютной ветке имеются три player-предиката с учётом этого helper, в относительной — один или два. Простое присваивание origin теряет engine callback и кэш. VecToAngles helper1011a8d0 вызывает slot10/10222f70 в локальный scratch, возвращает out в EAX; MakeVectors10119320 — JMP slot19/10222f94. Тела и прежние контракты приложены; engine implementation и дальнейшие потребители player618 остаются отдельной задачей.

## 0x10108b60 — Vector3_NotOrderedEqual

thiscall(lhs,rhs), RET4, полный64-байтный диапазон10108b60..10108b9f. Возвращает полный EAX0 только если все три float компонента ordered equal; на первом отличии или unordered сравнении возвращает EAX1. В телепорте lhs=L.angles, rhs=D.angles. Это сравнение двух произвольных векторов, не IsZero и не длина/epsilon.

Каждый компонент: UCOMISS → LAHF → TEST AH,44 → JP в return1. Для equal исходные ZF=1/PF=0 дают TEST44 значение40 с нечётным parity, поэтому продолжается следующий компонент; less/greater дают0, unordered даёт44, оба имеют чётный parity и ветвятся. +0 и−0 равны; равные бесконечности равны; NaN даёт1 при продолжающемся FP execution. Short-circuit означает, что последующие компоненты не читаются после первого несовпадения. Никаких NULL checks.

## 0x101111c0 — CTriggerTeleport_Spawn_InitThenInstallTouch

thiscall(H), RET,17 байт101111c0..101111d0. Вызывает InitTrigger1010ba80(H), затем устанавливает H.Touch7c=10111760. Это native Spawn-slot2c таблицы CTriggerTeleport101e30a0.

InitTrigger устанавливает SOLID_TRIGGER1/MOVETYPE_NONE0, вызывает engine SetModel и скрывает кисть EF_NODRAW80 при showtriggers ordered==0; отдельные углы превращает в movedir через10102b80. Подробный прежний контракт server-changelevel-lifecycle и полный helper ASM приложены. Spawn не вызывает собственный Precache/Use/Think, не меняет gravity, wait, target/message/noise и не устанавливает cooldown. Не переносить настройки видимости в TeleportTouch.

## 0x101089d0 — CTriggerTeleport_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта101089d0..10108a2b. Если pev==NULL, вызывает engine CreateEntity и при успехе берёт edict+80; если V.edict существует и edict.private7c ненулевой, возвращает его EAX без переинициализации. Иначе вызывает PvAllocEntPrivateData(V.edict,180), пишет vptr101e30a0 и pev в private+4; Spawn автоматически не вызывается.

Повторяет проверенную фабричную схему PASS214/215. CreateEntity failure оставляет NULL V и далее разыменовывает V+20c; allocation NULL ведёт к записи [0+4], а не к безопасному возврату. Между allocation и RET только две явные store: vptr и pev; заполнение прочих полей нельзя приписывать фабрике. RTTI .?AVCTriggerTeleport@@; vslots:4=10017110,8=1000e1f0,2c=101111c0,30=1000df90,34=10102480,38=10102b20,3c=10102890,40=1010e940. Save/Restore и KeyValue унаследованы и связаны с прежним server-toggle-persistence; никаких новых сериализуемых полей фабрика не объявляет.

## 0x10115fd0 — Export_trigger_teleport_FactoryTail

Export trigger_teleport, ordinal802; полный body ровно5 байт E9→101089d0. Tail jump сохраняет caller argument/return address, выполняя фабрику CTriggerTeleport.

Ghidra разворачивает похожее тело фабрики в C, но native не содержит второго allocation или самостоятельной логики. Считать отдельно export-запись корпуса, не дополнительную механику телепортации.

## 0x1010b640 — CTriggerGravity_Touch_CopyGravityForPlayer

GravityTouch, export141; thiscall(H,T), RET4,48 байт1010b640..1010b66f. Вызывает T.virtual+d0 (IsPlayer), проверяет полный EAX. При ненуле перечитывает H.pev и T.pev и копирует DWORD H.pev.gravity11c в T.pev.gravity11c без преобразования; при нуле возвращает без записи.

Здесь нет Master, CanTouch, classname/netname/category filter, проверки iuser1, alive/health, cooldown или FireTargets. Нет сохранения прежней gravity, exit-handler или восстановления default в этом теле. Значение не ограничивается диапазоном и копируется битово, включая0/отрицательные/NaN. Действие engine/pmove при конкретном gravity и возможный reset другими writers не выведены из Touch. Не добавлять teleport/master-фильтры в гравитационный триггер ради единообразия.

## 0x10110d70 — CTriggerGravity_Spawn_InitThenInstallTouch

thiscall(H), RET,17 байт10110d70..10110d80. InitTrigger1010ba80(H), затем H.Touch7c=1010b640. Spawn-slot2c CTriggerGravity101e3414.

Не устанавливает default gravity и не вызывает KeyValue локально. В частности, отсутствие gravity в карте нельзя интерпретировать как явное присваивание1 этим Spawn. Shared InitTrigger отвечает за brush/solid/movetype/showtriggers, а гравитационная величина уже находится в entvars. Парсинг/загрузка entvars и engine-обработка последующих контактов остаются внешними зависимостями.

## 0x10108370 — CTriggerGravity_CreateOrReusePrivateEntity

cdecl(pev), RET,92 байта10108370..101083cb. CreateEntity при NULL pev, reuse существующего private, иначе PvAllocEntPrivateData(edict,180), vptr101e3414 и private.pev=pev. Native RTTI .?AVCTriggerGravity@@.

Failure/reuse/order идентичны фабрике101089d0, включая небезопасные NULL paths и отсутствие вызова Spawn. Общие vslots4/8/30/34/38/3c/40 совпадают с teleport; Spawn2c=10110d70. Precache30=1000df90, не trigger_multiple noise precache1010f040. Gravity entvar11c сохраняется общей ENTVARS таблицей, H17c master унаследован, но GravityTouch его не читает.

## 0x10115ec0 — Export_trigger_gravity_FactoryTail

Export trigger_gravity, ordinal781; ровно5 байт E9→10108370. Аргументы и return address фабрики сохраняются.

Развёрнутая фабрика в C не означает повторную независимую реализацию. Это вторая export-запись корпуса, а не отдельный алгоритм изменения gravity.

# Карта связей и оставшаяся очередь

- trigger_teleport802→factory101089d0→vptr101e30a0→Spawn101111c0→InitTrigger1010ba80→Touch10111760→master10119060/filter10109c40→Find10118590→absolute/relative→SetOrigin10119fe0→FireTargets10101ff0.
- Relative angle comparison10108b60→VecToAngles1011a8d0→MakeVectors10119320; проверены скрытый ECX, два последовательных MakeVectors, неиспользованный результат IsPlayer, порядок float32 и signbit Z.
- trigger_gravity781→factory10108370→vptr101e3414→Spawn10110d70→Touch1010b640→T.gravity11c. Ни CanTouch, ни Master на этом пути нет.
- Native ENTVARS descriptors: origin8(type8),velocity20/basevelocity2c/angles50/v_angle74/minsdc(type7),fixanglea0/gravity11c/flags1a8(type0),target1cc/message1d8(type1),noise1ec(type17); TOGGLE master17c(type1). **fixangle и flags имеют native FIELD_FLOAT metadata**, хотя инструкции оперируют integer/bitmask; не «исправлять» metadata по догадке. mins/target descriptor flags1, остальные в выбранном наборе0.
- Закрыты именно перечисленные девять pending bodies. Это не закрытие всей группы trigger, всех функций игры, loader, engine movement/physics, сети или runtime parity. Ранее review-записи не переписываются.
- Далее: CFrictionModifier101078f0/10109d10/10115cd0 и его Spawn/KeyValue/Save/Restore; CTriggerPush10108790 и CTriggerMonsterJump10108550 со всеми callbacks; отдельные CTriggerCofTeleport/CCofTeleport/CCofEntTeleport не смешивать с этим классом; secret enemy producer, engine Touch dispatch и player/cache writers из прежних очередей сохраняются.
