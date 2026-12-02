# VP70: очередь, точность выстрела и управление

Статический разбор оригинального server hl.dll: 7 новых записей и расширение ранее описанного PrimaryAttack10084880. Прочитаны полные C/ASM восьми primary и шести support entry. DLL не запускалась; исходники игры, ресурсы и порт не менялись. Capture воспроизводит байты PE, константы, строки, RTTI, выбранные vtable slots, native descriptors и реальные PE exports. REVIEW означает разобранное поведение в указанных границах, не готовые исходники.

Адреса/смещения hexadecimal; номера анимаций, величины и интервалы decimal. W=CVP70, P=[W+160], WV=[W+4], V=[P+4], G=*10223188; now=G.time. Поля native WEAPON: 18c AccuracyVector[3], 198 KickPerShot, 19c CurrentKick, 1a0 NextKickReductionTime, 1b0 EmptyClickTime, 1cc/1d0/1d4 primary/secondary/tertiary deadlines, 1d8 idle deadline, 1e4 clip. W178 читается BYTE как ironsights state; W1b8 — empty/reload selector; W1f8 — signed burst counter, W1fc — shell model index. Последние class-specific offsets нельзя переносить из других классов: например, в generic spread-settings W1f8 имеет другой смысл.

Native ITEM128/140 — SprintState/SuicideState. PLAYER21ea — InfiniteAmmo BYTE, 22b0 — ButtonPressed (здесь тестируется младший BYTE), 2298 — ExtraSoundTypes, 2814 — ViewValue. P2288 seed, P22a0 extra-sound deadline, P308 next attack определяются употреблением/связанными контрактами, не всеми выбранными save descriptors. Статическое значение изменяемых globals damage10226858 и eventWORD10231f50 не подменяет runtime.

Связи: [PreThink accuracy](../server-player-prethink-effects/contract.md), [bullet traces](../server-bullet-traces/contract.md), [weapon animation/scheduler](../server-weapon-animation/contract.md), [player scheduler](../server-queue-b/contract-parent.md), [melee/view impulse](../server-weapon-melee/contract.md), [player animation](../server-player-animation-request/contract.md), [shell protocol](../server-glock-attacks/contract.md), [client effects](../server-client-effects/contract.md). Предыдущий обзор PrimaryAttack и порта сохранён в analysis/weapons/ranged.json и catalog-notes.json как исторический снимок, не как новая проверка порта.

Native CVP70 vptr101be1a4: +8→1011f680, +12c→10083cd0, +130→10083a00, +14c→100839c0, +190→1011e4a0, +198→1011f5d0, +1a4→10084880, +1a8→10084c20, +1ac→10085700, +1c0→10084ad0. Player vptr101a4da8: +4→10017110, +8→1000e1f0, +228→100e01e0. Это выбранные bindings, не утверждение полного размера vtable.

## 0x10084ce0 — CVP70_Shoot_BurstStep

Выполняет один выстрел VP70 и при счётчике меньше трёх планирует следующий. Экспорт ?Shoot@CVP70@@QAEXXZ (ordinal269), ECX=W, plain RET. Проверяет sprint/suicide, воду и магазин; обновляет отдачу, передаёт ранее рассчитанный AccuracyVector в bullet trace и отправляет эффекты в установленном порядке.

W128!=0 или W140!=0 возвращает сразу. При V.waterlevel1c4==3 идёт dry path, даже если clip<=0. Иначе signed clip<=0: W1b8==0 вызывает virtual1c0 Reload и возвращает; ненулевой selector ведёт в dry path. Dry разрешён только при ordered now>W1b0 (COMISS/JBE отсекает equality и NaN); virtual198(ironsights?11:5,1,0), virtual190(), затем W1b0=float32(double(fresh now)+0.25). Здесь нет increment burst или нового scheduling. Собственных guards primary/secondary deadline, button, deadflag или holstered state тело не содержит.

Успешная ветка начинает с shell helper1011cf70(position,velocity,WV.angles.y,W1fc,1). Использует существующие G.forward/right/up ДО собственного MakeVectors: velocity=((up*220)+(right*200))+(forward*40); position=(((WV.view_ofs+WV.origin)+(forward*80))+(up*20)), все компоненты ADDSS/MULSS. Origin/view_ofs принадлежат weapon PEV, не owner. Не заменять на player eye position или новый локальный basis. Shell helper protocol связан отдельно и не объявляется заново разобранным.

Далее MSG_ONE Particle (id=*10226490, originNULL, recipient=owner edict): SHORT IndexOfEdict(weapon edict), STRING aurora/gunsmoke.aur, BYTE1, STRING models/weapons/vp70/v_vp70.mdl, SHORT0, End. После сообщения decrement clip только если P21ea BYTE==0. InfiniteAmmo не обходит исходный clip>0 guard. Следуют MakeVectors(V.v_angle), virtual228(&scratchSource), затем player animation100ea240(P,"vp70_shoot",0). Первый полученный source больше не используется, но callback не следует удалять при воспроизведении порядка.

RandomLong(0,2): 0→ViewImpulse100f91b0(P,1,1,1), 1→(-1,1,1), 2→(1,1,-1); неожиданное значение пропускает impulse. Это вход helper, не непосредственная запись punchangle. ScreenShake10119de0(V.origin,amplitude,frequency,duration,radius): при flags4000 значения(2,0.1f,0.1f,2), иначе(5,0.25f,0.15f,2). Затем virtual198(ironsights?10:4,1,0), 100f2a50(P,5), V.effects118|=2.

Второй MakeVectors получает покомпонентное float32(V.punchangle+V.v_angle). Новый virtual228 возвращает V.view_ofs+V.origin через hidden output, RET4. Helper100dfea0 получает output и DWORD3e31d0d4, но второй аргумент игнорирует: копирует G.forward и RET8, а не вычисляет autoaim. Затем W19c=float32(W198+W19c); W1a0=float32(double(fresh now)+0.35). AccuracyVector18c/190/194 здесь НЕ пересчитывается: выстрел использует ранее записанный PreThink вектор, несмотря на уже увеличенный CurrentKick. Не заменять его функцией от нового kick.

Вызов10088ca0 с ECX=P передаёт 17 DWORD/RET44h: hiddenOut*, count1, sourceVec3, directionVec3, spreadVec3=W18c..194, distance8192, kind3, tracerFrequency2, damage=CVTTSS2SI(float[10226858]), attacker=V, seed=P2288. Выходной spread не читается. Политика трассировки/урона/игнорируемого tracerFrequency — в bullet-traces, а не произвольное SDK предположение. После вызова EmitSound100fc9f0(owner edict,channel1,"weapons/vp70/vp70_fire.wav",1,0.8f,0,100), затем ViewKnock100f9100(P,3.0f). P2298=1, P22a0=float32(double(fresh now)+0.2).

В конце INC DWORD W1f8, signed compare >=3→возврат. Если <3: virtual8(float bits3cdd2f1b, около0.027s), ПОСЛЕ scheduler W78=10084ce0. Concrete weapon scheduler1011f680 получает G.time через x87 ST0 helper1011ab20, FADD delay, FSTP float32, пишет одинаковое значение W58 и WV.nextthink104, RET4. Он не вызывает Shoot немедленно. На третьем выстреле/guard/dry path тело не очищает старый W78; фактическое исполнение engine queue и отмена при внешней смене оружия остаются отдельной границей. Отрицательный/необычный burst counter не clamp-ится, инкремент имеет 32-bit wrap; правило «ровно три» требует корректной внешней инициализации/состояния.

## 0x10084880 — CVP70_PrimaryAttack_EventAndBurstStart

Запускает событие основной атаки и первый шаг очереди, затем выставляет задержки. Расширяет прежнюю REVIEW native порядком, dry/reload ветвями, event ABI и связью Shoot→Think; старые evidence refs сохранены.

ECX=W, plain RET. Один начальный now сравнивается с W1cc и W1d0 через COMISS(deadline,now)/JA: ordered future запрещён, equality/NaN проходят при masked FP exceptions. Затем W128/W140 должны быть0. Signed W1f8>=3 сбрасывает counter0; 0/1/2 и отрицательные значения сохраняются. Signed clip<=0: при W1b8==0 virtual1c0 Reload и выход; иначе virtual198(ironsights?11:5,1,0), virtual190, W1d0=W1cc=float32(double(fresh now)+0.8), W1d8=float32(double(ещё fresh now)+0.8). Tertiary deadline здесь не меняется; EmptyClickTime gate из Shoot отсутствует.

Clip>0: сохранить P2814; MakeVectors(V.v_angle); virtual228(source); local=G.up*32+source. PlaybackEvent API[10223134] получает 12 DWORD: flags=(saved ViewValue!=1), owner edict, zero-extended WORD event10231f50, float delay0, origin=&V.origin, angles=&local, fparam1/2=0, iparam1=W168, iparam2=0,bparam1/2=0. Аргумент с API-именем angles реально содержит source+up32 (позиционный вектор), его нельзя «исправить» на углы при реверсе.

После события direct Shoot10084ce0; затем независимо от успешности/водного отказа Shoot W1cc, W1d0, W1d4 получают float32(double(fresh now)+0.55), каждый с отдельным чтением времени; W1d8=float32(double(fresh now)+0.6). Scheduled Shoot не повторяет этот PlaybackEvent и не проверяет эти attack deadlines. Интервал0.55 — внешний cooldown, не интервал между пулями очереди.

## 0x10084c20 — CVP70_SecondaryAttack_DeferredMelee

Планирует удар оружием через Think игрока, воспроизводит melee анимации и задерживает следующую атаку. Самостоятельной трассировки попадания и расхода патрона в теле нет.

ECX=W, plain RET. W1cc/1d0 COMISS/JA относительно одного now; W128/W140==0, BYTE W178==0. Затем именно OWNER virtual8(float bits3e99999a,0.3f), и после него заново прочитанный P78=100f9790 (WeaponMelee). Player slot8=1000e1f0 передаёт(delay,0) в slot4=10017110: это parent-aware scheduler, не тот же helper, что у VP70. Подробный clock/MoveWith выбор — в сохранённом scheduler contract.

Далее player animation100ea240(P,"vp70_melee",0), weapon virtual198(21,1,0). Один fresh now+1.0 через ADDSS записывается W1d8,1d0,1cc в этом порядке; W1d4 не меняется. Не приписывать этому телу механику deferred WeaponMelee, разобранную в отдельном пакете.

## 0x10085700 — CVP70_TertiaryAttack_IronsightsToggle

Обрабатывает нажатие secondary-button bit40 для переключения ironsights с учётом ironsights_toggle; изменяет BYTE состояния перед вызовом callback включения/выключения.

ECX=W, plain RET. W1cc/1d0/1d4 COMISS/JA с одним now; W128/W140==0; BYTE[P22b0]&40 должен быть ненулевым. CVarGetFloat("ironsights_toggle") сужается из ST0 в float32. UCOMISS0/LAHF/TEST AH,44/JP: ненулевое или NaN допускает toggle, только ordered zero при уже ненулевом W178 возвращает. При нулевом cvar и W178==0 включение всё ещё допускается.

new W178=(old BYTE==0), записать до callback; old0→virtual12c=10083cd0, old!=0→virtual130=10083a00. Здесь нет локальных timer stores, сброса buttonPressed или обработки отпускания кнопки. Полное содержимое этих двух callbacks и hold-mode release — дальнейшая очередь; нельзя объявлять весь ironsights lifecycle закрытым одним entry.

## 0x10083850 — CVP70_RandomIdleAnimation

Выбирает редкую idle анимацию18/19/20 при незаблокированном оружии. Имя аналитическое: полный body разобран, но точный внешний caller/периодичность вызова здесь не установлен.

ECX=W, plain RET. Один now; W1cc/1d0/1d8 COMISS/JA guards, затем W128/W140==0 и BYTE W178==0. RandomLong(0,599) должен вернуть ровно50; только тогда второй RandomLong(0,2). Для результатов0/1/2 и clip!=0 вызывается virtual198(18/19/20,1,0). Clip check после обоих RNG, так что clip0 не исключает потребление случайных чисел. Отрицательный clip тоже проходит сравнение !=0. Неожиданный RNG result возвращает без animation. Native EAX после SUB в ветке2 равен0, откуда берётся третий аргумент animation.

Нет локальной записи idle/attack deadline или scheduling, и нельзя выводить вероятность в секунду без внешней частоты вызова. Slot1c4 другой функции не доказывает, что это тело само является virtual WeaponIdle.

## 0x100839c0 — CVP70_HolsterAnimation

Concrete virtual14c воспроизводит sequence3 и задаёт player next-attack delay0.5. Внутри этого тела нет очистки Think, сброса burst counter или отсоединения owner.

ECX=W, plain RET, stack args не читает. Вызов virtual198(3,1,0), затем из fresh now вычисляется float32(double(now)+0.5), пишется P308. Нельзя добавлять сюда аргумент portable SDK Holster или утверждать, что внешний lifecycle отменяет очередь: это требует разбора caller и base dispatch.

## 0x10083600 — CVP70_GetClassPtr

Фабрика CVP70: при существующем private pointer возвращает его неизменённым; иначе запрашивает allocation200h, на успехе записывает vptr101be1a4 и pev. RTTI подтверждает CVP70; полноценной инициализации burst/ammo/spread здесь нет.

Cdecl(entvars*), full EAX pointer, plain RET. NULL input→CreateEntity API10222f9c; если результат nonnull, pev=edict+80. Если engine вернулNULL, оставшийсяNULL pev всё равно разыменовывается по+20c. Если pev.edict!=NULL и edict.private+7c!=NULL, возврат существующего pointer без class check/vptr/pev rewrite. Иначе PvAllocEntPrivateData(edict,0x200), даже если edictNULL.

На successful new: object[0]=101be1a4; object[4]=pev, возврат. При allocatorNULL native10083654 XOR EAX,EAX;10083656 MOV[EAX+4],ESI — реальная запись по адресу4, не безопасный NULL return. Ghidra-представление не должно смешивать reuse с failure. Native не содержит memset/Spawn; внешнюю zero-initialization или дальнейшую настройку здесь не предполагаем.

## 0x100857f0 — weapon_vp70_ExportFactoryThunk

PE export weapon_vp70 (ordinal840) — пятибайтовый tail JMP10083600. Передаёт исходный аргумент фабрике и её EAX/ABI, без собственной инициализации или вызова Spawn.

Переход подтверждён относительным displacement E9 и export directory, а не только именем из C comment. Связь map classname с CVP70 подтверждает фабрика/RTTI; доступность предмета на конкретной карте и engine dispatch не проверялись.

# Очередь после этого пакета

Закрыта передача ранее рассчитанной accuracy в VP70 shot, порядок shell/Particle/event/shot/sound/Think и локальные attack/holster/factory тела. Открыты полный VP70 Spawn/Precache/Deploy/Reload/ironsights callbacks, инициализация/внешние writers W1f8/W1fc, skill damage и event producers, caller random-idle, отмена Think при внешнем lifecycle, клиентский event и runtime parity. Глобальные PreThink kick latches не объявлены per-player и их reset этим пакетом не решён. Другие weapons и полное восстановление игры остаются отдельной работой.
