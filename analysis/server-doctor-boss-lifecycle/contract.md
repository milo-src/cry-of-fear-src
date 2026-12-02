# DoctorBoss: создание, повторная инициализация и два пути входящего урона

Статический оригинальный server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Семнадцать новых полных C entries сверены с полными native телами. Target не исполнялся; игровые исходники и ресурсы не менялись. C — сохранённый псевдокод Ghidra, не восстановленный оригинальный C++. Все адреса/смещения hexadecimal; обычные значения и размеры в пояснениях указаны отдельно.

`capture.py` воспроизводит bounded objdump и закрепляет оригинальные байты, EAT, RTTI, три vtable prefix, два switch table, native field descriptors и ссылки на прежние исследования. `verify.py` проверяет bytes и ключевые семантические anchors независимо от capture mapper. Наличие REVIEW означает разбор указанного тела, а не доказанную работоспособность всей игры.

## Карта связей и ABI

```text
monster_doctorboss → factory1002c950 [Pass145]
  → Spawn1002e940 → Precache1002e7a0 → MonsterInit100c0200
  → player-init slot118 = 1002e850 (ignored player argument)
  → Think1002d800 / Decide1002ca30 [Pass146–147]
  → TakeDamage1002eb40 [Pass146]

doctor_helper →1002ed40→factory1002c9b0→Spawn1002ea90
  → TakeDamage1002ec50
     → retreat owner boss if shooting
     → inherited monster damage ON HELPER
     → copy helper health TO OWNER, preserve damage return
  → Killed1002d7f0 = RET8 only

cof_doctorshoot →1002f010→factory1002ed60→Spawn1002edf0
  → TraceAttack1002ee70
     → strict-future cooldown rejection
     → first monster_doctorboss + box/activity match
     → cooldown now+1; boss.iuser2=1
     → boss.TakeDamage(attacker,attacker,damage,bits)
     → blood wrapper10117770 (independent of damage return)
```

RTTI связывает `101acc64` с CDoctorBoss, `101ad144` с CDoctorHelper, `101ad38c` с CDoctorBossShoot. Сохранены префиксы, не предполагаемые полные размеры классов/vtables. Concrete slots:

| Slot | DoctorBoss | DoctorHelper | DoctorBossShoot |
|---|---|---|---|
|2c Spawn|1002e940|1002ea90|1002edf0|
|30 Precache|1002e7a0|1000df90|1002ede0|
|38 Save|100c1ec0|100c1ec0|10102ac0|
|3c Restore|100c19a0|100c19a0|10102850|
|40 ObjectCaps|1000df20|1000df20|1002edd0|
|50 Classify|1002ca10|1002ca20|1002edc0|
|60 TraceAttack|1008c4d0|1008c4d0|1002ee70|
|64 TakeDamage|1002eb40|1002ec50|100172b0|
|6c Killed|1002d770|1002d7f0|inherited, not reviewed here|
|118 player-init callback|1002e850|inherited|inherited|
|13c MonsterInit|100c0200|100c0200|not a monster slot claim|
|1c0 SetYawSpeed|1002e930|10014b30|not a monster slot claim|

Slot118 — НЕ Use+e8. Его оригинальное имя не доказано; описательное имя PlayerInit следует из native player caller, разобранного в [unlock-actions](../server-unlock-actions/contract.md). Переданный player в Doctor callback не читается. Поле **V+1a4 — spawnflags**, не button: это закреплено оригинальным ENTVARS descriptor. Object+14 — m_pMoveWith, object+208 — m_flFieldOfView, +224 — m_MonsterState, +31c — m_bloodColor. Имена pev.owner19c, teleport_time1b8, iuser1/2 248/24c также взяты из descriptors.

## 0x1002c9b0 — CDoctorHelper_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX private object; выделяет 368h bytes и устанавливает vptr101ad144. Уже существующий edict.private возвращается без проверки класса и без повторной инициализации.

При NULL V вызывает engine CreateEntity10222f9c, при успехе V=edict+80h. Затем читает V.edict20c; если edict и его private7c ненулевые, возвращает private. Иначе вызывает AllocEntPrivateData10223044(edict,368h). На success пишет только object.vptr и object.pev+4; zero-fill самим этим кодом не выполняется. CreateEntity failure оставляет NULL V для следующего dereference; allocation failure делает XOR EAX,EAX и запись [EAX+4]=V. Это native ошибочные пути, не безопасные NULL returns. Factory не вызывает Spawn, не назначает owner и не копирует здоровье босса.

## 0x1002ca10 — CDoctorBoss_Classify4

Полное тело MOV EAX,4; RET. Concrete boss virtual50 возвращает полный integer4 без чтения объекта.

Нет проверки текущего состояния, HP, classname, owner или флагов. Числовой class ID сохранён как4; это не вывод о поведении всех relationship consumers и не boolean1.

## 0x1002ca20 — CDoctorHelper_Classify0

Полное тело XOR EAX,EAX; RET. Concrete helper virtual50 возвращает полный integer0, не значение Classify владельца.

ECX и поля не читаются, вызовов и побочных эффектов нет. Отсутствие собственной классификации не означает отсутствия collision/damage: Spawn и TakeDamage имеют отдельные реальные реализации.

## 0x1002d7f0 — CDoctorHelper_KilledNoOp

Полное native тело — единственная инструкция RET8. Concrete helper virtual6c игнорирует два DWORD аргумента Killed и не вызывает смерть владельца или базовый Killed.

Не меняет health/deadflag/think/solid, не удаляет объект и не отправляет targets. EAX не определяется этим телом, поэтому нельзя превращать его в return0. Это важно для последующего копирования health из helper в owner после inherited TakeDamage: отдельного вызова boss.Killed в1002ec50 нет.

## 0x1002e850 — CDoctorBoss_PlayerInitResetBoxAndAcquireTarget

ECX=B, один игнорируемый stack DWORD, RET4; concrete slot118. Назначает B370(box)=2, B380(shot deadline)=raw current time и полностью заменяет V.spawnflags1a4 значением80h. Это не Use и не запись state3a0=2.

До записей сравнивает B368 сNULL; flags переживают промежуточные MOV. Только если исходный target былNULL, ищет первого classname player10118460, требует nonNULL и virtuald0()!=0, затем вызывает100125e0(player.pev); nonNULL private сохраняет в B368. Переданный player argument не используется. При ненулевом старом B368 не проверяет его alive/lifetime и не выбирает нового. Нет schedule/MonsterInit, сброса death latch36c, reload384, selector39c, ammo398, state3a0, animation deadline378 или decision deadlines37c/388. Повторный callback не равен новому Spawn.

## 0x1002e930 — CDoctorBoss_SetYawSpeedZero

ECX=B, RET; concrete virtual1c0. Читает B.pev+4 и пишет полный DWORD0 в V.yaw_speed+b0.

Не меняет angles, ideal_yaw или скорость движения, не вызывает inherited setter. NULL object/pev не защищены; возвращаемый EAX после MOV — pev pointer, а не заданный success result.

## 0x1002e940 — CDoctorBoss_SpawnModelHealthAndMonsterInit

ECX=B, RET; concrete Spawn2c. Сначала snapshot vptr, BYTE B3a4=0, затем saved virtual30 Precache. Выбирает custom V.modelb8 при ненулевом string_t, иначе models/doctor_boss.mdl; engine SetModel(V.edict,path), затем SetSize1011a030 с mins(-16,-16,-36), maxs(16,16,36).

После callbacks с повторным pev чтением: V.solid10c=0, V.movetype108=4, B.m_bloodColor31c=-1, V.health164=floatglobal102267d0. Сравнивает B368 сNULL ДО следующих MOV: B.m_flFieldOfView208=.5f, B.m_MonsterState224=0, B370=2, B380=rawnow. Только исходноNULL target запускает тот же first-player/predicate/private chain, что1002e850. Затем V.spawnflags1a4=80h целиком и свежий virtual13c=100c0200 MonsterInit. Значения solid0/movetype4 соответствуют SDK SOLID_NOT/MOVETYPE_STEP, но итоговый объект ещё зависит от inherited callbacks.

MonsterInit уже разобран отдельно: в частности эффекты0/takedamage2, max_health из текущего health, route/schedule/enemy reset, bone initialization, отложенный MonsterInitThink и MonsterUse. Spawn не вызывает Think немедленно. Здесь не присваиваются B36c, B384, B388, B398, B39c или B3a0; нельзя добавлять их обнуление в точную реконструкцию этого тела либо считать allocation zero-fill доказанным самим factory. Значение global health и complete reset/save lifetime этих полей остаются отдельными producer-задачами.

## 0x1002ea90 — CDoctorHelper_SpawnCollisionAndHealth

ECX=H, RET; concrete Spawn2c. Без отдельного вызова Precache безусловно SetModel models/doctor_boss.mdl, затем SetSize с mins(-16,-16,-36), maxs(16,16,36). Custom model string_t здесь игнорируется.

SetModel получает2args, SetSize3args; оба cdecl call очищаются совместным ADD ESP,14h. Далее V.solid10c=3, V.movetype108=4, H.m_bloodColor31c=247, H.m_MonsterState224=0, V.health164=floatglobal102267d0, свежий virtual13c=100c0200 MonsterInit. SDK соответствия — SOLID_SLIDEBOX/MOVETYPE_STEP. HP берётся из global, не из текущего owner. Owner не назначается, первая helper own Precache не вызывается, boss-only extras за368h не принадлежат выделению helper. Порядок и последствия inherited MonsterInit см. отдельный [init-контракт](../server-monster-initialization/contract.md).

## 0x1002ec50 — CDoctorHelper_TakeDamageAndMirrorHealthToOwner

Thiscall(H,inflictor*,attacker*,float damage,int bits), RET10h, полный EAX результата. Разрешает V.owner19c→edict.private7c; при NULL любого из этих двух pointers возвращает0. Owner private принимается за boss без classname/RTTI проверки.

Если owner.B3a0==1 и boxB370 в1..4, switch1002ed24 выбирает boxNgetback; вызов1002e8c0 идёт с ECX=OWNER, затем owner.state3a0=0, RandomFloat(1,2.5) ST0 + свежий now через x87→owner.B37c. При invalid box эти retreat/timer операции пропускаются. Затем независимо от такого перехода BYTE owner.B3a4=1 и прямой inherited1008bc50 вызывается с ECX=HELPER и исходными четырьмя arguments. Это не boss.TakeDamage и не проверка boss.iuser2.

После base call, независимо от его EAX, заново читает helper.pev и cached owner.pev, rawDWORD helper.health164 копирует в owner.health164; сохраняет base EAX и RET10h. Owner pointer удерживается через callback без повторной lifetime/type проверки. Нулевой base result не откатывает retreat/flag/health mirror. Нет pain helper, прямого boss.Killed, собственного owner damage call либо условного копирования только положительного HP. Helper Killed bound к no-op1002d7f0; остальные side effects inherited damage описаны в [monster-damage](../server-monster-damage/contract.md).

## 0x1002ed40 — Export_doctor_helper_PrivateFactory

PE export doctor_helper: native тело — E9 tail jump в1002c9b0. Передаёт исходный cdecl entvars pointer и полный EAX factory вызывающему.

Не имеет отдельного constructor/Spawn, не меняет stack ABI. Раскрытый factory body в Ghidra не является вторым выполнением factory; единственный native переход закреплён вместе с EAT.

## 0x1002ed60 — CDoctorBossShoot_ResolveOrAllocatePrivate

Cdecl(entvars* V), full EAX; выделяет ECh bytes и устанавливает vptr101ad38c CDoctorBossShoot. Существующий edict.private возвращает без проверки класса.

Native flow совпадает с1002c9b0, кроме allocation size и vptr: NULL V→CreateEntity→edict+80; V.edict20c/private7c; AllocEntPrivateData(edict,ECh); success пишет vptr и pev. Нет собственного zero-fill, Spawn, health/box/cooldown initialization. CreateEntity failure ведёт кNULL V dereference, allocation failure кзаписи[0+4], а не кбезопасному returnNULL. Размер allocation не означает сохранение всех ECh bytes сериализатором.

## 0x1002edc0 — CDoctorBossShoot_Classify0

Concrete virtual50: XOR EAX,EAX; RET. Полный integer0 без чтения объекта и без побочных эффектов.

Этот method отдельный от helper1002ca20, хотя bytes совпадают. Нет делегирования boss/owner и нет условия на iuser1/iuser2, damage или classname.

## 0x1002edd0 — CDoctorBossShoot_ObjectCapsZeroAfterParentCall

ECX=S, RET, full EAX0; concrete virtual40. Читает S.m_pMoveWith14; при nonNULL вызывает parent.virtual40() с ECX=parent, игнорируя результат.

После обоих путей XOR EAX,EAX. Не возвращает parent caps, не делает OR/AND с его flags и не использует V.owner. Parent callback side effects сохраняются, NULL parent просто пропускает callback; защиты от циклов/lifetime нет. Совпадающее поведение другой family задокументировано в [toggle-persistence](../server-toggle-persistence/contract.md), но здесь отдельный native entry.

## 0x1002ede0 — CDoctorBossShoot_PrecacheRicochetSound

Concrete virtual30, ECX не читается, RET: PUSH doc_ai/bar_ricochet.wav; CALL10116a30; POP ECX; RET. Предзагружает один sound resource.

EAX результата sound precache сохраняется, не проверяется; model precache, playback и изменения объекта отсутствуют. Само наличие этой строки не доказывает ricochet playback:1002ee70 после принятого попадания вызывает blood wrapper, а не эту sound-функцию.

## 0x1002edf0 — CDoctorBossShoot_SpawnInvisibleDamageBrush

ECX=S, RET; concrete Spawn2c. Сначала virtual30 Precache, затем V.takedamage170=1.0, V.solid10c=4, V.movetype108=7, V.effects118=80h целиком и V.teleport_time1b8=rawnow.

SDK соответствия: DAMAGE_YES, SOLID_BSP, MOVETYPE_PUSH, EF_NODRAW. Затем engine SetModel(V.edict,G.stringbase+V.modelb8), ADD ESP8; нет fallback model, проверки нулевого model string_t или собственного SetSize. iuser1(box) не выбирается, boss pointer не кешируется, собственного Think/Use не ставится. Cooldown deadline стартует ровно now; equality допускается TraceAttack, если callbacks не изменили поля.

## 0x1002ee70 — CDoctorBossShoot_TraceAttackGrantBossDamage

Thiscall(S,attackerEntvars*,float damage,Vector direction by value,TraceResult*,int bits), RET1ch. EBP+8 attacker,+c damage,+10/14/18 directionXYZ,+1c trace*,+20 bits. Ghidra показывает лишь два обычных arguments и скрытые stack vars: точный ABI восстановлен из native pushes/RET1ch и concrete TraceAttack slot60.

Первый guard COMISS(V.teleport_time,now)/JA отклоняет только ordered strict future; equality, прошлое и unordered NaN проходят при masked FP exceptions. Затем FindFirst(0,"monster_doctorboss") вызывается ДО проверки attacker classname. Сравнение case-sensitive exact доNUL: если G.stringbase+attacker.classname равно monster_doctorboss, выйти. Attacker pointer не проверяется наNULL. После сравнения требуется nonNULL найденный объект, затем1002c950(found.pev), nonNULL result. Это выбор первого босса по classname, не owner и не ближайшего; factory сохраняет свой unvalidated-private/failure контракт.

V.iuser1 читается свежим послеfactory. DEC;unsigned>3 отбрасывает всё кроме1..4, switch1002eff8 выбирает boxN. В каждой ветви1002d690(B) должен дать N(shoot) либо, после ВТОРОГО вызова если первый неN, N+4(getup). Классификатор читает B.m_Activity214; это не body/sequence номер и не простое сравнение B370 сiuser1. Hidden/getback/run и invalidbox сразу завершают callback без изменения cooldown или permit.

При допуске свежий floatnow +1.0 через ADDSS записывается в selfV.teleport_time. Затем bossV.iuser2=1 ДО fresh boss.virtual64(attacker,attacker,damage,bits): inflictor и attacker один и тот же input entvars*, не shoot brush. Damage amount и bits сохраняются без scaling; direction и trace не передаются в TakeDamage. EAX damage callback полностью игнорируется; cooldown/permit не откатываются при возврате0.

После callback fresh boss.pev.velocity20/24/28 копируется by value, и10117770 получает (trace+14=&vecEndPos, &inputDirectionXYZ,247,50,bossVelocity). Проверки traceNULL, actualhit, lifetime boss или результата damage нет. В уже разобранном [event-effects](../server-event-effects/contract.md)10117770 игнорирует direction pointer; color/count — gates, не прямые визуальные параметры; при допуске запускается aurora/blood_shot.aur. Поэтому вызов не доказывает появление крови на экране и не является ricochet sound playback.

Связь с1002eb40 изPass146: shoot-state path потребляет iuser2 (сбрасывает0), но getup classifier>4 входит в pain→base damage без чтения/сброса permit. Значит этот callback способен оставить iuser2=1 после getup попадания; это установленный порядок исходного binary, не исправленная новая логика. Параметры каждого shoot brush имеют собственный one-second cooldown. Несколько brush и другие writers permit/box не исчерпаны этим пакетом.

## 0x1002f010 — Export_cof_doctorshoot_PrivateFactory

PE export cof_doctorshoot: native E9 tail jump1002ed60. Прозрачный cdecl factory entry без отдельного Spawn.

Передаёт исходный stack argument и EAX результата, дополнительных checks и writes нет. Inlined decompiler view не означает дополнительную native реализацию; конкретный EAT target и JMP сверены по PE.

## Сохранение и оставшиеся границы

Concrete boss/helper Save/Restore указывают прямо на уже разобранные CBaseMonster100c1ec0/100c19a0; Shoot — на CBaseDelay10102ac0/10102850. Собственного derived Save/Restore между этими slots и inherited routines нет. Это привязка маршрута, не доказательство корректного восстановления всех Doctor extras или runtime lifetime. Состав inherited descriptors и restoration callbacks следует читать в [scheduler](../server-monster-scheduler/contract.md) и [toggle-persistence](../server-toggle-persistence/contract.md); восстановление rawtarget, полей368..3a4 и глобального counter10222e14 не объявлено закрытым.

Закрыты17 полных local bodies, including Spawn/player-init/SetYawSpeed/Classify, helper damage/no-op death, shoot factory/Spawn/TraceAttack/ObjectCaps/Precache. Из текущей очереди можно убрать неопределённость об одном producer boss.iuser2 и о slot118 как предполагаемом Use. Открыты helper owner assignment/spawn callers, map brush iuser1 setup, полный producer graph permit, player5b0 selector, health/damage globals102267d0/d4/d8, начальное заполнение остальных Doctor fields, raw target/global counter lifetime, сохранение/загрузка и runtime parity. Старые contract/REVIEW являются историческими снимками и здесь не переписываются.
