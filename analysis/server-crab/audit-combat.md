# PASS261 independent combat audit — CCrab (slower2 model)

Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, read-only. Read full canonical C and full original native text for all four entries. Canonical C hashes match partial-pass index; every native byte and complete interval were independently checked with PE section mapping. No DLL load/execution, game, resource or catalog edits. Root's parallel factory/RTTI review supplies the CCrab class binding; visible slower2 asset name alone is not a class identity.

| Entry | End exclusive | Bytes | Native range SHA256 |
|---|---|---:|---|
|1002aa40|1002acd5|661|4960747f3a0c675765ed0c7d8948e4fc5cfe3fee9ea580d780c5f63caf193ce2|
|1002ace0|1002ad42|98|70b24e72b2ccfe3050356c48ef054aa699b71bba998253f951e89e2b98383e45|
|1002b4c0|1002b6ab|491|a8a678142dea3484cdf389c888952d29998e3720af669c6f7c605f30257237d2|
|1002b6b0|1002b714|100|8c4f552f49db12a4f609e0433bf787dd4023c8a24c0118a6dd05a86c0893f5d2|

Total1350 bytes; scratch `analysis/local/p261-<entry>.asm`; canonical `decompiled/server/partial-pass/functions/0x<entry>.c`. M=this, V=[M+4], G=[10223188]. Offsets/masks/addresses hex; explicitly named counts/physical values decimal. f32/f64 specify the corresponding instruction's rounding with no FMA. FP classifications below assume masked exceptions allow execution to continue; no new MXCSR/FTZ/DAZ policy is imposed.

## 1002aa40 — HandleAnimEvent

ECX=M, one event pointer DWORD, RET4 on all paths. Read event+0 without NULL guard. Recognized exact event DWORD1/2/3; every other value calls inherited100bf310(M,event) then returns immediately, without own RNG, sound, punch or helper attack. ESI=M and EDI are saved.

### Shared melee call

Each recognized event calls reviewed10087950 with five stack DWORDs:

- event1/2: `(55.0f,int32 CVTTSS2SI([1022681c]),bits4,playerOnly0,unused0)`;
- event3: same but CVTTSS2SI([10226820]).

Distance is literal425c0000. Damage globals are float runtime skill values; they are not fixed integers or proven by the immediate distance. CVTT truncates towardzero, masked NaN/Inf/out-of-int32-range gives80000000. No clamp/sign check before helper. Helper's own signed positive-damage gate still matters: negative/zero integer damage may still return a hit pointer without delivering TakeDamage. A PUSH ECX slot is immediately overwritten by55.0f; do not treat event pointer as an extra argument. Callee RET14h (20decimal) is already established in `server-monster-melee-geometry`.

Hit T is saved from EAX to EDI. NULL goes directly to miss sound selection; it does not call base event or return silently. NonNULL T is not revalidated after the helper's damage callbacks.

### Punch and velocity, only when target flags low byte intersects28

Immediately read T.pev and TEST BYTE[V+1a8],28 (SDK FL_CLIENT8 or FL_MONSTER20). This is a union check, not player-only or an alive check. If neither bit is set, skip all local punch/velocity but still classify and play hit sound.

| Event | punchangle writes | Velocity operation |
|---|---|---|
|1|V70 roll=-18.0, then freshV68 pitch=+5.0|fresh velocity minus100.0f * current G.v_right40/44/48|
|2|V70 roll=+18.0, then freshV68 pitch=+5.0|100.0f * current G.v_right40/44/48 plus fresh velocity|
|3|V68 pitch=+5.0 only; roll untouched|fresh velocity minus100.0f * current G.v_forward28/2c/30|

Punch is assigned, not accumulated. All paths leave punchangle.y at6c untouched. Event3 does not first reset roll. Constants100.0f@101a1f1c and ±18/+5 immediates independently match PE. No normalization, distance scaling, mass, movetype or frametime gate.

Operations per component are distinct MULSS then ADDSS/SUBSS, with float32 rounding at each operation. In add event2 the product is the first ADDSS operand and old velocity second; subtraction paths use old minus product. XY are written as QWORD via UNPCKLPS/MOVQ, then Z via a float local and DWORD store. Native G basis is read **after**10087950 and its internal engine/damage callbacks; it is not recomputed locally or snapshotted from the original attack entry. Existing melee contract establishes MakeVectors and further callbacks, so the global basis may be whatever those callbacks last left. The code reloads T.pev after punch stores, then uses one T.pev snapshot for velocity. No external callbacks occur inside this scalar arithmetic block.

### Sound class selection has two observable Classify calls

For every nonNULL hit, including flags failing28:

1. Reload T.vptr; call T.virtual50() with ECX=T.
2. If first result==0, select wall-strike family immediately.
3. Otherwise reload T.vptr and call virtual50() **again**. Second result==1 selects wall family; every other second result selects ordinary-strike family.

The second call is not a reused result. E.g. first2 then second0 selects ordinary strike, not wall; first0 triggers only one call. No RTTI/type/lifetime check replaces these virtual calls. The flags/punch branch and the sound-class branch are independent.

All sound paths call RandomLong(-5,5) first and preserve `(EAX+100) mod2^32` as pitch in EDI; then call RandomLong(0,lastIndex) for sample. Sound arrays and PE pointers:

- ordinary strike, lastIndex2, table102120b8: 101ac2dc `slower/hammer_strike1.wav`,101ac2f8 `slower/hammer_strike2.wav`,101ac314 `slower/hammer_strike3.wav`;
- wall strike, lastIndex2, table102120c4: 101ac330 `slower/hammer_strike_wall1.wav`,101ac350 `slower/hammer_strike_wall2.wav`,101ac370 `slower/hammer_strike_wall3.wav`;
- NULL miss, lastIndex1, table102120d0:101ac390 `slower/hammer_miss1.wav`,101ac3a8 `slower/hammer_miss2.wav`.

Native directly indexes the array with engine EAX, no local clamp. Normal valid ranges are engine RandomLong's contract, not enforced here. Variant call occurs after pitch call even for miss. At common1002ac8b it reloads fresh own M.pev and edict after RNG; emits100fc9f0(ownedict,channel1,sample,1.0,0.8f,flags0,pitch). Cdecl ADD ESP10h there cleans the two deferred RNG calls, not four extra sound arguments.

After the sound call, another RandomLong(0,1) always occurs on recognized events, regardless of hit or flags. If its full EAX is nonzero, direct1002a9a0(ECX=M); otherwise return. It is an exact direct call, not a virtual sound override, and its own RNG/sound behavior belongs to parallel class helper review. Do not elide the third RNG or move it before sound. Cdecl ADD ESP24h cleans sound7DWORD plus this RNG2DWORD. No boolean return is synthesized; EAX is incidental to whichever final path ran.

## 1002ace0 — IgnoreConditions with deadline368

ECX=M, noargs, plain RET. First call known100bf880(M), preserve full inherited mask in EDX. Only afterward load current M214 activity. Base helper's hunger/cinematic side effects and returned mask remain intact; do not replace it with a constant.

- activity1e: load current G pointer and M368 deadline, COMISS(deadline,currenttime)/JB. Add300h only when ordered deadline>=time. Equality qualifies; unordered NaN skips. Return inherited mask OR300 (SDK light/heavy damage conditions100|200). No deadline write in this branch.
- activity1a **or1b**: read current time, COMISS(time,M368)/JBE. Only strict ordered time>deadline writes M368=f32(time+2.0f) through ADDSS with101a1380. Equality/NaN do not update. The returned mask is still inherited unchanged, even after update.
- all other activities: no own write or added mask.

Do not import Sawer's activity1a-only variant or double time addition. This body has no first-time deadline initialization or lower clamp. All own activity/time reads happen after base callback; no later external calls inside the comparison/write block. It does not directly clear condition bits or block HP damage. M368 semantic deadline is evident from uses; original variable name is not established by this body.

## 1002b4c0 — TakeDamage impulse and optional pain callback

ECX=M; stack `(inflictor entvars*, attacker entvars*, damage float32, bits DWORD)`, RET10h. Full EAX comes from final1008bc50 and is not normalized; Ghidra void signature loses that forwarding return. EBP retains incoming stack arguments while ESP aligns16. No class-specific health, frags, skin, effects or deadline guard at entry.

### Exact bits2 only

CMP complete bits,2 at1002b4c9. Only exact2 gets special impulse/scaling, not bitwise inclusion. Other bits copy original damage float bit pattern, skip local inflictor dereference, and still run alive/pain/base path below.

For exact2, inflictor is dereferenced without NULL guard. Per-axis delta:

`f32(ownV.origin - f32(f32(inflictor.absmax + inflictor.absmin) * .5f))`.

It is inflictor bounding midpoint, not attacker/current velocity. f32 square sum is `(dy²+dx²)+dz²`, with independent MULSS and ADDSS. Promote sum to double. UCOMISD(0,sum)/JA invokes1016be90 only for ordered negative sum; otherwise SQRTSD including NaN. Narrow length to f32.

UCOMISS length,0/LAHF/TESTAH44/JP: ordered length==±0 chooses direction(+0,+0,+1); otherwise including NaN uses reciprocal=f32(1/length) and each delta*f32 reciprocal. No NaN sanitization; infinity/underflow retain original instruction behavior. The X zero local is explicitly created after length computation at1002b58b; this is not an implicit uninitialized zero.

Call10087da0(M,ORIGINALdamage), one DWORD, RET4, ST0 force. Full reviewed DamageForce contract reused: f32 volume=size.y*size.x*size.z; double73728/volume * originaldamage *5; float32 result capped only for ordered>1000; no negative/zero-volume validation. FSTP at1002b60a rounds returned force to float32. Own M.pev is reloaded after helper before velocity reads.

Velocity gets `f32(f32(direction*force)+oldVelocity)` per axis, XY QWORD write1002b64c then ZDWORD1002b651. Original damage slot is reread separately and promoted to double; MULSD double0.3@101a1378 then narrow gives effectiveDamage. This is not MULSS0.3f. The incoming damage slot remains unchanged; a local stores effective at1002b663. Impulse occurs before any alive/pain/base policy and is not rolled back if base later rejects damage. Unlike main BookSimon/Sledgehammer, no linked-target lookup or target forwarding here.

### Pain gate then always base damage

Reload M.vptr and call virtualbc() noargs at1002b66f. This callback is class-dependent; do not replace with a universal health>0 condition or assume no side effects. If its full EAX is zero, skip pain. If nonzero, read **fresh BYTE M1fc** (m_bWaitingToDie per native MONSTER provenance). Only byte==0 reloads vptr and calls virtual238() noargs at1002b682. Nonzero waiting byte skips pain; upper bytes of that field are not tested.

Regardless of alive/waiting/pain results, call1008bc50(M,original inflictor,original attacker,locally saved effectiveDamage,original bits), then return full EAX/RET16. Effective damage reload after virtual calls protects against XMM0 clobbers. Callback changes to state are not re-gated or reversed. There is no own lethal test, activity/flinch preparation, health debit or immunity return; do not transplant Sawer's extra pre-lethal block. Concrete PainSound behavior/binding is supplied by the parallel class review and may be empty even though virtual call is present.

## 1002b6b0 — TraceAttack records hitgroup then delegates

ECX=M, **seven stack DWORDs**, RET1ch (28decimal): `(attacker entvars*, float damage, Vector direction by value [x,y,z], TraceResult*, DWORD bits)`. Ghidra's seven untyped parameters are not seven independent high-level arguments; vector is by value, no hidden output pointer.

Read own V.takedamage170 float, compare with +0.0@101a1370 using UCOMISS/LAHF/TESTAH44/JNP. Only ordered ±0 skips local store. Nonzero finite/Inf and unordered NaN load trace.hitgroup DWORD+34 and write M.m_LastHitGroup21c. No trace-pointer NULL guard on this enabled branch. It does not replace/scaledamage or rewrite the trace. The trace pointer is loaded from incoming[EBP+1c] before the comparison but dereferenced locally only on the enabled path.

Then ALWAYS call reviewed1008c4d0(ECX=M,original attacker,original float damage,three original direction float bits copied by MOVSS,original trace pointer,original bits), including takedamage0 path. Seven stack slots copied in correct logical order; PUSH ECX at1002b6e5 reserves the damage slot and is overwritten with original damage at1002b703, not an extra this argument. Base callee consumes1ch, wrapperRET1ch consumes original arguments. ECX stays M through packing. Base result in EAX is not replaced with own success code.

Hitgroup store happens before base checks/side effects, not after. Do not optimize it away merely because base TraceAttack also uses hitgroup: preserve the original order and class-specific guards. Full base1008c4d0 includes its own hitgroup scaling, trace bleeding and multidamage behavior as documented in server-monster-damage, not directly reimplemented here.

## Reused evidence and remaining boundaries

Existing contracts: server-monster-melee-geometry (10087950 five-slot ABI and original trace/MP selection), server-monster-controls (100bf880), server-monster-damage (10087da0/1008bc50/1008c4d0 and native field names), server-ambient-routing (100fc9f0), server-targets/SDK enginefuncs binding for102230b0 RandomLong. SDK globalvars establishes forward28/right40; native ENTVARS corroborates punchangle68,velocity20,flags1a8,takedamage170; MONSTER fields214 activity,1fc waiting,21c hitgroup. FP constants and all eight sample strings/pointers were independently read from original PE.

No numerical skill values are inferred for runtime globals1022681c/20; their cvar/refresh producers remain support unless separately captured by root. Exact concrete Classify/IsAlive/PainSound/direct1002a9a0 behavior is not guessed from model naming and can be joined to the separately audited class vtable. Actual model event timing, engine traces/RNG outputs, mutable target lifetimes, unmasked hardware exceptions/libm exceptional path and gameplay equivalence remain unexecuted. These four bodies are fully read byte/control-flow audits; no native-subset executable fixtures were added by this subtask.
