# Камеры лестниц и MDL-сцен: запуск, последовательности, возврат управления

Статический разбор четырёх новых адресов оригинальной `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полные сохранённые C сопоставлены с native disassembly; bytes, RTTI, descriptors и строки воспроизводятся `capture.py` и проверяются `verify.py` независимым PE mapper. Игра не запускалась; исходники игры и ресурсы не изменялись. Это разбор поведения, не доказательство runtime parity и не восстановленный исходный C++.

Все адреса, offsets, masks и значения полей ниже hex, кроме явно указанных float, количества элементов и секунд. `T` — контроллер ECX, `P` — player private, `S` — camera private, `V=[object+4]`, `G=[10223188]`. `pDeathScene` — native PLAYER class pointer `P+5ac`, а `m_pAttachedCamera=P+388` и `m_pWheelchair=P+390` — отдельные EHANDLE. Поэтому название pDeathScene не ограничивает его применение смертью.

Навигация: [смерть игрока](../server-player-death-think/contract.md), [wheelchair](../server-wheelchair-possession/contract.md), [выделение wheelchair](../server-wheelchair-lifecycle/contract.md), [named sequence](../server-monster-named-sequence/contract.md), [длительность анимаций](../server-studio-events/contract.md), [handles](../server-handles/contract.md), [SetView](../server-player-client-update/contract.md). Spawn/KeyValue/Save/Restore/GetTargetEnt контроллера остаются в очереди; по данному пакету их нельзя считать полностью разобранными.

## 0x100a43a0 — CCoFLadderClimb_Use_CreateAttachedCamera

Создаёт camera_model для активатора, блокирует управление и выбирает ladder_climb либо ladder_climb_down. Thiscall Use с четырьмя stack arguments, RET16 decimal; реально читает только activator. Native RTTI CCoFLadderClimb: vtable101c7b20, COL101fe394, descriptor1021e7b4, slot e8→100a43a0. Проверок UseType, alive, IsPlayer или существующей камеры нет.

ActivatorNULL→выход. Иначе100125e0(activator.pev)→P; PNULL→выход. Factory может вернуть существующий private без проверки класса. Первый10119fe0 получает **T и адрес T.V.origin**, то есть relink контроллера в его собственном origin; Ghidra потеряла эти arguments. Это не телепортация игрока. Затем100deff0(P,0) ставит FL_FROZEN1000, копирует runtime shared vector10222f34..3c в velocity и при активном fall-freeze сбрасывает его latch/deadline. Shared vector не raw-backed; без runtime он не объявляется неизменно нулевым. Далее P.V.flags|80 (FL_NOTARGET, отдельно от frozen).

10017950("camera_model",&T.V.origin,&T.V.angles,P.V.edict)→P5ac. Factory выполняет ранний DispatchSpawn; здесь повторного Spawn нет. NULL результат тоже записывается в5ac и завершает Use: freeze/notarget уже установлены, rollback отсутствует, прежний указатель не сохраняется и не удаляется. При успехе сохраняет текущий T.origin в три float locals, вызывает SetOrigin(S,&locals), затем перечитывает P5ac и SetModel(S.edict,"models/death_scene.mdl").

Если свежий T.V.iuser1(+248)==1, label="ladder_climb_down", иначе "ladder_climb"; вызывает100c20c0 на свежем P5ac. Этот helper не возвращает согласованный success boolean, поэтому Use не проверяет его EAX. Затем10017740(&P388,P5ac), ONE(P.edict) AttachCam: SHORT IndexOfEdict(resolve(P388).pev.edict), BYTE0, MessageEnd. После MessageBegin handle разрешается заново без NULL guard; index не clamp-ится. Нет собственного таймера, снятия блокировки или завершения лестницы в этом теле.

## 0x100a4670 — CCoFMDLCutscene_Use_CreatePlayerCameras

Запускает MDL-сцену для первого найденного player либо для клиентских слотов; устанавливает владельца контроллера, привязку камеры и callback StartNextAnimation. Thiscall Use/RET16 decimal; activator используется только как nonNULL gate. Native RTTI CCoFMDLCutscene: vtable101c7c7c, COL101fe3e4, descriptor1021e7d4, slot e8→100a4670.

Ранние выходы: activatorNULL, T.V.model(+b8)==0, FindFirstByClass10118460(NULL,"player")==NULL, либо100125e0(found.pev)==NULL. Полученный первый P сохраняется отдельно. Отправитель/активатор не становится автоматически владельцем. MP-ветка выбирается только при rules10222ee4!=NULL, virtual20!=0 и T.V.iuser4(+254)!=1; иначе обрабатывается только первый P. В MP индекс1..свежий G.maxClients(+90),10119680(index); NULL пропускается, дополнительных alive/IsPlayer checks нет.

Для каждого выбранного P сначала100f5d50(P). Затем spawnflags20→10117180(P.edict,P.edict), включая ModelAttach/cache bookkeeping helper; flag1→100deff0(P,0), flag2→P.m_iHideHUD(+2500)|8, flag4→P.m_DrawBars(+1eb4)=1, flag40→HideHUD|10. P.V.flags|80 выполняется безусловно; в MP после flag40, в single до flag40. Spawnflags/pev перечитываются после вызовов, это не заранее снятый единый snapshot. Никакого сохранения прежнего HUD/control состояния для последующего точного восстановления здесь нет.

10017950 создаёт camera_model в T.origin/angles с owner=P.edict, результат всегда→P5ac. При NULL новые HUD/flags не отменяются. При nonNULL: если T.V.euser1(+298)!=NULL, скопировать этот DWORD в S.V.euser1; **только MP** дополнительно копирует ненулевой T.V.iuser4 в S.V.iuser4. Renderfx сцены становится b8 только при renderfx T==b8, иначе46. SetOrigin получает snapshot свежего T.origin; затем SetModel получает строку G.stringBase+T.V.model. Модель назначается после раннего factory Spawn, нового Spawn здесь нет.

Успешная камера назначается P388, после чего ONE(P.edict) AttachCam пишет SHORT её edict index и BYTE0, с повторным разрешением handle после MessageBegin. Single записывает T.V.owner(+19c)=P.edict только после успешного создания/сообщения. MP после цикла записывает owner **первого найденного P**, а не последнего клиента, даже если ни одна камера не создалась. Поэтому успешное создание камеры у другого клиента не гарантирует прохождение owner gate следующего callback.

Обе основные ветки заканчиваются virtual8(T,+0.0), **затем** T.think(+78)=1009f4a0. Этот порядок сохраняется; schedule вызывается даже после NULL factory результата. Индекс анимации, число анимаций, прежние камеры или callback state здесь не сбрасываются. Full camera_model lifecycle, client view rendering и безопасность повторного Use остаются отдельными задачами.

## 0x1009f4a0 — CCoFMDLCutscene_StartNextAnimation

Продвигает именованные анимации камер и завершает MDL-сцену. Thiscall без stack arguments/plain RET; PE export ordinal290 `?StartNextAnimation@CCoFMDLCutscene@@AAEXXZ`. Native save descriptors10213d30 подтверждают m_iNumAnimations(+3ec,int), m_cAnimation(+368,string_t[33]) и m_iCurrentAnimation(+3f0,int). Это сохранённый layout, а не гарантия корректных KeyValue или bounds.

Вначале T.V.owner должен быть nonNULL, его edict.private(+7c) nonNULL; вычисляется MP boolean rules!=NULL && virtual20!=0 && T.V.iuser4!=1.100125e0(owner.private.pev)→P должен быть nonNULL, **P5ac также обязателен даже для MP**. Нет проверки serial/free/IsPlayer/HP owner. Signed current<=count означает активную анимацию, current>count — завершение. Сравнение не ограничивает current диапазоном0..32.

Активная single-ветка использует P, MP проходит все1..свежийmaxClients, пропускаетNULL и игроков сNULL5ac. Для каждого сравнивает T.model case-sensitive с `models/ladder_climb.mdl`, если P.V.vuser1.x(+268) ordered±0, иначе с `models/ladder_climb_doctor.mdl`; NaN идёт в doctor. При полном совпадении и signed current>1: S.V.origin.z=f32(old+48.0), напрямую без SetOrigin/relink. После этого при nonNULL rules ещё вызывает virtual20, но результат не используется. По свежему current берёт string_t[T+368+4*current], добавляет свежий string base и вызывает100c20c0(свежийP5ac,label).

Затем заново сравнивает current/count (в MP после непустого цикла). Если current>count после callbacks, только INCcurrent и выход. Иначе длительность вычисляется **по модели камеры исходного owner P**, в том числе в MP; другие камеры не определяют задержку. Label кладётся на stack до GetModelPtr(owner.scene.edict), снимается только edict argument, затем1000f3e0(model,label). При MP maxClients<1 использует исходный current для label без дополнительной проверки после цикла, которого не было.

Helper1000f3e0 возвращает ST0; caller округляет в float32. Нулевой±0 результат → AlertMessage(type1,"Unable to find delay\n"), затем INCcurrent без нового schedule. Ненулевой результат, **включая NaN, infinity и отрицательное значение**, передаётся virtual8(T,delay), затем INCcurrent. Helper сам выдаёт0 при NULL model, lookup<0 или numframes<=1, иначе f32(float(numframes−1)/fps); положительность/finite fps не проверяется. Политика scheduler и реальное время последующего вызова не выводятся из одного сравнения с нулём.

Ветка завершения: только при spawnflags10 выполняется reset. Single сбрасывает owner P, MP — каждый nonNULL client private без требования его5ac!=NULL. Сначала **P5ac=0**, затем EHANDLE P388=NULL, HideHUD&~1, BYTE P3c8=0 (точное имя не установлено). По текущим флагам T:1→EnableControl(P,1),2→HideHUD&~8,4→DrawBars=0,40→HideHUD&~10. Также P.V.flags&~80. В MP flag40 выполняется до снятия80; single после. Старые состояния не восстанавливаются, сбрасываются конкретные bits/поля.

После этих записей вызывает10119900 со **свежим P5ac**. Старая камера нигде не сохраняется. Между zero-store и Remove здесь только EHANDLE assignment и EnableControl, чьи разобранные тела не восстанавливают5ac; в обычном последовательном потоке Remove получаетNULL и немедленно возвращается. Поэтому этот участок не доказывает удаление старой camera entity и не позволяет молча исправить порядок. Затем ONE(P.edict) AttachCam(SHORT0,BYTE0), отдельный ONE CameraZoom(COORD50.0,BYTE0,BYTE0), P.V.vuser2.x(+274)=90.0. COORD50 и записанный float90 — разные значения с разными назначениями; видимый FOV требует client consumer.

Независимо от spawnflags10, если T.V.target(+1cc)!=0, FireTargets10101ff0(stringBase+target,originalOwnerP,originalOwnerP,3,0.0). Нет собственного reset current/count, CancelThink, удаления T или гарантированного уничтожения старой камеры. При cleanup0 указатель owner.scene остаётся и повторный прямой вызов может снова пройти completion; при cleanup1 следующий обычный вызов выйдет на owner5acNULL. Прочие writers/camera callbacks и reentrant effects не объявляются закрытыми.

## 0x100f5d50 — CBasePlayer_DisembarkWheelchair_SetPhysicsChr1

Обёртка выхода из связанного кресла с последующей записью physics key `chr=1`. Thiscall ECX=P, без stack arguments/plain RET; результат EAX не является договорённым boolean. Native PLAYER descriptor подтверждает P390=m_pWheelchair, тип EHANDLE.

10017780(&P390) проверяет edict/serial; ноль→выход без physics key. При ненуле100177a0(&P390) разрешает private, затем10018800(private.pev) получает CWheelchair object и10086200(ECX=chair) вызывает Disembark без stack P argument. Bool handle не гарантирует private!=NULL; новых NULL/class/alive guards между этими вызовами нет. Сам Disembark использует chair occupant; обёртка не доказывает, что occupant совпадает с исходным P.

После возврата Disembark заново читает P.pev.edict и вызывает engine10223128 (slot120 decimal, SetPhysicsKeyValue) с literal key101a1d94="chr", value101be9f4="1". Это **1, не 0**, и вызов сохраняется даже если Disembark ничего не сделал из-за собственного guard. Если handle изначально invalid, до него не доходит. Перемещение, HUD, sounds и clearing handle принадлежат разобранному Disembark; данное тело их самостоятельно не выполняет.

## Оставшиеся связи и воспроизведение

Проверять дальше собственные Spawn1009d160, Precache10099180, KeyValue10095920, Save1009ace0, Restore1009a490, GetTargetEnt и camera_model events/cleanup; непрерывность списка animation keys и повторный Use. Native save layout сохраняется здесь как опора, без добавления REVIEW этим телам. Отдельно нужны client AttachCam1006e4b0/CameraZoom100393d0 и наблюдение оригинального ladder/cutscene flow; здесь нет визуального теста или общей гарантии управления/FOV.

Порядок replay: `python analysis/server-camera-cutscene/capture.py`, затем `write_notes.py`, затем `verify.py`. Четыре новых REVIEW; supporting helpers не увеличивают счётчик. Исторические contract/notes не переписываются; актуальные оставшиеся задачи помещаются в WORKBOARD каталога.
