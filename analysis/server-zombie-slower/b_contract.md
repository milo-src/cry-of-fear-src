# PASS290 B — CZombie / Slower combat, setup and state

Eight complete original bodies: **2,020 native bytes / 530 instructions**. This is a static native/C contract with bounded decoded-instruction fixtures, not recovered original source text or runtime equivalence. No game implementation or resources changed. Class identity is CZombie (native vptr101b9b74); its exported monster names and original model/audio resources use the zombie/slower naming established separately by group C/A.

| Entry | Bytes | Role | Own vtable slot |
|---|---:|---|---|
|10071ab0|661|HandleAnimEvent: three melee events|11c|
|10071d50|98|IgnoreConditions|1dc|
|10071dc0|3|standalone zero-return leaf|not assigned|
|10072000|271|Precache|30|
|10072110|52|SetYawSpeed|1c0|
|10072150|344|Spawn|2c|
|10072540|491|TakeDamage|64|
|10072730|100|TraceAttack|60|

`native.json` pins complete primary bytes, canonical source hashes, original PE bounds and contiguous disassembly. `b_support.json` pins constants, resource arrays/strings and actual vtable slots; its dependency records use the frozen `b_prior_reviews.txt`, extracted from the pre-pass catalog snapshot. Generic engine ABI/entvars names are supported by the pinned SDK headers and prior native contracts; names are not inferred solely from guessed Ghidra types. Capture/fixtures replay to stdout and never write their frozen reports.

## 10071ab0 — three animation events, thiscall(event*), RET4

Reads the full DWORD event ID. IDs1/2 use current float skill102267b4 converted by CVTTSS2SI; ID3 uses102267b8. The pinned producer windows100afa2e/3e/4e call100fc6c0 with `sk_zombie_health`, `sk_zombie_dmg_one_slash`, `sk_zombie_dmg_both_slash` and FSTP globals102267b0/b4/b8 respectively. These names do not establish numeric runtime defaults. Calls10087950(this,55.0f,intDamage,4,0,0), callee RET20. This is the established five-DWORD hull-melee boundary; returned EAX is hit private-object pointer orNULL, not a successful-damage boolean. Skill input is not clamped: nonfinite/out-of-signed32 conversion produces the ordinary masked-exception indefinite80000000. Negative/zero converted values are still passed. Other event IDs delegate100bf310(this,event), RET4, and return without this sound/voice logic.

After a nonNULL hit, fresh hit.pev flags low BYTE&28h enables view kick and velocity change. This means either bit8 or20, not an IsPlayer query. Hitgroup, victim health and whether inherited damage succeeded are not checked here. ID1 writes punchangle.z(V70)=-18 and punchangle.x(V68)=5; ID2 writes z=+18,x=5; ID3 writes only x=5 and preserves z. All preserve punchangle.y(V6c). IDs1/2 then subtract/add100 times fresh G.v_right(40..48); ID3 subtracts100 times fresh G.v_forward(28..30). Each scalar multiply/add/subtract rounds as float32; results write V.velocity20..28. There is no own normalization or finite check. G and target.pev are reloaded after the melee callback, so its mutations affect the impulse.

Every nonNULL hit subsequently calls virtual50(Classify). First result0 selects wall sound immediately. Otherwise it calls Classify a second time; second result1 selects wall, all other results select flesh. The two calls cannot be collapsed into one cached result because overrides can differ or have side effects. Classification has no effect on the impulse that has already happened. NULL hit selects miss without classification.

The native arrays are flesh10212cec (3 entries: slower/hammer_strike1..3.wav), wall10212cf8 (3: slower/hammer_strike_wall1..3.wav), miss10212d04 (2: slower/hammer_miss1..2.wav). RandomLong(-5,5) supplies pitch=100+result, then RandomLong(0,2) or(0,1) selects a table entry. There is no local range guard against a broken RNG callback. Both cdecl calls'16 argument bytes remain until10071cfe. Sound100fc9f0 receives fresh this.pev.edict, channel1, resource, volume1, attenuation0.8, flags0, pitch. Then RandomLong(0,1), combined caller cleanup36 bytes, and on any nonzero result a **direct** call10071a10 AttackSound. This call is not a discovered own virtual override. Sound emission is an external boundary; the contract does not claim playback occurred.

## 10071d50 — IgnoreConditions, thiscall(), RET, DWORD EAX

Calls inherited100bf880 first and retains its whole mask in EDX. It then reads current activity M214. Activity30: if ordered timerM368>=G.time, return mask|300h; otherwise return mask. COMISS followed by JB excludes unordered from the extra mask. Activity26/27: only ordered now>timer stores f32(now+2.0) intoM368. Equality, unordered, and other activities preserve the timer. The returned inherited mask is not recomputed after any callback. This is a condition mask, not a boolean or direct activity transition. Fixtures explicitly mutate activity/deadline/global pointer during the base callback and observe the fresh reads.

## 10071dc0 — zero leaf

Exact bytes `33 c0 c3`: XOR EAX,EAX; RET. No arguments or object reads/writes. Direct calls at100719b3(Alert),10071a13(Attack),10071f83(Pain) immediately TEST EAX and JNE to their exits. The exactzero result keeps those gates open; Alert/Pain also reuse EAX0 as the first RNG lower bound. The three9-byte call/test/branch windows are pinned. No own vtable slot or guessed health/stun method name is assigned. Full sound callers belong to group A; their remaining random gates are not erased by this fixedzero helper.

## 10072000 — Precache, thiscall(), RET

Select model from V.model string_t(B8) when nonzero, adding it to fresh G.stringBase98 with32-bit arithmetic. Otherwise runtime BYTE10222e4d selects `models/slower_newgore.mdl` when nonzero and `models/slower.mdl` whenzero. The flag's broader user-facing meaning is not inferred here. Pass selected name to model helper10116990, ignoring its return. Then unconditionally call sound helper10116a30 for all arrays, in this order: flesh3,wall3,miss2,attack2(10212cd0),alert3(10212cd8),pain2(10212ce4). Each pointer is loaded during its loop; no snapshot array or success gate. Alert resources are slower_alert10/20/30.wav. Finally model-precache `models/slower_headgibs.mdl`, then `sprites/head_burst.spr`, ignoring those returns too. This is three model-helper requests and15 sound-helper requests, not evidence that every file exists or loaded.

## 10072110 — SetYawSpeed, thiscall(), RET

Calls engine CVarGetFloat1022302c(`cof_monsterhumanyawspeed`), receives ST0, stores float32, truncates with CVTTSS2SI to signed32 then converts that integer back to float32 with CVTDQ2PS. Writes fresh this.pev.yaw_speed(B0) after the callback. Fractional values truncate towardzero; no clamp. NaN/infinity/out-of-range use native indefinite80000000 under the usual masked FP mode, which converts to float−2147483648. Fresh-pev behavior is actually exercised by a cvar callback fixture. No stable meaningful EAX API is invented.

## 10072150 — Spawn, thiscall(), RET

Native aligned-stack prologue is retained by the instruction fixtures. First virtual30 Precache, then freshly read pev/model/flag/stringBase for SetModel10222f50(current edict,selected model). No model/precache success check. Model choice follows the same custom-or-two-default logic as Precache, but is evaluated again after its callback.

Requests `cof_monsterhumanscale` through CVarGetFloat. ST0→float32→CVTTSS2SI, integer NEG with32-bit wrap, then CVTDQ2PS determines mins.x/y; mins.z=0. **Maxs are fixed(8,8,72)**. This differs from symmetric size callers: do not replace maxs8 by positive scale. The scale callback can alter pev; SetEntityBounds1011a030 receives the freshly read pev plus pointers to these two local vectors. Cvar's4 caller bytes are cleaned together with bounds'12 after bounds returns.

After bounds callback, fresh pev.solid10c=3 and fresh pev.movetype108=4. Set M31c=247. Test healthV164 against floatzero with UCOMISS/LAHF/TEST: only ordered ±0 loads skill102267b0. Negative/nonzero/NaN health is preserved. Next view_ofs178/17c=0,180=28; M208=.5, M224=0, M304=340h. Then fresh virtual13c, actual bound inherited100c0200 MonsterInit. Those listed values describe **pre-init writes**; inherited initialization may change them. The wrapper has no post-init corrections or own Think assignment. Fixtures mock this boundary and include an Init mutation that remains visible afterward. Actual inherited Init and its engine/rules callbacks retain the prior independent contract.

## 10072540 — TakeDamage, thiscall(inflictor*,attacker*,float damage,DWORD bits), RET16

Only exact full bits==2 enters custom impulse/reduction. Masks containing2 plus any other bit bypass it. There is no local takedamage/alive/health/NULL-inflictor guard before this branch: even dead victims calculate the custom impulse first. Other bit patterns do not dereference inflictor in this wrapper.

For exact2, computes delta=ownV.origin8..10 minus midpoint of inflictor.absminC4..CC and absmaxD0..D8. Per axis the order is f32(origin-f32(f32(absmax+absmin)*0.5)). Length-squared order is f32(f32(f32(dy*dy)+f32(dx*dx))+f32(dz*dz)), then float→double, SQRTSD and narrow to float32. There is a native fallback CALL1016be90 only for ordered negative squared sum. For ordinary modeled float operations the sum of squares is nonnegative or unordered, so this fallback is statically read, not forced into fixture coverage.

Length ordered equal ±0 uses direction(0,0,1). Otherwise, including NaN, compute float32 reciprocal then component multiplication. Infinite inputs may produce NaN in their own axis and zeros in finite axes; the code does not sanitize those results. Call10087da0(this,**original currently loaded damage**), callee RET4/ST0. The previously reviewed force helper depends on damage and size volume and clamps only ordered values above1000; the local fixtures deliberately mock its returned force. This caller does not recompute force after damage reduction.

After force callback, reload own pev and capture ST0 as float32. Add direction*force to current velocity using float32 operations. Then reload caller damage argument (the force callback may have changed it), widen to double, multiply literal **double0.3** at101a1378, narrow to float32. This is not float0.3 multiplication: fixtures distinguish e.g. input3.0 producing0.899999976 rather than0.900000036. Save the selected/scaled damage locally **before** the next callbacks. Nonexact2 saves unmodified incoming float bits instead.

Call fresh virtualBC IsAlive, then if full EAX!=0 and fresh BYTE M1fc==0 call fresh virtual238 PainSound. The table binds BC→10013550(deadflag!=2) and238→10071f80; explicit mocks allow ABI boundary probes. Finally always call inherited1008bc50 with freshly read caller inflictor,attacker,bits but the previously cached local damage. Return complete inherited EAX. Alive/Pain changes to caller damage do not replace that cache; changes to inflictor/attacker/bits do affect final arguments. An exact2 branch can therefore forward later-mutated bits with already reduced damage in a synthetic callback witness. No transactional rollback or own suppression of base damage occurs.

## 10072730 — TraceAttack, thiscall(first entvars*,damage,Vector by value,trace*,bits), RET28

Reads V.takedamage170. Only ordered ±0 skips the own hitgroup write; NaN counts as the write path. When writing, copies full DWORD trace.hitgroup34 into M21c. It then **always** delegates1008c4d0 with all seven original stack DWORDs (first, damage, three raw vector components, trace pointer, bits), preserving vector signedzero/NaN bit patterns. Complete base EAX falls through though no separate high-level value API is asserted.

There is no own source/player exclusion or impact validity check. Consequently this early hitgroup write can occur before base TraceAttack rejects a source under its spawnflags/player rules. Base TraceAttack also has its own hitgroup/bleed/scaling logic; those are not replaced by this wrapper. A NULL trace is only untouched locally when takedamage is orderedzero, and the still-called base has its own requirements. No safe-pointer guarantee is inferred.

## Fixtures and limits

`python -B -X utf8 analysis/server-zombie-slower/b_fixtures.py`: **1,179 cases /65,619 decoded steps /529 of530 primary instructions**. The sole unexecuted instruction is negative-sqrt fallback call100725fc. Each complete native range, canonical source SHA and raw/dependency pin is verified before execution. The immutable shared VM SHA is7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6; only a packet-local subclass adds needed bounded instruction/call behavior, including x87 depth checks and128-bit scratch stores. Each case checks return-stack cleanup, return address, preserved registers and the next argument sentinel.

Cases cover three events, miss/hit and flags, first/second classification, every sound index, voice choice, CVTT boundaries/nonfinite inputs, ordered/unordered timers, model modes, repeated lifecycle callbacks, fixed maxima, pre-init writes, force/scaling order, exact damage bits, full-width alive and BYTE waiting gates, NaN direction/force, fresh/cached callback inputs, and trace pass-through. The force, inherited handlers, engine, random, resource and init calls are explicit mocks. The negative-sqrt route is not claimed covered by source-level testing or PC forcing.

No DLL/game execution, actual sound/resource load, gameplay test, allocator/lifetime validation, complete inherited behavior or arbitrary MXCSR/x87 exception mode is proven. Signaling NaNs/unmasked exceptions remain outside fixtures. A complete instruction read and finite boundary-model pass do not establish original-source recovery or overall game fidelity. Original resources and all historical/central files remain untouched.
