# VP70: отложенный сценарный выстрел и магазин для подбора

Pass183. Девять новых primary entry оригинального server hl.dll, 3 полных support и bounded inventory caller. Полные primary C/ASM прочитаны; PE bytes/export directory/RTTI/vtable/native descriptors закреплены в evidence.json. Target не запускался. Никаких изменений игры, ресурсов или порта. Это статические контракты конкретных тел, не восстановленные авторские исходники и не runtime проверка.

W=CVP70, A=CVP70Ammo, P=[W160], V=[P4], WV=[W4], AV=[A4], G=*10223188, S=G.stringBase98. Адреса и offsets hex; численные параметры/номера анимаций decimal. Native ITEM140/144/148 — m_iSuicideState/m_iSuicideButtonsNeeded/m_iSuicideButtonsPressed; WEAPON1e4 clip,1b0 EmptyClickTime,1cc/1d0/1d8 attack/idle deadlines. Object78 — Think callback,58 — desired think deadline; V164 health и260 fuser3. State machine уже разобрана в [VP70 lifecycle](../server-vp70-lifecycle/contract.md), обычный выстрел отдельно в [burst](../server-vp70-burst/contract.md).

CVP70 vptr101be1a4:8→1011f680,178→100853f0,17c→10085570,180→100857d0,190→1011e4a0,198→1011f5d0. CVP70Ammo vptr101be494:2c→100853c0,30→10084860,11c→100836c0. Player vptr101a4da8:6c→100e59f0,94→100e04d0,104→1000d5a0. RTTI различает три класса. Slot180 — индекс цепочки inventory, что установлено caller100e2410; прежнее предположение «capability» в очереди pass182 не является его установленным назначением.

Общие зависимости: [player death](../server-player-death-entry/contract.md), [Glock-связь с PlaySFX/hint](../server-glock-suicide-taclight/contract.md), [PlaySFX ABI](../network/playsfx-server-contract.md), [GiveAmmo](../server-player-inventory/contract.md), [ammo spawn](../server-ammo-lifecycle/contract.md), [ScreenFade/Shake](../server-client-effects/contract.md), [inventory chains](../server-inventory-release/contract.md). Произвольные overrides и callbacks не получают автоматического REVIEW.

## 0x100853f0 — CVP70_BeginSuicideSequence

Планирует отложенный SuicideShot, воспроизводит sequence22, задаёт число нажатий для отмены, screen effects, fuser3 и подсказку. Native slot178, ECX=W, plain RET; собственных guards clip/owner/state/deadline в теле нет.

Сначала W.virtual8(4.0f). Concrete1011f680: ST0 G.time через1011ab20, x87 FADD delay, FSTP float32, одинаковая запись W58 и WV.nextthink104, RET4. После возврата scheduler W78=10085660, затем virtual198(22,1,0). Delay4 — запрос времени, не немедленный вызов и не гарантия wall-clock исполнения. Этот store перезаписывает прежний callback, в том числе возможный burst Shoot.

После animation callback W148=0; RandomLong(10,15)→полный DWORD W144. ScreenShake10119de0(current V.origin,12.0f,100.0f,2.0f,1000.0f). Затем ScreenFade10119c00(current P,&RGB(255,0,0),2.0f,0.0f,125,0). Shake helper имеет собственный ground/radius policy, поэтому вызов не доказывает, что эффект получили все игроки. В RGB передаются float components, не packed integer color.

Далее current V.fuser3=10.0f. Hint100f3d90(current P,literal"suicide"−fresh S,0), два stack DWORD/RET8: второй аргумент игнорируется общим helper; отправка может быть подавлена его multiplayer/once/slot guards. Затем RandomLong(0,2):0→player/Vocal/Suicide/suicide_panic1.wav,1→...2.wav,2→...3.wav. EmitSound100fc9f0(current P.edict,channel2,path,1,0.8f,0,100); неожиданное значение RNG возвращает без голоса. Для case2 flags0 берётся из EAX после SUB, а не из исходного random result.

Сам Begin НЕ ставит W140=2: это делает ItemPostFrame перед virtual178. Не меняет clip, W144 сверх RNG, primary timers или запас патронов. Порядок scheduler→callback pointer→animation→button reset/RNG→effects→fuser3→hint→voice сохранён, callbacks между этапами могут менять owner/время.

## 0x10085570 — CVP70_EndSuicideSequence

Очищает отложенный Think и состояние отмены, отправляет fade и возвращает draw animation1 с задержками. Native slot17c, ECX=W, plain RET; не проверяет, был ли сценарий активен.

До ScreenFade: W78=0,W148=0,W140=0. Вызвать10119c00(current P,&RGB(128,128,128),0.5f,0.0f,255,0). После callback перечитать current V.fuser3; только ordered exact10.0 (UCOMISS/LAHF/TEST44, JP пропускает non-equal/NaN) обнуляется. Иные значения, включаяNaN, сохраняются — не безусловный reset fuser3.

Weapon virtual198(1,1,0). Fresh now+1.0 через ADDSS→current P308. Второе отдельное fresh now+1.0 через ADDSS записать в W1d8,W1d0,W1cc именно в этом порядке. W1d4 tertiary, W144 needed, W1f8 burst counter, clip, sprint-state, W58 и WV.nextthink не сбрасываются. Очищен callback, но не deadline/engine queue. Нельзя приписывать End полную отмену всех системных событий или снимать сторонний fuser3 без native equality gate.

## 0x10085660 — CVP70_SuicideShot

PE export ?SuicideShot@CVP70@@QAEXXZ, ordinal313. ECX=W, plain RET в loaded branch либо tail JMP в End при пустом clip. Проверяет clip!=0, не signed>0; отрицательное значение также выбирает loaded branch.

Если clip!=0, записать DWORD0 в current V.health164. Перечитать P и вызвать fresh player virtual6c(P.V,1), то есть Killed100e59f0 с собственными entvars как attacker и параметром1. Это не TakeDamage и не безаргументный call из Ghidra. Далее RandomLong(0,10) вызывается, но его EAX не используется — RNG sequence всё равно расходуется. Затем перечитать P; заранее PUSH1,P; выделить12 байтов; P.virtual104(&stackVec) возвращает через hidden output float32(view_ofs+origin) по компонентам, RET4.

Вызвать cdecl10116a40("weapons/vp70/vp70_fire.wav",0,1,vec.x,vec.y,vec.z,saved P,1), восемь DWORD, ADD ESP,20h. Это PlaySFX sender со своими SP/MP ветвями, не EmitSound; ветка multiplayer может выбрать другую wire position. Vector берётся после death callback и unused RNG; actor snapshot сохраняется через virtual104, а не перечитывается для последнего аргумента. Возврат не формирует bool. Локально нет decrement clip, bullet trace, muzzle event, проверки состояния после Killed, очистки W78 или resetW140. Их возможные изменения внутри death callback не объявляются отсутствующими во всей цепи.

Если clip==0: fresh W.virtual190() EmptySound, БЕЗ собственного EmptyClickTime guard. Затем W1b0=float32(double(fresh now)+0.25). Vptr загружается после sound callback; восстановить ESI и tail-JMP virtual17c с ECX=W и исходным return address. Concrete target10085570 очищает сценарий и задаёт свои effects/deadlines. Предупреждение Ghidra о jumptable здесь разрешено native FF A0 indirect tail jump, а не неизвестным множеством переходов.

## 0x100857d0 — CVP70_InventoryChainIndex_One

Возвращает полный EAX1: MOV EAX,1;RET, шесть bytes. Native CVP70 slot180, без чтения ECX/stack, без memory writes/callbacks. Значение означает индекс inventory chain, не weapon ID19, ItemInfo slot4 или boolean разрешения сценария.

Caller100e2410(P,W) получает W.virtual180() и сразу читает P[2514+4*EAX]; bounded native100e2410..242b сохранён. Для этого concrete метода индекс1 указывает P2518. Другие inventory release/box callers используют тот же slot по сохранённому контракту. Не подменять им ItemInfo.iSlot: GetItemInfo VP70 отдельно задаёт4. Константа не доказывает полноту всех inventory consumers, количество/валидность всех цепочек или возможность вызова на произвольном объекте.

## 0x10083660 — CVP70Ammo_GetClassPtr

Фабрика CVP70Ammo с allocation0xe0 и vptr101be494. Cdecl(entvars*), full EAX pointer, plain RET. Существующий private pointer возвращается без переписывания vptr/pev или class check.

NULL input→CreateEntity API10222f9c; nonNULL result→pev=edict+80. Если engine вернулNULL, оставшийсяNULL pev всё равно разыменовывается по+20c. Если pev.edict!=NULL и его private7c!=NULL, возврат существующего pointer. Иначе PvAllocEntPrivateData(edict,0xe0), даже при edictNULL. Success: object[0]=101be494,object[4]=pev, возврат. Failure100836b4 XOR EAX,EAX;100836b6 MOV[EAX+4],ESI — реальная запись по адресу4, не безопасный NULL return.

Нет memset, Spawn, SetModel, имени ammo или выдачи патронов. Инициализацию внешнего allocator и точную zero-fill политику не выводить из этой фабрики. Сохранённый C ошибочно сливает reuse/failure; native ветви и ABI закреплены отдельно.

## 0x100836c0 — CVP70Ammo_AddAmmo

Запрашивает выдачу18 патронов типа vp70 с mode-dependent cap и по результату отправляет звук подбора. Native ammo slot11c, ECX=A, stack(recipient*), RET4, нормализованный полный EAX0/1.

Если rules10222ee4!=NULL и virtual20()!=0, cap54; иначе cap180. Затем recipient.virtual94(18,literal"vp70",cap,0), concrete Player target100e04d0 GiveAmmoAndSynchronizeHUD. Последний нулевой аргумент действительно присутствует в native ABI; recipient не обязан совпадать с каким-либо owner поле ammo entity. Ни recipientNULL, ни тип объекта локально не проверяются.

Только EAX==−1 означает отказ и возврат0. Любое другое значение, включая0 или иное отрицательное, допускает EmitSound100fc9f0(AV.edict,channel3,"weapons/item_get.wav",1,0.8f,0,100), затем EAX1. Звук относится к ammo edict, не player edict. Shared GiveAmmo может возвращать индекс и при нулевой фактической прибавке; поэтому этот callback сам не доказывает добавление18 или хотя бы1 патрона. Remove/respawn/Touch lifecycle находится снаружи; этот метод предмет не удаляет и его Think не меняет.

## 0x10084860 — CVP70Ammo_Precache

Прямые cdecl calls10116990("models/ammo/vp70_clip.mdl"), затем10116a30("weapons/item_get.wav"); ADD ESP,8, plain RET. Порядок model→sound, никаких локальных stores или проверки return values.

Native ammo vslot30; helper internals и model/sound load failures — сохранённый resource-precache контракт. Нет явной регистрации shell model, fire sound, event или ammo count. Случайный EAX после последнего helper не трактуется как success status.

## 0x100853c0 — CVP70Ammo_Spawn

Вызывает concrete virtual30 Precache, SetModel(AV.edict,"models/ammo/vp70_clip.mdl"), затем tail JMP1011f7d0 общего ammo Spawn. ECX=A, нет stack args, не возвращаемый bool.

Общий helper по сохранённому контракту задаёт movetype6,solid1,bounds(-4,-4,0)..(4,4,8),SetOrigin; условный Touch при iuser4==1, renderfx99, Use и caps. Он не назначает Think/nextthink и не делает DropToFloor. Не смешивать с weapon FallInit1011d150: здесь другой base helper и другой pickup volume. Собственный body не задаёт classname, amount/cap или owner, не проверяет SetModel result; последствия callbacks учитываются как внешняя граница.

## 0x100857e0 — ammo_vp70_ExportFactoryThunk

PE export ammo_vp70, ordinal389: пятибайтовый tail JMP10083660. Передаёт фабрике исходный entvars* и её full EAX/ABI, без собственной инициализации.

Декомпилятор разворачивает factory-like псевдокод, но реальный диапазон состоит из E9 relative jump. Export RVA/name/ordinal и displacement проверяются по PE. Сам export не вызывает Ammo Spawn/AddAmmo: их связь подтверждается factory RTTI/vtable, engine lifecycle остаётся внешним.

# Дальнейшая очередь

Связаны VP70 ItemPostFrame→Begin/End, Think→SuicideShot→Killed/PlaySFX либо End, а также ammo export→factory→Spawn/Precache/AddAmmo→GiveAmmo. Уточнено назначение virtual180 как inventory index1. В сохранённом диапазоне10083600..100857ff все девять прежних pending entry получили локальный разбор; это не доказывает отсутствие методов/aliases вне диапазона. Остаются внешняя отмена burst Think при смене/удалении, skill/event producers, game/player/client lifecycle, serializer для class-specific fields и runtime parity. Ни script assets, ни целая игра этим пакетом не считаются восстановленными.
