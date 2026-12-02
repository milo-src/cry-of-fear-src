# CCoFStrangle: постановочная сцена удушения

Восемь полных сохранённых C и native тел оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; девятый C/ASM — только регистрация HealthCap. Native RTTI, virtual slots, save descriptors, constants/strings и исходная `models/cutscene/strangle_simon.mdl` прочитаны без запуска игры. Это статический контракт, не восстановленная исполняемая реализация и не runtime parity.

T — CCoFStrangle, V=[T+4], P — выбранный player, C=[P+5ac], G=[10223188]. Смещения hex; durations и damage decimal. RTTI table101baec8, COL101fbf74, type1021db18 `.?AVCCoFStrangle@@`. Slots:4→10017110,8→1000e1f0,2c Spawn,30 Precache,34 shared1000dba0,38 Save,3c Restore,e8 Use. Native save table10212df8: `m_pPlayer`+dc type3 class pointer; `m_pBossEnt`+e0 type4 EHANDLE; оба count1/flags0. Не объединять raw player pointer с serial-checked boss handle.

## 0x100766f0 — CCoFStrangle_Factory

Фабрика CCoFStrangle, cdecl(pev), plain RET; выделяет0xe8 bytes private data и записывает только vtable101baec8 и pev+4. При существующем edict.private(+7c) сразу возвращает его EAX без проверки класса, повторного Spawn или очистки полей. Конструктора и явного zero-fill в этом теле нет.

При pevNULL вызывает engine CreateEntity[10222f9c], при успехе pev=edict+80. При CreateEntityNULL далее разыменовывает null pev+20c; безопасного failure return здесь нет. При отсутствии private вызывает AllocEntPrivateData[10223044](edict,0xe8); allocatorNULL ведёт к записи pev по адресу4 после XOR EAX,EAX. Ghidra `iRam00000004` не является отдельным игровым global. Успешный новый объект возвращается в EAX. Не исправлять эти ветви молча при описании оригинала.

## 0x10076750 — CCoFStrangle_Precache

Последовательно вызывает model wrapper10116990 для `models/cutscene/strangle_simon.mdl`, затем sound wrapper10116a30 для `cutscene/stranglesounds.wav` и `cutscene/strangle_strangle1.wav`..`4.wav`. Шесть cdecl arguments остаются на stack до общего ADD ESP,18h; plain RET. ECX/объект не читаются, результаты не проверяются и не сохраняются.

Это только регистрация ресурсов через существующие wrappers, не старт звука или анимации. Пять WAV не заменяются одной случайной группой: общий фон и четыре отдельных действия используются разными ветвями Use/Think. Нет собственных cvar, failure recovery или runtime resource mutation.

## 0x10076790 — CCoFStrangle_Restore

Thiscall(restore*), RET4. Сначала BASE Restore10017f30 с тем же this; EAX0 немедленно возвращается. Иначе вызывает reader10117010 с ECX=restore, arguments("CCoFStrangle",T,10212df8,2), возвращает EAX helper. Это Restore, несмотря на потерю имени Ghidra.

Собственные поля — raw m_pPlayer и boss EHANDLE. Собственное тело не создаёт camera_model, не запускает звук, не повторяет Use, не сбрасывает state/deadline и не валидирует player/camera lifetime. Базовые restore/precache эффекты и внешний save-load порядок не объявляются отсутствующими. State V.iuser1, V.teleport_time и callback T78 относятся к базовым tables, не к двум собственным descriptors.

## 0x100767d0 — CCoFStrangle_Save

Thiscall(save*), RET4. BASE Save10018000 failure→EAX0. Иначе writer1011adc0(displayName,"CCoFStrangle",T,10212df8,2) с ECX=save; displayName=stringBase+(V.targetname!=0 ? V.targetname : V.classname), вернуть writer EAX. Targetname/classname выбираются по native DWORD, не по длине строки.

Таблица не сохраняет копию camera object: только m_pPlayer type3 и m_pBossEnt type4; scene P5ac сериализуется в другом owner. Нельзя считать отдельное сохранение controller доказательством корректного roundtrip всей сцены. Дополнительного clamp, reattachment или rollback здесь нет.

## 0x10076830 — CCoFStrangle_Spawn

Thiscall/no stack arguments/plain RET. Вызывает virtual30 (Precache), затем SetOrigin10119fe0(T,&V.origin). Пишет V.solid(+10c)=0, полностью заменяет V.effects(+118)=80h, копирует runtime vector10222f34..3c в V.v_angle(+74..7c).

Это relink самого controller, не перенос игрока. Копируемый vector не подменяется предположенными нулями. Тело не пишет Tdc/Te0, V.iuser1, V.teleport_time, T78, V.owner или P поля; не начинает сцену и не ставит Think. Политика первоначальной инициализации allocation/base отдельно от этих явных записей.

## 0x10076880 — CCoFStrangle_StrangleThink

Thiscall/no stack args/plain RET; named PE export ordinal299. Управляет стадиями через V.iuser1(+248) и абсолютный deadline V.teleport_time(+1b8). Первое COMISS(now,deadline)/JBE отправляет time<=deadline и unordered сразу в общий schedule(0); equal deadline ещё не продвигает сцену. Все обычные незавершающие пути вызывают virtual8(T,0), включая отсутствие player/camera/boss. Это parent-aware scheduler1000e1f0→virtual4/10017110, не доказанная немедленная рекурсия и не фиксированный interval.

State1 при P!=NULL и P5ac!=NULL: SetNamedSequence100c20c0(C,"strangle_start2"), повторно взять current P5ac.edict→GetModelPtr, duration1000f3e0(model,label), V.teleport_time=float32(now+duration), V.iuser1=2, schedule0 и return. NamedSequence не даёт проверенного success результата; duration0/negative/NaN здесь не отклоняются. Общий duration helper считает (numframes−1)/fps, failure→0; точный ABI с оставленным label на stack закреплён предыдущим camera-cutscene пакетом.

State2 при P!=NULL **без отдельного camera guard на этой стадии**: P.m_iHealthCap(+60c)=0; ONE(P.edict) HealthCap[IDglobal1022661c]: BYTE свежего P60c, MessageEnd. Далее P+21d4=DWORD100, V.iuser1=3, сразу продолжение state3 в том же вызове. +21d4 не отождествлён с health и не означает лечение до100: настоящий V.health имеет offset164. Registry подтверждает HealthCap fixed-size1.

State3 требует P и P5ac; если повторно прочитанный now>deadline, вызывает named `strangle_idle`. После этого читает **C.pev.button(+184)&801h**, то есть mask IN_ATTACK|IN_ATTACK2, а не P.pev.button. При отсутствии bits — schedule0. Если bits установлены, RandomLong[102230b0](0,2); значения0/1/2 выбирают соответственно sound `strangle_strangle1/2/3.wav` и одноимённую sequence, получают duration по свежей camera model и пишут V.teleport_time=now+duration. Нет edge detection/очистки button; удержание может снова сработать после deadline. Если API вернул иное значение, sound/sequence/deadline branch пропускается, но следующий boss/damage block всё равно доступен. Full player→camera button producer здесь ещё не закрыт.

После выбора действия проверяет Te0 через EHANDLE bool10017780. Невалидный boss оставляет уже выбранную анимацию/deadline и выходит через schedule0, HP не вычитается. При valid handle получает entity100177a0 и вызывает её virtual64 TakeDamage(P.pev,P.pev,25.0,0). Результат damage игнорируется. Затем **отдельной прямой записью** fresh P.pev.health-=25.0, без player TakeDamage, armor/death processing или проверки успеха boss damage. Fresh reads после callbacks сохраняются; handle bool не гарантирует nonNULL private после последующего resolve.

Если получившееся health<=1 (ordered) и T.V.target(+1cc)!=0: выбирает `strangle_death` на fresh P5ac, ставит P.health=1.0, проигрывает `cutscene/strangle_strangle4.wav`, FireTargets(target,P,P,USE_TOGGLE3,0.0). После возвращения target callback пишет T78=NULL, вызывает Remove10119900(T), return без schedule. При target0 даже health<=1 не завершает scene и не clamp-ится к1; HP может продолжать уходить ниже нуля. Unordered health также не завершает ветвь из-за native COMISS/JB.

Финальная ветвь удаляет/помечает controller через общий helper, **не** P5ac. Здесь нет EnableControl(1), очистки P388/P5ac, AttachCam detach, сброса P435, возврата health cap или low-health state. Возможные действия map target/других callbacks не приписываются этому телу. Нельзя автоматически добавить общую MDL cleanup ветвь: это другая сцена.

## 0x10076d10 — CCoFStrangle_Use

Thiscall(activator,caller,useType,value), RET10h; activator используется только как nonNULL gate, остальные stack arguments не читаются. Выбирает первый FindEntityByClassname10118460(NULL,"player") и получает его private через100125e0. Это не выбор переданного activator и не обход всех multiplayer clients. Проверки IsPlayer/alive/повторного запуска или существующей P5ac нет.

Если Te0 EHANDLE невалиден и T.V.message(+1d8)!=0, ищет boss через10118590(NULL,stringBase+message), при успехе AssignEHANDLE(Te0,result). Уже valid boss не заменяется; failed lookup не очищает старый handle принудительно. Эта попытка выполняется и когда player не найден. При PNULL после неё return, Think не назначается.

При P!=NULL ставит BYTE P435=1. Если native m_bLowHealth(P43c)!=0, сбрасывает его и engine SetPhysicsKeyValue[10223128](P.edict,"low","0"). Сохраняет T.m_pPlayer=P и EnableControl100deff0(P,0). Затем Create10017950("camera_model",&T.V.origin,&T.V.angles,P.edict)→P.pDeathScene5ac, включая записьNULL при неудаче. Управление уже отключено до проверки результата; rollback не реализован. BYTE435 и DWORD21d4 имеют доказанные записи, но пока не доказанные имена/полные consumers.

При camera!=NULL: SetOrigin(camera,T.origin snapshot); engine SetModel(camera.edict,"models/cutscene/strangle_simon.mdl"); AssignEHANDLE(P388,P5ac); EmitSound100fc9f0(P.edict,channel0,"cutscene/stranglesounds.wav",volume1,attenuation0,flags0,pitch100); named sequence `strangle_start1`. ONE AttachCam[IDglobal1022664c]: SHORT IndexOfEdict(resolve(P388).pev.edict), BYTE0. Это тот же3-byte format с ignored client extended reads, разобранный в client-camera-attach; не16-byte keypad packet.

После MessageEnd: GetModelPtr(fresh P5ac.edict) и duration(model,"strangle_start1"), V.teleport_time=float32(G.time+duration), V.iuser1=1, V.owner=P.edict. При allocationNULL весь этот блок пропущен, прежние deadline/state/owner не сбрасываются. В обоих исходах camera creation: T78=10076880, затем virtual8(T,0.1f). Порядок callback-before-schedule подтверждён native; повторный Use может перезаписать raw P5ac без удаления старой камеры.

## 0x10076f70 — cof_strangle_ExportThunk

Полное тело ровно5 bytes E9→100766f0; PE export ordinal503 `cof_strangle`. Передаёт исходный stack/return address и результат фабрики без собственного frame или additional initialization. Развёрнутое C фабрики в Ghidra для этого selector не означает второй implementation body.

## Оригинальная модель и связь с видом

В исходном `strangle_simon.mdl` семь sequences, все FPS30: idle100frames/flags1; death150/flags0; start1 400/flags0; start2 329/flags0; strangle1/2/3 по131/flags0. Для deadline формула helper даёт399/30,328/30 и130/30 соответственно (с его float rounding), не frames/fps. Ни в Use, ни в Think нет отдельного ожидания `sequence_finished`.

Start1 содержит events1021 frame152/options1 и frame223/options2; start2 — frame28/options3 и frame108/options4. Остальные sequences в этой модели не содержат events. Общий handler camera_model virtual11c→100bf310 разбирает1021 как skin=atoi(options), см. server-monster-events и camera-model binding в client-camera-attach. Это смены skin, не дополнительные damage callbacks.

Модель действительно имеет4 attachments: A0 bone39 `camera_eye`, local(0,0,0); A1 та же bone local(0,10,0); A2 bone38 `camera_body`, local(0,0,36); A3 bone39 `camera_eye`, local(-10,0,0). Это согласуется с доказанным клиентским использованием A0/A1/A3 в [client-camera-view](../client-camera-view/contract.md); A2 не участвует в том блоке. Local values не выдаются за world positions: окончательные bones/transforms и их runtime порядок отдельно.

## Оставшиеся связи

Восемь собственных entry сняты с pending. Открыты writers/consumers P435/P21d4, передача input в camera.button и её animation frame advance во время живой сцены, map message/target и конечная разблокировка, concrete boss TakeDamage, full owner lifetime/save-load и model transforms. Эти задачи не закрываются успешной статической проверкой данного controller. Оригинальные DLL/MDL не менялись.

Replay: `python analysis/server-strangle-scene/capture.py`, затем `write_notes.py`, `verify.py`.
