# CBookSimonSledgehammer — кувалда, урон, смерть и flare Think

PASS260: 15 полных существующих C и 15 native bodies (2834 байта) оригинального server hl.dll. SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Свежие15 REA procedure_info, независимые PE/ABI audits и переносимые проверки. DLL не загружалась и не исполнялась. Это статический REVIEW сохранённого декомпилята, не восстановленные собираемые оригинальные исходники и не проверка игрового соответствия.

## Быстрый маршрут

`monster_booksimonsledgehammer10025230 → factory10024680 → vptr101aacb8 → Spawn/MonsterThink/HandleAnimEvent/TakeDamage/Killed`. Это отдельный класс, не обычный CBookSimon. RTTI COL101f9510/TypeDescriptor1021cb9c содержит `.?AVCBookSimonSledgehammer@@`; allocation368h. Bounded vtable pointer run+0..240 содержит13 собственных entries из этого пакета; ещё2 — factory/export. Save100c1ec0/Restore100c19a0 наследуются: собственную таблицу сохранения здесь не выдумывать. Полный состав всех nonvirtual методов из одного vtable run не следует.

M=this, V=[M+4], G=*10223188, S=[G+98]; адреса/offsets/masks hex, явно подписанные значения decimal. Виртуальные слоты:54 DeathNotice;64 TakeDamage;6c Killed;11c HandleAnimEvent;134 MonsterThink;13c MonsterInit;144 BecomeDead;170/174 range predicates;1b0 SetActivity;1c0 yaw;1dc IgnoreConditions. Метод134 — именно MonsterThink, НЕ PrescheduleThink. Поля native ENTVARS отличаются от стандартного SDK layout; в частности V160=renderfx,V168=frags, не body/max_health. Числа надёжнее догадок о названиях.

## Поля и связи

| Поле | Роль здесь |
|---|---|
| M184 | enemy EHANDLE; getter получает адрес поля, не M |
| M214 / M218 | actual/ideal activity; SetActivity сохраняет original requested |
| M224 / M228 | actual/ideal monster state |
| M2ec low bit80 | memory latch первого Killed |
| M200 bit04000000 | выбор attacker-private счётчика670 или674; названия счётчиков не доказаны |
| M330 / M334 | inherited trigger condition / trigger target; очищаются после FireTargets |
| M350 | ненулевой Classify override |
| V248 | iuser1 — flare latch |
| V1b8 | teleport_time переиспользован как deadline звука flare |
| V1d8 | message — имя связанной damage target |
| V19c / V20c | owner edict / containing edict |
| V12c / V134 | sequence / frame |

Подробные независимые audits: audit-combat.md (4тела/998байт), audit-behavior.md (3/1255), audit-lifecycle.md (8/581). Их формулировки «outside this subtask/no fixture yet» относятся к границе соответствующего первичного аудита; ниже сводный контракт, verify.py и fixture reports задают итоговый scope. Все primary C прочитаны целиком, не только первые найденные branches.

## 0x10024680 — CBookSimonSledgehammer_EnsurePrivateFactory

Фабрика создаёт либо возвращает private entity размером368h и устанавливает vptr/pev; сохранены оригинальные повторное использование и небезопасные пути отказа.

cdecl(entvars*), plain RET; EBP/ESI сохранены. NULL input вызывает CreateEntity10222f9c и при успехе берёт edict+80. Выбранный pev записывается обратно в слот аргумента. Через pev20c извлекается edict; существующий edict.private7c возвращается без проверки класса и без перезаписи vptr/pev. Иначе PvAllocEntPrivateData10223044(edict,368h=872decimal); успешный результат получает только vptr101aacb8 и +4=pev. Нет constructor chain, Spawn или whole-object memset. CreateEntityNULL ведёт к чтению[0+20c], allocationNULL — к записи[0+4], а не к безопасному возвратуNULL. Это byte-confirmed fault sites, не испытание отказа оригинального движка. Политика allocator/нулевого заполнения внешняя.

## 0x100246e0 — CBookSimonSledgehammer_CheckRangeAttack1_False

Первый range-attack predicate всегда возвращает0 и снимает два входных DWORD; ошибочный noargs-прототип Ghidra не переносить в исходники.

Native XOR EAX,EAX;RET8. ECX и оба аргумента не читаются. Slot170 совместим с `(float dot,float distance)`; функция не запрещает сама по себе melee или весь damage. Отдельный entry, не alias второй функции.

## 0x100246f0 — CBookSimonSledgehammer_CheckRangeAttack2_False

Второй range-attack predicate также постоянно0, с native RET8 и двумя игнорируемыми аргументами.

Slot174; XOR EAX,EAX;RET8. Значения dot/distance и состояние монстра не влияют. Совпадающие5байт не объединять с первым адресом при учёте сохранённых функций.

## 0x10024700 — CBookSimonSledgehammer_ClassifyOverrideOrSeven

Классификация возвращает полный ненулевой override M350, иначе7; никакой проверки диапазона нет.

ECX=M, noargs/RET. EAX7; ECX=[M350]; TEST/CMOVNE. Отрицательные и неизвестные значения override сохраняются. SDK имя7 CLASS_ALIEN_MONSTER полезно для навигации, но не означает человеческую/player классификацию из внешнего вида модели. ECX становится volatile значением поля.

## 0x10024720 — CBookSimonSledgehammer_DeathNotice_KillSelf

Уведомление о смерти дочернего объекта обнуляет собственный HP и вызывает собственный Killed; child-аргумент существует по ABI, но игнорируется.

Concrete slot54 и SDK cbase.h DeathNotice(entvars*) подтверждают роль. ECX=M, RET4, не noargs. Записать V.health164=DWORD0; затем fresh M.vptr и fresh M.pev → M.virtual6c(ownpev,1). Нет TakeDamage, health/dead guard, проверки child/owner или normalised EAX. Numeric gib1 остаётся1. Это объясняет связь owner.virtual54 из чужого Killed, но конкретные map owner/lifetime не доказаны этим телом.

## 0x10024740 — CBookSimonSledgehammer_HandleAnimEvent_MeleeAndExecution

Событие1 наносит обычный удар30; события2/3 после удара1 и звука принудительно обнуляют HP цели и вызывают её Killed. Другие события делегируются базовому обработчику.

Thiscall(event*), RET4, читает eventDWORD0 безNULLguard. Для1 helper10087950(M,70.0f,int30,bits80,playerOnly0,unused0), для2/3 тот же helper с int1. Пять DWORD, calleeRET14h; PUSH ECX с перезаписью float70 не добавляет шестой аргумент. NULLhit → return без звука/RNG, без base fallback. Только неизвестные events идут в100bf310(M,event).

При nonNULLhit RandomLong102230b0(-5,5)+100decimal даёт pitch. Затем100fc9f0(fresh ownV.edict,channel1,`weapons/sledgehammer/sledgehammer_hitbody.wav`,1.0,0.8f,flags0,pitch). Event1 на этом заканчивается. Event2/3 держат T через callbacks, после звука freshT.pev.health=0, затем T.virtual6c(fresh ownV,1). Не player-only: локальных проверок класса, alive, team нет, playerOnly0. Указатель T после damage/sound не валидируется вновь.

Полный общий melee helper уже в server-monster-melee-geometry/contract.md: hull trace, multiplayer accepted-hit replacement и virtual64 доставка. Возврат pointer не доказывает принятие damage. Numeric80 SDK DMG_CLUB; фактическое решение цели остаётся virtual. Не заменять forced kill простым damage1.

## 0x10024850 — CBookSimonSledgehammer_IgnoreConditions_AddDamageBits

Возвращает унаследованную маску IgnoreConditions, дополненную300h; остальные биты результата сохраняются.

ECX=M, noargs, CALL100bf880;OR EAX,300;RET. Light/heavy damage conditions100|200 из schedule.h, не immunity к HP damage. Base cinematic/hunger logic остаётся по server-monster-controls; нельзя заменить результат константой300. Собственных записей/таймеров нет.

## 0x10024860 — CBookSimonSledgehammer_Killed_StatsOwnerAndCorpse

Первый Killed обновляет счётчик атакующего, посылает уведомление владельцу и готовит труп; повторный вызов прекращается через оригинальный ShouldGib stub. Flare звук здесь явно не выключается.

Thiscall(attackerpev,gibPolicy), RET8. Первый gate lowBYTE M2ec&80. Если установлен: direct1008ac70(M,gibPolicy), всегда0 по original XOR EAX,EAX;RET4, затем return. Сохранённая веткаnonzero к10087940 недостижима при неизменном helper; сам10087940 тожеno-op. Не подменять эти stubs SDK gib-policy логикой.

Первый вызов читает attackerpev20c безNULLattackerguard. NULLedict заменяется PEntityOfEntOffset1022305c(0), не поиском игрока. При edict/private nonNULL вызвать private.virtuald0(); полный nonzeroEAX разрешает INC private670 если M200&04000000, иначе INC674, с DWORD wrap. Имена этих двух счётчиков не доказаны. Далее100befc0(M,classname+S,attackerPrivate), до memory latch; его survival/reward gates уже описаны в server-monster-decisions. Credit не гарантирует выдачу награды.

Сохранить текущийV, OR DWORD M2ec80, sound(capturedV.edict,1,`common/null.wav`,1,.8,0,100). Затем freshV, M180|=100, M228=8; взять ownerV19c, приNULL снова PEntityOfEntOffset(0); nonNULL owner/private получает virtual54(fresh ownpev). Это owner DeathNotice, не attacker callback. Нет защиты от reentrancy: credit/helper проходят до latch.

Далее directShouldGib опять0. Если freshV.flags1a8 lowBYTE&20: M.Touch7c=0 до virtual144 BecomeDead100876d0; после callback перечитатьV. Base BecomeDead может заменить health=max_health*.5 и прочие corpse fields — это не гарантированныйhealth0. Только ordered health<−99 заменяется+0; equality−99 и NaN не меняются. M228=8 повторно;RET8. В отличие от genericKilled отсутствует100177b0 healthbar update. Нет baseKilled call, Think cancellation, deadflag/actualState224 store или удаления entity. common/null channel1 не является stop flare channel3; полного бессмертного/вечного flare поведения из отсутствия stop здесь не следует.

## 0x100249d0 — CBookSimonSledgehammer_MonsterThink_FlareAndBase

MonsterThink при валидном enemy EHANDLE однократно запускает четыре particle эффекта и flare звук; затем повторяет только burn по строгому deadline и передаёт управление общему MonsterThink.

Noargs thiscall; exact tail MOV ECX,ESI;POP ESI;JMP100c0430 в10024c6a, конец24c6f exclusive. Сохранённый Ghidra terminal-call не означает noreturn; это tail call с исходным returnaddress. Общий100c0430 уже разобран в server-monster-initialization, не считать новым неизвестным или PrescheduleThink.

Вначале M.idealActivity218==1 →22decimal, независимо от latch/frags/death. Если V.iuser1=0:10017780(ECX=&M184), именно адрес EHANDLE. Это serial-valid edict bool из server-handles, не enemy alive/visible/player. False пропускает initial effects. True записывает freshV248=1 и freshV.renderfx160=68decimal, ДО callbacks. Body114 не меняется.

Четыре отдельные Particle сообщения в порядке signal.aur,blacksmoke.aur,flare_sparks.aur,flare_glow.aur из aurora/: Begin(MSG_ALL2,runtimeID10226490,NULL,NULL); fresh ownedict→IndexOfEdict; WriteShort(index);WriteString(effect);WriteByte0;WriteString(`models/booksimon.mdl`);WriteShort3;End. Для каждого свой Begin и index; не кешировать/объединять. Native deferred cdecl cleanup не означает дополнительные аргументы MessageEnd. Attachment3 — literal, реальная привязка модели/рендерер отдельны.

После пакетов burn channel3 volume.3 и ignite channel2 volume1, оба attenuation.8 flags0 pitch100, с freshV на каждом. Deadline V.teleport_time1b8=f32(double(freshG.time)+double6.9@101ab018). Это не nextthink и не ADDSS6.9f. Далее всегда freshnow/currentV: ordered now>deadline и V248!=0 → один burn channel3, затем после звука свежие now/V и новый deadline+6.9. Equality/NaN не повторяют; anynonzero latch разрешает, enemy заново не проверяется. Initial и repeat блоки последовательны, не взаимоисключающиеelse. В конце каждого нормального пути base tail, без собственного scheduling. Latch/эффекты здесь не сбрасываются.

## 0x10024c70 — CBookSimonSledgehammer_PrecacheModel

Precache выбирает model из pev либо models/booksimon.mdl и вызывает один общий resource wrapper; свои звуки/particles в этом теле не регистрирует.

Noargs thiscall. V.modelb8 nonzero →S+handle, иначеliteral101aaf68. Единственный cdecl10116990(path), cleanup4 посредствомPOP ECX, incidentalEAX. Нет fallback после resourcefailure и muzzleflash precache обычного BookSimon. Wrapper и фактическое наличие assets отдельны; originalresources не менялись.

## 0x10024ca0 — CBookSimonSledgehammer_SetActivity_RemapAndSequence

Только при ordered нулевом frags выбирает sequence через особое отображение activities, сохраняя исходный requested в actual activity. Успех обновляет sequence info и yaw, отказ пишет диагностическое сообщение.

Thiscall(requested int32), RET4. V.frags168 UCOMISS0/LAHF/TESTAH44/JP: только±0 проходят, nonzero/Inf/NaN return без изменений. На принятом пути idealM2181→22. Unsigned(requested−1)<=29 использует selector10024d98 и четыре targets10024d88; map1→22,3/4→48decimal,30→31, прочие identity включаяnegative/extreme. Rawtables сохранены отдельно от тела, потому что лежат послеRET.

LookupActivity1000e950(M,mapped); freshV; M.actualActivity214=ORIGINALrequested, даже приfailure. Signed sequence>=0 — успех; любойnegative — отказ, не только−1. Если currentV.sequence!=result ИЛИ Mfc sequenceLoops==0, frameV134=+0 иV перечитывается; same+loop сохраняетframe. Затем sequence=result;ResetSequenceInfo1000e9e0(M);freshvirtual1c0 yaw. Reset/yaw выполняются и при same loopingsequence.

Failure: AlertMessage1022303c(1,literal101aaefc,S+currentV.classname,ORIGINALrequested);послеcallback freshV.sequence=0. Нет frame reset/seqinfo/yaw и rollback actual/ideal activity. Буквальная diagnostic string изPE сохранена вevidence.literals (включая конечный LF, byte0A); не нормализовать при реконструкции. Actual MDL activities и выбор RNG внутри общегоlookup не подменять предположением, что mapping равен stored activity.

## 0x10024dc0 — CBookSimonSledgehammer_SetYawSpeedFromCvar

Yaw speed всегда читается из cof_monsterhumanyawspeed, обрезается до signed int32 и снова преобразуется во float; отрицательные/необычные значения не ограничиваются.

Engine CVarGetFloat1022302c, ST0→FSTPf32→CVTTSS2SI→MOVD/CVTDQ2PS→freshV.yaw_speedb0. Noargs/RET, no frags gate/caching. CVTT truncates towardzero; final int→float использует текущий SSE rounding. При maskedinvalid NaN/Inf/outofrange даютINT_MIN→−2147483648f. Функция не устанавливает FPexceptionmask/MXCSR; это не утверждение поведения при unmasked exceptions.

## 0x10024e00 — CBookSimonSledgehammer_Spawn

Создаёт humanoid collision bounds, bodygroups и базовые monster поля; HP по умолчанию50 только для ordered нуля. Последний bodygroup применяется после MonsterInit.

Noargs thiscall, stack16 aligned черезEBX, preservesEBX/EBP/ESI. Virtual30Precache;freshV.model выбирает pooledcustom/default;SetModel10222f50(V.edict,path). Затем CVarGetFloat(`cof_monsterhumanscale`)→ST0→f32→CVTTSS2SI signedk. Maxs=(floatk,floatk,72),mins=(floatNEG32(k),same,0);1011a030(V,&mins,&maxs). Это collision halfwidth, не uniform modelscale. NEG32 до floatconversion,INT_MIN не меняется; negativek/invertedbounds не clamp. Cleanup16 включает прежнийcvararg, не четвёртый boundsarg.

FreshV.solid10c=3, freshV.movetype108=4, M.bloodColor31c=247decimal. SetBodygroup1000eb40(M,0,4), затем(M,1,0), оба integerargs. Послеcallbacks freshhealth; толькоordered±0 →50.0f, nonzero/negative/Inf/NaN сохраняются. V.view_ofs178=(0,0,28),M.fieldOfView208=.5,M.monsterState224=0,M.capabilities304=340h (USE|AUTO_DOORS|OPEN_DOORS). Virtual13c MonsterInit100c0200, затем SetBodygroup(M,2,1) послеbase, без проверки его результата.

Не переносить bossHUD/music/nosimon другого BookSimon. Нет собственного Saveblock, zero-all, явного flare latch/deadline reset. Baseinit scheduling/callback effects уже в server-monster-initialization; начальные stores не обещают итоговые неизменные поля. Ресурсы и model bodygroup validity отдельно.

## 0x10024f70 — CBookSimonSledgehammer_TakeDamage_ImpulseAndLinkedTarget

Только exact damagebits2 добавляет импульс и снижает damage через double0.3. Связанная по message цель получает damage первой, затем всегда вызывается собственный base TakeDamage с тем же effective damage.

Thiscall(inflictorpev,attackerpev,floatdamage,DWORDbits), RET16; полныйEAX base1008bc50, не void/boolean normalization. Нет локального health/alive/frags/immunity gate. CMP bits,2 exact:3/82 обходят специальный блок, несмотря на наличие bit2. Иные flags сохраняют исходный floatpattern; lookup/forward/base остаются.

Exact2 безNULLinflictorguard: delta=ownorigin−((I.absmax+I.absmin)*.5), каждоеSSE действиеf32. Суммаlength²=f32(f32(dy²+dx²)+dz²), затемpromote,doubleSQRTSD,narrowf32; orderednegative radicand вызываетlibm1016be90. Orderedzero length→(0,0,1);NaN идёт в reciprocal1/length иf32component multiply, не вzero fallback. DamageForce10087da0(M,ORIGINALdamage)ST0→f32; freshownV послеcallback; velocity +=direction*force (f32multiplication/addition,XYQWORDthenZ). Effective=f32(double(originaldamage)*double.3@101a1378), неfloat.3 multiply. ПолныйbaseDamageForce ужеразобран, включаяvolume/cap1000 иособыеFPinputs; force происходит до возможного отказа base damage.

На любом пути10118590(NULL,S+V.message1d8), дажеhandle0; resolver поддерживает aliases поserver-targets. NULLT→ownbase. NonNULLT: сначала T.virtual78()→H, затем10118460(NULL,`player`)→P, независимо отH/lethality. FreshownV.health; толькоordered effective>=OWNhealth иH/P/nonzeroH334 запускаютFireTargets(S+H334,P,P,USE_TOGGLE3,0f). Не здоровье T и не attacker-as-player. ПослеFireTargets очиститьsavedH330, затемH334; freshownV. Доcallback очисткинет, inventedreentrancyguard запрещён. При gatefailure сохраняется Vsnapshot передcomparison.

Затем freshT.pev.owner19c=selectedownV.edict20c; T.virtual64(originalI,originalA,locallysavedeffective,originalbits). SavedT/H не перевалидируются послеcallbacks; self/aliascycleguard нет; owner не восстанавливается. Tresult игнорируется. Послеforward ALWAYS1008bc50(M,originalI,originalA,locallysavedeffective,originalbits), fullEAXreturn. Это две последовательные доставки, не redirect-with-return. Effective reload послеcallback не берётся из volatileXMM0. Callbackordering/freshreads иNaNgates подробнееaudit-combat.md.

## 0x10025230 — monster_booksimonsledgehammer_ExportThunk

Экспорт monster_booksimonsledgehammer — пятибайтовый JMP в factory10024680; отдельной повторной фабрики или вызова Spawn нет.

E9 4b f4 ff ff, native [10025230,10025235). PE export directory/namepointer/ordinal/targetRVA сохранены вevidence. Argument/returnaddress/EAX semantics полностьюfactory; Ghidra-expandedC нельзя посчитать отдельным92byte implementation.

## Что ещё проверять

Это локально полный разбор15тел, но не закрытие всей игры или всего actor encounter. Остались отдельные границы: actual maps/owner/aliases, modelevents/bodygroups/attachment3, clientparticles/audio/resourceavailability, dynamic lifetime/reentrancy, base/engine behavior outside savedcontracts, save-load/latejoin, unmaskedFP/MXCSR и игровое соответствие. Исторические supportcontracts используют собственные прежние scope; их REVIEW не добавлены повторно. Native-subset fixtures применяются только к явно заявленным телам/branches, внешниеcalls mocked; реальнаяDLL не исполнялась. Combat4тела пока подтверждены textual/nativebyte/controlflow audit, без executionfixtures. Итоговые числа и точный fixture scope см. verify.py и его JSON output.

## Проверки текущего пакета

15 полных native bodies / 2834 байта проверены непосредственно по PE; полный индекс и provenance 15 REA, а также 18 concrete vtable bindings сохранены. fixtures_lifecycle.py: 471 сценарий / 35887 инструкций для 8 тел; fixtures_behavior.py: 792 сценария / 34279 инструкций для 3 тел. Всего 1263 bounded сценария / 70166 инструкций.

Factory invalid access останавливается перед fault. Вызовы engine/base/animation/resource/handles/reward явно заменены mocks. Think останавливается на tail100c0430, не исполняет тело base; original ShouldGib жёстко0. FP fixtures предполагают masked exceptions и nearest rounding, не произвольный MXCSR. Combat 4 тела не имеют instruction fixtures. Это проверки локальных ветвей и ABI сохранённых инструкций, не тестирование работающей игры.
