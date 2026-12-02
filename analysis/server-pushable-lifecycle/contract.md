# CBreakable / CPushable — карта, Spawn, Save/Restore и взаимодействие

Pass63. Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; статический разбор 11 новых адресов, 24 сохранённых C и 24 диапазонов ASM. Без запуска или изменения игры. [Доказательства](evidence.json), [карточки](notes.json), [проверка](verify.py). Фабрики, RTTI, Precache и Move: [предыдущий пакет](../server-pushable-foundation/contract.md). [Сериализация](../server-serializer/contract.md), [CRT числовой parser](../server-calculation-resolvers/contract.md), [CRT сравнение строк](../server-mapcycle/contract.md).

E — текущий private object, V=`[E+4]`, G=`[10223188]`, S=`[G+98]`. Смещения hex; f32 — отдельное округление результата binary32. Названия стандартных engine flags сверены с const.h; их numeric значения и ветки проверены по DLL. Game resources здесь не проверяются и не исправляются.

RTTI: CBreakable → CBaseDelay → CBaseEntity; CPushable → CBreakable → CBaseDelay → CBaseEntity. Основные слоты: Spawn+2c, Precache+30, KeyValue+34, Save+38, Restore+3c, Touch+e4, Use+e8. Это виртуальные методы, а поля E+7c/80 — отдельные callback pointers. CPushable имеет собственные Touch/Use в vtable и не обязан напрямую вызывать унаследованные callback поля.

Собственные save tables те же, что в foundation: CBreakable10214528/10 полей и CPushable102145c8/2 поля. E+114 (m_iClass), E+f4 (gib model index), E+11c (lastSound) отсутствуют в этих собственных descriptors. Не добавлять их в сохранение по догадке. Таблицы/типы/флаги воспроизведены в evidence; это не гарантия совместимости заново написанного savegame.

Очередь после пакета: BreakTouch100ac080, BreakUse100ac1e0, дальнейшие damage/death/respawn callbacks и их вызовы. Они не получают REVIEW за упоминание или привязку. Engine physics, SetModel/SetSize/SetOrigin, доступность classname и фактические звуки требуют отдельных проверок.

## 0x100acb90 — CBreakable_KeyValue

Разбирает параметры разрушаемого блока: material, explosion, gibmodel, spawnobject, respawn и связанные поля; 694 байта, thiscall(KeyValueData*), RET4. K+4 — key, K+8 — value, K+c — handled. Собственного NULL guard нет.

Все имена ключей сравниваются побайтово с учётом регистра; первые explosion/material/deadmodel — встроенные циклы, остальные — boolean string-equality1000aba0. Для explosion значение сравнивается CRT1017bcbb с directed: equal→E+f0=1; иначе вызывается сравнение с random, но его результат игнорируется, E+f0 всегда получает0. После любой из этих веток handled=1. CRT routing/locale вынесены в mapcycle: это не Unicode case folding и не проверка допустимых значений только directed/random.

material: atoi1016b55e(value), затем unsigned result<=9 сохраняется в E+ec, остальные значения (включая отрицательные) заменяются на1. Допустимое значение9 не исключается, хотя Precache из foundation имеет switch только0..8: оно достигает описанного там необычного default. deadmodel, shards и lip распознаются, ставят handled=1 и не записывают состояние объекта.

gibmodel и whenhit вызывают AllocString(value) через10223054 и сохраняют результат E+fc и E+118 соответственно. respawn и m_iClass проходят atoi и пишут E+104 и E+114. explodemagnitude проходит atoi и пишет V.impulse+188, а не m_Explosion. Для этих значений нет собственного clamp; после записи handled=1. Неизвестный key передаётся101023c0 с прежним E и K, без предварительной установки handled в этом теле.

spawnobject: atoi, signed index>0 и unsigned index<25. Только1..24 читают pointer из102144b8+4*index, вычитают свежую S и сохраняют полученный string_t в E+100. AllocString здесь не вызывается. При недопустимом индексе старое E+100 остаётся, но handled всё равно1. Индекс0 — не команда очистить ранее выбранный предмет. Полная raw таблица с25 записями (нулевая NULL) сохранена в evidence.json.

Индексы1..8: item_battery, item_healthkit, weapon_9mmhandgun, ammo_9mmclip, weapon_9mmAR, ammo_9mmAR, ammo_ARgrenades, weapon_shotgun. Индекс9 содержит raw `616d6d6f5fe4f0eee1eee2e8eae000`, отображаемый как CP1251 «ammo_дробовика». Индексы10..22: weapon_crossbow, ammo_crossbow, weapon_357, ammo_357, weapon_rpg, ammo_rpgclip, ammo_gaussclip, weapon_handgrenade, weapon_tripmine, weapon_satchel, weapon_snark, weapon_hornetgun, weapon_aks. Индекс23 — единая NUL-terminated строка `ammo_aksammo_aksboxweapon_apsammo_apsammo_apsboxweapon_valammo_valammo_valboxweapon_rpk`; индекс24 — `ammo_rpkammo_rpkboxweapon_ak74ammo_ak74ammo_ak74boxweapon_grozaammo_grozaammo_grozabox`. Не разделять их на новые записи и не подменять названия знакомыми SDK classname. Это фактические байты данной DLL, не доказательство существования соответствующих entities.

## 0x100ace50 — CPushable_KeyValue

Обрабатывает size и buoyancy, остальные ключи передаёт CBreakable_KeyValue100acb90; 438 байт, thiscall(K*), RET4. Оба имени ключа case-sensitive.

size проходит atoi; handled=1 записывается до engine callback. Через1011a030(V,mins,maxs) → SetSize(edict,mins,maxs) задаёт симметричный box: size0 имеет полуразмеры(8,8,8), size2=(32,32,36), size3=(16,16,18), всё остальное, включая1 и отрицательные значения,=(16,16,36). Во всех случаях mins отрицательные, maxs положительные; разные stack locals в ветках Ghidra не означают перепутанный box. После SetSize возвращается без повторной записи handled.

buoyancy: byte-string value передаётся1016f5ec, результат ST0 преобразуется helper1013df50 в signed integer и записывается в свежий V.skin+110, затем handled=1. Это integer storage, не float поле и не прямое чтение готовой плавучести. Для обычных конечных значений конверсия усекает к нулю; native helper выбирает FISTTP либо программный x87 путь по global102328ec. Полная CRT грамматика/locale и FP exception policy остаются зависимостями; не трактовать Ghidra wchar_t* как доказанный wide parser.

## 0x100ad910 — CBreakable_Spawn

Инициализирует brush entity, исходные значения для дальнейшего восстановления, callbacks и light style; 424 байта, thiscall без stack args. Первым действием вызывает virtual Precache(+30), поэтому на CPushable выбирается его override.

После Precache свежий V.spawnflags&1 задаёт V.takedamage+170: bit1→float0, иначе float1. При E.m_iClass(+114)!=0 добавляет V.flags|=0x20 (FL_MONSTER) и вычисляет V.view_ofs=(mins+maxs)*float0.5 по каждой компоненте, с отдельными float add/multiply. Это делается до SetModel, с текущими bounds; world origin не прибавляется. При m_iClass==0 view_ofs и этот flag здесь не очищаются.

Затем solid=4 (SOLID_BSP), movetype=7 (MOVETYPE_PUSH); V.angles.y(+54) копируется битами в E.m_angle(+f8), а yaw становится+0. Из V.health и renderamt через CVTTSS2SI сохраняются integers E+108 и E+10c, rendermode копируется в E+110. Это truncation к нулю для обычных float; NaN/выход за signed диапазон при masked exceptions дают native integer-indefinite0x80000000, а не saturating clamp. Material==0 записывает V.playerclass+210=1; остальные материалы не сбрасывают это поле.

Вызывает SetModel(V.edict,S+V.model). После callback перечитывает V в EDI, назначает E.touch+7c=100ac080 (BreakTouch), E.use+80=100ac1e0 (BreakUse); свежий spawnflags&1 обнуляет только touch. Затем прямой IsBreakable100acb80: если false (material7) и сохранённый после SetModel V.rendermode!=0, добавляет V.flags|=0x02000000 (FL_WORLDBRUSH). В иных случаях этот бит не очищается. Именованные callbacks не исполняются здесь.

В конце E.m_iStyle(+64) signed>=32 вызывает LightStyle(style,"z"); signed<=-32 вызывает LightStyle(-style,"a"); диапазон[-31,31] не вызывает LightStyle. NEG делается 32-битно, включая переполнение INT_MIN. Никакой дополнительной проверки индекса стиля или текущей lightmap нет. Источник m_iStyle подтверждён BASE descriptor, literals z/a сохранены raw.

## 0x100adac0 — CPushable_Spawn

Создаёт физический ящик, вычисляет максимальную скорость из friction и плавучесть из площади основания; 293 байта, thiscall. При входном spawnflags&0x80 вызывает CBreakable_Spawn100ad910, иначе только virtual Precache(+30).

В breakable-ветке base Spawn уже вызывает virtual CPushable_Precache, который по свежему spawnflags решает, вызывать ли CBreakable_Precache. После возврата CPushable задаёт movetype13 (MOVETYPE_PUSHSTEP), solid2 (SOLID_BBOX) и снова вызывает SetModel. Поэтому для breakable ящика возможны два SetModel в последовательности; не сворачивать их в один без проверки callbacks и порядка исходных снимков.

Из свежего V.friction(+120) ограничивается только ordered значение>399: оно заменяется float399. NaN и отрицательные значения проходят без такой замены. E.maxSpeed(+120)=f32(float400−V.friction), затем V.flags|=0x8000 (FL_FLOAT), V.friction=+0. Не путать одинаковые offsets поля private object и entvars; Ghidra int-cast результата здесь неверен, native MOVSS сохраняет float.

Далее V.origin.z=f32(oldZ+float1), вызов10119fe0(E,&V.origin) → engine SetOrigin. После возврата свежий V.skin трактуется signed int и преобразуется в float; вычисление строго `p=f32(f32(f32(maxs.x−mins.x)*float(skin))*f32(maxs.y−mins.y))`, затем `newSkin=CVTTSD2SI(double(p)*double(0.0005))`. Это только площадь XY, не объём; multiplication order и double на последнем шаге сохраняются. Результат пишется в V.skin. В конце E.soundTime(+124)=+0; lastSound(+11c) этим телом не инициализируется. Собственных Touch/Use callback pointers обычному небьющемуся ящику здесь не назначается: взаимодействие идёт через vtable overrides.

## 0x100ad850 — CBreakable_Save

Сохраняет базовую entity и10 собственных descriptors CBreakable; 95 байт, thiscall(CSave*), RET4, возвращает EAX. Ghidra void не отражает используемый вызывающим кодом результат.

Сначала прямой10018000(E,save). При EAX==0 сразу возвращает0. При успехе выбирает debug/entity label по свежему V.targetname(+1d0), если string_t ненулевой, иначе V.classname(+0); к нему прибавляется текущая S. Затем1011adc0 вызывается с ECX=save и аргументами(label,"CBreakable",E,10214528,10); результат helper возвращается без нормализации. Нет собственного rollback базовой записи при ошибке дочерней.

Несмотря на RTTI наследование CBaseDelay, прямой вызов здесь именно10018000: он сохраняет ENTVARS и базовую table10211760/22 с буквальным именем блока BASE (101a6198). Не добавлять промежуточную запись CBaseDelay на основании одного наследования. Полный storage/token callback contract см. serializer; здесь подтверждён фактический маршрут и дополнительный class block.

## 0x100ad8b0 — CPushable_Save

После CBreakable_Save дописывает два поля CPushable: maxSpeed и soundTime; 95 байт, thiscall(CSave*), RET4, возвращает EAX.

Прямой100ad850 с тем же E/save; нулевой результат прекращает цепочку. Затем заново выбирает targetname либо classname из текущего V, а не переиспользует label базового save.1011adc0(save,label,"CPushable",E,102145c8,2) возвращается напрямую. m_maxSpeed type0 и m_soundTime type15 сохраняются по descriptor semantics; lastSound не добавляется. Предыдущие записи при ошибке не откатываются этим методом.

## 0x100ad7d0 — CBreakable_Restore

Восстанавливает базовую entity, затем блок CBreakable из10 полей; 49 байт, thiscall(CRestore*), RET4, возвращает EAX.

Прямой10017f30(E,restore), при нуле return0. Иначе10117010 с ECX=restore и аргументами("CBreakable",E,10214528,10), его EAX возвращается напрямую. Никакого собственного Spawn, derived Precache или пересчёта gib index здесь нет. Базовый10017f30 может выполнить модельные precache/SetModel/SetSize по restored model fields, в том числе до возврата ошибки; не заявлять эту цепочку как чистое копирование памяти или атомарную транзакцию.

## 0x100ad810 — CPushable_Restore

После CBreakable_Restore читает блок CPushable из двух descriptors; 49 байт, thiscall(CRestore*), RET4, возвращает EAX.

Сначала100ad7d0 с теми же E/restore. При0 возвращает0, иначе10117010(restore,"CPushable",E,102145c8,2) и прямой возврат результата. Не вызывает CPushable_Spawn, не пересчитывает maxSpeed из friction, не пересчитывает buoyancy из skin/bounds и не обнуляет soundTime вручную. Time-field преобразование остаётся в serializer; lastSound не восстанавливается этой собственной таблицей.

## 0x100adea0 — CPushable_Touch

При контакте с entity, чей classname не равен worldspawn, вызывает CPushable_Move(other,1); 87 байт, thiscall(other*), RET4, vtable+e4.

Читает other.V.classname и S, сравнивает байтовую строку с worldspawn case-sensitive. Равенство сразу завершает обработку, любой другой classname допускает Move. Нет собственного NULL guard, проверки world edict/index, IsPlayer или spawnflags. Численный режим1 задаёт толкание; проверки кнопок, земли/воды, cap и звук находятся в Move, описанном в foundation. Поле E.touch+7c тут не вызывается.

## 0x100ae060 — CPushable_Use

Для игрока вызывает перетаскивание Move(activator,0); для иных активаторов может передать управление breakable use callback. 166 байт, thiscall(activator,caller,useType,float value), RET16, vtable+e8.

Ненулевой activator проверяется virtual IsPlayer(+d0). При NULL либо false свежий V.spawnflags&0x80 и E.use+80!=NULL разрешают callback с ECX=E и исходными четырьмя аргументами. Value передаётся через MOVSS с сохранением float bits. Без этих условий return. Нет повторной проверки IsPlayer после callback и нет собственного назначения BreakUse: указатель выбирается из текущего состояния E.

Игровая ветка после IsPlayer читает свежий V.spawnflags: bit0x200 запрещает pull. Иначе получает свежий activator.V и последовательно сравнивает его velocity.x/y/z с globals10222f34/38/3c. Только ordered equality всех трёх компонентов возвращает без Move; NaN в любой достигнутой паре допускает Move. Эталон обычно используется как zero vector; это runtime глобалы в virtual-only хвосте PE .data, не неизменяемые raw float0-константы. Их другие writers здесь не исследованы.

Если сравнение не остановило ветку, вызывает100ad150(activator,0). Player path не смотрит caller, useType и value; в частности, USE_OFF сам по себе не запрещает pull. Нет локальной проверки кнопки use, направления взгляда или дистанции. Поле breakable callback в player path не вызывается даже при spawnflags0x80. Caller/engine отбор взаимодействия и Move gates нужно сохранять отдельно.

## 0x100acb80 — CBreakable_IsBreakable

Возвращает boolean material!=7; 13 байт, thiscall без stack args.

XOR EAX,EAX, CMP DWORD[E+ec],7, SETNE AL, RET. Значение7 — единственное запрещённое; 0,9 и произвольные другие bit patterns возвращают1. Нет проверки takedamage, health, spawnflags или наличия callback. Поэтому предикат не равнозначен «этот объект сейчас принимает урон».
