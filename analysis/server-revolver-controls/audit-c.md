# PASS284 C — CRevolver: вставка, барабан, удар и scripted действия

Прочитаны полностью семь canonical C и семь native тел оригинального `hl.dll`: **1567 байт / 373 инструкции**. SHA256 оригинала: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Анализ статический, DLL не исполнялась. Изменения игры, ресурсов и старых пакетов отсутствуют. Каталог проверен до разбора: Primary `10064c60`, Reload `10065270`, общие callbacks и persistence уже REVIEW и не получают нового credit.

Смещения/адреса ниже hexadecimal, обычные численные параметры десятичные. W=this, WV=[W+4], P=[W+160], V=[P+4], G=[10223188], S=[G+98]. Для native vptr `101b703c` подтверждены own slots `178→10065910`, `17c→10065a90`, `1a8→100656a0`; `190→1011e4a0` наследуется. Полная RTTI/exports — отдельный root identity scope; EAT связывает ReloadInsert ordinal242, ResetCylinder244, SetCylinder266, SuicideShot309 с адресами ниже.

Native field evidence: descriptor `1021acc0` type10/name`101e5218`/offset114 = `body`; `1021b0f0` type7/name`101e5494`/offset28c = `vuser4`, поэтому V294 — его z, не view angles. Player descriptor `102184c8` type12/name`101d9c10`/offset21ea = `m_bInfiniteAmmo`; игровой guard читает BYTE, сериализатор type12 имеет иной полный размер. Own descriptors `1021b590..1021b5d0` последовательно связывают BYTE gameplay W1fc/1fd/1fe с `m_bReloading`, `m_bWantToEndReload`, `m_bInsertBullet`, float W200 с `m_flInsertTime`, DWORD W1f8 с `m_iRotation`. Их перекрывающиеся persistence widths не переопределяются здесь. Общие W140/144/148 — native `m_iSuicideState`, `m_iSuicideButtonsNeeded`, `m_iSuicideButtonsPressed`; W1b0 — `m_fEmptyClickTime`. Native health V164 и fuser3 V260 закреплены отдельно. P4f4 остаётся числовым смещением без неподтверждённого имени.

## 0x10065430 — CRevolver_ReloadInsert

Продолжает анимацию вставки патрона, выставляет delayed-insert flag/time либо завершает цикл перезарядки одним из двух разных путей. Само тело не переносит патрон из reserve в clip.

Полный диапазон `[10065430,1006563e)`, 526 байт. Thiscall ECX=W, stack arguments нет, plain RET, ESI сохраняется. Сначала сохранить index=W1dc, owner=W160 и сравнить **signed DWORD** `[P+index*4+2540]` с0. Index не ограничен, арифметика адреса wrapping32; проверок P нет. Если reserve<=0, сразу early end. При reserve>0: ненулевой BYTE W1fd плюс signed clip W1e4>0 также дают early end. InfiniteAmmo здесь не читается. Отрицательный clip не удовлетворяет условию want-to-end даже при ненулевом flag.

Early end: взять текущий vptr, очистить **WORD W1fc** (ровно два байта1fc/1fd, сохранив1fe/1ff), W128=0, затем virtual198(10,1,0), RET0c. После анимации fresh P→RequestNamedAnimation100ea240(`revolver_reload_end`@101b72fc,0), RET8. После named callback fresh vptr, **W78=10065760 SetCylinder до** virtual8(0.3f/raw3e99999a), RET4. Лишь после scheduler fresh G.time+1.0f через ADDSS, SHUFPS broadcast и один MOVUPS16 записывают W1cc/1d0/1d4/1d8. EAX остаётся свежим G. Callback mutation W78 после назначения не отменяется. Этот путь не очищает insert flag W1fe и не устанавливает ammo/clip/body самостоятельно.

Продолжение: ECX=clip snapshot. Signed clip<5, включая отрицательные, выставляет BYTE W1fe=1 и `W200=float32(float64(G.time)+double0.5)`. При clip>=5 прежние W1fe и W200 сохраняются. Далее `CMP ECX,4; JA` — **unsigned** dispatch: только значения0..4 идут через таблицу `10065640` из пяти DWORD. Цели по порядку `10065500,10065515,1006552a,1006553f,10065554`; таблица лежит вне полного primary диапазона и закреплена raw отдельно. Для clip k=0..4 current WV.body114=k+1, потом fresh vptr virtual198(sequence=k+5,1,0). Все остальные DWORD, в том числе отрицательные signed, пропускают эту анимацию и body store, но не дальнейшие действия.

Общий путь вызывает named100ea240 на **fresh P**, string `revolver_reload_insert`@101b7310,0. Затем fresh G.time+1.0f/ADDSS записывается fresh P4f4. Заново сравнить текущий signed clip с5, затем загрузить fresh G.time и vptr; вычислить float32(time+double0.83@101ae0b0), SHUFPS/MOVUPS16 в четыре deadlines. FP/move инструкции сохраняют flags ранее выполненного CMP. Если clip<5, virtual8(0.83f/raw3f547ae1), RET4, без переназначения W78; наружу остаётся полный EAX scheduler. Deadline double0.83 и scheduler float0.83 — разные native константы, не надо заменять одной промежуточной арифметикой.

При позднем clip>=5 очистить WORD1fc и DWORD128, animation10, fresh P named reload_end, **после named callback W78=0**. Затем новый fresh G.time+double0.83 и второй MOVUPS четырёх deadlines; EAX=G. Это не early end: SetCylinder не назначается, scheduler0.3 не вызывается, а insert named/P4f4 и первые deadlines уже произошли. Animation/named callbacks могут изменить clip между initial dispatch и late decision; старый clip определяет body/sequence, свежий — финальную ветку. Ни один путь не проверяет NaN времени, не останавливается по ошибочному return callback, не уменьшает ammo и не увеличивает clip. Owner/vptr/global перечитываются именно на указанных границах; нет lifetime/reentrancy защиты.

## 0x10065660 — CRevolver_ResetCylinder

Условно сбрасывает сохранённый поворот барабана и player vuser4.z, затем назначает ReloadInsert и планирует следующий callback.

`[10065660,1006569b)`,59 байт. ECX=W, no stack args, plain RET. Один раз загрузить P в EAX. Если BYTE P21ea==0: W1f8=0, затем из сохранённого P взять V и записать V294 raw0. При любом ненулевом BYTE эти два stores пропускаются. На обоих путях fresh vptr, **W78=10065430 до** virtual8(1.3f/raw3fa66666), RET4. Full EAX scheduler остаётся наружу. Собственных clip/ammo/reload/time writes нет, P повторно после callback не читается. Здесь callback ставится перед scheduler, в отличие от melee и scripted Start.

## 0x10065760 — CRevolver_SetCylinder

При выключенном InfiniteAmmo вычисляет угол из текущего clip, сохраняет целочисленный поворот и числовое float представление в player vuser4.z.

`[10065760,10065794)`,52 байта. ECX=W, no args, plain RET; EDX=P snapshot. BYTE P21ea!=0 даёт немедленный return, EAX вообще не записывается телом. При нуле загрузить clip в EAX, LEA `(clip+clip*8)` затем SHL3 дают **32-bit wrapping clip*72**. Сначала DWORD result→W1f8, затем MOVD/CVTDQ2PS преобразует signed int32 результата в float32, store→[saved P.pev+294]. EAX к возврату — P.pev pointer. Нельзя считать clip unsigned float, умножать сразу в float или clamp к0..5/360: отрицательные, огромные и overflowing values сохраняют native wrap и signed conversion. Scheduler, Think reset, ammo transfer и body114 здесь отсутствуют.

## 0x100656a0 — CRevolver_SecondaryMelee

При доступных cooldown/flags назначает отложенный Player::WeaponMelee, запрашивает body animation и проигрывает оружейную последовательность20.

`[100656a0,10065756)`,182 байта. ECX=W, no args, plain RET, ESI сохраняется. Один cached float G.time в XMM1 сравнивается отдельно с W1cc и W1d0; COMISS/JA отсекает только ordered deadline>time. Equality проходит, NaN в deadline/time проходит при masked exceptions. Затем полный DWORD W128, DWORD W140 и **BYTE** W178 должны быть0. **Stamina P21f0 не читается**, ammo/clip/reload/health также не проверяются этим телом. Не переносить stamina gate shotgun по похожему имени действия.

На разрешённом пути current P.virtual8(0.3f/raw3e99999a), RET4; **после scheduler fresh P78=100f9790**. Это ранее REVIEW CBasePlayer::WeaponMelee, не shotgun-specific100e8b40. Затем ещё fresh P→100ea240(`pistol_melee`@101af184,0), RET8; только **после named** fresh W vptr virtual198(20,1,0), RET0c. После animation fresh G.time+1.0f/ADDSS последовательно W1d8,W1d0,W1cc. W1d4 не записывается. На раннем return EAX остаётся начальным G; на completed — последним G. Scheduler callback может сменить owner: вызванный scheduler и записанный Think не обязаны относиться к одному P. Отсутствие local stamina store/guard не объявляет отсутствие эффектов внешнего WeaponMelee.

## 0x10065910 — CRevolver_SuicideStart

Запускает scripted sequence с отложенным SuicideShot, счётчиком нажатий, ScreenShake/Fade, hint и одним из трёх panic samples.

`[10065910,10065a89)`,377 байт. ECX=W, no args, plain RET; EBP/ESI сохранены. Сначала W.virtual8(4.0f), RET4. После него fresh vptr, **W78=10065b80 после scheduler**, animation21,1,0, RET0c. Затем W148=0 до engine RandomLong102230b0(10,15); full EAX→W144 без clamp. Engine base10222f48 и slot90/off168 закреплены GiveFnptrs bytes; оба RNG calls cdecl.

Два RNG argument slots остаются и перезаписываются duration2.0/radius1000.0. Добавить amplitude12.0,frequency100.0 и pointer fresh P.V.origin8; ScreenShake10119de0 получает пять DWORD `(origin,12,100,2,1000)`, cleanup14h покрывает переиспользованные slots. Потом local color float(255,0,0), fresh P, Fade10119c00 `(P,&color,2.0,0.0,125,0)`, cleanup18h. После Fade fresh P читается ещё до cleanup, его V.fuser3=10.0. Затем fresh G/S и fresh P→hint100f3d90(`suicide`@101aeab4−S modulo32,0), RET8.

Второй RandomLong(0,2), cleanup8. Нативные SUB0/SUB1/SUB1 выбирают panic1@101aeabc, panic2@101aeae4, panic3@101aeb0c; вне0..2 возвращается residual `(result−2) mod32`, пропуская только sound. Sound helper **100fc9f0** получает seven cdecl DWORD `(fresh P.V.edict,channel2,path,1.0,0.8f,flags0,pitch100)`, cleanup1ch; full EAX emitter остаётся наружу. Для third branch flags0 берётся из ставшего нулём EAX. Все текущие pointer reads сохраняются через эффекты; нет собственного store W140, health, clip, либо собственных attack deadlines. Результаты helpers не образуют aggregate success.

## 0x10065a90 — CRevolver_SuicideStop

Снимает scripted состояние, отправляет Fade, условно очищает fuser3 и возвращает оружие анимацией1 с задержками игрока и оружия.

`[10065a90,10065b79)`,233 байта. ECX=W, no args, plain RET; EBP/ESI восстановлены. Recipient P сохранён как аргумент **до** трёх stores W78=0,W148=0,W140=0. Fade10119c00 `(saved P,&local float128/128/128,0.5,0,255,0)`, cleanup18h. После Fade заново P/V; UCOMISS(fuser3,10),LAHF,TEST AH44,JP очищает V260 только при ordered exact10. NaN и другие значения сохраняются.

Fresh vptr animation(1,1,0), RET0c. После callback fresh G.time ADDSS1→fresh P308. Отдельно снова fresh G.time ADDSS1→W1d8,W1d0,W1cc. EAX=последний G. Нет очистки scheduler nextthink самим wrapper, W1d4 не пишется; повторного сброса полей, изменённых Fade/animation callbacks, нет. Owner у Fade, fuser3 и P308 может различаться.

## 0x10065b80 — CRevolver_SuicideShot

При любом ненулевом clip вызывает смерть игрока и SendPlaySFX; при пустом clip проигрывает empty callback, обновляет empty-click deadline и хвостовым переходом вызывает Stop.

`[10065b80,10065c0a)`,138 байт. ECX=W, no stack args. Ненулевой полный W1e4 допускает также отрицательные values. Current P.V.health164=0; затем fresh P.virtual6c(P.V,1), два DWORD/RET8. Concrete Player slot6c→100e59f0, ранее REVIEW Killed. После него **fresh** P сохранить для источника: PUSH sendAll1, PUSH P, SUB ESP0c под XYZ, PUSH ESP и Player.virtual104. Этот virtual имеет только **один hidden output pointer/RET4**; пять следующих DWORD — staged args будущего SendPlaySFX, не аргументы virtual104. Actual Player slot104→1000d5a0 (origin+view_ofs), full support bytes pinned, без нового credit.

Затем PUSH byte1,operation0,path `weapons_new/revolver/revolver_fire.wav`@101adeac, cdecl10116a40 принимает **восемь DWORD** `(path,0,1,X,Y,Z,saved P,1)`, cleanup20h. Source P остаётся тем, что сохранён до position callback; возвращённый EAX getter не используется. Clip не уменьшается и не обнуляется здесь. Full EAX SFX helper проходит наружу через POP ESI/RET.

Clip==0: W.virtual190() (native inherited1011e4a0), после callback fresh G.time повысить до double и добавить0.25@101a1e18, округлить float32→W1b0. ECX=W и fresh vptr EAX загружаются **до** store deadline; POP ESI, затем настоящий **JMP[vptr+17c]**, собственный return address не добавляется. Actual CRevolver17c→10065a90; fixtures проходят из этого tail непосредственно в decoded Stop, а не подменяют его. Final return/EAX относится к Stop. Нет проверок результата empty callback, owner validity или alive.

## Воспроизводимость и границы

`author_capture_c.py` заново проверяет исходный PE SHA, собственное отображение секций, все bytes/objdump инструкции/continuations, canonical C SHA. JSON содержит семь полных диапазонов, все373 exact instruction checkpoints, raw jump table, literals/constants, actual slots и descriptors, привязки старых REVIEW/helper sources. Базовые WeaponMelee/animation/scheduler/death/effects и persistence не считаются новыми primary.

`fixtures_c.py`: **623 cases / 18979 steps /373 из373 инструкций**, все seven bodies. Исполняются decoded инструкции с неизменённым historical VM и локальным ограниченным расширением. Полные проверки ограничений/mocks — в `fixtures_c.md`. Это не runtime/visual проверка, не перенос в игру и не заявление о готовом компилируемом оригинальном исходнике.
