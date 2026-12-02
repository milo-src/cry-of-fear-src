# CEnvShooter: параметры карты, lifecycle; CShot: касания

Статический разбор восьми новых адресов оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны все восемь C и полные native bodies. [Свидетельства](evidence.json) сохраняют 21 C и 22 ASM: 13 C — поддерживающие, numeric wrapper без отдельного сохранённого C не добавляет REVIEW. Игра не запускалась; исходные ресурсы не менялись.

Навигация: [карточки](notes.json), [создание CGib/CShot](../server-sprite-consumers/contract.md), [CSprite](../server-sprite/contract.md), [targets/aliases](../server-targets/contract.md), [числовые helpers](../server-calculation-resolvers/contract.md), [serializer](../server-serializer/contract.md). Воспроизведение: `python -X utf8 analysis/server-env-shooter-shot/capture.py`, затем `write_notes.py`, `verify.py` из этой папки.

Адреса и offsets — hex. `E` — shooter, `P` — shot, `V=[object+4]`, `G=[10223188]`, `strings=[G+98]`. RTTI подтверждает CEnvShooter→CGibShooter→CBaseDelay→CBaseEntity и CShot→CSprite→CPointEntity→CBaseEntity, mdisp=0. Vtable `101c14d0`: +2c Spawn, +30 Precache, +34 KeyValue, +38 Save, +3c Restore, +11c ранее разобранный CreateGibOrShot10093910. Vtable CShot `101c13b0`: +e4 Touch100a15d0; Spawn/Precache/Save/Restore/Use наследуются от CSprite. Сохранены нужные префиксы таблиц, не доказательство их полной длины.

Save descriptors `10213c70`, пять полей: `m_iszTouch`+11c STRING(1), `m_iszTouchOther`+120 STRING(1), `m_iPhysics`+124 INTEGER(10), `m_fFriction`+128 FLOAT(0), `m_vecSize`+12c VECTOR(7). У всех count=1, flags=0; VECTOR означает три float, а не один компонент. Base descriptors подтверждают +f4 material, +f8 model index, +100 gib life. ENTVARS table подтверждает +114 body, +118 effects, +1b8 teleport_time, +1d4 netname, +1d8 message. Одноимённые offsets разных объектов не объединяются.

## 0x10091ba0 — CEnvShooter_Factory

Возвращает существующий private object edict либо выделяет CEnvShooter размером 0x138 и устанавливает его vtable и указатель entvars.

Полное тело 92 bytes, cdecl `(entvars*)`, EAX=object, RET без callee cleanup. При NULL entvars вызывает engine CreateEntity `[10222f9c]`; ненулевой edict превращает в V=edict+80. Далее edict=[V+20c]; если edict ненулевой и private=[edict+7c] ненулевой, возвращает private без проверки класса и без переинициализации. Иначе вызывает AllocEntPrivateData(edict,0x138) `[10223044]`, пишет vtable101c14d0 и object+4=V. Spawn/Precache не вызываются; собственных defaults для friction, size, mode, счётчика нет.

Не добавлять удобные защитные возвраты: при CreateEntity==NULL исходное V остаётся NULL и следующий доступ идёт по V+20c. При allocator==NULL ветка XOR EAX,EAX затем пишет [EAX+4]=V. Это native failure paths, не корректный return NULL. При ненулевом V, но NULL V.edict allocator получает NULL; контракт engine allocation не исследован исполнением.

## 0x100921a0 — CShot_Factory

Создаёт или возвращает private object CShot по тому же edict протоколу, с размером 0xe4 и vtable101c13b0.

Полное тело 92 bytes, cdecl `(entvars*)`, EAX=private object. Проверено отдельно по native: NULL вход вызывает CreateEntity, существующий edict+7c возвращается без проверки RTTI, новый object получает только vtable и object+4. Собственных дополнительных полей относительно размера CSprite нет; это не доказывает одинаковую виртуальную семантику, поскольку Touch переопределён.

Failure paths соответствуют прямым NULL accesses из factory CEnvShooter. Factory не задаёт teleport_time, touch target strings, collision bounds, lifespan или renderer flags. В ранее разобранном CreateGibOrShot10093910 CShot создаётся этой factory, после чего поля задаёт producer без вызова Sprite Spawn; нельзя приписывать этому пути defaults Sprite::Spawn/TurnOn.

## 0x1009ea10 — CEnvShooter_Spawn

Вызывает CGibShooter::Spawn, но сохраняет исходный body и восстанавливает его после базового обработчика, включая нулевое значение.

Полное тело 30 bytes, thiscall без аргументов, RET. Native snapshot DWORD[E.V+114] держится в ESI. Direct call1009ea80 получает this=E; затем заново загружает E.V и записывает snapshot в свежий V.body. Поэтому изменение body внутри base/engine callback не остаётся у derived class; восстановление происходит без условия и сохраняет исходные биты.

Поддерживающий base body вызывает virtual+30, то есть CEnvShooter_Precache для обычного этого vtable; присваивает solid=0 и effects=0x80, default life=25.0 только при ordered life==0 (±0, но не NaN), вызывает10102b80(V). Если свежий V.body==0, base вызывает ModelFrames(E.m_iGibModelIndex) и пишет результат в body. Derived после возвращения отменяет именно это изменение body; вызов ModelFrames и прочие side effects уже произошли. Не превращать сохранение нулевого body в «пропуск base». Детальная семантика10102b80 и полный CGibShooter lifecycle остаются отдельной очередью.

## 0x100995f0 — CEnvShooter_Precache

При заданном model string_t предварительно загружает модель и сохраняет её индекс, затем всегда вызывает загрузку звуков материала.

Полное тело 60 bytes, thiscall без аргументов. Если E.V.model(+b8)!=0, вызывает SafePrecache10116990(strings+model), сохраняет EAX в E+f8 `m_iGibModelIndex`. При model==0 поле +f8 не переписывает и fallback-модель не подставляет. Проверка основана на string_t, не на первом символе строки.

После model callback заново читает E+f4 `m_iGibMaterial` и передаёт в100ad0b0. Поддерживающий helper через100ad010 получает массив имён и count, затем для каждого signed count>0 вызывает SafePrecacheSound10116a30; это precache, а не воспроизведение звука. Native callsite не вызывает CGibShooter::Precache и не сбрасывает renderer/physics. Индекс модели и материал могут измениться в callbacks, поэтому material нельзя фиксировать заранее. Полная таблица material→sound filenames остаётся отдельной задачей.

## 0x10097250 — CEnvShooter_KeyValue

Разбирает семь собственных map keys: модель, тип звука, две цели касания, physics mode, friction и размеры; неизвестный key передаёт CGibShooter::KeyValue.

Полное тело 658 bytes, thiscall `(KeyValueData*)`, RET4. K+4=byte key, K+8=value, K+c=fHandled. Сравнения точные, NUL-terminated и case-sensitive: первые три inline, остальные через1000aba0, возвращающий 1 при равенстве. Нет trim или собственных NULL/length guards. Все собственные совпадения выставляют handled=1. Неизвестный key вызывает100975e0 с исходным K и оставляет решение о handled базовому обработчику.

`shootmodel`101c15fc: AllocString(value) `[10223054]`, после callback свежий E.V.model=EAX. `shootsounds`101c1608: atoi1016b55e(value), затем handled=1; значения 0/1/2/3 пишут тот же integer в E+f4, 4 пишет 8, все остальные пишут 9. Native CMP4/JA использует unsigned диапазон, поэтому отрицательные atoi values также идут в default9. Jump table100974e4 сохранена raw. Не записывать результат atoi напрямую и не подменять default на0.

`m_iszTouch`101bfad4 и `m_iszTouchOther`101bfae0: AllocString(value)→E+11c/+120. `m_iPhysics`101bfaf0: atoi→E+124 без проверки диапазона. Это только сохранение mode, не немедленная настройка physics существующих объектов. `m_fFriction`101bfafc: numeric wrapper1016f5ec(value), ST0 сохраняется FSTP32 в E+128; нет clamp, замены отрицательных или NaN. Wrapper19 bytes передаёт (value,NULL) в1016da44; wide-string тип из Ghidra не доказан, точная CRT grammar/locale/overflow здесь не восстанавливалась.

`m_vecSize`101bfb08: plain vector helper1011a6c0(E+12c,value), затем три компонента умножаются MULSS на float0.5. X/Y сохраняются MOVQ, Z через DWORD spill. Сохраняются half-extents: producer10093910 затем ставит bounds(-size,+size). Нет abs, сортировки или проверки finite; отрицательный map size не исправляется. Helper использует копию byte string в локальный128-byte buffer без capacity check, вызывает тот же numeric wrapper до трёх раз, разделяет scanner только по отдельному ASCIIspace и заполняет недостающие хвостовые компоненты DWORD0. Последовательные пробелы не схлопывает; стандартный whitespace split изменил бы scanner. Случайные диапазоны здесь не выбираются.

## 0x1009b2f0 — CEnvShooter_Save

После успешного сохранения базового CGibShooter пишет отдельный блок CEnvShooter из пяти descriptors и возвращает результат serializer.

Полное тело 95 bytes, thiscall `(CSave*)`, RET4, значимый EAX сохранён. Direct1009b350(save) вызывается первым с this=E; при EAX==0 возвращает этот0, без собственного writer. Иначе читает свежий E.V: targetname+1d0 при ненулевом string_t либо classname+0, прибавляет strings и передаёт diagnostic name в writer1011adc0. Полные аргументы this=save, `(displayName,"CEnvShooter",E,10213c70,5)`; Ghidra void return не соответствует native.

Поле body, model, teleport_time и прочие entvars не являются этими пятью полями: их обработка относится к base serialization. Собственная функция не сбрасывает таймеры, не пересоздаёт объекты и не запускает precache. Результат writer возвращается как есть; ошибка после успешного base не откатывает уже записанный base. Детали remapping строк и FIELD_VECTOR — в отдельном serializer contract.

## 0x1009a890 — CEnvShooter_Restore

Восстанавливает базовый CGibShooter, затем читает блок CEnvShooter с той же таблицей из пяти полей.

Полное тело 49 bytes, thiscall `(CRestore*)`, RET4. Вызывает1009a8d0(restore) с this=E; при EAX==0 возвращает0. Иначе this=restore, reader10117010("CEnvShooter",E,10213c70,5), EAX reader остаётся возвращаемым значением. Порядок parent-before-derived обязателен. Own body не вызывает Spawn/Precache, не повторяет деление size на2 и не преобразует shootsounds enum; читает уже сохранённые значения. Действия parent/serializer остаются внешним контрактом, а не отсутствующими по определению.

## 0x100a15d0 — CShot_Touch

При доступном cooldown активирует цель из netname с самим shot как activator, затем цель из message с задетой сущностью как activator; второй вызов исключает NULL и world.

Полное тело 172 bytes, thiscall `(CBaseEntity* other)`, RET4; virtual+e4 CShot. Сначала snapshot time=G.time и deadline=P.V.teleport_time(+1b8). COMISS(deadline,time), JA в выход: ранний return только при ordered deadline>time. Equality и NaN любого операнда проходят — C условие `deadline<=time` теряет NaN ветку. Новый deadline записывается ДО targets: CVTPS2PD(time), ADDSD(double0.1 из101a1df8), CVTPD2PS→float. Это не ADDSS с float0.1, не время после callbacks и не physics timestep.

Затем свежий P.V.netname(+1d4)!=0 вызывает cdecl FireTargets10101ff0(strings+netname,activator=P,caller=P,useType=3,value=float+0). Все пять аргументов подтверждены стеком; Ghidra потерял четыре. Если netname==0, первый вызов отсутствует. NULL/world other никак не запрещает первую активацию. Нулевой либо пустой resolved target обрабатывается самим dispatcher, а cooldown уже обновлён.

После первого callback заново загружается P.V; далее message(+1d8) должен быть ненулевым, other!=NULL и other!=текущему world pointer[10223190]. Тогда FireTargets(strings+message,activator=other,caller=P,useType=3,value=float+0). Повторно читаются message, world и strings; первый callback может изменить вторую цель. Первый и второй activator различны намеренно. UseType3 соответствует USE_TOGGLE; leading +/- в target expression могут переопределить его внутри FireTargets, поэтому не утверждать безусловный toggle всех конечных объектов.

Один teleport_time gate общий на оба dispatch и все касания этого P, а не отдельный cooldown на other. Он изменяется даже без targets или при исключённом other. После callbacks не проверяет поле заново, не сбрасывает их изменения. При обычном конечном времени ранняя запись ограничивает повторный вход, но NaN/изменения callback не дают универсальной гарантии защиты от recursion.

Own body не вызывает CSprite/base Touch, не наносит damage, не удаляет shot и не проигрывает звук; physics collision/bounce выполняются вне этого обработчика. Связь с map keys установлена producer10093910: E.m_iszTouch→P.V.netname, E.m_iszTouchOther→P.V.message. Одинаковое target name допускает два dispatch с разными activators, если other валиден. Это не одноразовый projectile hit с автоматически подразумеваемым уничтожением.

## Границы и следующий маршрут

Закрыты только восемь указанных primary. CGibShooter factory10091d20, base KeyValue100975e0, Spawn1009ea80, Save1009b350/Restore1009a8d0, Use100a97e0 и ShootThink/число снарядов остаются в очереди; поддерживающий capture не означает REVIEW. CEnvShooter CreateGibOrShot закрыт ранее в Pass56, CShot inherited Sprite callbacks — Pass55. По этому пакету нельзя утверждать восстановление всех engine collisions, material sounds, компилируемых оригинальных исходников или runtime equivalence.
