# CSwitchblade — стойки, удары, окровавленность, анимации и создание

Статический разбор оригинального server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.19 существующих C-тел /4585 bytes /1189 native instructions. Target DLL только прочитана; игра, ресурсы, исходники реализации и RTX не менялись. REVIEW означает разбор, включая явно обозначенные границы, а не готовые собираемые исходники.

## Навигация и связи

- `identity.json`, `capture_identity.py`, `audit-identity.md`, `review-identity.md`: полный vptr/RTTI,118 собственных и118 parent slots, три экспорта и6 identity bodies.
- `audit-a.md/json`, `review-a.md`, `fixtures_a.py/md`: Deploy, ItemInfo, Holster, Precache, Spawn.
- `audit-b.md/json`, `review-b.md`, `fixtures_b.py/md`: Fidget, Frame, Idle.
- `audit-c.md/json`, `review-c.md`, `fixtures_c.py/md`: trace refinement, Primary, Rage, rage requirement и Secondary toggle.
- `review-root.md`, `rea/`, `evidence.json`, `capture.py`, `verify.py`: независимая сверка всех19тел, свежие REA procedure_info, воспроизводимые bytes и ограниченные instruction fixtures.

W=this weapon; P=[W+160]; V=[object+4]; G=[10223188], S=[G+98]. Адреса и смещения hexadecimal, номера animation в тексте decimal. Native b_KnifeStance204 и m_iBloodAmount1f8 закреплены descriptors1021b700/710; pev114 — body, не skin. Счётчик P1f08 остаётся названным по смещению: body-hit producer ранее разобран в [player-branch-knife](../server-player-branch-knife/contract.md), новые Deploy/Frame переводят его signed диапазоны в body0..3, Holster уменьшает. No-op BloodFingerprint не является producer.

Actual vptr101bb808,COL101fc0c4,type1021db8c,CHD101fc0d8: CSwitchblade→Weapon→Item→Animating→Delay→Entity,mdisp0. Всего118 slots, граница101bb9e0/literal weapon_switchblade.16 отличий от actual parent101a7804, включая уже REVIEW Save1011f4a0/Restore1011ec20 из [weapon-persistence](../server-weapon-persistence/contract.md). +1a8 ведёт в ToggleMode, а RageAttack имеет отдельный +1b4. Constant return1 находится в+1cc, float0.75 в+1bc; не путать с inventory hook180.

Первичная атака и Rage только планируют player Think через virtual8(0.16), затем записывают callback. Реальное trace/damage находится в ранее REVIEW100e87d0/100e80b0/100e8440; повторно не засчитывается. Самостоятельный helper10079690 не становится членом класса только из-за адресного соседства. Его полное тело разобрано отдельно; все runtime callers здесь не установлены.

## 0x10079270 — CSwitchblade_ResolveOrCreatePrivateData

Resolves existing knife private data or allocates208h bytes and binds the actual CSwitchblade vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [10079270,100792cc), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls engine CreateEntity via10222f9c; nonNULL result resolves pev=edict+80h. Then stores resolved pev back in caller argument and dereferences pev+20c. NULL CreateEntity is NOT safely returned: original dereferences NULL+20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite, or pev assignment, leaving caller argument=resolved pev.

Otherwise call PvAllocEntPrivateData via10223044(edict,208h), caller cleans8. Returned pointer replaces caller's argument slot. Nonzero result receives vptr101bb808 and object+4=pev; no base constructor, stance, blood, clip, deadlines or Spawn is executed here. Allocation failure zeroes EAX and still stores pev at address4, not a safe NULL return. EBP/ESI restored; EBX/EDI unaffected. Both export aliases below use exactly this ABI. Symbolic sparse-memory tests explicitly report fault paths and low-address writes; they do not justify executing those paths in the engine.

## 0x100792d0 — CSwitchblade_BloodFingerprint_NoOp

Exported method BloodFingerprint has no effects in this binary: its complete body is RET0.

Three bytes c2 00 00, PE export ?BloodFingerprint@CSwitchblade@@QAEXXZ ordinal21. No memory read/write, no engine call, no blood update or fingerprint rendering; ECX is not dereferenced and EAX is unchanged. Caller return address alone is consumed; zero immediate means no additional stack arguments are removed. Do not invent a return bool from residual EAX. This body is not one of the118 virtual slots.

## 0x100792e0 — CSwitchblade_Deploy

Выбирает вариант модели оружия по счётчику игрока, при необходимости сообщает новый body, проигрывает соответствующий звук извлечения и вызывает полный общий Deploy с обычной либо полицейской моделью.

Полный диапазон `[100792e0,10079557)`, 631 байт. Thiscall ECX=W, явных stack arguments нет, plain RET; ESI сохраняется. Сначала сохранить P из W160, затем обнулить W128, затем прочитать DWORD P1f08. Signed интервалы десятичные: меньше2→0, 2..5→1, 6..8→2, от9→3. Отрицательные значения, включая INT_MIN, относятся к первому интервалу; unsigned сравнения не подходят. W1f8 записывается только при отличии от выбранного значения. Далее сравнивается текущий V.body114; только при отличии сначала обновляется body, затем вызывается W.virtual19c(current P,current V.body), два DWORD/RET8. Между store и перечитываниями аргументов внешнего вызова нет. Реальный inherited sender1011f640 отправляет WeaponBody BYTE явно переданному игроку, не меняет body сам; его полный ранее REVIEW контракт — внешняя граница. Нельзя называть body поле skin или добавлять resend при равенстве.

После sender заново читается R. NULL пропускает rules callback; иначе вызывается R.virtual20(), и любой ненулевой полный EAX выбирает police-модель. Текущее BYTE[W204] проверяется уже после этого callback: ноль выбирает sequence1 и `weapons/switchblade/switchblade_draw.wav` (101bbab4), любой ненулевой байт — sequence6 и `...switchblade_draw2.wav` (101bbae0). Старшие три байта W204 выбора не меняют. Затем читается текущий V.max_health1b4. Последовательность UCOMISS/LAHF/TEST AH,44h/JNP подавляет звук исключительно при ordered exact1.0; NaN и любые другие значения звук допускают. Здесь sentinel не сбрасывается, RNG отсутствует.

Sound call100fc9f0 получает ровно семь cdecl DWORD: `(fresh P.V.edict,1,sample,1.0f,0.8f,0,100)`, cleanup1ch; результат игнорируется. Body sender и rules callback способны поменять данные, которые читаются после них. Напротив, выбранная ветвь model/sequence/sample не пересчитывается после sound callback, даже если тот изменяет R или W204. Сам sound wrapper имеет ранее разобранные attenuation/sentence semantics, которые не исполняются локальными fixtures.

Затем вызвать1011c1a0 с ECX=W и шестью DWORD: `(models/weapons/switchblade/v_switchblade.mdl,playerModel,sequence,"crowbar",0,0)`. Player model — `police/models/weapons/switchblade/p_switchblade.mdl` при ненулевом rules result, иначе `models/null.mdl`. Callee убирает18h аргументов; его полный EAX передаётся наружу без нормализации, несмотря на void в C. Изменения W128/W1f8/body и уже отправленные сообщения/звук не откатываются при отказе общего Deploy. Отдельных NULL guards для начального P, V, vptr здесь нет. Общий Deploy может иметь дополнительные записи, сообщения и звук по своему самостоятельному контракту; это не новые инструкции данного wrapper.

## 0x10079560 — CSwitchblade_Fidget

При свободных таймерах и нулевых состояниях запускает редкую дополнительную анимацию, выбирая одну из трёх последовательностей текущего режима. Сам метод не назначает длительность или новые deadlines.

Полный диапазон `[10079560,1007968a)`,298 байт. Один initial snapshot now используется для W1cc,W1d0,W1d8 в этом порядке. COMISS(deadline,now)/JA отказывает только ordered future: равенство и NaN любой стороны проходят. Затем оба **полных DWORD** W128 и W140 должны равняться 0. Ни reloadW1f0, ни tertiaryW1d4 не читаются.

Первый engine RandomLong cell102230b0 получает cdecl `(0,599)`, callerADDESP8. Только полный EAX==50 продолжает. **После** этого callback проверяется BYTEW178==0. Затем BYTEW204 выбирает ветвь; оба аргумента `(0,2)` второго RNG уже PUSH до JE и действительно присутствуют в обеих ветвях (Ghidra в ненулевой ветви теряет аргументы). Возврат 0/1/2 выбирает seq20/21/22 при исходном mode0, либо 23/24/25 при исходном mode!=0; другие значения не вызывают анимацию. Для результата 2 native дважды вычитает 1, получая EAX0 и PUSH его как третий animation аргумент. Это не передача rawRNG третьим аргументом.

Mode выбирается ДО второго RNG и не перечитывается после него: callback может изменить W204, но текущая animation останется в выбранной группе. Напротив изменения W178 и W204 в первом RNG учитываются. Timer/state gates после callbacks повторно не проверяются. Нет собственного восстановления timer,body,mode или lock; все эффекты внешней анимации остаются её контрактом. ESI сохраняется; EAX зависит от последнего пути, нет стабильного boolean return.

## 0x10079690 — Switchblade_FindHullIntersection

Уточняет имеющийся trace: сначала удлиняет исходный луч вдвое, затем при необходимости проверяет восемь комбинаций hull extents и сохраняет ближайшее допустимое попадание. Сравнения строгие; unordered fraction/distance не принимаются.

Полное тело `[10079690,100798a6)`, 534B. ABI: cdecl(startVec, inoutTrace, minsVec, maxsVec, skipEdict), пять DWORD caller arguments и **обычный RET**, не RET14h. ECX не является receiver. Стек выравнивается AND ESP,fffffff8, а возврат восстанавливает его через EBP; EBX/ESI/EDI/EBP сохраняются. Указатели не проверяются. Похожий helper100df820 из старого melee-пакета не подменяет этот entry или его ABI.

Из trace+14/+18/+1c и start вычисляет каждую компоненту extendedEnd как float32(float32(delta+delta)+start), где delta=float32(originalEnd−start). Это не произвольное algebraic 2*end−start с другим порядком округления. Extended vector сохраняется один раз. Начальная bestDistance — float32 1000000.0@101bbb68. Первый вызов cdecl1011a800(start,extendedEnd,0,skip,&localTrace), cleanup20. Shared wrapper преобразует ignoreMode0 в engine noMonsters0; реальный tracing остаётся за границей этого тела.

COMISS(1.0,localTrace.fraction)/JBE пропускает fast copy при ordered fraction>=1 **и NaN**. Только ordered fraction<1 копирует все **56 байт / 14 DWORD** в inoutTrace и возвращает: три MOVUPS по16B и один MOVQ8B. Копируются все trace flags, fraction, endPos, plane, pHit и trailing DWORD; нельзя заменить это присваиванием только hit/fraction. В fast return EAX остаётся результатом trace callback, но не обещан исходный return type.

При отсутствии direct hit перебираются xChoice=0..1, yChoice=0..1, zChoice=0..1, где0 выбирает mins pointer и1 maxs pointer. Z меняется быстрее Y, Y быстрее X. Для каждого угла `cornerEnd=(extended.x+choiceX.x, extended.y+choiceY.y, extended.z+choiceZ.z)` с отдельным ADDSS. Выбранные x/y pointers сохраняются на stack для соответствующих вложенных циклов, но сами компоненты из этих pointers читаются при каждой подготовке очередного trace. Аргументы skip/start берутся из original caller stack/сохранённого EBX; callback не меняет cached extendedEnd. Изменяемые start/extents между calls не снапшотятся целиком и не защищены.

Каждый corner вызывает тот же trace wrapper с five arguments и cleanup20. Fraction снова обязан быть ordered<1. Тогда dx,dy,dz вычисляются относительно **свежего содержимого start**. Расстояние: отдельные float32 squares; сумма в порядке `(dy²+dx²)+dz²`, расширение до double, UCOMISD(0,sum). Ordered negative sum переходит к CRT1016be90, иначе SQRTSD; результат преобразуется в float32. Для обычных неотрицательных squares эта отрицательная ветка не достигается, но native CALL сохранён, его CRT-реализация не объявлена восстановленной. NaN идёт через SQRTSD и далее отвергается.

COMISS(bestDistance,distance)/JBE допускает замену только при ordered distance<bestDistance. Равные расстояния оставляют первый выбранный угол; distance>=1000000, +Inf и NaN не выбираются. При замене сначала обновляется local best, затем те же три16B+8B копирования. Если ни один угол не подошёл, original inoutTrace остаётся прежним. Alias output с входными vectors не запрещён native; никакой generic memcpy/memmove safety не заявляется. После полного восьмиугольного цикла EAX=2 (последний y counter), ECX=2; это не нормализованный bool result.

## 0x100798b0 — CSwitchblade_GetItemInfo

Заполняет десять полей ItemInfo для ножа, сохраняя исходное значение поля flags; возвращает единицу.

Полный диапазон `[100798b0,10079910)`, 96 байт. ECX=W, один output pointer, RET4. До первой output store прочитаны V.classname и G.stringBase, вычислен указатель имени с wrapping32 сложением. Затем загружается output. Точный порядок DWORD stores: +18=name pointer; +08=0; +0c=ffffffff; +10=0; +14=ffffffff; +1c=ffffffff; +00=0; +04=0; +20=6; +28=1. **По +24 записи нет**: это caller-owned прежнее значение, не подразумеваемый ноль. Нельзя инициализировать всю структуру по аналогии с другими оружиями.

Полный EAX1; EBP восстановлен. Output занимает диапазон до +2b, но не все байты этого диапазона изменяются. NULL/bounds/alias checks отсутствуют. Все чтения W/V/G завершены до output writes, поэтому возможный alias с W нельзя интерпретировать как последующее перечитывание повреждённого receiver. Содержимое исходной classname-строки и корректность string_t не проверяются; нулевой handle означает S, а не NULL.

## 0x10079910 — CSwitchblade_Virtual1BC_ReturnFloat075

Returns the native float0.75 in x87 ST0 through actual virtual slot1bch.

Seven bytes [10079910,10079917): FLD DWORD[101a9720], RET. Constant raw0000403f independently pinned as0.75. No receiver access, arguments, integer register writes, comparison or memory stores. EAX is not the return channel; an initially empty x87 stack gains one value. Exhausted x87 stack/exception mode and downstream gameplay meaning are outside the bounded fixture. Slot identity is proved; do not rename this to inventory width or another assumed feature.

## 0x10079920 — CSwitchblade_Holster

Уменьшает счётчик игрока, выбирает анимацию убирания ножа и после неё ставит игроку задержку в полсекунды.

Полный диапазон `[10079920,1007998b)`, 107 байт. ECX=W, без явных аргументов, plain RET, ESI сохраняется. Через исходный owner выполняется DEC DWORD P1f08 modulo2^32; затем W160 перечитывается и уже его DWORD сравнивается signed с0. Если отрицательный, записать0. Между DEC и вторым чтением внешнего вызова нет. Это не saturating decrement: исходное INT_MIN после wrap становится INT_MAX и не обнуляется; 0 превращается вffffffff, затем в0.

BYTE W204 выбирает sequence7 при ненулевом байте, иначе2. Вызов W.virtual198(sequence,1,0) получает три DWORD и убирает0ch. После callback читаются свежие G, float32 G.time и текущий P. Вычисление `float32(float64(time)+0.5)` выполняется через CVTPS2PD/ADDSD/CVTPD2PS; store P308 идёт уже после восстановления ESI. NaN/Inf не фильтруются, задержка не сравнивается со старой. Если animation callback сменил owner/time, запись идёт новому owner с новым временем, а decrement относился к прежнему.

Остаточный EAX равен последнему P pointer, не status animation. W78, reload, собственные primary/secondary/idle deadlines, body и W1f8 этот wrapper не очищает. Animation sender по inherited1011f5d0 имеет свой известный контракт; callback mock не означает изменение owner реальным sender во всех ситуациях.

## 0x10079990 — CSwitchblade_ItemPostFrame

Обновляет степень окровавленности body, затем переключает прыжковые и двигательные анимации. На всех обычных путях вызывает общий weapon frame. Несовпадение animation и duration indices в нескольких ветвях — подтверждённое оригинальное поведение.

Полное тело `[10079990,10079e9e)`,1294 байта. До остальных gate: если W128==2 и W1f0==0, сбросить W128=0. При W1f0!=0 state2 сохраняется. Это отличается от шприца и не заменено общим шаблоном.

### Body до animation gates

P snapshot из W160, signed DWORD P1f08 выбирает bucket: `<2→0`, `2..5→1`, `6..8→2`, `>=9→3`. Отрицательные значения, включая INT_MIN, дают 0; сравнения не unsigned. P1f08 остаётся числовым полем без неподтверждённого имени. Existing server-player-branch-knife связывает его увеличение с body-hit callbacks: варианты1/2 требуют точный BloodColor247, вариант3 не делает color gate; данный consumer переводит этот счётчик в body variant. W1f8 обновляется только при отличии. Затем актуальный W.V.body114 сравнивается с выбранным bucket; при отличии **сначала** запись body, затем virtual19c(current owner, current body) с двумя stack DWORD и RET8 boundary, ECX=W в caller. Изменение tracker при уже правильном actual body не вызывает callback; неправильный actual body вызывает его даже при уже правильном tracker.

После body callback W160 перечитывается в EDI; без callback сохраняется исходный P. Последующие скорость и JustJumped используют этот post-body snapshot. Callback может изменить owner, reload,state или body; повторной нормализации body / reset 2 после него нет. Actual slot19c→1011f640 уже REVIEW: Weapon_SendBodyByteToExplicitPlayer. Он не использует ECX; NULL recipient даёт ранний выход, иначе MessageBegin/WriteByte/MessageEnd для WeaponBody. Caller записывает pev.body до этого sender. Клиентское применение body groups и безопасность recipient остаются его внешними границами.

### Скорость и gate

Из P.V.velocity.x/y вычисляется `saved speed=f32(sqrt(f64(f32(f32(x*x)+f32(y*y)))))`. Сумма квадратов сначала float32. `UCOMISD(0,sum);JA` уводит в CRT1016be90 только при ordered negative sum; обычные суммы квадратов при masked exceptions этого не дают. NaN обрабатывается SQRTSD и сохраняет unordered. **В loop скорость заново не вычисляется**, во всех дальнейших motion predicates используется исходный local.

Собственные jump/motion блоки требуют W1f0==0, W128!=2 и строго ordered now>W1cc. COMISS(now,deadline)/JBE исключает equal и NaN. Сами эти gate не читают W140,W178,W1d4. Getter 100f5da0 вызывается на cached post-body P; затем state W128 читается снова.

### Jump и выбор длительности

Getter!=0/state0: W128=5 до выбора mode. При mode0 animation10, затем model; при mode!=0 **animation отсутствует**, сразу model. Duration индекс соответственно 10 или 13. Getter==0/state5: animation12 при mode0 или 15 при mode!=0, duration с тем же фиксированным 12/15. Остальные сочетания не выполняют jumptransition. Getter!=0,state5 не означает автоматический exit.

Каждый GetModelPtr 10223070 получает **один** cdecl currentW.V.edict, затем callerADDESP4. После возврата explicitsequenceconstant кладётся вместе с returnedmodel для 1000f390(model,sequence); caller очищает 8. Ни player.weaponanim21c, ни фактически назначенный engine sequence здесь не читаются. Mode уже выбрал controlflow; изменение mode во время animation/model callback не меняет durationindex этой ветви. Константа sequence устанавливается **после** GetModelPtr, поэтому volatileECX callback не разрушаетеё.

Duration 1000f390 ST0 сохраняется в localfloat32 d. Jumpstart пишет primary=`f32(f64(d)*double0.5+f64(now1))`, затем W12c=`f32(d+freshnow2)`. Jumpexit пишет primary=`f32(d+now1)`, заново now2, state0, idle=`f32(d+now2)`. Secondary не меняется. Последующие motion блоки не взаимоисключающие: jumpexit может начатьдвижение в том же входе и увидит новый mode после callbacks.

### Motion start/loop/stop

| Блок | Native условия | Animation / duration index | Записи |
|---|---|---|---|
| Start | savedspeed ordered>0; freshP.V.flags40000; state!=5 и!=1 | mode0:10/10; mode!=0:13/13 | state1 перед animation; primaryhalf-double; W12c full d+freshnow. |
| Loop | freshP flags40000; savedspeed ordered>0; state!=5 и==1; strict ordered now>W12c | mode0:11/11; mode!=0:14/14 | Только W12c=d+now; freshP после duration для stop. |
| Stop | cachedP flag40000 отсутствует **или** savedspeed ordered<=0; strict ordered now>W12c;state!=5 и==1 | mode0 animation12, mode!=0 animation15; **duration всегда 11** | primary=d+now1; затем freshnow2,state0,idle=d+now2. |

При наличии flag NaNspeed отвергается stop сравнением COMISS(0,speed)/JB; отсутствие flag допускает stop независимо от NaN. Loop не требует дополнительной проверки вновь вычисленной скорости и не читает velocity после getter. Postloopowner освежается только после выполненного duration; иначе stop использует cachedP с начала loop. Ни start,ни loop не меняют idle/secondary. Stop не меняет secondary / W12c. Negativeduration может сделать start→loop достижимыми в том же входе; mode может смениться между этими блоками, что учитывается новым чтением BYTEW204. Никаких clamps duration, nullchecksmodelowner или rollback сам wrapper не добавляет.

Финальный CALL 1011d560(this) исполняется и при закрытых gate, и после всех переходов; EAX проходит без изменения. Сохраняются EBP/ESI/EDI, stackalignment8 и callerstack восстановлены. Общий frame остаётся ранее разобранной зависимостью; его атаки/кнопки/физика не объявляются частью новой реконструкции.

## 0x10079ea0 — CSwitchblade_Precache

Последовательно регистрирует три базовые модели и семь звуков ножа, дополнительные custom-модели и условную полицейскую модель.

Полный диапазон `[10079ea0,10079f50)`, 176 байт. Thiscall receiver нужен для двух custom offsets, plain RET; ESI сохраняется. Сначала три cdecl10116990 в порядке v_switchblade (101adcf0), w_switchblade (101bb9f4), null.mdl (101a9af4). Затем семь10116a30: hitwall1 (101aed08), hitwall2 (101aed38), hitbody1 (101bba54), hitbody2 (101bba84), swing (101ade60), draw (101bbab4), draw2 (101bbae0). Полные строки зафиксированы raw pins. Все десять аргументов остаются на стеке до общего ADD ESP,28h. Первый W16c читается **до** этого cleanup, но после последнего sound callback.

Ненулевой W16c передаётся pooled adapter10116940; после его return отдельно перечитывается W170. ESI восстанавливается ещё перед вторым условным pooled call, поэтому второй callback видит исходный caller ESI. Каждый custom аргумент убирается caller отдельно. Adapter переписывает свой caller stack slot на S+offset и tail-jump вызывает model precache; эта мутация аргумента учитывается fixture. Нулевые custom handles здесь не вызывают adapter.

В конце свежий R: NULL→без rules call; иначе virtual20, ненулевой полный EAX→дополнительный10116990(police p_switchblade). Его аргумент убирается POP ECX. Никакого суммарного success status или abort при ошибке предыдущего ресурса нет. Остаточный EAX при NULL R равен результату world pooled call, если он был, иначе0 от загрузки W170; при rules result0 равен0; при ненулевом result равен последнему model result. Failures ресурсов не подавляют последующие вызовы.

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

## 0x1007a350 — CSwitchblade_Virtual1CC_ReturnOne

Returns DWORD1 through actual virtual slot1cch, without reading the knife instance.

Six bytes [1007a350,1007a356): MOV EAX,1; RET. No arguments, calls or memory side effects; ECX and arithmetic flags unchanged. Native table distinguishes it from inventory-related slot180h and float slot1bch. Caller semantics beyond this constant hook remain outside the body; integer1 must not be conflated with a float in ST0.

## 0x1007a360 — CSwitchblade_Spawn

Создаёт pickup ножа с id6, выбирает world model, задаёт clip sentinel и параметры inventory, затем назначает renderfx99.

Полный диапазон `[1007a360,1007a43d)`, 221 байт. Thiscall ECX=W, plain RET; ESI сохраняется. Сначала V.classname=`weapon_switchblade` (101bb9e0) минус текущее S modulo2^32 — без AllocString. Затем W.virtual30() Precache. После callback читается свежий W170, записывается W168=6; custom offset ненулевой→fresh S+сохранённый offset, иначе literal w_switchblade. Вызов SetModel через10222f50 получает свежий V.edict и selected pointer, два cdecl DWORD/cleanup8. Ошибки callback не проверяются.

После SetModel W1e4=ffffffff, затем1011d150(W) FallInit. Здесь нет чтения frags, вычисления ammo или присваивания W1f4: сравнение с syringe Spawn это не заменяет. После FallInit CMP fresh W110,0; MOV W158=0bh и W15c=0eh не меняют flags, поэтому ветвь следует именно тому CMP.

Если W110 был нулевым, цикл каждый раз читает G/S, вычисляет `inventoryitems/weapons/weapon_switchblade.txt` (101bba24) минус S, записывает W110 и JE по флагам SUB повторяет цикл при нулевом результате. Не выделяется строка, не проверяется прогресс, не кэшируется pool между итерациями. При S==literal и неизменном окружении цикл не заканчивается; последующий W174 override не может вывести из него. Fixture для этого случая честно bounded после фактического обратного перехода, без утверждения о возврате.

После цикла/пропуска читается свежий W174; ненулевой заменяет W110. Затем свежий V.renderfx160=99 и W10c=**default** world literal101bb9f4 минус свежий S, даже если SetModel использовал custom model. Последний EAX — G pointer, не success bool. Helpers могут менять поля между вызовами, и порядок последующих fresh reads зафиксирован; произвольная callback mutation в fixture остаётся проверкой wrapper, не утверждением о штатном FallInit.

## 0x1007a440 — CSwitchblade_WeaponIdle

При нулевом state и не находящихся в будущем таймерах проигрывает idle0 или 5 по текущему mode и ставит следующий idle на пять секунд после нового чтениявремени. Длительностьмодели здесь не запрашивается.

Полное тело `[1007a440,1007a4bc)`,124 байта. Первый clock 1011ab20 возвращает globaltime через ST0; W1d8 читается после callback, clock сохраняется float32 local. COMISS/JA отказываеттолько ordered future. Для primary/secondary используется один второй directG/time snapshot и такиеже future-only JA; equality и NaN проходят. Требуется W128==0, но W140/W1f0/W178/W1d4 не проверяются.

ModeBYTEW204==0 выбирает animation0, иначе 5, передаёт полные `(sequence,1,0)`. После animation **второй вызов clock 1011ab20**, FADD literal float5.0@101a9724 в x87, FSTP W1d8. Поэтому callback animation изменения time учитываются; duration helper1000f390/GetModelPtr отсутствуют. Только idledeadline меняется. ESI/EBP восстановлены,plainRET,booleanEAX не обещан. Само присутствие метода в vtable и fixtures прямого вызова не устанавливают все runtimecallers.

## 0x1007a4c0 — Export_weapon_knife_SwitchbladeFactoryAlias

PE export weapon_knife ordinal823 forwards directly to the same CSwitchblade factory as weapon_switchblade.

Five-byte JMP10079270 at1007a4c0, no wrapper CALL or extra stack frame. Incoming cdecl argument, existing-private branch, allocation size208h, caller argument mutation and unsafe NULL paths are those of the complete factory above. Alias does not choose a different class/model: Spawn subsequently writes weapon_switchblade classname.

## 0x1007a4d0 — Export_weapon_switchblade_SwitchbladeFactory

PE export weapon_switchblade ordinal836 forwards directly to CSwitchblade private-data creation/resolution.

Five-byte JMP10079270 at1007a4d0, independently verified from relative displacement and original export name/ordinal/address arrays. No separate constructor or call to Spawn. Tail-jump preserves caller's return address and exposes the same caller argument rewrite as factory. All three native exports and both factory aliases are pinned from original PE, not inferred from saved filenames.

## Проверки и оставшиеся границы

Четыре actual-instruction fixtures:5493 случаев /296560 шагов /1187 из1189 native instructions. Два CRT negative-sqrt CALL10079a95/10079827 прочитаны статически; обычная сумма квадратов не достигает их. Один Spawn case ограничен после подтверждённого обратного перехода. Identity включает24 modeled NULL-pev fault cases; C дополнительно проверяет2 NULL-private faults вне normal-return count. Внешние engine/entity/animation/trace/RNG callbacks явно mocked. Ни full runtime parity, ни произвольные alias/async/FP-exception режимы не заявлены.

Сохранены особенности оригинала: ItemInfo оставляет flags+24 нетронутым; Holster INT_MIN wrapping; jump-start во второй стойке без animation; stop duration всегда11 при animation12/15; float ordered/NaN gates отличаются между функциями; Think назначается после scheduling; Rage yaw делает одно вычитание360, не modulo. Исправление этих особенностей не является частью реверса.

Остаются отдельные задачи: реальные callers float hook1bc/return-one1cc и trace helper, runtime reachability Idle/Fidget для id6 в shared frame, полная интеграция player rage handle/requirement, resource sequence parity и deferred hit callbacks native audit по их собственным нерешённым границам. Они не скрываются счётчиком19 REVIEW. Недостающие действия восстанавливать по оригинальным свидетельствам; в игру пока ничего не переносить.
