# CTriggerCamera: полный серверный цикл камеры и движение по пути

PASS232. Статический разбор оригинального hl.dll: семь новых адресов, четыре прежние карточки Spawn/KeyValue/Use/FollowTarget расширены без повторного подсчёта. Все одиннадцать полных native bodies сверены с сохранённым Ghidra C. Старые документы не изменены; новый контракт уточняет их неполные описания. Игра не запускалась, реализации и ресурсы не менялись.

`T` — объект камеры, `V=*(T+4)` — entvars; `P` — выбранный игрок, `Q` — текущий клиент при обходе; `S=gpGlobals.stringbase`, `now=gpGlobals.time`, `dt=gpGlobals.frametime`. Смещения hex. Подтверждённые engine API, PE exports/import, table и constants находятся в evidence.json. Вызовы могут менять исходные объекты: свежие чтения после callbacks не заменять единым snapshot.

# Функции

## 0x10107fb0 — CTriggerCamera_GetOrAllocate

Фабрика CTriggerCamera: cdecl(V*), EAX private object; native 92 байта. Размер allocation 0x154, vptr 0x101e4170. RTTI COL 0x10202170, type 0x1021fd90, `.?AVCTriggerCamera@@`.

При V==NULL вызывает engine CreateEntity; ненулевой edict даёт V=edict+0x80. При edict=V.edict ненулевом и edict.private(+7c)!=NULL возвращает существующий private без проверки класса. Иначе PvAllocEntPrivateData(edict,0x154); пишет только vptr и pev. Не выполняет Spawn, не обнуляет поля самостоятельно. Полный native совпадает с 100125e0 вне двух immediates.

Неудачный CreateEntity оставляет NULL V перед чтением V+20c; неудачный private allocation ведёт к записи по адресу4. Отдельный безопасный failure-return не приписывать оригиналу. Export 10115df0 — tail thunk, а не вторая реализация фабрики.

## 0x1010af30 — CTriggerCamera_FollowTarget

Обновляет камеру, отправляет запрос пропуска и при окончании сцены восстанавливает клиентское состояние. Полный body 1379 байт, thiscall без stack args. Первым проверяет serial-valid `m_hPlayer` (T+ec) через 10017780: если false, сразу выходит без очистки игроков, scheduling или вывода. Bool EHANDLE не гарантирует private!=NULL.

Если global rules 10222ee4 ненулевой и virtual20 возвращает0, читает GetAsyncKeyState(VK_RETURN=0x0d), проверяет старший бит AX. При нажатии и отсутствии spawnflags0x400 отправляет MSG_ONE выбранному hPlayer пустое сообщение SkipScene (ID-global1022665c). Это не прямой stop: код после отправки продолжается; debounce здесь отсутствует. API установлен через PE IAT101a119c, запуск/опрос клавиатуры инструментами не выполнялся.

Далее проверяет serial-valid hTarget (T+f4). При false идёт к завершению. При true сравнивает now и returnTime: native COMISS/JBE продолжает при now<=deadline И при unordered сравнении (masked invalid). Только ordered now>deadline требует ordered wait==666.0 для продолжения. Следовательно wait666 игнорирует срок возврата, но не потерю target; m_state и V.iuser1 в этом решении не читаются. Обычный Use-off записывает deadline=now и при wait666 сам по себе цикл не завершает.

Во время продолжения получает target.origin-camera.origin и вызывает 1011a8d0 для углов. При flag0x40 прямо пишет camera.pitch=-targetPitch и yaw=targetYaw, не обнуляя прежнюю angular velocity. Без flag0x40 один раз поправляет текущий yaw (>360: -360, <0: +360), затем отдельно pitch/yaw differences (<-180: +360, >180: -360) и записывает avelocity.x/y = float(float(delta*40)*fresh dt). Это не цикл modulo и не интерполяция углов. Roll не трогает, кроме ненулевого signed z_angle144→float32 в angles.z.

Без flag4 умножает все компоненты velocity на float32(0.8), вычисляет длину с float32 суммой квадратов→double sqrt→float32 и при ordered length<10 копирует shared vector10222f34..3c. Это изменяемый global, не доказанная вечная константа ноль. С flag4 демпфирования нет. Затем relative schedule slot8(0), Move1010e570, return. Изменение actual position/angles движком — отдельный этап.

Путь завершения: V.iuser1=0; если V.message(+1d8) ненулевой, FireTargets(S+message,T,T,3,0) ДО восстановления игроков. Затем цикл 1..fresh signed maxClients: для каждого ненулевого Q виртуальный bc определяет восстановление view/control. При nonzero bc: UTIL_SetView(Q.edict,Q.edict), clear Q+2348 EHANDLE, V.iuser1=0, Q.flags &= ~0x80 (FL_NOTARGET), Q.takedamage=2.0, EnableControl(Q,1). Это принудительные значения, не восстановление снимка прошлых flags/damage/view. При zero bc этот блок пропускается, но следующий блок HUD выполняется.

Для каждого ненулевого Q независимо от bc: flag0x10 и keepnohud130==0 снимают Q2500 bit8; flag0x20 и keepblackbars12c==0 пишут Q1eb4=0; V.iuser2!=0 снимает Q2500 bit0x10; flag0x100 отправляет HeadShield BYTE0,BYTE0,STRING"",BYTE0; затем Q2348 очищается ещё раз. KeepNoise134 этот body НЕ читает. Проверки, что Q2348 всё ещё принадлежит этой камере, нет: завершение старой камеры может затронуть другую сцену.

После клиентов вызывает CBaseDelay_UseTargets(T,T,3,0), учитывающий target/killtarget/delay; затем заново V и avelocity=(0,0,0), m_state124=0. Если skipmanager148 непустой: первый FindByTargetname, затем первый FindByClassname("player"), и direct receiver virtuale8(player,player,3,0). Этот skipmanager выполняется при любом данном завершении, не только при Return-key. Здесь не восстанавливает сохранённые OriginalPlayerAngles, не очищает hPlayer/hTarget, не отменяет callback T78 явной записью, не устанавливает новый Think; прежние callbacks или реэнтрантные outputs могут изменить дальнейшее состояние.

## 0x1010cbc0 — CTriggerCamera_KeyValue

Разбирает двенадцать собственных ключей камеры; native 716 байт, thiscall(KeyValueData*), RET4. Имена сравниваются точно, регистр не нормализуется. Успешная ветка пишет handled(+0c)=1; неизвестные ключи передаёт CBaseDelay_KeyValue101023c0.

wait→T104, acceleration→T11c, deceleration→T120 через atof1016f5ec, результат ST0 округляется прямо в float32. moveto→T100, m_iszViewEntity→T128, skipmanager→T148, m_sAttachedModel→T14c через engine AllocString10223054. m_iAttachment→T150, keepblackbars→T12c, keepnohud→T130, keepnoise→T134 через atoi1016b55e. Диапазон, знак и существование именованных entities здесь не проверяются.

zangle→T144 обрабатывается как atof, затем conversion helper1013df50 из ST0 в EAX, а не atoi: конечные представимые значения усекутся к нулю. Helper выбирает FISTTP либо программное извлечение integer по CPU global102328ec; float exception/overflow режим внешнего CRT остаётся отдельно. Запись signed int затем используется Spawn/Use/FollowTarget как ненулевой roll override. Нулевой zangle не означает принудительный roll0 во всех путях: Spawn/Follow его игнорируют, но старт из позиции игрока в Use пишет0 при zangle0.

## 0x1010e570 — CTriggerCamera_MoveAlongPath

Продвигает путь и обновляет скорость камеры; полный body715 байт, thiscall без args. При m_pentPath(Tfc)==NULL сразу возвращается без любого изменения velocity. Иначе `moveDistance = float(moveDistance - float(V.speed*dt))`.

Если новая distance ordered<=0 (COMISS zero,distance/JB пропускает положительные и NaN), обрабатывает текущую точку: ненулевое path.pev.message вызывает FireTargets(name,T,T,3,0). После callback перечитывает Tfc; если свежая точка имеет flag4, её message обнуляется. Затем вызывает текущую path.virtualdc, записывает результат в Tfc. Эти свежие чтения важны при реэнтрантной смене/удалении пути; дополнительной защиты NULL после FireTargets нет.

Если следующий path==NULL, копирует shared vector10222f34..3c в V.velocity, НО не возвращается: ниже всё равно меняет speed и смешивает velocity со старым movedir. На следующем вызове уже с NULL path — немедленный return. Следовательно фразу «в конце пути скорость окончательно обнуляется» этот body не подтверждает.

Если следующий path ненулевой, его speed обновляет targetSpeed114 при неравенстве нулю, включая unordered NaN; ordered +0/-0 сохраняют предыдущую targetSpeed. Вычисляет delta=path.origin-camera.origin, moveDistance=float32(sqrt(double(float32(float32(y*y+x*x)+z*z)))). Через 10017e70 нормализует delta и пишет V.movedir(+44..4c); helper при ordered нулевой длине даёт (0,0,1), не нулевой вектор. Свежий path.virtual98 возвращает задержку, округляемую в float32; stopTime10c=float(delay+fresh now). За вызов перескакивает максимум одну точку, не цикл по нескольким уже пройденным.

Далее при ordered stopTime>now применяет Approach(0,currentSpeed,float(dt*deceleration)), иначе, включая unordered deadline, Approach(targetSpeed,currentSpeed,float(dt*acceleration)). Результат через ST0 округляет в float32 и записывает V.speed. Для свежего dt берёт `fraction=float(dt+dt)` и `remain=float(1-fraction)`; по компонентам velocity = float(float(float(movedir*speed)*fraction)+float(oldVelocity*remain)). X умножает speed*movedir, Y/Z — movedir*speed; все шаги SSE float32. Fraction не clamp-ится: dt>0.5 даёт отрицательный коэффициент старой скорости. Нет SetOrigin, отдельного collision trace, списания remaining distance через фактическое смещение или накопления остатка между несколькими path corners.

## 0x1010e9e0 — CTriggerCamera_ObjectCapsWithParentSideEffect

Слот40: если T.parent(+14) ненулевой, вызывает parent.virtual40 и отбрасывает результат; затем EAX=0. Native15 байт, thiscall без args. Сохраняет побочные эффекты родительского вызова, не наследует его mask.

m_state124 через этот метод не читается. Отдельный слот5c остаётся базовым 1000d9e0, возвращающим0; его нельзя подменять m_state камеры при реконструкции интерфейса.

## 0x1010f6f0 — CTriggerCamera_RestoreState

Thiscall(reader*), RET4, native49 байт. Сначала CBaseDelay_Restore10102850; EAX0 немедленно возвращается. При успехе ReadFields10117010(readerECX,"CTriggerCamera",T,1021a3d0,22); возвращает reader EAX без пересчёта или нормализации.

Здесь нет Spawn/Use/SetView, рассылки HUD, сброса времени, повторного поиска именованных объектов или явного scheduling. Двадцать два native descriptors приведены ниже. Восстановление engine view для клиентов и работоспособность всей сцены после загрузки этим wrapper не доказаны; унаследованные поля/сохранение callback обрабатываются другими слоями. Частичный reader failure не откатывает уже восстановленное.

## 0x1010feb0 — CTriggerCamera_SaveState

Thiscall(writer*), RET4, native95 байт. После успешного CBaseDelay_Save10102ac0 пишет блок CTriggerCamera из22 descriptors1021a3d0; при нулевом результате базы немедленно возвращает0. Owner для WriteFields1011adc0 равен S+targetname при ненулевом ID, иначе S+classname; owner не является дополнительным полем.

Возвращает полный EAX writer, несмотря на Ghidra void. Сама table включает handles, class pointer пути, относительные TIME-поля, VECTOR исходных углов и keep-параметры, но не доказывает фактического применения сохранённых углов при завершении сцены. По serializer контракту обычный writer return1 не гарантирует отсутствие warning/overflow. Native table сверена отдельно от декомпиляции.

## 0x10110b80 — CTriggerCamera_Spawn

Инициализирует камеру: V.movetype=8 (NOCLIP), solid=0, renderamt=0, rendermode=2 (TransTexture); T.initialSpeed118 копирует V.speed. Native160 байт, thiscall без args. Это не MOVETYPE_NONE, вопреки возможному прочтению старого слова stationary.

При ordered acceleration11c==0 заменяет на500.0; аналогично deceleration120. +0/-0 заменяются, отрицательные, NaN и ненулевые значения сохраняются. Далее V.iuser1=0; если signed z_angle144!=0, конвертирует int→float32 и пишет V.angles.z. Нет сброса m_state124, hPlayer/hTarget, path, deadline или velocity, нет Precache/SetModel/Think assignment/SetOrigin. Их нулевые значения при свежем spawn требуют отдельного engine initialization, не следуют из этого метода.

## 0x10113b60 — CTriggerCamera_Use

Полный native2535 байт, thiscall(activator,caller,type,float value), RET10. Сначала ShouldToggle100183a0(type,m_state124); false означает выход даже при специальном value666. Caller отдельно не используется. При разрешённом вызове ordered value==666.0 выбирает специальную ветку восстановления; NaN value проходит обычный путь.

Специальный value666: V.iuser1=0 и state124=0, затем обход всех клиентов 1..fresh maxClients с восстановлением view/control/HUD в том же порядке и с теми же bc/keep-условиями, что в FollowTarget (см. его карточку). В отличие от завершения FollowTarget, здесь нет FireTargets(message), UseTargets(target/killtarget), skipmanager, обнуления avelocity или записи returnTime. Нет очистки собственных hPlayer/hTarget и T78, нет явной отмены запланированного Think. Поэтому это восстановление клиентского состояния, а не доказанная полная остановка камеры; последующий FollowTarget с валидными handles и wait666 может продолжить вычисления/scheduling без нового SetView.

Обычный путь пишет state=(oldState==0). Если старое состояние ненулевое, записывает returnTime=now и выходит: не возвращает view немедленно и не планирует дополнительный Think. При активации выбирает P=activator, если он ненулевой и virtuald0 nonzero; иначе engine PEntityOfEntIndex(1), а при NULL edict fallback PEntityOfEntOffset(0), затем raw edict.private. Этот fallback не использует player resolver/free check. Записывает EHANDLE hPlayer= P; при P!=NULL/d0 nonzero вызывает DisembarkWheelchair100f5d50(P). Позднее P разыменовывается без общей проверки на NULL, поэтому отсутствующий игрок не является безопасным no-op.

Далее returnTime=float(wait+now), V.speed=initialSpeed, targetSpeed=initialSpeed. Если P+252c ненулевой и BYTE(*(P252c)+178)!=0: sends IronSights(COORD0,0,0; BYTE0,1), CameraZoom(COORD350; BYTE0,0) выбранному P и пишет P.V+274=90.0. Это отдельный offset, не произвольно названный fov; точное назначение соседнего weapon/view owner остаётся отдельной связью.

Если flag2 установлен, hTarget копируется из двух DWORD hPlayer; иначе camera.virtualdc (vtable→100176f0, первый FindByTargetname V.target) назначается в hTarget. При invalid handle выводит сообщение через10119810(P,literal101e4300,5,0) и выходит БЕЗ rollback уже записанных state/deadline/hPlayer/speed и возможных сообщений. После успешного target: flag0x200 вызывает P.ShowVGuiMenu(0xa6); flag4 вызывает P.EnableControl(0) до общего клиентского цикла.

moveto100==0→path=NULL, иначе первый FindByTargetname(S+moveto). stopTime=now; при path!=NULL его speed обновляет targetSpeed, если не ordered-zero (NaN тоже копируется), затем добавляет float32(path.virtual98()) к stopTime. Flag1 перемещает камеру SetOrigin(T,P.origin+P.view_ofs), angles.x=-P.angles.x, angles.y=P.angles.y, angles.z=(z_angle!=0?float(z_angle):0), velocity=P.velocity. Без flag1 только velocity=(0,0,0), текущие origin/angles остаются.

Затем выбор видового объекта. При viewEntity128==0 всем ненулевым Q из resolver(1..fresh maxClients) назначает SetView(Q.edict,T.edict). При ненулевой строке ищет один внешний E по targetname; найденный E используется для SetView(Q.edict,E.edict), а если не найден — весь клиентский цикл пропускается. После этого общего хвоста камера всё равно получает model, iuser1=1 и FollowTarget; отсутствие внешнего E не является возвратом/ошибкой.

Оба варианта клиентского цикла без проверки fuser4/alive выполняют: SetView (его wrapper дополнительно сбрасывает ModelAttach и кэширует view index); Q2348 EHANDLE=T; V.iuser1=1; Q.flags|=0x80 (FL_NOTARGET, НЕ FL_FROZEN); Q.takedamage=0; при flag4 EnableControl(Q,0), который отдельно ставит FL_FROZEN0x1000. При flag0x10 Q2500|=8; при flag0x100 sends HeadShield BYTE1,BYTE1,STRING"",BYTE0; ещё раз Q2348=T; если BYTE Q2278!=0, StopMorphineDream(Q).

Только собственная камера (viewEntity==0) дополнительно выполняет: flag0x800 + Q5ac!=NULL + virtualbc nonzero → UTIL_Remove(Q5ac), Q5ac=NULL, clear EHANDLE Q388, AttachCam SHORT0,BYTE0, CameraZoom COORD50,BYTE0,BYTE0, Q.V+274=90.0. Далее flag0x20 ставит Q1eb4=1, а V.iuser2!=0 ставит Q2500 bit0x10. Во внешнем-view варианте этих трёх действий НЕТ; при завершении общая очистка флагов/полос всё равно возможна. Не объединять обе ветки в единую универсальную процедуру с одинаковыми эффектами.

После циклов: при AttachedModel14c!=0 находит первый entity M, разрешает hPlayer и проверяет его virtuald0 без NULL guard. Если nonzero, выбранному hPlayer посылает ModelAttach: LONG IndexOfEdict(M.edict), BYTE attachment150 (low8 в wire). Это LONG, не SHORT, в отличие от reset внутри UTIL_SetView. Затем SetModel(T.edict,S+P.V.model), V.iuser1=1; T78=FollowTarget1010af30; relative slot8(0); копирует hPlayer.V.v_angle(+74..7c) в OriginalPlayerAngles138..140; moveDistance110=0; вызывает Move. В Use нет предварительного завершения камеры, ранее записанной в Q2348. Attachment получают только выбранный hPlayer, в то время как view переключается всем клиентам.

## 0x10115df0 — trigger_camera_ExportFactoryThunk

PE export trigger_camera, ordinal764, ровно5 байт E9→10107fb0. Сохраняет ABI фабрики и EAX; самостоятельного Spawn/инициализации здесь нет.

Отдельный экспорт FollowTarget имеет ordinal134 и вход1010af30; он назначается через T78 и вызывается базовым vtable Think-wrapper1000e2a0, а не является прямым vtable e0 override. Слотe8 указывает непосредственно Use10113b60.

## 0x101174a0 — UTIL_ApproachFloatStep

Cdecl(float target,float current,float step), plain RET; 83 байта, float32 результат через FLD в ST0. Считает float32 delta=target-current. Если ordered delta>step, возвращает float32(current+step); иначе если ordered -step>delta, возвращает float32(current-step); иначе возвращает target.

Step не abs-ится и не clamp-ится. При отрицательном шаге возможен уход от цели; равенство границе попадает в дальнейшие ветки и при обычном step>=0 даёт target. Если любое участвующее сравнение unordered, соответствующая ветка не выбирается; при NaN delta или NaN step обе ветки пропускаются и возвращается исходный target, который сам может быть NaN. Negation step — XOR sign-mask101a13e0. Применение шага в камере использует dt*acceleration/deceleration, поэтому точный смысл и знак этих полей сохранять.

# Сохраняемая структура

Table1021a3d0:22 descriptors по16 байт; все count1,flags0. Native имена ниже, не догадки по смещению. Types: FLOAT0, STRING1, CLASSPTR3, EHANDLE4, VECTOR7, INTEGER10, TIME15.

| Offset T | Native имя | Type |
| --- | --- | --- |
| ec / f4 | m_hPlayer / m_hTarget | EHANDLE4 / EHANDLE4 |
| fc | m_pentPath | CLASSPTR3 |
| 100 | m_sPath | STRING1 |
| 104 | m_flWait | FLOAT0 |
| 108 / 10c | m_flReturnTime / m_flStopTime | TIME15 / TIME15 |
| 110 / 114 / 118 | m_moveDistance / m_targetSpeed / m_initialSpeed | FLOAT0 |
| 11c / 120 | m_acceleration / m_deceleration | FLOAT0 |
| 124 | m_state | INTEGER10 |
| 128 | m_iszViewEntity | STRING1 |
| 144 | z_angle | INTEGER10 |
| 148 | m_sSkipManager | STRING1 |
| 138 | m_vOriginalPlayerAngles | VECTOR7 |
| 14c / 150 | m_sAttachedModel / m_iAttachment | STRING1 / INTEGER10 |
| 12c / 130 / 134 | m_iKeepBlackBars / m_iKeepNoHUD / m_iKeepNoise | INTEGER10 |

Значения original angles сохраняются, но исследованные завершения не применяют их обратно. KeepNoise сохраняется и принимается из KeyValue, однако в Use/Follow/Move не читается. Это отдельные границы: наличие поля не означает реализованное поведение.

# Сообщения и маски

Имена шести сообщений проверены через native RegUserMsg(10223074) и запись результата в global. Globals не являются постоянными network IDs. MessageBegin здесь MSG_ONE=1, null origin, current client edict. Нет проверки MessageID перед отправкой.

| Global | Имя | Регистрация | Сценарий |
| --- | --- | --- | --- |
| 102265f4 | HeadShield | variable -1 | on: BYTE1,1,STRING"",BYTE0; off: BYTE0,0,STRING"",BYTE0 |
| 102265cc | CameraZoom | variable -1 | COORD350 или50; BYTE0,0 |
| 10226618 | ModelAttach | variable -1 | camera Use: LONG index,BYTE attachment |
| 1022664c | AttachCam | variable -1 | camera reset: SHORT0,BYTE0 |
| 1022665c | SkipScene | fixed0 | пустой payload |
| 10226668 | IronSights | variable -1 | COORD0,0,0,BYTE0,1 |

Native payload записан как есть. В частности, короткий AttachCam reset и LONG в ModelAttach нельзя «исправлять» по ожидаемому клиентскому формату в описании оригинала. Клиентский разбор и последствия несоответствий — отдельный аудит (см. analysis/client-camera-attach).

| Spawnflag mask | Проверенное действие |
| --- | --- |
| 0x1 | start camera at player eye, copy velocity/orientation |
| 0x2 | target is selected player |
| 0x4 | EnableControl(false); пропуск Follow velocity damping |
| 0x10 | hide HUD bit8 |
| 0x20 | Q1eb4=1 только own-view branch |
| 0x40 | direct pitch/yaw вместо avelocity feedback |
| 0x100 | HeadShield wire |
| 0x200 | selected player VGUI menu166 |
| 0x400 | подавляет Return-key SkipScene message |
| 0x800 | reset Q5ac/Q388 только own-view branch и bc gate |

Роли 0x8/0x80 и прочих непроверенных masks не придумываются. Маска0x80 в player.flags — FL_NOTARGET; freeze имеет отдельный бит0x1000 внутри EnableControl.

# Три камеры c_cof_cabin

BSP и entity lump привязаны к SHA-256, девять snippets независимо распарсены. Все три камеры имеют wait666, acceleration500,deceleration500; moveto, m_iszViewEntity, m_sAttachedModel, zangle и skipmanager в их фрагментах отсутствуют. Нулевые engine defaults оговариваются отдельно.

| Camera / index | Origin | Target / index | Flags | Источник события |
| --- | --- | --- | --- | --- |
| statskamera1 /256 | -1042 -2089 -43 | statsfokus1 /255: -367 -1972 -32 |1108=0x454| multiend1[318] +34 |
| win_camera /327 |431 -141 128| win_target /328:244 -74 144|1140=0x474|multiend1[318] +0|
| win_camera2 /336 |-55 753 -71|win_target2 /337:169 299 74|1140=0x474|multiend1[315] +18|

Targets — уникальные info_target. Flags0x454=4+0x10+0x40+0x400;0x474 добавляет0x20. Это запрет управления, HUD, прямое наведение, отключённый Return-skip; две win камеры дополнительно включают полосы. Speed1 задан у обеих win, у stats speed не задан. При обычных нулевых defaults нет пути и flag1: velocity стартует0, Move сразу возвращается, камера остаётся в authored origin, хотя movetypeNOCLIP допускает engine movement при другой velocity.

Оба manager315/318 имеют одно имя multiend1, их события отсчитываются от каждого фактического запуска. В обычном режиме manager передаёт TOGGLE3/value0; он не использует специальный value666. Каждая активация переключает view всем текущим клиентам; Use не останавливает предыдущие камеры. wait666 исключает автоматическое завершение по длительности, поэтому из этих snippets нельзя выводить «камера сама вернётся через666 секунд». Полная судьба старых cameras/handles после следующих событий, удаления entities и смены карты требует остальных связей.

# Оставшиеся проверки

- Клиентские handlers HeadShield/ModelAttach/AttachCam/SkipScene и конечная визуальная совместимость конкретных payloads.
- Внешние правила virtual20, player virtualbc/d0 и реальные derived classes; здесь описан точный gate без неподтверждённой универсальной семантики.
- Entity callbacks, key defaults, FP exceptions, engine scheduling и SetView во время restore; повторный вход из FireTargets/UseTargets может менять объект.
- Конкретные path corner virtual98/dc и остальные camera callers, включая value666, удаление и смену карты.
- Связь поля Q5ac/Q388 и P252c с точными игровыми типами; данные сохраняются по native offsets без новых догадок о классе.
- Ресурсы, звуковые receivers и env_customize финальной сцены продолжают отдельную очередь; полнота всей игры не заявляется.
