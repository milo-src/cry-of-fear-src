# MP5: запуск, отмена и callback сценарной смерти

Pass170; три новых полных локальных REVIEW из прежней очереди. Оригинальный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; статические C, полные native ranges, RTTI, descriptors и PE EAT. Игра/DLL не запускались, ресурсы не менялись. Здесь описана игровая сценарная механика и её точный программный контракт. Имена Begin/Cancel аналитические, SuicideShot закреплено native PE export ordinal307 `?SuicideShot@CMp5@@QAEXXZ`.

W=this MP5,P=[W160],V=[P4],WP=[W4],G=[10223188],S=[G98]. Offsets/addresses hex, animation IDs и интервалы decimal. Native CMp5 vptr101b4288:8→1011f680 weapon scheduler,178→1005bf40 begin,17c→1005c0c0 cancel,190→1011e4a0 empty sound,198→1011f5d0 animation. CBasePlayer vptr101a4da8:6c→100e59f0 death entry,104→1000d5a0 eye position. Произвольные overrides не объявляются идентичными этим concrete bindings.

Поля native metadata: W58=m_fNextThink,W78=m_pfnThink,W140=m_iSuicideState,W144/148=buttons needed/pressed,W1e4=m_iClip,W1b0=m_fEmptyClickTime; P308=m_flNextAttack; V164=health,V260=fuser3. Связи: [кадровый caller MP5](../server-mp5-frame/contract.md), [общий hint и аналогичный Glock ABI](../server-glock-suicide-taclight/contract.md), [death entry](../server-player-death-entry/contract.md), [multiplayer death](../server-player-multiplayer-death/contract.md), [PlaySFX](../network/playsfx-server-contract.md). Support не получает новых карточек.

## 0x1005bf40 — CMp5_BeginScriptedSuicideSequence

ECX=W, нет stack arguments, plain RET1005c0b8. Без локальных guards назначает weapon callback1005c1b0 на clock+4, запускает animation12, обнуляет счётчик нажатий, выбирает требуемые10–15, отправляет Shake/Fade, пишет fuser3=10, запрашивает hint и выбирает одну из трёх panic-реплик. Ни clip, ни alive/owner/state здесь не проверяются; callback ставится также для пустого магазина.

Первым W.virtual8(4.0f=40800000). Concrete1011f680 вызывает1011ab20→FLD global.time, x87 FADD stack float delay, FSTP один float32 result; одинаковые bits записаны W58 и WP.nextthink104, RET4. В отличие от player scheduler, здесь нет parent-aware dispatch и mirror5c. После scheduler caller записывает W78=1005c1b0 и вызывает W.virtual198(12,1,0), без clip-dependent выбора. Срок callback относится к weapon, не к player; реальный момент исполнения зависит от engine frames и снятия callback.

После animation DWORD W148=0; RandomLong(10,15) получает только два stack args, полный EAX сохраняется W144 без clamp.10119de0(&current P.V.origin,12.0f,100.0f,2.0f,1000.0f), cdecl5 args. После cleanup20 подготовить локальный RGB vector(255,0,0) как три float32, затем10119c00(current P,&RGB,2.0f,0.0f,125,0), cdecl6 args/cleanup24. Это Shake→Fade, не обратный порядок. Helpers имеют собственный recipient/wire logic; данные caller не гарантируют конкретное конечное изображение на каждом клиенте.

После Fade заново P/V и DWORD V260=41200000 (fuser3=10.0f). Hint argument — string_t `literal("suicide")−fresh S` с32-bit арифметикой;100f3d90 получает current P в ECX и два stack DWORD(hint,0), RET8. Общий helper может подавить подсказку в multiplayer, при повторе или заполненном списке; его вызов не означает обязательную отправку. В этом body W140 НЕ устанавливается: доказанный caller1005ab10 пишет state2 перед virtual178.

RandomLong(0,2): ровно0→player/Vocal/Suicide/suicide_panic1.wav,1→panic2.wav,2→panic3.wav. Любой другой result сразу возвращает, сохраняя все предыдущие side effects. В ветви2 EAX стал0 после двух SUB1 и именно он используется как flags0 в звуковом stack; это не передача исходного random result. Все выбранные ветви вызывают100fc9f0(current P.edict,channel2,path,1.0f,float32(0.8),flags0,pitch100),7 cdecl args/cleanup28. Собственного уменьшения clip, health store, W1cc/1d0/1d4/1d8 или P308 здесь нет. EAX не оформлен как success.

## 0x1005c0c0 — CMp5_CancelScriptedSuicideSequence

ECX=W, без входных stack args, plain RET1005c1a8. Без guards очищает W78,W148,W140, делает серый Fade, сбрасывает fuser3 только при exact10.0, запускает animation0 и назначает player/weapon deadlines на now+1. Это снятие callback и состояния, не полная очистка scheduler.

Подготовить RGB float(128,128,128), stack args для10119c00(P,&RGB,0.5f,0.0f,255,0). Ещё ДО вызова последовательно W78=0,W148=0,W140=0. W144, W58 и WP.nextthink104 не очищаются. P для Fade был прочитан при подготовке stack до этих stores. После Fade P/V читается заново; UCOMISS V260 с10.0@101a1ee0, LAHF/TEST44/JP: только ordered exact equality приводит к V260=+0.0. Любое другое значение, включая infinity/NaN, сохраняется при masked FP exceptions; traps не настраиваются.

W.virtual198(0,1,0) не зависит от clip. Затем fresh global.time + native float1.0@101a1390 через ADDSS→current P308. Отдельно заново global.time+1.0 ADDSS; одним result в порядке W1d8,W1d0,W1cc. Эти два time reads не надо объединять в гарантированный snapshot. W1d4 не меняется. Не очищаются W128, BYTEW178, reload flag, empty-click time1b0 или ammo/clip. Callback animation может изменить owner между чтениями; lifetime/rollback guard отсутствует.

Caller frame может после отмены продолжить остальные блоки и shared handler в этом же входе. Empty-shot path сначала пишет собственный1b0 и затем tail-calls именно этот cancel; cancel не удаляет эту запись. Actual model animation0 и engine pending-think policy не объявляются восстановленными по одному номеру.

## 0x1005c1b0 — CMp5_SuicideShot

Native export ordinal307 подтверждён разбором IMAGE_EXPORT_DIRECTORY, name/ordinal/EAT entries исходного PE. ECX=W, нет stack args. Единственное локальное ветвление — DWORD W1e4==0. Nonzero, включая отрицательные clip/sentinel, выбирает смерть; zero вызывает empty sound, deadline и tail cancel. Нет проверки owner/alive/active weapon/state/reserve/cooldown; clip не уменьшается и не меняется.

Nonzero: через current P.V записать DWORD0 в health164, то есть +0.0f. Затем заново P в ECX, stack(current P.V,1), call P.virtual6c. Native CBasePlayer binding100e59f0 — Killed/death entry, RET8, а не безаргументный вызов из потерявшего параметры C и не TakeDamage. Здесь attacker=собственные entvars, второй argument1. Полные SP/MP death entry отдельно разобраны; они могут менять active weapon/owner/модель/состояние. Caller не восстанавливает их и не перепроверяет health после возврата.

После death callback снова P=[W160]. На stack сначала DWORD1 и этот P, затем резерв12 bytes. P.virtual104 получает hidden result pointer на эти12 bytes. Concrete1000d5a0 возвращает в память float32(view_ofs+origin) по XYZ, RET4 снимает лишь result pointer; полученный vector остаётся на stack BY VALUE. Затем PUSH1,PUSH0,PUSH sample и cdecl10116a40. Полный список восьми DWORD: ("weapons_new/mp5/mp5_shoot_end.wav",0,1,eye.x,eye.y,eye.z,P,1), cleanup32. Sample именно shoot_end, не loop и не Glock fire. P и vector относятся к snapshot после death, не к pre-death позиции; virtual104 failure не проверяется.

10116a40 — PlaySFX sender, не обычный EmitSound. В SP с последнимarg1 его contract использует broadcast; MP weapon-sample path имеет per-client обработку и может пересчитать координаты через player virtual228. Поэтому caller eye vector не доказывает окончательную wire position во всех режимах. Нет bullet trace, muzzle event, decrement clip или default-damage scaling в этом body. После звука обычный RET; shot сам не очищает W78 или W140 в nonzero ветви, хотя death callbacks могут их менять.

Zero: W.virtual190→1011e4a0, без аргументов. Полный support выбирает `weapons/weapon_fire_empty_noclick.wav` при DWORD W1b4==0, иначе `weapons/weapon_fire_empty.wav`;100fc9f0(current P.edict,0,path,float32(0.8),float32(0.8),0,100), затем W1b4=0. Поэтому нельзя обещать один и тот же слышимый щелчок. Shot игнорирует return; fresh now повышается до double, ADDSD exact0.25@101a1e18, CVTPD2PS→W1b0. Это не ADDSS с float0.25, хотя для многих finite значений результат совпадает.

После sound заново загружен W.vptr и ECX=W; после store1b0 POP ESI, затем JMP [vptr+17c]1005c234, не CALL и не неизвестный jumptable. Для CMp5 target1005c0c0 cancel завершает возврат к исходному caller; новый return address не появляется. Пустая ветвь поэтому также снимает сценарий/делает Fade/animation0 и action deadlines, а не завершается только звуком. Tail target/callback остаётся динамическим при произвольной подмене vptr; concrete binding закреплён отдельно.

## Остаточные границы

Локальная цепочка frame state1→begin→deferred shot либо state2 presses→cancel теперь связана полными контрактами. Нет заявления, что всё MP5 восстановлено: audit полноты прежних Precache1005b2e0, PrimaryAttack1005b400 и Reload1005bb60 остаётся следующим; реальная регистрация/ресурсы/model sequences и runtime parity отдельно. Support clock/scheduler/empty sound/vector читались и закреплены, но не считаются новыми функциями в статистике.

Shared effects/PlaySFX/hint/death contracts являются границами повторного использования, не новым разбором всех downstream consumers. Прежние contracts/notes сохраняются; актуальные завершённые адреса удаляются из WORKBOARD queue. Только reverse-документация, без изменения игры или коммитов.
