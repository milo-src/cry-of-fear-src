# PASS292 A — CSpitter factory, sounds, predicates and death

Static audit of ten full original bodies:836 bytes /251 decoded instructions. Original hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C and every native instruction were read; `native.json` pins complete bytes/instructions and source hashes. Original native behavior, including hazards and callback ordering, takes precedence over decompiler prototypes. No DLL was loaded or executed. Ten notes are proposals only; author capture grants zero catalog credit. This is not a claim that original source or the entire monster has been restored.

## Identity, widths and scope

`CSpitter`, vptr101ba038, allocation378h bytes. `c_support.json` retains full RTTI, slot/descriptor and export provenance; A independently pins nine relevant slot DWORDs. W is this; V=DWORD[W+4], G=DWORD[10223188]. Offsets/addresses are hexadecimal; explicit activity IDs below are decimal. Unknown members retain numeric offsets. In particular W+36c is used as a float deadline here; this does not prove a save-field name (the own descriptors supplied by C cover+370/+374).

| Entry | Bytes / instructions | Role / binding | ABI |
|---|---:|---|---|
|100730c0|92 /35|factory|cdecl(pev*), RET, full EAX pointer|
|10073140|82 /25|AlertSound, slot230|thiscall(), RET|
|10073200|5 /2|CheckRangeAttack1, slot170|RET8, two ignored DWORD arguments|
|10073210|5 /2|CheckRangeAttack2, slot174|RET8, two ignored DWORD arguments|
|10073220|17 /5|Classify, slot50|thiscall(), RET, full EAX|
|10073240|79 /24|DeathSound, slot22c|thiscall(), RET|
|10073290|98 /28|IgnoreConditions, slot1dc|thiscall(), RET, full DWORD mask|
|10073430|354 /97|Killed, slot6c|thiscall(attacker pev*,policy DWORD), RET8|
|100738d0|99 /32|PainSound, slot238|thiscall(), RET|
|10073e40|5 /1|monster_spitter export|tail JMP100730c0|

## 100730c0 — CSpitter_Factory_ReuseOrAllocate378

Возвращает существующий объект CSpitter либо выделяет приватные378h байт.

cdecl(pev*), preserves EBP/ESI, plain RET and full EAX pointer. NULL input calls CreateEntity through10222f9c; nonNULL edict gives pev=edict+80. It reads pev+20c; existing nonNULL edict.private+7c is returned unchanged. Otherwise AllocEntPrivateData10223044(edict,378) is called even if edict isNULL, with caller cleanup8.

NonNULL allocation receives exactly two DWORD stores, vptr101ba038 and pev at+4; no constructor, memset or Spawn occurs. The original input stack slot is overwritten first with pev and later allocation on that path. Failed CreateEntity with NULL input reaches read[20c] at100730e1; NULL allocation reaches write[4]=pev at10073116. The reuse path does not execute this low-address write. Ghidra void/iRam00000004 rendering is not the native ABI.

Fixtures cover provided/created pev, edict/private reuse, exact call order and arguments, all untouched allocation bytes after the first8, and both symbolic NULL faults. Real allocator lifetime/initialization remains external.

## 10073140 — CSpitter_AlertSound_TwoFlygareVariants

Выбирает один из двух flygare alert-звуков с изменением pitch.

Thiscall(), preserves ESI=W, plain RET. RNG102230b0(0,9), cleanup8; pitch=result+95 decimal using DWORD wrap. Stage four sound-tail arguments, then RNG(0,1), cleanup8; table10212d70 indexes flygare/flygare_alert1.wav or flygare/flygare_alert2.wav.

Following RNG, reload W+4 then V+20c; EmitSound100fc9f0(fresh edict,2,sample,1.0f,0.8f,0,pitch), cleanup1c. Float argument bits are3f800000/3f4ccccd. The staged sound tail is not additional RNG arguments despite the decompiler. No pre-gate, timer, health check, state write or index clamp; EAX return incidental. Fixtures check both choices, pitch wrap and fresh pev after RNG.

## 10073200 — CSpitter_CheckRangeAttack1_ReturnFalse

Всегда возвращает false для первого range-attack predicate.

Slot170. Exact five bytes XOR EAX,EAX; RET8. ECX and both DWORD arguments are ignored. Full EAX zero, no memory access, callback or state change.

NaN/infinity argument encodings have no floating-point interpretation here. Fixtures verify cleanup and high-bit patterns; this local false predicate does not exclude other direct/custom projectile logic elsewhere.

## 10073210 — CSpitter_CheckRangeAttack2_ReturnFalse

Всегда возвращает false для второго range-attack predicate.

Slot174. Exact five bytes XOR EAX,EAX; RET8. Returns the full DWORD zero, not just AL. No argument/this reads or memory effects.

This separate entry is interpreted and checked independently; it is not evidence that the whole CSpitter class lacks attacks outside these two predicates.

## 10073220 — CSpitter_Classify_OverrideOr7

Возвращает ненулевой override класса, иначе числовой default7.

Slot50, thiscall()/RET. Reads DWORD[W+350] exactly once into ECX, sets EAX7, TEST ECX and CMOVNE EAX,ECX. Every nonzero bit pattern, including signed-negative/high-bit values, passes unchanged.

No validation, second field read, callbacks or writes. Fixtures cover0/1/7/ffffffff/80000000. Default is recorded numerically7 without inventing an enum name.

## 10073240 — CSpitter_DeathSound_SingleFlygareSample

Проигрывает flygare death sample, сохраняя оба вызова RNG.

Slot22c, thiscall()/RET, preserves ESI=W. First RNG(95,105) returns pitch directly with no addition. After staging sound tail, a second RNG(0,0) is still called; its result indexes table10212d7c containing flygare/flygare_death.wav. Do not optimize away the degenerate RNG call when reproducing sequence/side effects.

Fresh W+4/V+20c after second RNG, EmitSound100fc9f0(edict,2,sample,1,.8,0,pitch), cleanup1c. There is no state/timing write or local index guard. The Killed body10073430 does not directly invoke this method; the slot establishes dispatch identity, not a proven universal death timing. Fixtures use explicit RNG/audio mocks and include callback replacement of pev.

## 10073290 — CSpitter_IgnoreConditions_MeleeCooldown36C

Расширяет inherited condition mask и обновляет float deadline+36c.

Slot1dc, thiscall()/RET, full DWORD EAX. First100bf880 BaseIgnoreConditions, cache result in EDX, then read fresh activityW214, timerW36c and G.time. Decimal activity30: COMISS(timer,now)/JB skips less and unordered; only ordered timer>=now returns baseMask|300h.

Decimal activities26/27: COMISS(now,timer)/JBE skips <= and unordered; only ordered now>timer stores float32(now+2.0f). Equality does not extend, NaN excludes the branches. Other activities leave mask/timer unchanged. After BaseIgnoreConditions there are no more callbacks. The current offset is36c, not the preceding class offset368.

Fixtures121 cases include equality/strict boundaries, NaNs, high-bit masks and a base callback changing activity/deadline/global pointer. This field is not renamed as a proven serializer member; full base cinematic/schedule behavior is external.

## 10073430 — CSpitter_Killed_FirstCreditAndCorpseState

Первый и повторный вход смерти, credit counters, owner notification и corpse transition.

Thiscall(attacker entvars*,policy DWORD), RET8; slot6c. First TEST BYTE[W+2ec],80h. Repeated entry calls1008ac70(this,policy); exact33c0c20400 returns full EAX0 and RET4, so it returns without reading attacker or repeating credit. Nonzero branch instructions1007344f/51/56/57/58 are unreachable with this original stub; call target10087940 is full c20000 RET0, not particle/removal code.

First entry reads attacker+20c without NULL attacker guard. If edictNULL, engine PEntityOfEntOffset(0) through1022305c; NULL result or NULL edict.private+7c skips credit. NonNULL private.virtuald0() full EAX!=0 gates credit. This is attacker dispatch, not a fixed IsPlayer implementation; no edict.free/team/health/RTTI check here.

After d0 callback reads fresh W200 damage mask: bit04000000 increments recipient+670, else+674, DWORD wrapping. Then fresh W.pev.classname plus fresh G.stringbase+98 is passed as first DWORD to100befc0(this,className,recipient), RET8. Historical helper does not read first DWORD, resolves classname itself and has survival gates; those downstream effects are not local. Counters precede those gates and the memory guard.

After credit, load fresh pev, set DWORD W2ec|=80h and emit100fc9f0(edict,channel1,common/null.wav,1,.8,0,100). The memory guard is installed only after credit; no pre-credit reentrancy protection is implied. Reload pev after sound; W180|=100h, W228=8. Read V.owner+19c; ifNULL independently call PEntityOfEntOffset(0). Valid owner/private invokes owner.virtual54(fresh W.pev), RET4. No BaseKilled call occurs.

Reload policy after owner callback, call exact-false1008ac70. Fresh V.flags lowBYTE&20h controls clearing W7c Touch callback and virtual144; pinned slot points to100876d0 BecomeDead. That prior helper sets takedamage1, health=float32(old max_health*.5), max_health5, movetype6 except exact monster_spitter, teleport_time=now+20 and radsuit_finished1; it does not set deadflag. Callback and classname/engine effects remain dependencies, not expanded fixture runtime.

Caller reloads pev after virtual144. COMISS(-99,health)/JBE only clamps ordered health<-99 to raw +0; equality, NaN and+Inf preserved, -Inf→0. It then writes W228=8 again even after callback changes. No local deadflag/solid/Think reset, head-gib spawn, removal or unconditional health0 was added. No direct10073240 DeathSound call is present.

Fixtures819 cases cover low-byte memory, exact policies, both independent edict fallback/privateNULL chains, full-EAX player gate, counterwrap, fresh mask/pev/stringpool, owner/policy changes and post-BecomeDead health/state. Five impossible gib instructions remain static-only, not forced reachable with a fabricated helper result. Arbitrary recursive engine behavior is outside scope.

## 100738d0 — CSpitter_PainSound_SignedGateSingleSample

Проигрывает одиночный flygare pain sample при signed RNG<2.

Slot238, thiscall()/RET, preserves ESI/EDI with EDI=W. RNG(0,9), cache pitch+95 in ESI; RNG(0,5), cleanup10h. Signed CMP EAX,2/JGE suppresses>=2. Both random calls occur even when silent; valid0/1 continue, negative out-of-contract results also continue. No separate zero helper or health/cooldown gate.

Continuing path stages sound tail then calls RNG(0,0) despite one sample, table10212d78 flygare/flygare_pain.wav. Fresh W+4/V+20c and helper100fc9f0 channel2/volume1/attenuation.8/flags0/pitch, cleanup1c. Do not delete the degenerate RNG call. No index clamp or state writes. Signed gate boundaries, wrapped pitch and callback freshness are checked; no random distribution/probability claim.

## 10073e40 — monster_spitter_FactoryTailThunk

Экспорт monster_spitter передаёт управление фабрике CSpitter.

Complete five bytes JMP100730c0. Keeps original cdecl frame and full factory pointer result; C-expanded pseudocode is not a second implementation. Class/export provenance resides in c_support.json.

Fixture executes thunk plus factory: reuse/allocation and original NULL create read20c / NULL allocation write4. It does not independently invoke constructor/Spawn and does not prove all class behavior.

## Evidence, bounded fixture and limits

`a_support_capture.py` reads original PE sections independently and prints JSON only:20 raw pins,10 dependencies (seven fixed prior REVIEW bodies, immutable VM and two SDK headers). Raw pins include the four sound strings/pointers, common/null.wav,2.0/-99.0 float literals, complete ShouldGib/CallGib stubs, engine table initializer and nine vslots. `a_prior_reviews.txt` was selected from fixed prepass292 snapshots; replay uses this immutable file and never current mutable catalog. All original source dependency hashes are checked.

`a_fixtures.py` checks fixed original binary SHA, primary range bytes/hashes, canonical C bounds/SHA, complete fresh objdump instruction strings, raw support pins and dependency source hashes. It interprets actual decoded primary instructions via an immutable shared-VM subclass (native_vm.py SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6). Local extension handles required unsigned JB and explicit low-address stores. External engine creation/allocation/RNG/audio/base-mask/credit/owner/death callbacks are explicit mocks; ShouldGib behavior is applied only after checking its exact five bytes. Volatile EAX/ECX/EDX and XMM registers are deliberately clobbered after general mocks; nonvolatile registers, return stack, sentinels and FPU balance are checked. Synthetic allocation is A5-filled, with only first8 bytes allowed to change. Unexpected calls fail rather than silently pass.

Actual result:1,007 cases,1,003 completed and four explicit symbolic NULL faults;39,037 decoded steps;246 of251 primary instruction addresses covered. The only missing addresses are1007344f,10073451,10073456,10073457,10073458, all on the impossible original ShouldGib nonzero path. Their native bytes/meaning were still read. No support-helper address is counted as a new primary body.

This is finite static/native interpretation, not full path equivalence. There is no original DLL execution or real engine allocation/RNG/audio/AI observation. Unmasked FP traps/MXCSR modes, NaN payload identity, arbitrary invalid pointers/indexes, aliasing and recursive callbacks are not modeled; expected symbolic NULL accesses are not actual process exceptions. Inherited behavior and cross-method scheduling need their own contracts. No game files, central catalog or historical packet files were changed.
