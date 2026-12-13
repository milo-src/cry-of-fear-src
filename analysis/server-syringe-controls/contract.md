# Original CSyringe controls — PASS281

Static reconstruction guide, original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Twelve existing saved functions newly reviewed:3335 native bytes/851 decoded instructions. Original binaries were read, never loaded/executed; no game implementation or resources changed. Proposed names describe behavior; they are not recovered source symbols.

## Navigation

| Address | Role | Key reconstruction dependency |
|---|---|---|
|1007a4e0 /1007b7a0|Factory and exported thunk|Allocation200h, vptr101bbb70, unsafe failures and caller-slot mutation|
|1007b600 /1007afc0|Spawn and resource requests|Original ammo conversion, custom model/script handles, FallInit|
|1007a670 /1007aa70|Deploy and Holster|First-use hint, mode-dependent player model, Think clearing|
|1007aa00|ItemInfo|ID8, ammo syringe10, flags40h, no clip|
|1007abc0 /1007b700|Frame and Idle|Exact jump/movement animation gates, deadlines, external model duration|
|1007b040|Self injection start|Schedule Inject after animation, treatment deferred|
|1007b110|Other-target selection|Trace outputs, living target versus sphere revival, delayed BladeRetract|
|1007b5f0|Common-tail predicate|Own slot1cc returns1; normal-id8 idle reachability not established|

Offsets/addresses below are hexadecimal; ordinary times/animation numbers decimal. W=this, P=[W+160], V=[object+4], G=[10223188], S=[G+98], rules=[10222ee4]. W168=m_iId,W128=m_iSprintState (animation state here),W1f4=m_iDefaultAmmo; W1cc/1d0/1d8 are primary/secondary/idle deadlines, W12c sequence deadline. W1f8 is selected target, distinct from native persisted b_HasUsed at1fc. V168=frags and V160=renderfx are entvars offsets, not weapon fields. Ordinary masked FP exceptions are assumed for NaN/Inf descriptions; full MXCSR/x87 exception behavior is not reconstructed.

## Identity and existing dependencies

Native RTTI binds CSyringe→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity, all mdisp0. Vptr101bbb70 has118 slots ending before model literal101bbd48; comparison with actual parent101a7804 yields12 overrides. Exact table, export837, all base descriptors and verified slot counts are in identity.json:236 compared slots total. Full identity explanations are in audit-identity.md; individual author audits retain source hashes, byte ranges, literal bytes and caveats.

Existing support is not recounted: Inject1007aab0, BladeRetract1007a540, DestroyItem1007a710, Redeploy1007b0d0; Save1011f500/Restore1011ec60 in ../server-weapon-persistence/contract.md. Inject queues treatment; ../movement/health-stamina.md tracks later HP/stamina application. The older partial callback descriptions are preserved, not silently upgraded to complete analysis by this caller review. Common frame ../server-glock-frame/contract.md, animation duration ../server-studio-events/contract.md, ViewLock ../server-client-effects/contract.md, player-animation ../server-player-animation-request/contract.md, revive ../server-player-use-revive/contract.md. Each actual dependency file is hash-pinned by evidence.json.

## Remaining questions for later work

- Find all actual callers of virtual1c4/1007b700 for normal syringe ID8. Shared frame's selected final branches require ID11h; a vtable entry alone proves no normal gameplay call.
- Deepen the four previously reviewed deferred callbacks if full native reconstruction is required; this packet proves only their caller linkage, not all downstream healing/revival.
- Validate actual engine trace geometry, callback reentrancy, client animation/camera effects and end-to-end multiplayer revival later. Bounded static fixtures use explicit external mocks.
- Reconstruct compiling sources and compare gameplay against the original in a separate implementation stage. Static REVIEW percentage cannot measure that result.

## 0x1007a4e0 — CSyringe_GetOrCreatePrivateData

Получает существующий private object либо выделяет200h байт и привязывает CSyringe vptr/pev.

Полный [1007a4e0,1007a53c),92 байта/35инструкций; cdecl(entvars*),plain RET, EAX pointer despite Ghidra void. P cachedESI. NULL P calls CreateEntity via10222f9c; nonNULL edict→P=edict+80h. Затем P+20c→edict; nonNULL edict/private7c returns existing private, без проверки RTTI/size/vptr и без writes объекту. Иначе PvAllocEntPrivateData(edict,200h), cdecl cleanup8; success пишет только[obj]=101bbb70 и[obj+4]=cachedP. Не вызывает Spawn/constructor/memset и не задаёт stock/target/таймеры.

CreateEntityNULL оставляетP0 и ведёт к чтению адреса20ch. NULL edict допускается аргументом allocator. AllocationNULL ведёт к XOR EAX,EAX и записи[EAX+4]=P по адресу4, а не безопасному NULL-return. Это оригинальная инструкция; реальный fault зависит от доступной памяти. Никакой реальный fault/DLL execution в проверках не выполняется.

Caller argument slot [EBP+8] также изменяется:1007a4e7 пишет исходныйP,1007a4fe resolvedP после CreateEntity,1007a521 allocator result. На existing-private path в caller slot остаётсяP, а на allocation path он заменён allocated pointer, включаяNULL. Это не новый аргумент и не скрытый return buffer; plainRET оставляет удаление аргумента caller. Fixtures проверяют эту мутацию, соседний canary и RET effect.

## 0x1007a670 — CSyringe_Deploy

Обнуляет локальное состояние шприца и движения, при первом выборе отправляет подсказку владельцу, затем передаёт показ оружия общему Deploy с выбранной player model. Plain RET, thiscall W без явных stack arguments; возвращает полный EAX общего helper.

Полное тело `[1007a670,1007a70b)`, 155 байт. Сначала сохраняет W в ESI и читает W168 в EDX, P в EAX. Затем пишет W1f8=0, W128=0. Проверка BYTE[P+3f4+W168] использует эти сохранённые P/id; при нуле туда записывается1 ДО внешнего вызова. Индекс и wrap32 адрес не ограничены, NULL P не защищён. Recipient для `10119810` отдельно загружается из W160 непосредственно при PUSH; между исходным latch-чтением и этим PUSH нет внешнего callback.

Hint ABI cdecl: `(current P, literal101bbe40, style5, broadcast0)`, cleanup16. Литерал закреплён как raw bytes, CP1251 интерпретация начинается «Похоже, что это морфин.»; имеющийся байт0x60 внутри слова сохранён, текст не исправляется. Это ProFont, не TextMsg. Сам известный sender может отвергнуть неподходящего recipient, но latch уже установлен; ошибка дальнейшего Deploy также его не откатывает. Ненулевой latch, включая255, не нормализуется и пропускает подсказку. В этом теле нет звука получения предмета.

После hint либо его пропуска свежий R проверяется на NULL. Если R существует, вызвать R.virtual20() без явных аргументов и проверить полный EAX. Любое ненулевое значение выбирает `police/models/weapons/syringe/p_syringe.mdl` (`101bbe0c`); нулевой R или callback EAX0 выбирает `models/null.mdl` (`101a9af4`). Здесь доказывается этот selector, а не весь режим работы game rules.

Обе ветки вызывают `1011c1a0` с ECX=W и шестью DWORD: `(models/weapons/syringe/v_syringe.mdl, selectedPlayerModel, 1, crowbar, 1, 0)`. Callee RET18h снимает24 байта; ESI восстанавливается, полный EAX сохраняется до RET. Общий helper самостоятельно проверяет возможность Deploy, custom view override, синхронизацию моделей/боезапаса/анимации и deadlines. Этот wrapper не добавляет fixed deploy time и не гарантирует success после предварительных resets/hint.

## 0x1007aa00 — CSyringe_GetItemInfo

Заполняет все одиннадцать DWORD описания предмета: ammo `syringe`, максимум10, ID8, slot3, position0, без clip, flags0x40, weight1. Thiscall W с одним output pointer, RET4; полный EAX=1 после всех stores.

Полное тело `[1007aa00,1007aa67)`, 103 байта. Сначала читаются W.pev, V.classname, G и S, затем вычисляется wrap32(classname+S). Только после этого загружается output pointer; строка не проверяется и не копируется. Последовательность stores точная:

| Output offset | Значение |
|---|---|
| 18 | вычисленный classname pointer |
| 08 | literal101bbe38 = `syringe` |
| 0c | 10 |
| 10 | 0 |
| 14 | ffffffff |
| 1c | ffffffff |
| 00 | 3 |
| 04 | 0 |
| 20 | 8 |
| 28 | 1 |
| 24 | 40h |

Размер заполненной области44 байта. Нет предварительного memset, выхода при NULL output, bounds check или запрета alias output с W/V. После вычисления classname остальные значения константные, owner/pev/globals больше не перечитываются. Это описание inventory, не установка здоровья, урона или числа использований у конкретного экземпляра.

## 0x1007aa70 — CSyringe_Holster

Устанавливает владельцу задержку атак на now+0.5, очищает weapon Think pointer и запускает animation2. В отличие от возможной сигнатуры по SDK здесь native не принимает stack argument: thiscall W, обычный RET.

Полное тело `[1007aa70,1007aaac)`, 60 байт. Сначала берётся G; заранее PUSH(0,1,2) формируют будущие три animation arguments. Затем читается один snapshot now float32 и текущий P. Расчёт: CVTPS2PD → ADD double0.5 из `101a1e48` → CVTPD2PS; store P308=f32(f64(now)+0.5). Поле не clamp-ится, masked NaN/Inf продолжают расчёт. Это не x87 duration query, и время модели не запрашивается.

После deadline загрузить W.vptr в EAX, затем W78=0, затем вызвать сохранённый vptr+198 с ECX=W и `(2,1,0)`. Callback получает уже нулевой Think и новый P308. Здесь нет вызова общего CancelThink/scheduler, сброса pev.nextthink, W1f0, W1f8 или weapon attack timers. Сохранённый vptr читается до записи W78; между ними нет внешнего вызова. Полный EAX animation callback остаётся после RET, хотя Ghidra выводит void; это не нормализованный success flag.

## 0x1007abc0 — CSyringe_ItemPostFrame

Кадровый обработчик переключает анимации прыжка и движения шприца, выставляет их таймеры и всегда передаёт управление общему обработчику оружия. Он не реализует физику движения, расход предмета или чтение сырых кнопок самостоятельно.

Полное тело `[1007abc0,1007afbd)`, 1 021 байт. В начале P сохраняется в EDI; из V.velocity.x/y вычисляется `f32(sqrt(f64(f32(f32(x*x)+f32(y*y)))))`. Сумма квадратов сначала float32. `UCOMISD(0,sum); JA` выбирает CRT1016be90 только при упорядоченной отрицательной сумме; обычные квадраты при маскированных исключениях такого результата не дают. NaN идёт в SQRTSD и сохраняет неупорядоченность. Первоначальная скорость остаётся отдельным локальным float32 на протяжении всех блоков.

Собственные переходы выполняются только при W1f0==0, W128!=2 и **строгом упорядоченном now>W1cc**. COMISS/JBE отвергает равенство и NaN любой стороны. Состояние 2 здесь не сбрасывается. Нет проверок W140 suicide, W178 aim, W1d4 tertiary, W1fc bHasUsed и нет новых условий, скопированных с других классов. Даже закрытый gate достигает общего 1011d560.

JustJumped100f5da0 вызывается на сохранённом при входе P, без аргументов; после него W128 перечитывается. Getter ненулевой и state0: сначала state5, анимация6. Getter нулевой и state5: анимация8; остальные сочетания не выполняют прыжковый переход. Getter — уже разобранное чтение byte P3aa, не проверка grounded и не очистка latch.

После каждого animation callback перечитывается текущий P и его V.weaponanim21c. Sequence заранее кладётся на стек, затем текущий W.V.edict передаётся единственным аргументом GetModelPtr10223070. После очистки этого одного аргумента сохранённый sequence остаётся на стеке; model EAX дополняет cdecl1000f390(model,sequence). Поэтому мутация sequence внутри GetModelPtr не меняет уже сохранённый аргумент. ST0 длительности сохраняется в локальный float32.

Прыжковый старт пишет W1cc=`f32(f64(duration)*0.5+f64(now1))`, затем W12c=`f32(duration+now2)` с новым чтением глобального указателя/времени. Прыжковый выход пишет W1cc=`f32(duration+now1)`, перечитывает время, сбрасывает state0 и пишет W1d8=`f32(duration+now2)`. Secondary не меняется. Все блоки продолжаются вниз: выход прыжка может в том же вызове начать движение.

| Блок | Предикат | Последовательность и записи |
|---|---|---|
| Начало движения | Первоначальная скорость ordered>0; текущий P.V.flags&40000; state не5 и не1 | state1 до animation6; primary с половиной duration в double; W12c с полной duration. Idle/secondary не меняются. |
| Продолжение | Свежий P; flags40000; исходная скорость ordered>0; state!=5 и ==1; now strictly ordered>W12c | Пересчёт текущей XY-скорости; только ordered zero пропускает animation7. После duration новый P snapshot и W12c=duration+now. |
| Остановка | Сохранённый для loop/stop P не имеет flags40000 **или** исходная скорость ordered<=0; now strictly ordered>W12c; state!=5 и ==1 | animation8, duration; state0 **до** записи только W1cc=duration+now. W1d0/W1d8/W12c не переписываются. |

Продолжение использует UCOMISS(speed,0); LAHF; TEST AH,44; JNP: ноль пропускается, NaN и ненулевые значения доходят до animation7. Пересчитанная скорость не заменяет исходный local. Если animation7 пропущена при нуле, XMM1 нулевой и корректно служит дальнейшему stop-сравнению; если прошла, перед stop XMM1 обнуляется явно. При flags40000 первоначальный NaN не удовлетворяет stop; отсутствие флага допускает stop независимо от NaN. Loop/stop используют один cached P, но успешный loop после duration освежает P. Нулевые/отрицательные/NaN длительности не исправляются; отрицательная может сделать start и loop достижимыми в одном входе.

Финальный CALL1011d560(this) исполняется на всех обычных путях, EAX возвращается без изменения. Сохраняются EBP/ESI/EDI и баланс стека. Контракт общего обработчика уже восстановлен; сюда не перенесены его кнопки, атаки и перезарядка. Никаких null/lifetime проверок либо rollback при callback-мутациях эти тела не добавляют.

## 0x1007afc0 — CSyringe_Precache

Запрашивает три стандартные модели и два звука, затем ненулевые custom model handles и условную police player model. Результаты отдельных запросов не проверяются как условие дальнейшего precache; тело не является агрегатором успешности ресурсов.

Полное тело `[1007afc0,1007b03e)`, 126 байт; thiscall W без явных аргументов, RET. ESI сохраняет W. Первые пять cdecl вызовов выполняются в порядке: `10116990(v_syringe.mdl)`, `10116990(w_syringe.mdl)`, `10116990(models/null.mdl)`, `10116a30(syringe_inject.wav)`, `10116a30(syringe_insert.wav)`. Полные пути закреплены в raw pins. Их аргументы остаются на стеке до общего ADD ESP,14h; W16c читается непосредственно перед этим cleanup, после всех пяти calls.

Если прочитанный W16c!=0, передать его в `10116940`, cleanup4. Затем свежий W170 читается в EAX, и ESI восстанавливается **до** проверки/вызова второго pooled precache. W170!=0 также передаётся в10116940, cleanup4. Shared pooled adapter заменяет собственный caller argument значением wrap32(S+offset) и хвостовым JMP переходит в10116990; вызовы здесь сохраняют исходный one-DWORD cdecl ABI. Нет fallback при ошибке custom model, и standard models уже были запрошены независимо от overrides.

Затем свежий R: NULL пропускает rules callback; иначе R.virtual20() и TEST полного EAX. При ненуле вызвать10116990(`police/models/weapons/syringe/p_syringe.mdl`); последний аргумент снимается POP ECX. Никакого scheduler/state reset или записи model indices здесь нет.

EAX не обнуляется как единый результат: при R!=NULL и его результате0 возвращается0; при ненулевом результате R возвращается полный EAX последнего police precache. При R==NULL EAX остаётся результатом второго pooled call, если W170 был ненулевой, иначе нулём из загрузки W170; успех первого custom/view или звуков этому не равен. Это описание остаточного native return, не восстановленная исходная return type.

## 0x1007b040 — CSyringe_PrimaryAttack_StartSelfInjection

При допустимом attack deadline и отсутствии sprint state начинает анимацию самостоятельной инъекции и откладывает фактическое лечение в Think callback.

Полный [1007b040,1007b0c1),129 bytes/31 instructions. Thiscall(), plain RET; ESI сохраняется, прочие callee-saved registers не меняются. Отдельного boolean result нет. COMISS(W1cc,current time)/JA отклоняет только ordered deadline>time. Equality и NaN проходят; literal C ordered<= не выражает unordered поведение. Затем DWORD W128 должен быть0. Отказ любой проверки ничего не сбрасывает, включая прежний target W1f8.

При принятии vptr читается, W1f8=0 записывается перед virtual198(3,1,0). После animation fresh ownerP получает named animation100ea240(`syringe_use` at101bbebc,0), RET8. Затем fresh weapon vptr/ECX=W, virtual8(2.0f). **Think W78=1007aab0 Inject пишется после scheduler callback**, а не до него. Только затем fresh G/time: ADDSS5.0f@101a9724 даёт одно float32 значение, последовательно W1d0 иW1cc. W1d8 не меняется. Scheduler, animation и named request могут менять time/owner; конкретный порядок чтений сохранён.

Локально нет guards по health, ammo, BYTE used state, owner alive, существующему Think или W1d0. Здесь не прибавляется HP: уже REVIEW Inject1007aab0 позднее выбирает W1f8 либо owner и назначает heal queue. Эта support связь не превращает старый partial Inject разбор в новый full review.

## 0x1007b110 — CSyringe_SecondaryAttack_SelectOtherTarget

Выбирает цель для лечения либо специальной ветви revival, отправляет нужные анимации/блокировку вида и назначает BladeRetract; miss и invalid target имеют разные последствия.

Полный [1007b110,1007b5e4),1236 bytes/329 instructions. Thiscall(), plain RET, EBP frame90h, сохранение EDI и на основной ветви EBX/ESI. Нет bool result; EAX зависит от последнего пути/helper. Deadline W1d0 проверяется COMISS/JA: ordered future отклоняется, equality/NaN допускаются. Затем rules pointer10222ee4: NULL позволяет продолжить; nonNULL virtual20 должен вернуть полный ненулевой EAX. При раннем отказе target/таймеры не очищаются. **Sprint W128 здесь не проверяется.** После gates W1f8 обнуляется.

### Геометрия и исходный TraceLine

Сначала cached ownerP/его V даёт start = origin(8,c,10)+view_ofs(178,17c,180), отдельные ADDSS. Для end P.pev перечитывается, origin+view_ofs складываются снова, затем прибавляется48.0f×G.forward(28,2c,30), взятый из уже существующих globals. **Start/end целиком вычислены ДО обоих MakeVectors10119320.** Первый получает cached P.pev+50, второй fresh W.owner.pev+74; эти callbacks меняют engine basis, но локальный end после них не пересчитывается. Нельзя исправлять native порядок под ожидаемое направление взгляда.

TraceLine1011a800(start,end,0,fresh owner.pev.edict,out) получает пять cdecl args; вместе с двумя предыдущими MakeVectors args caller очищает1ch bytes. Wrapper normalizes ignoreMode0 к0; trace layout: out=[EBP-58], fraction=[EBP-48]=out+10, endpos=[EBP-44]=out+14, original pHit=[EBP-28]=out+30. Endpoints остаются прежними локальными векторами независимо от callback mutation globals.

### Coop loop: temporary hit НЕ является выбранной целью

После line trace fresh rules pointer снова проверяется. Только nonNULL/full nonzero virtual20 и signed G.maxClients+90>=1 запускают loop indices1..maxClients. Каждый iteration вызывает10119680(index); NULL пропускается, затем candidate.virtualBC должен вернуть ненулевой EAX. TraceModel1011a860(start,end,3,candidate.fresh_pev.edict,tempTrace) использует отдельный output[EBP-90]. После него проверяется **tempTrace.pHit=[EBP-60]**.

Критическая исходная особенность: при ненулевом temporary pHit код1007b2d5 читает **original TraceLine pHit [EBP-28]**, а не temporary hit или candidate. Если original pHitNULL, вызывает engine[1022305c] PEntityOfEntOffset(0). Только ненулевой edict/private7c заменяет selected EBX; NULL сохраняет прежний selected. Поэтому это не nearest-hit selection, не выбор живого candidate из loop и не выбор temp hit private. Поздние callbacks могут менять original/world object; последний допустимый assignment победит. Нет явного исключения owner/candidate identity. После каждого iteration fresh G/maxClients читается снова, index увеличивается32-bit и сравнивается signed. Поведение огромного/изменяющегося client bound не заменяется фиксированным snapshot.

### Fraction и resolution

После loop fraction UCOMISS1.0/LAHF/TESTAH44/JP различает **ordered exact equality** от всего остального. Если fraction ровно1 и selectedNULL — miss. При fraction!=1, включая NaN, и selectedNULL код пытается original pHit либо PEntityOfEntOffset(0), затем private7c. Если selected уже есть, fraction не отменяет его. Если resolution всё равноNULL — miss. Это нельзя заменить проверкой fraction<1 или finite.

### Sphere fallback для возможного revival

Выбранный object.virtualD0 вызывается. Только если первый результат0 начинается FindNextInSphere101186b0(NULL, original trace.endpos,64.0f); далее previous candidate передаётся в следующий поиск. Sphere helper может закончить обход наNULL private data, это уже REVIEW helper boundary. Для каждого результата проверяются в порядке: candidate.D0!=0, candidate.BC==0,100125e0(candidate.fresh_pev)!=NULL, затем BYTE[converted+501]==0. Название BYTE501 здесь не выдумывается.100125e0 — существующий player private-data reuse/allocate helper, **не checked RTTI cast**; его unsafe failure paths остаются в support contract.

Первый удовлетворяющий sphere result переходит в специальную ветвь; target хранится[EBP-4], перезаписывая ранний локальный savedW, но сам W остаётся EDI. Если кандидаты закончились, original selected.D0 вызывается **повторно**. Даже когда первый D0 был ненулевым и sphere не исполнялась, второй вызов всё равно есть; callback может изменить его результат. Второй0 означает miss.

### Прямая живая цель: invalid return не равен miss

При втором selected.D0!=0 original selected.pev подаётся100125e0. Возвращённый pointerNULL — тихий выход. Его virtualBC==0 — тоже тихий выход, без miss animation. Затем свежий target.pev.health164 сравнивается `COMISS(100.0f,health); JBE exit`: разрешено только ordered health<100. Equality100,health>100,NaN отвергаются; -Inf и отрицательные значения проходят при external BC!=0, хотя concrete player BC ограничивает свои реальные значения. Это threshold100, не target.max_health.

Тихие exits уже происходят после W1f8=0/трассировок, но **не** обновляют attack/idle deadlines, не назначают новый Think, не отправляют animation5. Мёртвый direct IsPlayer target не запускает sphere fallback: эта ветвь зависела от первого original D0==0.

### Успех прямого лечения

1. Fresh owner.pev+260=25.0f; fresh owner получает100f9140(1,666.0f), RET8. Это existing ViewLock sender, не непосредственное определение всех client camera effects.
2. Fresh weapon virtual198(4,1,0).
3. Fresh G/time +8 через ADDSS→W1d0,W1cc. Затем заново G/time, promote float→double, add double2.8@101bbec8, round float32→W1d8. Fresh ownerP для следующего named request читается перед этими stores, без intervening external callback.
4.100ea240(owner,`syringe_heal_player_hit` at101bbea4,0). Затем W1f8=cached converted targetESI.
5. Fresh target.pev+260=25.0f; target получает100f9140(1,666.0f).
6. Fresh weapon virtual8(1.5f), затем W78=1007a540 BladeRetract **после** scheduler callback.

Target удерживается ESI сквозь внешние вызовы; после named callback fresh target.pev всё же читается. Поля260 описаны по точной записи, без неподтверждённого имени. Само лечение здесь не применяется; связанный deferred handler остаётся existing support.

### Успех sphere revival

Порядок отличается от direct healing: **сначала animation4**, затем fresh owner.pev260=25f и owner ViewLock(1,666f), затем8-second attack deadlines и double2.8 idle deadline, затем named `syringe_heal_player_hit`. Только после named callback converted pointer перечитывается из local[EBP-4] и записывается W1f8. Target ViewLock отсутствует. Scheduler получает float bits400a3d71 (приблизительно2.16f), после него W78=BladeRetract. Здесь нет health100 guard, нет повторной alive-проверки converted target после conversion и нет собственных revive state writes за пределами указанных действий. Дальнейший revival path BladeRetract не объявляется полностью заново проверенным этим caller audit.

### Miss

Fresh virtual198(5,1,0), затем fresh time+1.0f ADDSS→W1d0,W1cc; отдельно fresh time promote/add double1.5@101a1e88/round float32→W1d8. Не назначается новый Think, не вызываются named player animation/ViewLock/scheduler. W1f8 уже0. Старый Think не очищается сам по себе ни miss, ни quiet invalid-return ветвью.

## 0x1007b5f0 — CSyringe_CommonFrameTailPredicate_One

Собственный virtual1cc возвращает полный DWORD1 без чтения объекта.

[1007b5f0,1007b5f6): MOV EAX,1;RET. Не читает ECX/аргументы, не меняет flags/ST0/память. Это не inventory slot180 и не непосредственный запуск idle. В уже разобранном1011d560 common-tail вызывает1cc и при nonzero ещё проверяет weaponid==11h перед1c4; штатный CSyringe ItemInfo/Spawn задаётid8. Поэтому одна эта связь не доказывает вызов CSyringe WeaponIdle из общего tail при обычномid8. Все остальные dispatch callers здесь не инвентаризированы; original source имя hook пока неизвестно.

## 0x1007b600 — CSyringe_Spawn

Назначает classname, вызывает virtual Precache, выбирает world model, вычисляет default ammo, запускает FallInit и заполняет script/render fields. Native quirks округления и повторяющегося script loop сохранены.

Полное тело `[1007b600,1007b6fd)`, 253 байта, thiscall W без stack args, RET. Сначала записать V.classname=wrap32(literal `weapon_syringe`−S), без AllocString. Затем W.virtual30(). После callback читать свежий W170, записать W168=8; ненулевой сохранённый W170 преобразовать в S+handle с новым чтением G/S, иначе использовать literal world model `models/weapons/syringe/w_syringe.mdl`. Engine cell10222f50 получает `(fresh W.V.edict, selectedModel)` cdecl, cleanup8. Никакой проверки SetModel result нет.

После SetModel свежий V читается один раз, W1f8=0, XMM0=V.frags168. Native порядок: COMISS(XMM0,0), **затем CVTTSS2SI**, затем JA. CVTT не меняет integer flags этого сравнения. Ordered positive frags сохраняет truncated signed conversion; ordered zero/negative и unordered NaN заменяют результат на1. Поэтому положительное 0<frags<1 даёт0, а не минимум1. +Inf и positive overflow при маскированных SSE exceptions дают integer-indefinite80000000 и проходят JA; NaN тоже сначала конвертируется, но затем заменяется1. Эти пути нельзя исправлять generic max(1,int(frags)). Полученный DWORD записать W1f4 до1011d150(W).

Общий FallInit — ранее REVIEW dependency: действительно устанавливает physics/bounds/Use/условный Touch/Think/scheduler, но сам wrapper не дублирует их и не отменяет их результат. После его возврата CMP свежего W110 с0, затем W158=7, W15c=29ah (666 decimal). Эти MOV не меняют flags, поэтому JNE опирается на предшествующий CMP.

Если W110 был0, цикл загружает свежий G/S, вычисляет `literal101bbd70` (`inventoryitems/weapons/weapon_syringe.txt`)−S, пишет W110 и JE по флагам **SUB** повторяет цикл при нулевой разности. Это не повторное чтение W110. При неизменном S, равном адресу литерала, цикл не продвигается; даже ненулевой custom W174 ещё не помогает, поскольку его проверка находится после цикла. Асинхронную замену G/S эти тела не ограничивают; модель проверяет один backedge и не обещает termination.

После выхода свежий W174 при ненуле заменяет W110. Затем свежий V.renderfx160=99; отдельно свежий G/S используется для W10c=default world model literal−S. Последняя запись всегда использует **default** w_syringe path, даже если SetModel ранее получил custom world model. Сохранение этого различия необходимо для исходного поведения. Успех не нормализуется: EAX после последних инструкций остаётся последним G pointer, а не result Spawn/FallInit.

## 0x1007b700 — CSyringe_WeaponIdle

Метод при состоянии 0 и не находящихся в будущем таймерах проигрывает idle-анимацию0 и назначает новый idle deadline. Его наличие в vtable не доказывает, что обычный путь общего кадра вызывает этот метод для шприца.

Полное тело `[1007b700,1007b795)`, 149 байт. Вначале известный1011ab20 возвращает текущее глобальное время через ST0. W1d8 читается **после** callback, время ST0 сужается до float32. COMISS(W1d8,clock)/JA отвергает только упорядоченное будущее. Далее один новый snapshot G/time используется для двух аналогичных JA-сравнений W1cc и W1d0. Равенство и NaN проходят все три gate. Затем требуется точный W128==0. Нет gate reload/suicide/aim/tertiary/bHasUsed.

Анимация `(0,1,0)` и получение model/duration используют описанный выше ABI, включая sequence на стеке до GetModelPtr. После duration перечитывается G; `FADD DWORD[G]` складывает время с ST0; один FSTP пишет W1d8. Здесь нет отдельного сужения duration непосредственно перед FADD, однако известный1000f390 уже вычисляет результат float32 и загружает его FLD — утверждать дополнительную точность длительности нельзя. Только idle deadline меняется, primary/secondary сохраняются. EAX не является установленным булевым результатом метода.

Parent подтвердил vtable1c4→1007b700, ItemInfo id8. Из уже разобранного server-glock-frame следует, что соответствующие neutral/common-tail ветки вызывают virtual1c4 при id11h, а не id8. Эти два тела не устанавливают иной caller: **достижимость idle в штатном игровом потоке остаётся отдельной задачей**. Fixtures вызывают метод напрямую как тест его собственного контракта, а не как доказательство такого игрового пути.

## 0x1007b7a0 — weapon_syringe_ExportFactoryThunk

Экспорт weapon_syringe передаёт исходный кадр вызова фабрике CSyringe.

[1007b7a0,1007b7a5): единственный E9 JMP1007a4e0; native PE ordinal837 закреплён name/ordinal/address cells. Никаких собственных allocation/Spawn/NULL guards/изменения аргументов. Развёрнутая копия фабрики в Ghidra C не является вторым native телом. Return value и unsafe failure paths полностью принадлежат factory.

# Verification scope

All12 full C/native bodies read by root and individual authors; independent peer reviews of groups A/B/C and root identity. Four bounded instruction fixtures:1604 cases,98367 steps,849/851 primary instruction addresses. Two ordered-negative sqrt CRT callsites in the frame are checked statically, not forced through impossible ordinary sum-of-squares inputs. One Spawn case stops after a proven zero-subtraction backedge;16 NULL-pev factory cases model missing reads; neither claims normal return. External calls are explicitly mocked, no actual DLL/game execution.

Reproduce: `python analysis/server-syringe-controls/capture.py`, then `write_notes.py`, then `verify.py` in the same folder (full script paths from repository root). capture reads original immutable PE; write_notes changes packet annotations only. Packet verification binds PE bytes, independent mapping, C/index/REA ranges, metadata, literal pins, author fixtures and evidence references. A passing result means this stated static scope passed; it is not original source recovery, runtime parity or whole-game completeness.
