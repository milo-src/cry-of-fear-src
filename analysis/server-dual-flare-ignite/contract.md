# Dual flare: обработчик кнопки и отложенное зажигание

Pass135. Один новый REVIEW10031ab0 и полное native уточнение прежнего FlareDoIgnite100317c0. Прежняя карточка дословно архивирована в prior-review.txt, её evidence paths сохранены. Server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Полные primary C/ASM и отдельный native producer sk_flare_burn_time; статический анализ без запуска игры. W=CDualWeapon, P=[W+160], F=найденный weapon ID13, FV=[F+4], G=*10223188. Смещения hex.

## 0x10031ab0 — CDualWeapon_FlareAction

Для mode0 выбирает зажигание либо анимацию убирания фальшфейера с назначением ThrowRemove; mode1 немедленно игнорируется. Сам projectile не создаётся и ammo не списывается.

Thiscall ECX=W, один stack DWORD mode с проверкой только младшего BYTE, RET4. Последовательность guards: BYTE(mode)!=0→return; P==NULL→return; COMISS W1d0 против globals.time, JA→return только для ordered deadline>now; затем FindWeaponById100e0310(P,13), NULL→return. При masked unordered NaN JA не срабатывает. Native mode0 соответствует main route10035800/W200, mode1 — вспомогательному10034480/W204, согласно двум ранее разобранным ID tables. Верхние байты mode не учитываются: например256 имеет lowBYTE0. Нет собственных input-button, ammo, waterlevel, stamina, alive, active-item, W128 или W140 guards. Внешний ItemPostFrame/route может добавлять условия, но этот body их не содержит.

Если signed FV.iuser1(+248)>0 (не только1: также2 и другие положительные), вызвать W.virtual198(8,1,0); затем W.virtual8(0.9f), после scheduler записать W78=10036100 ThrowRemove. После возврата вычислить T=float32(double(fresh now)+1.5) и записать W1d8=T, W1d0=T; только затем BYTE F1f8=1. F остаётся сохранённым pointer через callbacks. Это отличается от Holster порядком F1f8 относительно timers и отсутствием player next-attack store. Vtable101ad704 связывает scheduler+8 с1011f680 и animation+198 с1011f5d0; scheduler пишет W58/WV.nextthink104, а не вызывает Think немедленно.

Если signed FV.iuser1<=0, включая отрицательные: W.virtual8(float32(0.86), immediate3f5c28f6); затем W78=100317c0 FlareDoIgnite; затем W.virtual198(15,1,0). После animation вычислить T=float32(double(fresh now)+1.5), записать W1d8 и W1d0. Здесь F1f8 не изменяется. В обеих ветках не обновляются W1cc/W1d4/P308 и не вызывается общий Attack/Holster. Scheduler предшествует pointer assignment, поэтому точный порядок следует сохранять при реконструкции.

Нет повторного guard на owner/F/state после callbacks и нет собственной отмены global R118/11c. Состояние F.iuser1 не изменяется самим launcher. Реальное зажигание отложено, а положительное state назначает cleanup10036100, не прямой бросок физической сущности. Производитель полёта/списания ammo и его связь с F1f8 остаются отдельным вопросом; нельзя вывести их из названия анимации.

## 0x100317c0 — CDualWeapon_FlareDoIgnite

Зажигает найденный фальшфейер, используя sk_flare_burn_time для срока горения, затем запускает два звука и четыре эффекта на viewmodel двойного оружия.

Native export ?FlareDoIgnite@CDualWeapon@@QAEXXZ, ordinal128. Thiscall ECX=W, без stack args. Сначала FindWeaponById100e0310([W160],13) БЕЗ предварительного owner NULL guard; если найденный F==NULL, plain RET. При успехе F фиксируется в EDI, W в ESI. Собственных повторных проверок ammo, iuser1, waterlevel, active item, deadline или F1f8 нет. Если callback исполнился при уже изменённом состоянии, он всё равно выполняет описанные effects.

FV.radsuit_finished208=float32(global10226730+now) через ADDSS, затем FV.iuser1=1. Producer100af868 PUSH literal101cda24 "sk_flare_burn_time"→100fc6c0→FSTP global10226730 at100af872 подтверждён байтами и skill-writes.tsv. Это закрывает прежнее «длительность неизвестна»: значение берётся из skill refresh для этой cvar, а не жёстко задано здесь. Текущее значение cvar и все альтернативные writers этим окном не доказываются; clamp/finite/positive guards в consumer отсутствуют.

После срока/state вызывает emitter100fc9f0(current P.edict,channel0,"weapons/flare/flare_ignite.wav",1.0f,0.8f,flags0,pitch100), затем fresh current P.edict,channel1,"weapons/flare/flare_burn.wav",0.3f,0.8f,0,100. Два обычных cdecl calls с семью аргументами; звук не наблюдался в runtime. После второго sound F1fc=float32(double(fresh now)+6.9), затем current P5d0|=10h без условного test. В отличие от burn expiry по skill эта6.9 — интервал повторного burn sound, согласно связанному ItemPostFrame consumer. Original native roundings различаются: expiry ADDSS, sound deadline double add→float.

Затем четыре отдельные Particle messages. Каждый MessageBegin(dest1,ID=*10226490,origin0,current P.edict); payload SHORT IndexOfEdict(W.pev.edict), STRING effect, BYTE1, STRING model, SHORT attachment. Источник entity index — W, а не F или P. Model в КАЖДОМ сообщении заново определяется после BYTE1: F.custom_v_model16c!=0 → свежий G.stringBase+offset, иначе models/weapons/flare/v_flare.mdl. Это не W16c/W208 и не один cached string для всей серии.

| Порядок | Effect | Attachment |
|---:|---|---:|
| 1 | aurora/signal.aur | 0 |
| 2 | aurora/blacksmoke.aur | 0 |
| 3 | aurora/flare_sparks.aur | 0 |
| 4 | aurora/flare_glow.aur | 2 |

P/W.pev и F.model перечитываются после engine callbacks, F pointer остаётся первоначальным; NULL/lifetime guards не повторяются. Первые три MessageEnd — calls10223004; последний является tail JMP [10223004] после восстановления EDI/ESI/ESP, а не сложной jump table. Предупреждение Ghidra "Could not recover jumptable" здесь не означает неизвестный набор игровых branches. Нет собственного animation call в Ignite, потому что launcher уже передал15. Нет model creation/precache, actual projectile throw, расхода ammo, изменения F1f8/F1fa, W78 reset или R state reset.

Связаны route→mode0 launcher→отложенный Ignite/ThrowRemove и skill producer→expiry. Открыты фактический projectile launch и списание ammo, lifecycle найденного F между callback-этапами, global right save caller/lifetime, client Particle interpretation и runtime scheduler. Уточнение существующего Ignite не увеличивает число разобранных файлов повторно.
