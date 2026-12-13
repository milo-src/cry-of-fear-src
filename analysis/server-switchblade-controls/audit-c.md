# PASS282 C — Switchblade: trace refinement и управление ударами

Пять полных canonical C сопоставлены со всеми оригинальными native инструкциями: **1520 байт / 404 инструкции**. `author_capture_c.py` читает исходный PE как данные, независимо отображает VA в file offsets и сохраняет bytes/SHA256, полный свежий objdump, C hashes, raw literals/constants и exact instruction points в `audit-c.json`. DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Целевой код не выполнялся.

W — weapon this, P=[W+160], V=[P+4], G=[10223188]. Смещения объектов и адреса hexadecimal. BYTE[W+204] — native b_KnifeStance: descriptor1021b700 type12/offset204/count1/flags0 и name101e5b20 закреплены отдельно; gameplay здесь использует BYTE, что не задаёт ширину сериализатора. DWORD W14c хранит полученное значение rage requirement без подтверждённого имени поля. Полную class identity закрепляет отдельный аудит root. Vptr101bb808 даёт +1a4=Primary10079f50, +1a8=Secondary/Toggle1007a2d0, +1b4=RageAttack1007a110, +1b8=RageNeed1007a2b0; четыре DWORD привязки закреплены raw. Rage не следует называть Secondary по соседству адресов. Trace helper10079690 — самостоятельный cdecl entry; ему не приписывается thiscall или место в vtable по соседству с оружием.

Использованы существующие REVIEW для EHANDLE10017780/100177a0, trace wrapper1011a800, sound100fc9f0, named animation100ea240 и трёх player hit callbacks100e87d0/100e80b0/100e8440. Повторный primary credit им не добавляется. Engine RandomLong cell102230b0 связан с copied engine table10222f48: offset168h, slot90; GiveFnptrsToDll100b4aa0 raw34B и `eiface.h` закреплены. Никакой связи с PEntityOfEntIndex из близких ячеек здесь не предполагается.

## 0x10079690 — Switchblade_FindHullIntersection

Уточняет имеющийся trace: сначала удлиняет исходный луч вдвое, затем при необходимости проверяет восемь комбинаций hull extents и сохраняет ближайшее допустимое попадание. Сравнения строгие; unordered fraction/distance не принимаются.

Полное тело `[10079690,100798a6)`, 534B. ABI: cdecl(startVec, inoutTrace, minsVec, maxsVec, skipEdict), пять DWORD caller arguments и **обычный RET**, не RET14h. ECX не является receiver. Стек выравнивается AND ESP,fffffff8, а возврат восстанавливает его через EBP; EBX/ESI/EDI/EBP сохраняются. Указатели не проверяются. Похожий helper100df820 из старого melee-пакета не подменяет этот entry или его ABI.

Из trace+14/+18/+1c и start вычисляет каждую компоненту extendedEnd как float32(float32(delta+delta)+start), где delta=float32(originalEnd−start). Это не произвольное algebraic 2*end−start с другим порядком округления. Extended vector сохраняется один раз. Начальная bestDistance — float32 1000000.0@101bbb68. Первый вызов cdecl1011a800(start,extendedEnd,0,skip,&localTrace), cleanup20. Shared wrapper преобразует ignoreMode0 в engine noMonsters0; реальный tracing остаётся за границей этого тела.

COMISS(1.0,localTrace.fraction)/JBE пропускает fast copy при ordered fraction>=1 **и NaN**. Только ordered fraction<1 копирует все **56 байт / 14 DWORD** в inoutTrace и возвращает: три MOVUPS по16B и один MOVQ8B. Копируются все trace flags, fraction, endPos, plane, pHit и trailing DWORD; нельзя заменить это присваиванием только hit/fraction. В fast return EAX остаётся результатом trace callback, но не обещан исходный return type.

При отсутствии direct hit перебираются xChoice=0..1, yChoice=0..1, zChoice=0..1, где0 выбирает mins pointer и1 maxs pointer. Z меняется быстрее Y, Y быстрее X. Для каждого угла `cornerEnd=(extended.x+choiceX.x, extended.y+choiceY.y, extended.z+choiceZ.z)` с отдельным ADDSS. Выбранные x/y pointers сохраняются на stack для соответствующих вложенных циклов, но сами компоненты из этих pointers читаются при каждой подготовке очередного trace. Аргументы skip/start берутся из original caller stack/сохранённого EBX; callback не меняет cached extendedEnd. Изменяемые start/extents между calls не снапшотятся целиком и не защищены.

Каждый corner вызывает тот же trace wrapper с five arguments и cleanup20. Fraction снова обязан быть ordered<1. Тогда dx,dy,dz вычисляются относительно **свежего содержимого start**. Расстояние: отдельные float32 squares; сумма в порядке `(dy²+dx²)+dz²`, расширение до double, UCOMISD(0,sum). Ordered negative sum переходит к CRT1016be90, иначе SQRTSD; результат преобразуется в float32. Для обычных неотрицательных squares эта отрицательная ветка не достигается, но native CALL сохранён, его CRT-реализация не объявлена восстановленной. NaN идёт через SQRTSD и далее отвергается.

COMISS(bestDistance,distance)/JBE допускает замену только при ordered distance<bestDistance. Равные расстояния оставляют первый выбранный угол; distance>=1000000, +Inf и NaN не выбираются. При замене сначала обновляется local best, затем те же три16B+8B копирования. Если ни один угол не подошёл, original inoutTrace остаётся прежним. Alias output с входными vectors не запрещён native; никакой generic memcpy/memmove safety не заявляется. После полного восьмиугольного цикла EAX=2 (последний y counter), ECX=2; это не нормализованный bool result.

## 0x10079f50 — CSwitchblade_PrimaryAttack

Выбирает обычный либо альтернативный удар по mode, назначает отложенный hit callback **игроку**, запрашивает named player animation и выставляет weapon deadlines. Результат mode может измениться между callbacks, поэтому ранний выбор удара и поздняя задержка не обязательно совпадают.

Полное тело `[10079f50,1007a101)`, 433B. Thiscall W, no explicit arguments, plain RET. Сначала COMISS(W1cc,now)/JA: только ordered W1cc>now возвращает. Равенство и NaN проходят; затем DWORD W128!=0 возвращает. Состояние owner/health/rage/ammo здесь дополнительно не проверяется. Early return сохраняет EAX=исходный G pointer.

Первый BYTE W204!=0 сразу выбирает alternate branch. Если BYTE==0, вызывается cdecl100fc9f0(current owner pev.edict,channel1,literal `weapons/switchblade/switchblade_swing.wav`@101ade60,float1,float.8,flags0,pitch100), cleanup28. Затем mode **перечитывается до cleanup**, проверяется после cleanup; sound callback может переключить выбранный branch. Shared sound wrapper не равен прямому engine EmitSound, его attenuation/sentence effects остаются ранее описанной зависимостью.

Обе ветки RandomLong(0,2), cleanup8. При alternate: result0→animation8, result1/2→animation18. При ordinary: result0→animation3, result1/2→animation16. Любой иной полный EAX не вызывает weapon animation, но всё равно продолжает scheduling и timers; return range не clamp-ится. Weapon virtual198 получает `(animation,1,0)`, callee cleanup12. Mode после RandomLong/animation уже не переключает выбранный hit callback.

После optional animation **свежий P** получает virtual+8(rawfloat3e23d70a ≈0.16), callee cleanup4. Это player scheduling, не weapon scheduling. Только после его возврата P=[W+160] читается вновь и `[P+78]` записывается: alternate→100e80b0 (`MeleeHitThinkSwitchblade2`), ordinary→100e87d0 (`MeleeHitThinkSwitchblade`). Callback scheduler видит прежний Think; при замене owner scheduler и новый Think могут оказаться на разных объектах. Weapon W78 здесь не записывается.

Затем свежий G/now: CVTPS2PD + double0.9@101a1e70 для alternate либо double0.5@101a1e48 для ordinary, CVTPD2PS, store W1cc. Current owner получает thiscall100ea240(label,0), RET8: alternate `switchblade_attack2`@101bbb40, ordinary `switchblade_attack1`@101bbb54. До этого вызова primary deadline уже установлен. Этот request не доказывает наличие sequence или успех animation lookup; callback имеет свой ранее REVIEW контракт.

После named request снова читать BYTE W204, затем свежий G/now. Если mode сейчас ненулевой, deadline=f32(f64(now)+1.2double@101ae0c0); иначе ADDSS1.0@101a1390. Писать сначала W1d8, затем W1d0. Таким образом sound/animation/named callbacks могут разделить выбор hit, owner и финальный срок. Без callbacks между этим чтением времени и двумя stores оба поля получают одинаковые bits. На завершённых путях EAX=последний G pointer. Нет локального trace/damage/ammo consumption: фактическое попадание находится в отложенных player callbacks и не получает новый REVIEW этим пакетом.

## 0x1007a110 — CSwitchblade_RageAttack

При доступной живой handle-цели поворачивает игрока по её yaw, затем без собственной проверки attack timer/sprint выбирает анимацию и назначает третий player hit callback. Здесь нет named player animation request и нет обновления secondary/idle deadlines.

Полное тело `[1007a110,1007a2a9)`, 409B; thiscall W, plain RET. Вызвать10017780 с ECX=currentP+1f0c. Это bool валидности edict/serial, **не гарантия private object**. Если EAX0, перейти к attack selection. Иначе заново получить currentP+1f0c, вызвать100177a0 и без NULL check разыменовать возвращённый object/vptr для virtual+bc IsAlive. Любой ненулевой полный EAX проходит. После alive callback вновь перечитать P+1f0c и вызвать100177a0. Его результат опять не проверяется на NULL, заново читается result.pev.yaw54. Поэтому target/owner может смениться между bool, первым resolve, IsAlive и вторым resolve; ни initial bool, ни alive не гарантируют безопасность второго dereference.

Yaw-преобразование точное: ADDSS(sourceYaw,180.0@101a13c4), CVTTSS2SI signed32. Далее если signed integer>360, один раз subtract360 через LEA; иначе оставить integer. Если получившееся значение==360, заменить0. Затем CVTDQ2PS signed integer→float32 и store fresh owner.pev.yaw54. Это **не modulo360**, не нормализация отрицательных значений и не float remainder: большие значения могут остаться>360, отрицательные остаться отрицательными. При masked invalid conversion NaN/Inf/overflow дают INT_MIN, signed comparison оставляет его и store становится−2147483648.0. После yaw заново получить owner.pev и записать DWORD+ a0=1 (fixangle-compatible offset); исходное имя поля не выводится только из этого store.

Читать BYTE W204 один раз для branch; PUSH2,PUSH0 выполняются **до** JE. Обе ветки реально передают RandomLong(0,2), cleanup8, хотя canonical C потерял аргументы в alternate. Alternate RNG0/1/2 выбирает animations8/18/**19** соответственно; ordinary0→3,1/2→16. Неожиданный RNG result пропускает animation, но не отменяет удар. Для alternate result2 PUSH EAX перед animation даёт0, поскольку native уже дважды вычел1; animation arguments всё равно `(19,1,0)`.

Затем current owner.virtual8(raw3e23d70a), fresh owner после callback получает Think100e8440 (`MeleeHitThinkSwitchblade3`). Как и Primary, запись Think следует **после** scheduling, не перед ним. Fresh G/now + double0.9 для выбранной alternate ветки либо double0.5 для ordinary, conversion обратноfloat32, W1cc. Mode после RNG/animation не перечитывается для этой задержки. Полный EAX на обычном return — последний G pointer. W1d0/W1d8/W128/health/rage count здесь не меняются и не ограничивают вход. Damage scale1.5 и trace32 принадлежат существующему REVIEW player callback, а не этому wrapper.

## 0x1007a2b0 — CSwitchblade_SetRandomRageNeed

Запрашивает RandomLong(4,7) и сохраняет полный ответ в DWORD W14c. Native не clamp-ит ответ и не уменьшает счётчик.

Полное тело `[1007a2b0,1007a2c8)`, 24B; thiscall W, plain RET. ESI сохраняет receiver до внешнего call. Два caller arguments, cleanup8; после возврата `[savedW+14c]=EAX`, ESI восстановлен. Полный EAX остаётся результатом функции. Любые negative/out-of-range callback values будут записаны как есть; распределение и корректность самого engine RNG здесь не моделируются.

## 0x1007a2d0 — CSwitchblade_ToggleMode

Переключает младший BYTE mode, запускает соответствующую weapon animation и устанавливает attack/idle deadlines на now+1.5. Здесь нет локального timer/sprint gate, sound emission или расхода rage.

Полное тело `[1007a2d0,1007a348)`, 120B; thiscall W, plain RET. Заранее PUSH0,PUSH1. CMP BYTE W204,0; затем загрузить W.vptr и сохранить target virtual198 **до** изменения mode. При любом ненулевом BYTE записать0 и animation9; при нуле записать1 и animation4. Старшие три байта DWORD W204 не меняются. Saved callback target вызывается с ECX=W и `(animation,1,0)`, callee cleanup12. Он видит уже новое mode, но может сам изменить его; последующего повторного toggle/normalization нет.

После callback свежий G/now. Float32→double, ADD double1.5@101a1e88, обратноfloat32, store W1d0 **затем** W1cc. После этих stores заново читается global pointer и now для отдельного аналогичного вычисления W1d8. Между stores нет внешнего callback, но объединять два чтения G/time в контракте нельзя, в частности при alias/asynchronous mutation. Нет clamp для отрицательного времени/NaN/Inf. XMM1 сохраняет double1.5 между обеими арифметиками. Return EAX — второй прочитанный G pointer, не новое mode и не animation result.

## Проверки и незакрытые границы

Actual-instruction fixtures: **1139 normal-return cases / 100576 instruction steps / 403 из404 original instruction addresses**; дополнительно два отдельных NULL-private fault probes, не включённых в normal-return cases/coverage. Trace202, Primary340, Rage542, rageNeed7, toggle48. Все normal cases проверяют plain RET, callee-saved регистры, return sentinel и сохранность caller arguments/canary. Negative-distance CRT CALL10079827 остаётся единственным непокрытым адресом: моделируется обычная сумма float32 squares, без искусственной порчи XMM ради покрытия.

Все решения принимают decoded original instructions. Расширения локального VM реализуют bounded SSE double operations и реальные ширины MOVUPS128/MOVQ64; исторический VM не изменяется. Trace ответы, RNG, sound, entity-handle/IsAlive, scheduling, animation и named request — explicit mocks. Проверены NaN/Inf/fraction/ties/1000000 threshold/all14DWORD copy, unexpected RNG fullEAX, handle re-resolution, missing NULL guards, callbacks before Think publication, owner/mode/time mutations и byte-only toggle. Отрицательная CRT ветка прочитана статически, но CRT sqrt и реальные engine callbacks не исполнены/не восстановлены этим аудитом.

Отчёт не доказывает полную runtime parity, duration hit timing в engine, все alias/async combinations, unmasked FP exceptions, arbitrary MXCSR/x87 rounding, signalling-NaN payload или thread safety. Full native body review и bounded fixture coverage — разные показатели; они не означают готовые компилируемые исходники.
