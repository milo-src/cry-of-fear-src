# PASS281 — CSyringe self-use and other-target use

Полностью прочитаны два canonical C и два complete original native bodies: **1365 bytes /360 instructions**. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; DLL не загружалась/не выполнялась. JSON сохраняет все ranges/raw/ASM/instructions/C SHA, constants/literals и dependency REVIEW references. Proposed method names — аннотации поведения, не debug symbols. Root identity связывает эти handlers с actual CSyringe slots1a4/1a8; второй — не slot1ac.

W=this, P=[W+160], V=[P+4], G=[10223188]; все смещения hexadecimal. Числа времени/анимаций decimal. Описание FP предполагает masked exceptions; full x87/MXCSR exception handling не восстанавливается этими телами. Existing contracts подтверждают virtualBC как IsAlive (concrete CBasePlayer требует deadflag0 и ordered health>0), D0 как IsPlayer (concrete CBasePlayer возвращает1); calls остаются virtual, не заменены постоянными predicates для произвольных объектов.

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

## Support and verification boundaries

Справочник использован для Inject1007aab0, BladeRetract1007a540, DestroyItem1007a710, Redeploy1007b0d0; все остаются прежними support-only reviews. Последние два не являются direct calls этих двух handlers: они относятся к последующему syringe lifecycle. Не приписывается новый full review их внутренностям. Likewise MakeVectors/TraceLine/TraceModel, player-by-index, sphere search, player private-data factory, named animation and ViewLock referenced via existing contracts. Engine cell1022305c is PEntityOfEntOffset (engine base10222f48 + slot69×4=114h), not index lookup; PEntityOfEntIndex is slot72/cell10223068. GiveFnptrsToDll100b4aa0 and existing patrol/textwindow ABI evidence bind these names. Runtime trace geometry/engine callback effects и actual dead-player revival не исполнялись.

`fixtures_c.py`: **528 cases /63086 decoded steps /360 of360 instruction addresses**. Actual native instruction subset plus explicit external mocks проверяет gates/NaNs, geometry-before-MakeVectors, temporary-vs-original pHit, missing/invalid target distinction, sphere gates, обоих success paths и callback ordering/fresh owner/time. Native return stack/callee-saved registers checked. Это не full CPU/engine emulation, сохранения/мультиплеерные тесты или доказательство совпадения с утраченными исходниками. Подробные ограничения — companion fixture notes.
