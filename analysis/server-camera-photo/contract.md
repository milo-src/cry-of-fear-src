# CCamera: снимок, сообщения и две ветви воздействия

Статический разбор четырёх новых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json) сохраняет 20 C/20 ASM, четыре RTTI/vtables, 11 native descriptors, два PE exports, literals и engine slots. [capture.py](capture.py) воспроизводит данные; [verify.py](verify.py) независимо проверяет PE mapping и bytes. Первичные тела прочитаны автором целиком. Runtime, отдельный аналитик и восстановленное оружие не заявлены.

## Layout, связи и поправка навигации

Адреса/смещения hex. W=CCamera private, WV=[W+4], P=[W+160] player private, PV=[P+4], G=[10223188], S=[G+98h]. Allocation1f8h; vtable101ab67c, RTTI CCamera → CBasePlayerWeapon → CBasePlayerItem → CBaseAnimating → CBaseDelay → CBaseEntity, mdisp=0. PrimaryAttack+1a4=10027280; animation+198=1011f5d0. Поля native ITEM/WEAPON: W+128 m_iSprintState INTEGER10, W+160 m_pPlayer CLASSPTR3; W+1cc m_flNextPrimaryAttack, W+1d0 m_flNextSecondaryAttack, W+1d8 m_flTimeWeaponIdle — TIME15. Название m_iSprintState не заменяет фактические numeric state gates камеры.

Player vtable101a4da8: +228=100e01e0 выдаёт origin+view_ofs через hidden output vector и возвращает его pointer (RET4); +154=100880a0 FInViewCone; +114=100882c0 FVisible; +78=10013ef0 возвращает this. GenericMonster101ce36c также имеет +78=10013ef0 и +64=1008bc50 TakeDamage. Это concrete bindings, не гарантия одинаковых overrides всех классов.

**Уточнение [scene brushes](../server-scene-brushes/contract.md): camera_spot и camera_spot_trigger — разные exports, но оба JMP в одну factory1000faa0 и используют CCameraSpot101a41ec.** Их нельзя считать разными реализациями класса. При этом native factory не переписывает classname: literal-сравнение photo path требует именно camera_spot_trigger, так что равенство factories не доказывает одинаковой реакции на снимок для двух имён. Именование alias уточнено только после проверки второго export; исторический hash-pinned пакет не переписан.

Полный Deploy/Precache/Spawn/Idle/ItemPostFrame камеры ещё требует отдельных REVIEW. Client TakePhoto уже связан с pending capture в [camera capture](../graphics/camera-capture-contract.md). Timer/animation ABI — [weapon actions](../server-glock-actions/contract.md), engine payload encoding — [wire contract](../graphics/engine-wire-contract.md), generic freeze — [monster damage](../server-monster-damage/contract.md).

## 0x100279b0 — weapon_camera_ExportThunk

PE export weapon_camera ordinal815 передаёт выполнение через пятибайтовый JMP factory10026b90.

E9 сохраняет входной pev на stack; самостоятельного Spawn, animation или allocation в thunk нет. Ghidra export C разворачивает factory, но native тела нельзя исполнять дважды при восстановлении. Factory vptr подтверждает CCamera и связь PrimaryAttack10027280, а не только имя ресурса.

## 0x10026b90 — CCamera_Factory

Возвращает существующий private pointer либо выделяет1f8h bytes, устанавливает vtable101ab67c и pev.

92 native bytes, cdecl-like stack pev, plain RET, EAX=result. NULL pev → CreateEntity10222f9c; success edict+80h становится pev. Затем pev+20c → edict, existing edict+7c возвращается без проверки класса и без записи+4. Иначе PvAllocEntPrivateData10223044(edict,1f8h), success пишет только vptr/pev. Инициализация остальных полей не доказана этим телом. NULL CreateEntity оставляет последующее разыменование NULL+20c, NULL allocation ведёт к XOR EAX,EAX и записи [EAX+4]=pev. Ghidra iRam00000004 не является штатным global. Spawn/Precache не вызываются factory напрямую.

## 0x10027280 — CCamera_PrimaryAttack_PhotoAndFreeze

При разрешённых deadline/state проигрывает два звука, отправляет mydlight и TakePhoto, запускает animation3 и обновляет таймеры; затем по spawnflag1 выбирает луч512 с radius64 у попадания либо поиск radius1024 вокруг глаз с дополнительными cone/visibility gates.

Thiscall без stack args, native1239 bytes, plain RET; normalised success result не обещается. Первое условие COMISS W.nextPrimary,now / JA возвращает только при ordered deadline>now. Equality и unordered NaN проходят при masked FP exceptions; Ghidra C с <= не полностью отражает unordered путь. Второй gate требует DWORD W+128==0. Ненулевой state возвращает без эффектов. Внутри нет отдельной проверки ownerNULL, clip/ammo, secondary deadline, reload/idle или alive. Проверки внешнего weapon dispatcher не приписываются этому методу.

Общий пролог после gates строго упорядочен. Сначала100fc9f0(P.edict,channel1,"weapons/camera/take_photo.wav",volume1,attenuation0.8,flags0,pitch100); затем тот же wrapper с channel0 и "weapons/camera/flash_charge.wav". P/PV перечитываются, результат звуков не проверяется. Затем MessageBegin(MSG_PAS=5,id=[1022655c],origin=&P.origin,recipient=NULL), COORD X/Y/Z с отдельными свежими чтениями P, BYTE40, BYTE1, BYTE30, MessageEnd. Native registration100e5fc0 связывает1022655c с RegUserMsg("mydlight",-1); это variable message. Три COORD и три BYTE дают9 payload bytes по уже установленному wire ABI; роль трёх byte как клиентских параметров не угадывается здесь.

Следом MessageBegin(MSG_ONE=1,id=[10226694],origin=NULL,recipient=P.edict), MessageEnd без payload. Registration связывает ID с RegUserMsg("TakePhoto",0). Клиентский обработчик выставляет pending boolean; это не немедленный screenshot/file save. Несколько сообщений до потребления могут схлопнуться в один pending capture согласно существующему client контракту. Оба сообщения отправляются до hit/visibility проверки, даже когда снимок ничего не затронет.

Далее W.virtual198(3,1,0), concrete animation sender1011f5d0. Duration вычисляется дважды: заранее PUSH текущего P.pev.weaponanim+21c, затем GetModelPtr(W.edict), caller снимает только один DWORD и PUSH model даёт helper1000f390(model,savedSequence) два аргумента. GetModelPtr не получает weaponanim как второй аргумент. Первый ST0 duration + свежее float now через x87 FADD, FSTP32 в local; один результат записывается сначала W+1d0, затем W+1cc. Второй самостоятельный model/sequence/duration lookup и fresh now сохраняется в W+1d8. Это model-dependent интервалы, не фиксированные cooldown; callback может изменить owner/sequence. Helper при NULL model, sequence>=count или frames<=1 даёт0, иначе float32((frames-1)/fps); отрицательный sequence/fps0 не отсекаются caller. Ammo не расходуется данным телом.

Затем читается WV.spawnflags+1a4 bit1. **Bit снят: обычная ветвь.** MakeVectors10119320(&P.v_angle+74) обновляет G.forward+28/+2c/+30. EndXYZ = float32(float32(P.origin+P.view_ofs)+float32(forward*512)); constant512 по101ab92c. StartXYZ заново собирается из свежего P.pev origin/view_ofs. TraceLine1011a800(start,end,0,ignored=P.edict,&trace) передаёт ignore-monsters0; здесь trace не исключает монстров. TraceResult начинается EBP-54h: endpos по+14h (EBP-40h), pHit по+30h (EBP-24h). Требуется только pHit!=NULL; отдельного fraction<1, plane или classname hit guard нет.

При hit enumerate101186b0(NULL,&trace.endpos,64), затем previous=candidate с тем же центром/radius. Helper вызывает engine FindEntityInSphere, затем проверяет возвращённый edict и его offset; private=NULL завершает цикл, caller не пропускает такой результат самостоятельно. Для каждого candidate сравнивает S+classname с camera_spot_trigger case-sensitive. Совпадение:10101ff0(S+candidate.target,P,P,USE_TOGGLE3,float0). Ни candidate.Use/Touch, ни его alive, ни дополнительная видимость здесь не проверяются; после цели всё равно переход к следующему candidate. Target helper может менять мир; lifetime/snapshot защиты caller не добавляет.

Если classname не совпал, требуется candidate.virtual+d0()==0, затем Q=candidate.virtual+78()!=NULL и Q.pev.classname string_t!=0. Вызывает1013f5f0(S+Q.classname,"monster_"); при nonNULL вызывает **Q.virtual64(P.pev,P.pev,float0,10000000h)**. String helper захвачен как support: его полный SIMD/backend разбор ещё pending; сохранять точный call и pointer-result gate, не заменять непроверенным equality/startswith. Ordinary branch не вызывает FInViewCone/FVisible для каждого найденного соседа: geometry уже ограничена исходным ray hit и radius64.

**Bit установлен: расширенная ветвь.** До каждого поиска P.virtual228(&localEye) возвращает pointer. PUSH float1024 сделан до virtual call, но остаётся на stack: concrete100e01e0 принимает только hidden out pointer и RET4. Следующие PUSH returnedPointer/PUSH previous образуют101186b0(previous,eyePointer,1024). Это sphere вокруг глаз P.origin+view_ofs, а не вокруг точки на1024 впереди. Центр перечитывается для каждой итерации. Этот путь не делает camera_spot_trigger target dispatch и не использует trace-ray512.

Каждый candidate проходит последовательно: virtual+d0()==0; P.virtual154(candidate)!=0; P.virtual114(candidate)!=0; Q=candidate.virtual78()!=NULL; Q.pev.classname!=0;1013f5f0(S+Q.classname,"monster_")!=NULL. Concrete player154 — горизонтальный FInViewCone по pev.angles и field-of-view порогу;114 — FVisible с его правилами трассировки/воды/сетевого режима. Их нельзя свести к одному distance test. После gates вызов идёт **candidate.virtual64(P.pev,P.pev,float0,10000000h)**, а не Q.virtual64. Для captured generic Q=this, но различие receiver при другом override необходимо сохранить. Все callbacks возвращают обычным образом → следующая sphere итерация; результат TakeDamage игнорируется.

Для concrete GenericMonster virtual64=1008bc50 bit10000000 включает существующую freeze-ветку, обычно без уменьшения HP: её guards учитывают alive, frozen, takedamage2, health>0, boss, cine и flags. Снимок не пишет frozen напрямую и не гарантирует freeze любого объекта с подходящим classname. Другие derived TakeDamage могут отличаться. Unfreeze lifecycle остаётся внешней задачей. На всех путях после общих эффектов отсутствует возврат потраченных deadlines/сообщений при miss, failed cone, blocked visibility, failed string lookup или отвергнутом freeze.

## 0x100279a0 — camera_spot_ExportAliasToCameraSpotTriggerFactory

PE export camera_spot ordinal405 выполняет JMP1000faa0 — тот же factory entry, что camera_spot_trigger100124c0.

Пятибайтовый E9, без собственного classname rewrite/Spawn. Allocation180h, CCameraSpot vtable101a41ec и inherited lifecycle уже установлены в scene-brushes и не переучитываются. Этот новый alias закрывает прежнюю неоднозначность похожих имён: разные export addresses не означают разные classes. Однако PrimaryAttack обычного режима сравнивает именно literal camera_spot_trigger; сохраняемый входной classname важен для поведения. Нельзя автоматически заменять оба имени одним при восстановлении карт/регистрации.
