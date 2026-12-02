# CGibShooter lifecycle, CreateGib и звуки материалов

Девять новых полных C/native bodies оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [Evidence](evidence.json): 21 C, 22 ASM, raw RTTI/vtables/save descriptors, map keys и material sound arrays. Numeric wrapper без отдельного сохранённого C и 12 поддерживающих C не добавляют REVIEW. Статический разбор; оригинальные binaries/resources не изменены, игра не запускалась.

Навигация: [карточки](notes.json), [Use/ShootThink](../server-gib-shooter-dispatch/contract.md), [CEnvShooter/CShot](../server-env-shooter-shot/contract.md), [потребители и CGib initializer](../server-sprite-consumers/contract.md), [serializer](../server-serializer/contract.md). Воспроизведение: `python -X utf8 analysis/server-gib-shooter-lifecycle/capture.py`, затем `write_notes.py`, `verify.py` из этой папки.

`E` — shooter, `P` — CGib, `V=[object+4]`, `G=[10223188]`, `S=[G+98]`; адреса/offsets — hex. CGibShooter RTTI наследует CBaseDelay/CBaseEntity, mdisp=0. Vtable101c11e4: Spawn+2c1009ea80, Precache+3010099670, KeyValue+34100975e0, Save+381009b350, Restore+3c1009a8d0, creator+11c10093e40. Use/ShootThink закрыты Pass59. Внутренние имена полей подтверждены CBaseDelay table10219a68 и CGibShooter table10213ba0; полный список сохранён в evidence и предыдущем dispatch contract.

## 0x10091d20 — CGibShooter_Factory

Возвращает существующий private object edict либо выделяет CGibShooter размером0x11c и записывает vtable101c11e4 и entvars pointer.

Полное тело92 bytes, cdecl `(entvars*)`, EAX=object. NULL input вызывает CreateEntity; при nonNULL result V=edict+80. Далее edict=[V+20c], nonNULL edict+7c возвращается без проверки класса и без reset. Иначе AllocEntPrivateData(edict,0x11c), затем [object]=vtable и [object+4]=V. Собственных count/variance/life/handle defaults нет, Spawn не вызывается.

При CreateEntity==NULL следующий доступ идёт через NULL V+20c; allocator failure приводит к XOR EAX,EAX и записи [EAX+4]=V. Native не содержит аккуратного failure return. Эти пути нельзя исправлять в описании оригинала или приписывать factory zero-init всех собственных полей; политика engine allocator отдельна.

## 0x10099670 — CGibShooter_Precache

Выбирает одну из трёх моделей обломков и сохраняет возвращённый SafePrecache индекс в m_iGibModelIndex.

Полное тело74 bytes, thiscall без аргументов. Если DWORD[10222eec] РОВНО1, SafePrecache10116990("models/germanygibs.mdl"). Иначе m_iBloodColor(+118)==0xc3 выбирает "models/agibs.mdl", любое другое значение — "models/hgibs.mdl". Полное сравнение с1 не является общей nonzero flag проверкой. EAX callback сохраняется в E+f8 без локальной success проверки. Не вызывает material sound precache, не устанавливает V.model/body и не проверяет violence_hgibs.

Назначение writers глобала10222eec и loader policy не установлено этим пакетом. Отдельный CreateGib ниже передаёт initializer только agibs/hgibs и в своём теле этот глобал не читает. Это подтверждённое различие callsites, не доказательство визуальной ошибки или разрешение унифицировать их.

## 0x1009ea80 — CGibShooter_Spawn

Предварительно загружает модель через виртуальный Precache, делает shooter невидимым и несолидным, задаёт default lifetime и преобразует angles в movedir; при body0 берёт число частей модели.

Полное тело114 bytes, thiscall без arguments. Сначала virtual+30: у derived CEnvShooter вызывается его Precache, не direct CGibShooter implementation. Затем со свежими V пишет solid(+10c)=0, effects(+118)=0x80 ПОЛНОСТЬЮ, а не OR флага. Только ordered m_flGibLife(+100)==0, включая ±0, заменяется на float25.0. NaN и отрицательные life не заменяются. Count, capacity, delay, variance и activator не сбрасываются.

Direct10102b80(V) копирует angles по значению в101021d0(out,Vector): ordered (0,-1,0) даёт movedir=(0,0,1), ordered (0,-2,0)→(0,0,-1). Прочие angles, включая NaN несовпадения, вызывают10119320(&angles), затем копируют G.forward. После этого helper пишет V.movedir(+44) и копирует изменяемый global vector10222f34..3c в V.angles(+50), не безусловный memset0. В обычном состоянии global vector используется как zero; постоянный runtime zero этим caller не доказывается.

После helper заново читает E.V.body(+114). Только integer0 вызывает ModelFrames(E+f8) `[10222f58]`; после callback EAX записывается в свежий V.body. Отрицательный или1 body уже ненулевой и сохраняется. Native не назначает ShootThink здесь; запуск — через Use. Derived CEnvShooter_Spawn дополнительно восстанавливает прежний body после всего этого, как описано в Pass58.

## 0x100975e0 — CGibShooter_KeyValue

Читает параметры числа обломков, variance/lifetime, выражений позиции и скорости, целей и цвета крови; неизвестные keys передаёт CBaseDelay.

Полное тело599 bytes, thiscall `(KeyValueData*)`, RET4. K+4=byte key, K+8=value, K+c=fHandled. Сравнения точные case-sensitive NUL strings; первые m_iGibs/m_flVelocity/m_flVariance inline, остальные через1000aba0. Каждый собственный match выставляет handled1. Нет trim, range clamp, NULL guard или проверки conversion success. Miss вызывает101023c0(K) с this=E, не обнуляя handled самостоятельно.

`m_iGibs`: atoi1016b55e(value), сначала E.m_iGibCapacity(+f0), затем E.m_iGibs(+ec)=тот же integer. `m_flVariance`: numeric wrapper1016f5ec, FSTP32→+fc. `m_flGibLife`: тот же wrapper/FSTP32→+100. `m_iBloodColor`: atoi→+118. Wrapper принимает byte pointer, передаёт(value,NULL) в1016da44 и возвращает ST0; полные CRT grammar/locale/overflow не установлены, Ghidra wchar_t* не подтверждается native.

Строки через AllocString `[10223054]`: `m_iszTargetName`→+104 (точная заглавная N в map key, в save descriptor имя m_iszTargetname), `m_iszPosition`→+108, `m_iszVelocity`→+10c, `m_iszVelFactor`→+110, `m_iszSpawnTarget`→+114. Ключ `m_flVelocity`, несмотря на float-подобное имя, попадает в ТУ ЖЕ ветку AllocString→+110, что m_iszVelFactor: это строковое выражение factor, а не сохранённый float speed. Последняя запись этих aliases заменяет предыдущую.

Базовый CBaseDelay reader обрабатывает delay→+dc и killtarget→+e0, далее передаёт обычному base KeyValue. Сам CGibShooter reader не вычисляет expressions, не запускает targets и не пересчитывает velocity существующих объектов. Последующая ShootThink семантика expression/activator установлена отдельно.

## 0x1009b350 — CGibShooter_Save

После успешного CBaseDelay::Save записывает блок CGibShooter по двенадцати собственным descriptors, возвращая результат writer.

Полное тело95 bytes, thiscall `(CSave*)`, RET4. Direct10102ac0(save) с this=E; при EAX0 возвращает0. Иначе this=save, writer1011adc0(displayName,"CGibShooter",E,10213ba0,12). DisplayName — S+свежий V.targetname(+1d0), если string_t ненулевой; иначе S+V.classname. EAX writer сохраняется через epilogue, вопреки void-представлению Ghidra.

Таблица содержит count/capacity/material/modelindex/bloodcolor INTEGER; variance/life FLOAT; targetname/position/velocity/factor/spawnTarget STRING, все count1 flags0. Delay/killtarget/activator относятся к предыдущему базовому блоку, не к этим12. Ошибка writer не откатывает уже записанный base; собственный code не сбрасывает таймер или state.

## 0x1009a8d0 — CGibShooter_Restore

Читает двенадцать полей CGibShooter после успешного восстановления CBaseDelay.

Полное тело49 bytes, thiscall `(CRestore*)`, RET4. Direct10102850(restore) с this=E; EAX0 прерывает работу. Иначе this=restore, reader10117010("CGibShooter",E,10213ba0,12), его EAX возвращается. Own body не вызывает Spawn, не заменяет life0 на25, не синхронизирует count с capacity и не конвертирует строковый factor в число. Parent и serializer могут выполнять свои действия; их side effects не объявляются отсутствующими.

## 0x10093e40 — CGibShooter_CreateGib

При разрешённых human gibs создаёт CGib, выбирает модель/цвет крови и body, задаёт случайный lifetime и вращение; при нулевом violence_hgibs возвращает NULL.

Полное тело397 bytes, thiscall `(Vector origin BY VALUE,Vector velocity BY VALUE)`, RET18h, EAX=CGib либо0. CVarGetFloat("violence_hgibs")→FSTP32; только ordered ±0 возвращает0. Любое ненулевое значение, включая отрицательное/NaN, проходит. Это gate действует также на branch с agibs. NULL creator по ShootThink всё равно расходует одну попытку/count; отключение gore не останавливает shooter dispatch.

Factory1002a8e0(NULL) не проверяется наNULL. До initializer копирует origin/velocity в свежие P.V. Snapshot E.m_iBloodColor==0xc3: Init1008ac80("models/agibs.mdl"), затем P+dc=0xc3. Snapshot bloodcolor==0: Init("models/hgibs.mdl"), затем P+dc=0xf7. Любой иной snapshot: Init(hgibs), затем ПОВТОРНО читает E+118 и пишет полученное значение в P+dc. Изменение bloodcolor во время initializer влияет только на третью ветку. Init получает this=P; V.model shooter и m_iGibModelIndex здесь не выбирают модель.

Поддерживающий initializer назначает movetype10, friction bits3f0ccccd≈0.55, renderamt255, rendermode0, renderfx0, solid1, classname literal gib, SetModel и zero bounds, initial timer4 seconds, life25, WaitTillLand1008c9c0, BounceGibTouch100877a0, material9 и поле P+e0=5. Own creator не заменяет material9 значением E.m_iGibMaterial: этим он отличается от CEnvShooter producer. Полная physics/collision этих callbacks остаётся следующим маршрутом.

Если signed E.V.body<=1, AlertMessage(type2,"GibShooter Body is <= 1!\n"), затем заново читает E.V. Но выполнение НЕ прерывается: RandomLong(1,fresh body-1) вызывается всегда. DEC upper bound — native32 bits, неверный интервал не нормализуется caller. EAX записывается в свежий P.V.body; index0 намеренно исключён из запрошенного диапазона.

Далее snapshot remaining=SUBSS(P+58,G.time) ДО RNG. RandomFloat(bits3f733333≈0.95,bits3f866666≈1.05), затем x87 FMUL свежего E.m_flGibLife(+100), FSTP32→life и P+e8. Только ordered remaining>life вызывает P.virtual+8(life), после чего P+e8=DWORD0. При equality/NaN таймер не сокращает. Callback может менять поля; исходный remaining не пересчитывается после RNG. Это не просто `deathTime=time+life`.

Два следующих RandomFloat(100,200) и (100,300) округляются FSTP32 и пишутся соответственно в свежие P.V.avelocity.x(+5c), y(+60); Z не меняется. Возвращает P. Targets, damage, звук и расход count внутри этого creator не выполняются; dispatch принадлежит ShootThink. Фактические RNG distribution/invalid range policy и engine model data не проверялись исполнением.

## 0x100ad010 — MaterialImpactSounds_Select

Возвращает borrowed pointer на статический массив звуков по integer material и записывает число элементов в output; для неподдерживаемых значений возвращает NULL/count0.

Полное тело111 bytes, cdecl `(int material,int* count)`, EAX=array, RET. Native CMP material,8/JA и jump table100ad080: отрицательные значения также default. Таблица и все18 string pointers/имён сохранены raw. Count output обязателен, NULL guard отсутствует; нет allocation, random choice или playback.

Материалы0/6/7→10214494, count3, `debris/glass1.wav`..`glass3.wav`. Material1→10214470, count3, wood1..3.wav. Material2→102144a0, count3, metal1..3.wav. Material3→1021447c, count6, точный порядок `debris/flesh1.wav`, `flesh2.wav`, `flesh3.wav`, `flesh5.wav`, `flesh6.wav`, `flesh7.wav`: flesh4 отсутствует. Materials4/8→102144ac, count3, concrete1..3.wav. Material5,9 и всё вне0..8 дают count0/NULL. Это borrowed writable-data pointer из DLL; ownership/free caller не передаётся, неизменность runtime contents не гарантируется.

## 0x100ad0b0 — MaterialImpactSounds_Precache

Получает список звуков материала и последовательно передаёт каждое имя в SafePrecacheSound.

Полное тело63 bytes, cdecl `(int material)`, RET без callee cleanup; meaningful return не установлен. Локальный count сначала0; Select100ad010(material,&count), snapshot count в EDI, pointer в EBX. Если signed count>0, цикл index0..count-1 вызывает10116a30(array[index]); указатель элемента загружается на каждой итерации. Не делает snapshot всех имён до callbacks. SafePrecache result игнорируется, нет rollback или short-circuit по failure.

При count<=0 массив не разыменовывается. Сам helper не защищает malformed positive count сNULL pointer, но изученный selector такой пары не возвращает. Нет RNG, sound volume/channel или воспроизведения. Это зависимость CEnvShooter::Precache и других material consumers, не доказательство наличия звука у каждой созданной CGib.

## Границы и следующий маршрут

Связаны factory→Spawn/Precache/KeyValue→Use/ShootThink→virtual CreateGib и Save/Restore обоих shooter классов. Экспортные entity thunks, inherited caps и callbacks CGib ещё требуют собственного учёта; весь класс не объявляется полностью восстановленным по этому набору. Следующие тела: CGib factory1002a8e0, Init1008ac80, WaitTillLand1008c9c0, BounceGibTouch100877a0, StickyGibTouch1008bac0, дальнейшее затухание/удаление и реальная material playback. Engine/CRT/runtime остаются указанными внешними границами.
