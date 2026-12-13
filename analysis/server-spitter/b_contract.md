# PASS292 — CSpitter activation / Think / damage (B)

Original-only static reverse analysis; no game implementation or original DLL execution.
Original SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Four complete canonical C and complete original native bodies read: **1625 bytes /419 instructions**.
M=this, V=[M+4], G=[10223188]; hexadecimal offsets. CSpitter vptr101ba038, allocation378h.
Identity and own save descriptors are independently owned by `c_support.json`: M370=m_iActivated,
M374=m_iActivating, both type10 DWORD. M368/36c are not asserted as own saved fields.
The numeric timerM368 name is descriptive of these instructions, not a found source symbol.

## Evidence and dependency scope

`native.json` pins every primary range, original byte hash and complete canonical C source.
`b_support_capture.py` emits19 raw pins and22 dependencies (18 frozen prior REVIEWS,
immutable VM and3 SDK headers), stdout only. `b_prior_reviews.txt` was selected from frozen
`analysis/local/fullpass292-prior-reviews.json`; replay does not query mutable central documentation.
The engine API table mapping follows the existing GiveFnptrsToDll100b4aa0 contract and pinned headers.
Global10231f28/10231f20 are runtimeWORD model indices; no particular model producer/value is invented.
Support helpers retain prior scope and earn no new primary-function credit.

## 0x10073120 — CSpitter_ActivateSpitter

Вызывает inherited MonsterInit и только после него устанавливает activated=1.

Полные23 B/7 native instructions, thiscall()/plainRET. Named PE export ?ActivateSpitter@CSpitter@@QAEXXZ. Сначала свежий virtual13c(this), actual100c0200 inherited MonsterInit; после его обычного возврата DWORD M370(m_iActivated)=1. Callback result не проверяется, EAX incidental. Init может менять Think/pev/state или отказаться по rules; activated всё равно пишется1.

Не очищает M374(m_iActivating), не пишет timerM368 и не устанавливает непосредственно собственный activeThink. Никакого already-active/alive guard нет. Первичный scheduler/Think внутри inherited Init — отдельный подтверждённый контракт; вызов здесь не равен синхронному выполнению Think. Fixtures3cases проверяют callback-before-write и сохранение других изменений callback.

## 0x10073300 — CSpitter_InactiveThink_FindPlayerAndScheduleAppearance

Ищет точный classname player в sphere и планирует появление/активацию с optional target.

Полные296 B/96 native instructions, named CSpitter::InactiveThink, thiscall()/RET. Только при BOTH DWORD M370==0 иM374==0 начинает поиск. Иначе просто virtual8(0.1f), exactbits3dcccccd, без sphere поиска. Конкретный slot8=1000e1f0 передаёт virtual4(delay,0), не прямой безусловный nextthink write.

Цикл cdecl101186b0(startPrivate,&freshM.pev.origin,128.0f), caller cleanup12. Первый startNULL, последующие start=предыдущий private. Wrapper возвращает один следующий engine sphere result; NULL заканчивает цикл. Каждый nonNULL private result читает его pev без отдельного NULL guard, затем V.classname string_t+G.stringbase98 и сравнивает с точным case-sensitive "player"(101a2130), byte-pair loop доNUL. Не проверяет virtualIsPlayer, health, deadflag, observer/team или LOS. После любого nonmatching результата origin/pev/globals перечитываются, нет локального maxiterations.

Первый exact player: RequestNamedSequence100c20c0(this,"appear"101b3f5c), RET4, результат не проверяется. Затем freshvirtual8(floatbits3f28f5c3≈0.66). Только ПОСЛЕ scheduler callback пишет M78 Think=10073120 ActivateSpitter, M374=1. После этого freshG.time: M368=f32(now+1.0f). В этом теле M370 ещё не становится1; последующий ActivateSpitter делает это после inherited Init. Не переставлять запись Think перед schedule при восстановлении.

После этих writes свежий V.target1cc. Если ID0 — return; иначе cdecl10101ff0(targetString,foundPlayer,foundPlayer,3,0.0f), cleanup20. И activator, и caller — найденный player, НЕ spitter. Stringbase перечитывается; это signed/unsigned raw ADD32 ID, не строка-копия. FireTargets syntax/dispatch и живучесть pointer остаются внешним контрактом. Ни error rollback, ни reentrancy guard до callback нет. Если player не найден, только virtual8(0.1), без writes активирующих полей.

Fixtures26cases: gatesnonzero/fullDWORD, NULL result, exact player vs prefix/case/empty/NUL variations, targetpresent, freshorigin iteration, freshpev/global time aftercallbacks и порядок Think overwrite. Sphere/sequence/scheduler/FireTargets — named mocks; реальный spatial radius/animation duration/use dispatch не заявлены.

## 0x100735a0 — CSpitter_Think_ControllerAndAcidProjectile

Направляет controller, проверяет таймер/цель, отправляет эффект и выпускает кислотный projectile.

Полные815 B/198 instructions, thiscall()/RET, actualCSpitter slot134. Объект не проверяет свои M370/M374 перед телом. Сначала EntityHandle_HasMatchingEdict10017780(&M184). Если первый0, controller не сбрасывается. Если первыйnonzero, второй такой же вызов; second0 → SetBoneController1000eb70(this,1,+0), RET8, ST0 discarded FSTP ST(0). Две проверки не заменяются одной. Valid bool означает serial-matching edict, не гарантирует nonNULL private.

Обаnonzero: snapshotV=[M+4] ДО resolver100177a0(&M184); resolverresult без NULLguard→enemy.pev. Вектор enemy.origin−snapshotV.origin, каждый SUBSSfloat32, передаётся по значению12bytes в100c2760(this,x,y,z), RET12, ST0→FSTPfloat32. После yaw helper берётся freshM.pev.angles.y54; delta=f32(yaw−currentYaw). Если ordered delta>180, однократно f32(delta−360); затем если ordered delta<−180, однократно f32(delta+360). Не modulo/while:721→361. NaN обходит обе корректировки. Controller1 получаетdelta; возвращённый quantized ST0 отбрасывается. Даже dead/expiredfalse monster может обновить controller до следующих gates.

FreshG.time COMISS(now,M368)/JBE: shooting/cooldown часть только при ordered now>deadline; equality/NaNне проходят. Затем freshvirtualbc full EAX!=0. Concretebc10013550 означает raw deadflag!=2, НЕhealth>0. Alive callback precedes a THIRD validity10017780(&M184), затем BYTE M180 conditions&10h. Толькоvalid+bit разрешают shot. Отдельного health/frozen/visibility ray/distance gate нет: условие10h употреблено как уже вычисленный condition. Безshot, но expired+alive, cooldown всё равно обновляется.

Shot: cdecl10119320(&freshV.angles50), затем thiscall GetAttachment1000e7c0(0,&localOrigin,&unusedLocalAngles), RET12. Engine output origin используется без дополнительной проверки. ДВА последовательных resolver100177a0(&M184): первый даёт сохранённый pev-pointer дляview_ofs178..180, второй даётpev дляorigin8..10; view_ofs значения читаются ПОСЛЕ второго resolver. Callback может заменить handle/данные, поэтому источники не объединяются. delta.axis=f32(f32(firstViewOfs+secondOrigin)−attachmentOrigin). Nullresolver опасен, boolvalid не гарантирует private.

Normalize10017e70(ECX=&localDelta,stack=&localNormalized), RET4. Его prior contract float32length+doubleSQRT/zero-up fallback отдельный. RandomFloat(-.05f,+.05f) дляx,y и(-.05f,+0)дляz; ST0 FADD respective normalizedfloat32, затем FSTPfloat32. Три добавки отдельно, zspreadнеположительный при штатном RNG. Направление послеspread НЕ нормализуется снова. Ни общийanglecone, ни hardclamp не подставляются.

До spawn projectile отправляется wire effect: engine MessageBegin(4,23,&localOrigin,0); WriteByte115; WriteCoord(origin.x),y,z; WriteShort(MOVSX signedWORD10231f28), затем WriteShort(MOVSX signedWORD10231f20); WriteByte247; WriteByte4; MessageEnd(). Совместимый pinned const.h сопоставляет4=MSG_PVS,23 tempentity caller literal и115=TE_BLOODSPRITE. Actual engine runtime model IDs не объявляются константами/model names; обаWORD перечитываются непосредственно перед каждым callback, signextends до32bits, передаваемый short ограничивается engineABI. Payload order не переставлять.

Затем100c20c0(this,"spit"101ba29c), без проверкиsequence success. После егоcallback freshM.pev как owner, сохранённыйlocalOrigin и три velocity=f32(spreadDirection.axis*900.0f) передаются cdecl10041ce0(ownerV,origin3,velocity3), cleanup28. Prior CAcidSpit_Shoot создаёт/Spawn/setOrigin/velocity/angles/owner/Animate; этот caller не создаётдругой projectile, не делаетammo/NULLsuccessgate. Muzzle effect иsequence уже произошли дажееслинижнийspawnfails.

На expired+alive ветке независимо отshot RandomFloat(0.0f,2.0f), затем freshG.time, local=f32(now+1.0f), FADDlocal кST0, FSTPfloat32→M368. Это float deadline bits, НЕ integer conversion, несмотря на decompiler intfield. Не использовать oldtime, ранее прочитанный дляguard. NaN RNG илиtime не санитизируется. В конце всех обычных путей CALL100c0430(this) inherited MonsterThink, затем собственныйepilogueRET; это не tailJMP и не замена baseframe. Его callbacks могут менятьdeadline/Think/state, после них исправленийнет.

Fixtures104cases: all branches including transient second-handlefalse, one-step yawwrap/boundaries/NaN/Inf, oldpev origin snapshot vsfreshyaw, strictdeadline/fullEAX, separate view/origin resolvers, no-shotcooldown, signedmodelWORDs, peraxisRNGbounds/wireorder/projectilevelocity, freshowner aftersequence, freshclock afterRNG and baseThinkmutation. External handle/engine/normalizer/projectile/inherited frame are explicit mocks. x87 outputs balanced, hostdouble sums exact for fixturefloat32 operands; arbitrary80bit FP/exceptions outsidebound.

## 0x10073c50 — CSpitter_TakeDamage_BulletImpulseAndScale

Exact bullet impulse и damage0.3 с cached reduction через Alive/Pain callbacks.

Полные491 B/118 instructions, actualslot64 TakeDamage, thiscall(inflictorV*,attackerV*,damagefloat32,bitsDWORD), RET16. Только exact fullbits==2 запускает impulse+0.3 reduction; mixed3/6/80000002 нет. Ownalive/takedamage guards ДО impulse нет. Inflictor pointer разыменовывается безNULLcheck при exact2.

delta.axis=f32(V.origin−f32(f32(inflictor.absmax+absmin)*.5f)). Length sum native order f32(f32(y*y+x*x)+z*z), float32 squares; расширитьdouble→SQRTSD→float32. CRT1016be90 negative-sum fallback static-only: обычные squares дают nonnegative илиNaN. Orderedzerolength→(0,0,1); NaN идёт reciprocal path, конечность не clamp. Normalized components сохраняются доforcecallback.

Thiscall10087da0(this,original current caller damage) RET4 returnsST0; FSTPfloat32. FreshV.velocity += normalizedDirection*force, MULSS/ADDSSfloat32. Reduction перечитывает caller damage[ebp+10] ПОСЛЕforcecallback: f32(f64(reloadedDamage)*double0.3 at101a1378). Полученноезначение кешируетсяstacklocal[esp+8] at73df3 доAlive/Pain, НЕ callerargument. Forcecallback может поменятьdamageusedforreduction/pev, но Alive/Pain caller-damage mutation позже не меняет cachedforwardedvalue.

Freshvirtualbc fullEAX!=0 плюс BYTE M1fc==0 разрешаютvirtual238 PainSound (actual738d0). Regardlessgate затем1008bc50 BaseDamage с freshlyreloaded inflictor/attacker/bits иcachedlocaldamage. Fullbase EAX сохраняется; deadpath также делегируется. Genericbcdeadflag!=2, inheritedbase может иметь дополнительные Pain/health/force/freeze/deathguards; не обещается один звук/одно снятиеHP поwrapper.

Fixtures423cases: exact/mixedmask, normalizeddelta/zero/NaN/Inf, forceboundaryvalues, correctlengthorder, forcebefore0.3, double-vsfloat0.3, freshpev andcallerfields afterforce/Pain, cached damage afterAlive/Pain, fullEAX/BYTEgate. Noownhitgroupwrite. Единственнаянепокрытаяинструкция — nativeCRTnegativeSQRTcall73d0c, явноstatic-only безфиктивногоnegative sum.

## Bounded verification and limits

`python -B -X utf8 analysis/server-spitter/b_support_capture.py` and `b_fixtures.py`
print JSON only. The fixture independently maps original PE sections, verifies raw/source/dependency
hashes, freshly decodes full native ranges with objdump and compares the complete instruction list.
It subclasses immutable shared VM SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.
Every completed case verifies callee-saved registers, stack cleanup, return/canary and balanced x87 pushes/pops.
External calls explicitly fail if unrecognized; named mocks implement their declared ABI only.

Result: **556 cases /30,297 decoded steps /418 of419 instructions**.
Activation3, InactiveThink26, activeThink104, TakeDamage423. The sole static-only instruction is
`10073d0c CALL1016be90`, the negative-square-sum CRT sqrt fallback. Branch coverage is not manufactured
by patching this sum or executing DLL code. x87 additions of fixture float32 operands are represented
by exact host-double sums followed by the native float32 store; arbitrary extended precision modes,
unmasked exceptions, denormal policies and unbounded values are not exhaustively established.

No actual collision, sphere spatial ordering, model controller, animation timing, projectile effect,
network packet delivery, sound or inherited AI runtime was observed. Null/dangling pointers and
callback object destruction remain original preconditions/hazards; finite mocked callbacks do not
prove full reentrancy/lifetime safety. Static C/native analysis is not the lost original source text
or completed game restoration. No central catalog, old packet, game source/resource or commit modified.
