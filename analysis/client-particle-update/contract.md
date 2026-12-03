# Particle lifetime, list update, sprite draw and cached view basis

PASS249, original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Four new complete REA/Ghidra12.1.4 bodies, plus two already-reviewed native support ranges. Static only; no DLL execution, source reconstruction or game-resource changes. Numbers/offsets hex except stated decimal values.

Already-reviewed dependencies are reused, NOT counted again:10094770 Vector_MultiplyAdd (graphics/studio-chrome-contract.md),10094730 sign-bit toggle (client-queue/contract-shader.md),10091130 cross product,10090c30 Euler→matrix (client-studio-pose),100b42a4 release pointer forwarder (graphics/hud-shutdown-followup.md). This closes the corresponding dependency links from PASS248; its historical packet is preserved. REA repeats two helpers only to revalidate current callers against the exact native bodies.

## 0x100943d0 — Particle_BuildUnnormalizedNormalBasis

Строит два поперечных вектора из normal,не нормализуя результат. Cdecl(normal*,outA*,outB*),plainRET,полное тело[100943d0,10094461),145bytes. Local up=(0,0,1). Если normal.x и normal.y оба ordered-equal0,сначала пишет B=(0,1,0),затем A=(1,0,0);normal.z в этой ветке не читается. Поэтому zero vector,±Z и zNaN при x/y0 получают одинаковый фиксированный базис. Signed±0 равны;NaN в x/y выбирает общую ветку при masked FP policy.

Общая ветка вызывает известный cross10091130(normal,up,outB),затем cross(outB,normal,outA),после обоих calls очищает24bytes аргументов. Нет VectorNormalize,epsilon guard или деления. При обычных неперекрывающихся operands математически B=(ny,−nx,0),A=(−nx*nz,−ny*nz,nx²+ny²);точное поведение сохраняет float32 операции самого cross. Подстановка orthonormal basis изменила бы оригинал: величины зависят от normal и приближения к осиZ. Caller10093e20 передаёт local normal copy и два отдельных local outputs; произвольные alias/partial overlaps не гарантируются — последовательность writes/cross calls наблюдаема.

## 0x10094120 — CSmokePuff_UpdateAndDrawFiveQuads

Virtual slot0 CSmokePuff: thisECX,stack(now float,dt float),RET8. Возвращает1 при окончании жизни/ошибке загрузки sprite и0 после активного draw. Тело[10094120,100943d0),688bytes. Age t=f32(f32(now−startTime+4)/lifetime+9c). Ordered t>1 возвращает1 до любых sprite/API/movement calls; equality1 иunordered NaN продолжают при maskedFP. Отрицательный age/dt,zero/negative lifetime и frame bounds локально не ограничены.

Это уточняет поля PASS248:primary at+9c — lifetime (caller обычно0.8),secondary at+98 — alpha (caller0.1/0.2);RGB at+a0/a4/a8. Particle record.scalar+18 используется как коэффициент роста half-size. Alpha передаётся постоянным значением: local body не умножает её на1−t и не делаетfade. Время/скорость трактуются только в подтверждённой последовательности,без заявления о единицах внешних engine callbacks.

Для каждого nonexpired вызова pfnSPR_Load("sprites/stmbal1.spr")101b2608. Handle0→Con_Printf("error: cant load sprite sprites/stmbal1.spr\n"),return1,никакого движения. Повторный вызов API не доказывает повторное чтение с диска (engine cache отдельно). Далее10094020(0),GetSpritePointer101b2700(handle),без NULLguard результата. Model+48 numframes signed int→CVTDQ2PS(float32),MULSS t,CVTTSS2SI frame. Нет clamp: при t1 получаетсяnumframes,приNaN/out-of-range типичный masked conversion даёт0x80000000;реакция engine SpriteTexture отдельно.

Triangle API101b2750: RenderMode(5=kRenderTransAdd),SpriteTexture(model,frame),Color4f(R,G,B,alpha),CullFace(1=TRI_NONE),Begin(2=TRI_QUADS). SDK32 offsets:4,2c,10,28,8. Stack содержит pending cdecl arguments от предыдущих calls;они не становятся лишними аргументами SpriteTexture/Color4f. Call return SpriteTexture игнорируется. После пяти quads End(),RenderMode(0);не восстанавливает прежнее значение режима,цвет или culling state.

Пять records starting this+c,stride1c. Half-size=f32(record.scalar*t),затем известный VectorMA10094770(record.pos,dt,record.velocity,record.pos): по каждому компоненту MULSS velocity*dt,ADDSS pos,store,без FMA/clamp. Записывает новую позицию в translation глобальной matrix10556b60:addresses10556b6c/7c/8c. Все records используют общую ориентацию,но свою translation. Отрицательный dt сдвигает назад;expired/missing-sprite paths этого шага не выполняют.

На каждую запись четыре UV pairs/corners в порядке: UV(0,0)→helper100944a0(0,+size,+size,&matrix);(0,1)→(0,+size,−size,&matrix);(1,1)→(0,−size,−size,&matrix);(1,0)→(0,−size,+size,&matrix). Sign change через XOR0x80000000 сохраняет payload и меняет signedzero. Итого20 UV calls и20 helper calls на активный puff. 100944a0 — ещё не разобранный consumer координат/матрицы: этот пакет подтверждает аргументы,но не выдаёт полную raster/vertex submission за проверенную. Global matrix translation после draw остаётся последней частицы.

## 0x10094070 — ParticleManager_UpdateAndRemoveExpired

Обходит список manager и удаляет nodes с ненулевым результатом virtual update. ThisECX manager,head+0,lastUpdate float+4,plainRET;тело[10094070,1009411d),173bytes. Получает GetClientTime один раз,x87 result→FSTPfloat32 now;dt=SUBSS(now,lastUpdate),без clamp. Вызывает10094020(1) даже при пустом списке. Empty path записываетnow вlastUpdate ивозвращается.

Для каждого current вызываетslot0 current.vtable сthis=current идвумяfloat32(now,dt);CSmokePuff callee очищает8bytes. Все nodes в проходе получают один и тот жеnow/dt. Next=[current+8] читается ПОСЛЕ virtual callback,поэтому изменение next самим callback влияет на дальнейший обход. Нельзя заменить это prefetch next-before-callback,считая семантику той же.

Если EAX!=0,вызывает100b42a4(current,0x0c),затем меняетprev.next либоmanager.head на сохранённыйnext. Release происходит до unlink;prev остаётся последним сохранённым node,при сохранении current становитсяprev. Wrapper100b42a4 уже разобран:дополнительный size0xc не читается,он передаёт pointer кCRT free,не вызываетvirtual destructor. Это не освобождение «только12bytes». Полная политика CRT/внешние мутации/reentrancy отдельно;вnormal local flow нет destructor callback.

Продолжает доnextNULL,затемlastUpdate=now,включая случай удаления всех элементов. Float timestamp сохраняетсябитами черезMOVSS,не конвертируется вint вопреки Ghidra cast. Устаревший/dangling node,NULLvtable,cycles иreentrant изменениеhead не защищены. Список не snapshot ине lock-protected внутри тела.

## 0x10094020 — ParticleViewBasis_InvalidateOrBuildOnce

Сбрасывает или лениво заполняет общую view matrix. Cdecl(int reset),plainRET,тело[10094020,1009406c),76bytes. reset!=0→global10556b98=0,return;самуmatrix не очищает. reset0+flag!=0 ничего не делает. reset0+flag0→engine GetViewAngles101b2690(localvec3),known10090c30(localvec3,10556b60),затемflag=1.

GetViewAngles получает одинpointer;егоаргумент остаётся на stack до завершения matrix call,который получает дваpointers. ADDESP0c очищает суммарнотриDWORD. Матрица3×4 иобнулениеtranslation выполняются уже разобранным10090c30. Нет проверкивремени/углов/нулевыхoutputpointers. Manager обновляетflag одинраздообхода;первыйактивныйpuff строиторientation,последующиеиспользуют её. Expired/missing-sprite puff не запрашиваетmatrix. Послеtranslation writes последнихquad flag остаётся1;этоожидаемаячастьsharedmatrixprotocol,не новаяматрицакаждойчастицы.

# Queue and verification

Closed links:material impact→CSmokePuff constructor→manager insertion→per-frame list/virtual update;normal basis and existing cross/VectorMA/sign-bit helpers;view-angle matrix cache. Old math helpers are not new REVIEW. Open:100944a0 corner transform/submission,manager initialization/call frequency,engine SPR/tri renderer behavior;material loader/comparator and decal clipper/basis/cache/pools from PASS248 remain. Full effect rendering/runtime fidelity is not claimed.

Replay:capture.py,write_notes.py,verify.py. Independent PE/raw/SHA/REA body checks and SDKAPI layout,selected native instruction execution with explicit mocks for engine/helper dependencies. Models/fixtures do not run the original DLL or prove unreviewed callees. No game implementation or resources are changed.

PASS249 validation:352 native byte rows,39 ABI/field checkpoints,13 direct branches,11 direct calls;4 complete new bodies and2 known support bodies. Native instruction-subset fixtures:9 basis cases,5 lazy-cache cases,32 manager cases,10 puff paths,4 existing-helper cases;7 538 interpreted steps. Manager fixtures cover empty/retained/removed combinations and callback next mutation;draw fixtures verify20 UV/corner pairs,translation updates,expiry equality,missing sprite,negative dt,NaN/zero-lifetime masked cases. Known VectorMA/cache bodies are interpreted recursively,engine/matrix/cross/corner dependencies explicitly mocked. This is static validation,not a game run.
