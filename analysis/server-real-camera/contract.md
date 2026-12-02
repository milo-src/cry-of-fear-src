# CRealCamera / CViewPoint and player item-frame bridge — PASS174

Static analysis of the original server DLL, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native bodies read for fourteen primary entries. Supporting functions, raw RTTI/vtables, native save descriptors and four PE exports are retained in `evidence.json`; `capture.py` reads bytes without executing the target. No runtime parity, visual verification or second analyst peer claimed.

Notation: E = entity private object, V = [E+4] entvars, P = player, W = active item, G = [10223188]. Offsets and addresses are hexadecimal. Names derived from descriptors/exports are distinguished from proposed functional names. C files remain decompiler output, not original compilable sources.

## Shared connections and remaining boundaries

The RealCamera vtable 101b4888 has 72 slots through +11c; RTTI chain is CRealCamera → CBaseAnimating → CBaseDelay → CBaseEntity. ViewPoint table 101b49ac has 71 slots through +118, RTTI CViewPoint → CBaseEntity. RealCamera slots Spawn+2c=1005c910, Precache+30=1005c860, KeyValue+34=101023c0, Save+38=1000eaa0, Restore+3c=1000ea60, Think+e0=1005ca80, Use+e8=1000e2e0, animation-event slot+11c=1005c850. ViewPoint Spawn=1005c9a0, Precache=1005c880, KeyValue=1000dba0, Save=10018000, Restore=10017f30, Think=1000e2a0, Use=1000e2e0. The inert +11c method is not KeyValue.

Generic Use1000e2e0 reads E+80; if nonNULL forwards all four original arguments with unchanged ECX and RET10h. Spawn installs CameraUse there. Native BASE descriptor names +80 m_pfnUse. Native PLAYER descriptors name +2510 m_pCamera, +24dc m_pTank (EHANDLE), +230c m_pSpecTank, +252c m_pActiveItem; MONSTER +308 m_flNextAttack, ITEM +160 m_pPlayer. ENTVARS +258/+25c/+260 are fuser1/2/3. ANIMATING table10211178 has exactly five fields: ec frame rate, f0 ground speed, f4 last event check, f8 finished, fc loops. The following bytes belong to other data, not a sixth descriptor.

Activation sets the camera pointer and selects a sequence. Player100e4f80 consumes the pointer before item gates, calling the real camera's virtual Think. Think exports bone2 origin through fuser1–3. These bodies do not call SetView or copy the bone position to player origin/view angles. Further client/network consumers, pointer clearing on camera removal, animation frame advancement and actual viewpoint switching remain separate questions. Merely seeing a `view_point` precache does not prove a persistent viewpoint instance exists. The reviewed producer/consumer chain does not establish a complete camera feature.

Next useful entries: player PostThink caller100ead70, lifecycle writes to P+2510, fuser network/client readers; keep separate from the already reviewed local bodies. Player virtual25c resolves to100e2a60 (ImpulseCommands, previously analysed in `analysis/server-spraycan/contract.md`); item virtual158 remains dynamic and can differ by item class. No runtime test performed.

## 0x1005c770 — CRealCamera_Factory_Alloc100

Фабрика CRealCamera: cdecl(V), возвращает private pointer в EAX. При V==NULL вызывает CreateEntity; успешный edict переводит в entvars+80. Если V.containingedict+20c существует и edict.private+7c ненулевой, возвращает этот private без проверки класса. Иначе PvAllocEntPrivateData(edict,100h), записывает vptr101b4888 и E+4=V.

Native ветви исправляют ошибочное объединение Ghidra: существующий private возвращается без записи по адресу4. При отказе CreateEntity V остаётсяNULL и далее читается [V+20c]. При отказе allocation выполняется XOR EAX,EAX; MOV[EAX+4],ESI — реально присутствующий путь записи поNULL+4, а не обработанный возвратNULL. Не заменять на безопасную фабрику при описании оригинала. Инициализация остальных полей здесь не выполняется; свойства памяти alloc зависят от движка.

RTTI подтверждает CBaseAnimating/CBaseDelay/CBaseEntity, native table устанавливает Spawn/Precache/Think/Use и inherited Save/Restore. Отдельный export real_camera1005cb20 является прямым tail jump сюда. Фабрика не вызывает Spawn, не привязывает игрока и не переключает обзор.

## 0x1005c7d0 — CViewPoint_Factory_AllocDC

Фабрика CViewPoint: cdecl(V), возвращает существующий private либо выделяет DCh байт, пишет vptr101b49ac и E+4=V. При VNULL создаёт edict и берёт entvars по+80; существующий edict.private+7c не проверяется на тип.

Те же native failure paths: неудачный CreateEntity оставляетNULL до чтения+20c; неудачный PvAllocEntPrivateData приводит к записи V поNULL+4. Успешный existing-private path не переписывает E+4. RTTI содержит только CViewPoint/CBaseEntity. Export view_point1005cb30 tail-jumps сюда; фабрика сама не вызывает Spawn/SetView/Use и не устанавливает ownership.

## 0x1005c830 — CRealCamera_CameraUse_NonNullActivatorGate

Экспортированный thiscall CameraUse(E,activator,caller,useType,value), RET10h. Проверяет только первый stack argument: при activator!=NULL вызывает1005ca00 с тем же E, иначе возвращается. Остальные три аргумента не читаются.

Нет проверки IsPlayer, alive, USE_ON/OFF/TOGGLE, значения либо принадлежности activator. Activator не передаётся activation helper: тот отдельно ищет первого player. PE export ordinal46 и декорированное имя ?CameraUse@CRealCamera@@QAEXPAVCBaseEntity@@0W4USE_TYPE@@M@Z закрепляют ABI; Spawn пишет этот адрес в m_pfnUse, generic vtable+e8 dispatch передаёт исходные аргументы.

## 0x1005c850 — CRealCamera_HandleAnimEvent_NoOp

Пустой обработчик animation-event slot+11c: полное native тело — C2 04 00, RET4. Не читает this/event, не меняет поля и не устанавливает результат EAX. Название HandleAnimEvent сопоставлено по CBaseAnimating layout и одноаргументному SDK interface; native slot и cleanup подтверждены непосредственно.

Ghidra показывает void(void), скрывая снятие одного stack argument. Это не KeyValue: конкретный KeyValue находится в slot+34 и ведёт на101023c0. Присутствие event slot не доказывает, что анализируемые Think/Spawn вызывают DispatchAnimEvents; локального вызова нет.

## 0x1005c860 — CRealCamera_Precache_ModelAndViewPoint

Precache CRealCamera: сначала10116990("models/camera_player.mdl"), затем10119790("view_point"), cleanup двух DWORD и RET. Результаты helpers игнорируются. Native vtable slot+30 привязан к этой функции.

10116990 ранее разобран: wrapper загрузки/освобождения model-файла перед engine PrecacheModel; точный контракт в server-mp5-precache-reload. UTIL_PrecacheOther10119790 переводит classname pointer в string_t вычитанием свежего G.stringbase, вызывает CreateNamedEntity. При edictNULL либо EntOffsetOfPEntity(edict)==0 печатает AlertMessage(1,"NULL Ent in UTIL_PrecacheOther\n") и возвращается. Ненулевой edict с нулевым offset в этой error ветви не удаляется.

Успешная ветвь helper разрешает edict из [created+28c], приNULL пробует PEntityOfEntOffset(0); при ненулевом private вызывает virtual30 Precache. Затем RemoveEntity(original created edict), даже если private не найден. Spawn не вызывается. Поэтому эта операция не создаёт постоянную view_point для игрока и не вызывает SetView.

## 0x1005c880 — CViewPoint_Precache_TapeRecorderModel

Precache CViewPoint: cdecl model helper10116990("models/tape_recorder.mdl"), затем POP ECX для снятия аргумента и RET. Native slot+30; результат не используется. Модель принадлежит view_point, а camera_player.mdl — real_camera.

Здесь нет sound precache, Spawn, назначения camera pointer или настройки света/обзора. Поведение model wrapper и его границы описаны отдельно в server-mp5-precache-reload; наличие строки не является доказательством загруженной модели в runtime.

## 0x1005c890 — CRealCamera_SetSequenceByName_ResetUnlessSameLoop

Thiscall(E,label), RET4: LookupSequence1000e9b0→index; signed index<=−1 ведёт в error branch. При index>=0 сбрасывает V.frame+134 в0, если sequence+12c отличается ИЛИ E.m_fSequenceLoops+fc==0. Только same sequence с ненулевым loops сохраняет frame. Затем пишет sequence=index и всегда вызывает ResetSequenceInfo1000e9e0.

LookupSequence wrapper получает engine GetModelPtr и вызывает1000f530(model,label). Native lookup при NULL model возвращает0, поэтому camera setter принимает его как sequence0. Для ненулевой модели перебирает numseq+a4 записей strideB0, начало model+seqindex+a8, case-insensitive _stricmp label; первый match возвращает индекс, отсутствие match —−1. Не заменять NULLmodel case на failure.

ResetSequenceInfo вычисляет frame rate/ground speed через1000f290, получает loop flag через1000e8b0 и mask1, ставит V.animtime=now, V.framerate=1.0, E.finished=0, E.lastEventCheck=свежий now. Native пять ANIMATING descriptors закрепляют поля; подробный расчёт sequence metadata остаётся в server-animation-state.

Failure: AlertMessage(2,"%s has no sequence named:%f\n",G.stringbase+V.classname,raw label DWORD); после cleanup10h пишет V.sequence=0 и возвращается. Формат %f и единственный32-bit pointer вместо double — наблюдаемое несоответствие variadic ABI, не опечатка для исправления на%s. Runtime последствия не проверялись. Error branch не сбрасывает frame и не вызывает ResetSequenceInfo. Caller activation не проверяет успешность.

## 0x1005c910 — CRealCamera_Spawn_ModelBoundsIdleUse

Spawn: virtual30 Precache, engine SetModel(V.edict,"models/camera_player.mdl"), SetSize через1011a030 с mins(−16,−16,−36),maxs(16,16,36), затем V.solid=0. Вызывает setter1005c890(E,"idle") и после возврата пишет E.m_pfnUse+80=1005c830 CameraUse.

Все шесть координат bounds подтверждены DWORD float immediates, helper принимает V и передаёт V.containingedict+20c движку. После SetModel и SetSize перечитываются V. Общий ADD ESP14h снимает аргументы SetModel и SetSize; thiscall setter снимает свой аргумент отдельно. Не следует читать stack interleaving как дополнительные аргументы.

Нет локальных writes movetype/effects/nextthink либоP.camera, нет StudioFrameAdvance/SetView. Idle failure не отменяет установку Use callback. Класс не делает себя скрытым в этом body; дальнейшее поведение зависит от inherited/engine paths.

## 0x1005c9a0 — CViewPoint_Spawn_StaticRecorder

Spawn CViewPoint: virtual30 Precache; последовательно на свежих V пишет solid=0,movetype=0,effects=0,frame=0; затем SetModel(V.edict,"models/tape_recorder.mdl"). RET после cleanup8h.

Effects обнуляется целиком, не устанавливается EF_NODRAW. Не задаются bounds/origin/angles, player owner, Use/Think callback, nextthink или SetView. Нельзя считать view_point невидимой камерой только по имени; фактическая отрисовка зависит от внешнего состояния и движка, здесь задана recorder-модель.

## 0x1005ca00 — CRealCamera_Activate_SequenceAndFirstPlayerBinding

Thiscall activation: требует ненулевой V.targetname string_t+1d0, затем V.message string_t+1d8. При отсутствии первого вызывает10117f60(4,"Add a name to this entity or I'll knock you out",0,0,0,0); при отсутствии второго — тот же helper с "Error: Specify an animation!". Каждый error path возвращается после cleanup18h.

Проверяются offsets на ноль, не длина результирующей строки. При обоих ненулевых message+свежийG.stringbase передаётся sequence setter1005c890. Независимо от результата ищется10118460(NULL,"player"); найденному player пишет P.m_pCamera+2510=E. Helper первого player разобран в server-mp5-mode-persistence и raw body закреплён: classname lookup, engine iterator, nonNULL private. Activator/caller сюда не передаются.

Нет game-rules проверки, нет проверки живого игрока, удаления предыдущей camera, type-check player, замораживания, SetView или создания persistent view_point. Missing sequence всё равно допускает binding. При отсутствии player камера остаётся без новой привязки; rollback sequence не выполняется. Raw camera pointer lifetime/очистка вне этого тела.

## 0x1005ca80 — CRealCamera_Think_Bone2ToFuser123

Экспортированный virtual Think(E), RET: через1000e850 вызывает engine GetBonePosition(V.edict,2,&origin,&angles), затем сохраняет origin.x/y/z в V.fuser1+258,fuser2+25c,fuser3+260 с перечитыванием V перед каждой записью. Angles output не используется. Локальные vectors не обнуляются и результат engine callback не проверяется.

Ghidra теряет три аргумента wrapper и показывает использование неинициализированных locals; native LEA/PUSH ясно передают адреса origin[ebp−c] и angles[ebp−18]. При обычном заполнении callback это output buffers; поведение при незаполненных buffers отдельно, не доказанный runtime bug.

После записи перечитывает три fuser, превращает каждый float в double и вызывает AlertMessage(1,"X: %f - Y: %f - Z: %f\n",x,y,z), cleanup20h. Это корректные три8-byte variadic values, в отличие от sequence error branch. Export ordinal322 ?Think@CRealCamera@@UAEXXZ; RealCamera slot+e0 и consumer100e4f80 связывают функцию.

Нет локального SetView, SetOrigin, player viewangle writes, frame advancement, nextthink либо очистки camera. Частота вызовов определяется внешними callers; факт Think имени не означает собственный scheduler. Клиентское применение fuser и полный camera lifecycle остаются открытыми.

## 0x1005cb20 — real_camera_ExportTailFactory

PE export real_camera, ordinal736: полное тело — E9 4B FC FF FF, tail jump1005c770. Сохраняет cdecl входной V и фабричный EAX return; отдельной allocation или Spawn логики здесь нет.

Ghidra разворачивает factory и повторяет её сложное ошибочное pseudocode. Для восстановления важен отдельный export entry и точные5байт; не считать expanded pseudocode вторым выполнением factory. Предпосылки и failure paths описаны у1005c770.

## 0x1005cb30 — view_point_ExportTailFactory

PE export view_point, ordinal805: полное тело — E9 9B FC FF FF, tail jump1005c7d0. Сохраняет исходный stack argument V и возвращение factory в EAX; не содержит дополнительного Spawn/Precache/SetView.

Expanded C не является самостоятельной второй фабрикой. AllocationDCh, type RTTI и failure paths принадлежат1005c7d0; этот entry нужен для engine entity classname registration. Native export name/ordinal/RVA закреплены напрямую из PE.

## 0x100e4f80 — CBasePlayer_ItemPostFrame_CameraBeforeWeaponGates

Thiscall P, RET либо tail dispatch: сначала при P.m_pCamera+2510!=NULL вызывает camera.virtualE0 с ECX=camera. Затем проверяет tank EHANDLE+24dc через10017780, P.m_pSpecTank+230c и attack deadline+308. Camera Think выполняется до всех этих weapon gates.

EHANDLE helper10017ba0 возвращает stored edict только при ненулевом указателе и совпадении edict.serial+4 с handle.serial+4;10017780 нормализует в0/1 через NEG/SBB/NEG. Valid tank либо ненулевой specTank прекращают item frame. COMISS(nextAttack,now)/JA прекращает только ordered nextAttack>now; equality, less и unordered проходят при masked FP exceptions. Упрощённое <= из Ghidra не сохраняет NaN branch.

После gates вызывает P.virtual25c: конкретный CBasePlayer vptr101a4da8 даёт100e2a60 ImpulseCommands (server-spraycan). После callback заново читает activeItem+252c;NULL→return. Если W.m_pPlayer+160==NULL, ставитP, снова читает P.activeItem и проверяет новый W.owner. Второй activeItemNULL-check отсутствует; нельзя добавлять его в описание оригинала. Изначально ненулевой owner сохраняется, даже если не равенP.

При допустимом item берёт его свежий vptr, восстанавливает ESI и tail-jumps virtual158 (ItemPostFrame interface). Это не jump table: decompiler warning не означает неизвестные switch cases. Конкретный callee зависит от active item, не зафиксирован как один weapon. Camera pointer не EHANDLE-validated, не очищается и не проверяется на класс здесь. Upstream full PostThink100ead70 и player/camera lifetime исследуются отдельно; local body не равен всей обработке игрока.
