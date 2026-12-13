# PASS291 — CSlowerstuck combat / state native contract (group B)

Original binary SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Static-only original reverse evidence; no original DLL execution or game changes.
`native.json` pins all four complete saved C sources and PE native ranges. Group B has
**4 bodies / 1213 bytes / 336 decoded instructions**. Owner RTTI is **CSlowerstuck**,
vptr `101b9dd8`, not a guessed alias from the prior CZombie packet.
`c_support.json` owns complete identity/RTTI/skill producer/save-descriptor evidence.
The previous Slower audit supplied a comparison guide; each current C/native body was read in full.

## Evidence conventions and boundaries

`M` means ECX object, `V=[M+4]` entvars, `G=[10223188]` engine globalvars; offsets are hexadecimal.
Native ENTVARS fields use the pinned SDK and existing reverse contracts, not assumed C decompiler types.
The inherited descriptor table binds M180=m_afConditions, M214=m_Activity,
M228=m_IdealMonsterState, M2ec=m_afMemory. M200 is a damage mask by its base producer;
M368 has no own save descriptor/name claimed. M7c is Touch callback.
`b_support_capture.py` reads original PE sections and emits stdout only: **29 raw pins**, **14 dependencies**
(11 immutable prior REVIEW records + VM + 2 SDK headers). Frozen records are in `b_prior_reviews.txt`,
selected against `analysis/local/fullpass291-prior-reviews.json`; replay does not query the mutable catalog.
Three current-body connections are direct: melee10087950, base damage1008bc50, reward100befc0.
External virtual targets, engine calls and downstream mechanics remain explicit boundaries in fixtures.

## 0x10072920 — CSlowerstuck_HandleAnimEvent_ThreeMeleeSwings

Три melee-удара и выбор звуков попадания/промаха с отдельным attack voice.

Полные661 B/180 instructions, thiscall ECX=M,event* одним DWORD, оба выхода RET4. Actual CSlowerstuck slot11c. IDs1/2 используют CVTTSS2SI global102267b4 (sk_zombie_dmg_one_slash), ID3 global102267b8 (sk_zombie_dmg_both_slash), затем10087950(this,55.0f,intDamage,4,0,0), RET20. Неизвестные ID напрямую делегируются100bf310(event), без собственной sound ветки. CVTT truncates toward zero; NaN/Inf/out-of-int32 → indefinite80000000 при обычном masked FP. Нет clamp/положительного damage gate в caller.

Сохранённый nonNULL hit private не является признаком успешного damage. Если BYTE hit.pev.flags&28h: ID1 punch.x=5,punch.z=-18, velocity-=G.right*100; ID2 x=5,z=+18,velocity+=right*100; ID3 толькоx=5,velocity-=G.forward*100. Остальные punch components сохраняются. Нет IsPlayer/health gate. Чтения hit.pev и global basis происходят после melee callback; MULSS и ADDSS/SUBSS округляются float32, x/y сохраняются MOVQ после UNPCKLPS, z отдельно.

Classify virtual50 вызывается один раз, если первый EAX0; иначе второй вызов. Wall если first==0 или second==1; иначе flesh. Полный EAX сравнивается. NULL hit даёт miss. Own arrays flesh10212d28[3], miss10212d34[2], wall10212d3c[3], строки slower/hammer_*.wav. Pitch=RandomLong(-5,5)+100, затем RandomLong(0,lastIndex), EmitSound100fc9f0(freshM.pev.edict,1,name,1.0,0.8,0,pitch). После RandomLong(0,1)!=0 direct10072880 AttackSound; это не virtual dispatch. RNG вне своего advertised range не защищён локальной bounds check.

Модель callback/classification не объединяет два вызова. Return от damage/sound/base_event здесь не превращается в успех удара. Global sound attenuation, trace collision и конкретные hit virtual handlers остаются отдельными зависимостями. Fixtures476cases: IDs/NULL/flags/table endpoints/voice/skill conversion/target and globals mutation.

## 0x10072bc0 — CSlowerstuck_IgnoreConditions_MeleeCooldown

Inherited condition mask и float32 таймер melee suppression.

Полные98 B/28 instructions, thiscall(), RET, полный DWORD EAX. Actualslot1dc. Сначала100bf880 BaseIgnoreConditions, его result сохраняется в EDX; затем свежие activityM214, timerM368 и global time. BaseMask сам может зависеть от schedule/cinematic и остаётся external fixture mock.

Activity30: COMISS(timer,now)/JB исключает less и unordered; только ordered timer>=now добавляет mask|300h. Activities26/27: COMISS(now,timer)/JBE исключает <= и unordered; только ordered now>timer пишет timer=f32(now+2.0f). При равенстве timer не продлевается. Иные activity не меняют mask/timer. NaN с любой стороны не включает ветви; signed zero сравнивается равно. Не заменять на общий half-life cooldown без этого exact ordering.

Native caller не сохраняет mask/time заново после будущих callbacks: после BaseMask других calls нет. Fixtures121cases включают обе float comparison границы, NaN, highbit mask и BaseMask callback, меняющий activity/timer/global pointer. M368 не переименовано в доказанное serializer field.

## 0x10072c30 — CSlowerstuck_Killed_FirstCreditAndCorpseState

Первый и повторный вход смерти, credit counters, owner notification и corpse transition при всегда false ShouldGib.

Полные354 B/97 instructions, thiscall(attacker entvars*,gibPolicy DWORD), RET8. Actualslot6c. Первым TEST BYTE[M+2ec],80h (m_afMemory low byte). Если bit уже установлен:1008ac70(this,policy), приzero return. Exact helper33c0c20400 всегда EAX0, RET4, независимо от policy/HP; повторный вход поэтому не читает attacker и не повторяет bookkeeping. Недостижимый nonzero branch состоит из5 native instructions и зовёт10087940, чьё полное тело c20000=RET0 без эффектов. Не реализовывать типичную ShouldGib из HL вместо этих stubs.

Первый вход разыменовывает attacker+20c без NULL attacker guard. Если edictNULL, engine PEntityOfEntOffset(0) через1022305c; NULL result пропускает credit. Иначе edict.private+7c; NULL private пропускает, затем private.virtuald0() и full EAX!=0. Generic this own d0=1000db80 zero, но здесь dispatch на attacker private, возможен Player. Нет проверки edict.free, health/team или RTTI перед этим callback.

При прошедшем d0 читает свежий M200 damage mask: bit04000000→INC recipient+670, иначеINC+674 (DWORD wrap). Имена counters не выдуманы. После callback свежие M.pev.classname ID(V+0), global stringbase(G+98), их сумма передаётся первым DWORD в100befc0(this,className,recipient), RET8. Shared helper по prior REVIEW не читает первый DWORD; самостоятельно разрешает classname через this.pev.edict, ограничивает survival rewards globals10222f14!=0/10222f20==0, drop/timer внутри. Здесь counters инкрементированы независимо от этих survival gates; все дальнейшие эффекты helper не объявлены локальными.

Затем freshM.pev, DWORD memory|=80h; EmitSound100fc9f0(edict,channel1,"common/null.wav",1.0,0.8,0,100). Memory ставится только после возможного credit, поэтому до этого нет reentrancy guard. После sound freshpev; conditionsM180|=100h, idealMonsterStateM228=8. Берёт pev.owner+19c; приNULL ещё независимый PEntityOfEntOffset(0); nonNULL edict/private вызывает owner.virtual54(freshM.pev), RET4. Никакого BaseKilled вызова нет.

После owner callback перечитывает caller policy и вызывает1008ac70(this,policy)=0. Берёт freshpev.flags lowBYTE&20h. Приtrue очищает M7c (Touch callback) и virtual144(); actualslot→100876d0 CBaseMonster_BecomeDead. Prior helper меняет takedamage=1,health=f32(old max_health*.5),max_health=5,movetype6 кроме exact monster_spitter,teleport_time=now+20,radsuit_finished=1; не ставит deadflag. Его engine/classname взаимодействия остаются dependency. Caller заново берёт pev после virtual144.

COMISS(-99.0,health)/JBE: только ordered health<-99 пишет +0; равенство-99, NaN,+Inf сохраняются, -Inf→0. Эта проверка ПОСЛЕ BecomeDead и потому видит его новый health. В конце M228=8 повторно, даже если callbacks меняли состояние. Ни local deadflag/solid/Think clear, ни removal/head-gib spawn, ни unconditional health0 не добавлены. Return EAX этой void-style функции не интерпретируется как success.

Fixtures819cases: initial/repeated memory lowbyte, policies0/1/2/ffffffff,health-99 boundary and NaNs, flags, both edict fallback/privateNULL chains, full EAX player, counterwrap, fresh mask/pev/stringpool after d0, fresh owner/policy, health/state after virtual144. Actual constant-false ShouldGib applied from pinned bytes; five gated gib-path instructions static-only. External virtuals and rewards modeled explicitly, arbitrary recursive engine behavior not executed.

## 0x10073040 — CSlowerstuck_TakeDamage_ExactBulletScale

Exact bullet damage0.3 и Pain gate с полной передачей свежих arguments в BaseDamage.

Полные100 B/31 instructions. Это TakeDamage, НЕ TraceAttack: thiscall(inflictor entvars*,attacker entvars*,damage float32,bits DWORD), RET16; ownslot64=10073040. Slot60 наследует1008c4d0 TraceAttack и здесь не объявляется отдельным новым телом. Native/C иногда ошибочно были названы TraceAttack по адресу; audit следует фактической ABI.

Только exact fullDWORD bits==2: CVTPS2PD → MULSD literal double0.3 at101a1378 → CVTPD2PS, т.е.f32(f64(incomingDamage)*0.3). Mixed masks3/6/80000002 не уменьшаются. Нет force10087da0, normalize/vector impulse или hitgroup write, которые были у другого Slower wrapper. Sign/NaN/Inf damage не clamp. Даже неизменённый damage сначала сохраняется назад в caller argument[ebp+10].

Вызывает virtualbc(), full EAX!=0 плюс свежий BYTE M1fc==0 вызывают freshvirtual238 PainSound. Конкретный bc=10013550 проверяет raw deadflag!=2, не health>0; конкретный Pain=10072da0. Fixture intentionally permits arbitrary callback results including100h to prove full EAX gate. Neither alive nor waiting blocks finalBaseDamage. Base1008bc50 может иметь собственный Pain callback/DeadTakeDamage/guards; один sound perhit не гарантирован этим caller.

После Alive/Pain перечитывает все4 caller arguments, включая ранее изменённый [ebp+10], затем1008bc50(this,inflictor,attacker,damage,bits) RET16. В отличие от prior CZombie cached XMM6, callback может заменить reduceddamage3 на99 и bits2 на6, и они поступят в base. Full result EAX base сохраняется. Fixtures408cases проверяют exact masks, double-vs-float0.3, fullEAX/BYTEgate, NaN/Inf и мутации всех4 arguments изAlive/Pain; velocity и lastHitGroup не меняются wrapper.

## Verification and limits

`python -B -X utf8 analysis/server-slowerstuck/b_support_capture.py` and
`python -B -X utf8 analysis/server-slowerstuck/b_fixtures.py` only print JSON.
Fixtures independently PE-map the original, verify source/raw/dependency hashes, rerun objdump,
compare every captured instruction and apply an immutable-VM subclass with explicit external mocks.
The shared VM is SHA `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.
Every completed fixture verifies return cleanup, callee-saved registers, stack sentinel and balanced FPU.

Result: **1824 cases / 81,772 decoded steps / 331 of 336 instructions**.
The five static-only instructions are `10072c4f`, `10072c51`, `10072c56`, `10072c57`,
`10072c58`: the impossible nonzero ShouldGib branch. The helper is an exact pinned stub,
not an arbitrary false/true mock used to manufacture branch coverage. No new credit for support helpers.
Fixture coverage does not prove arbitrary engine callbacks, unmasked FP exceptions, dangling pointers,
all recursive reentrancy, sound playback, animation scheduling, network or gameplay equivalence.
The caller's valid object/edict/global pointers and valid engine RNG bounds remain runtime preconditions.
No claim is made that C pseudocode equals original source, or that original game restoration is complete.
