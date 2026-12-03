# PASS260 independent combat audit — CBookSimonSledgehammer

Static original `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C for all four entries read, hashes matched canonical partial-pass index, full native bytes independently compared with PE section mapping. Original DLL never loaded/executed. Proposed method names are navigation labels; these bodies do not recover original source spelling.

| Entry | End exclusive | Bytes | Native range SHA256 |
|---|---|---:|---|
|10024720|1002473a|26|2c9ed168ccd40312f7da56bfde194e1dca214b922d01b5122160c6cfa75e5fdc|
|10024740|1002484d|269|93d29e99a79747bb61fbf44338bf32f698e438e0f5a7f1b135e26b18c73e7fbb|
|10024850|1002485b|11|453147d3156869b3b10cb25ce3e3deb7450c8ecc7e8b88d7a1abe408028686b5|
|10024f70|10025224|692|818beca8ef3a19e69f70e37572a86b816cca3282442f8cdb8110222c81c630ee|

Total 998 bytes. Scratch native captures: `analysis/local/p260-<entry>.asm`. M=this; V=[M+4]; G=[10223188]; S=[G+98]. Addresses, offsets and masks below are hexadecimal unless explicitly decimal. f32/f64 mark instruction rounding, no FMA. FP comparisons assume execution continues with masked exceptions; no new rounding/FTZ/DAZ policy is imposed.

## 10024720 — self Killed callback with one ignored stack argument

ECX=M, **one incoming DWORD ignored**, RET4 at10024737. Ghidra `void FUN_10024720(void)` loses the stack argument and must not be used as callable ABI.

1. Load V at10024720.
2. Push gib argument1, write DWORD V.health164=0 at10024725.
3. Load fresh M.vptr; push fresh [M+4] at10024731.
4. Call M.virtual6c(own fresh pev,1) at10024734. ECX remains M.
5. RET4; no normalized return value is established. EAX is whatever the virtual callee leaves.

No local deadflag, alive, health, waiting flag or NULL guard; no generic TakeDamage intermediary. No actor, enemy or user pointer is obtained from the ignored incoming slot. This body itself does not install its callback or identify the ignored argument's source; lifecycle/AI caller evidence is separate. Numeric gib1 must remain1; do not silently substitute always-gib2. Actual Killed behavior depends on concrete vtable/derived implementation.

## 10024740 — HandleAnimEvent

ECX=M, stack event pointer, RET4 on all paths. It reads event DWORD+0 without NULL guard; remaining event fields are not consumed locally. Registers ESI=M and, on event2/3 path, EDI=hit are saved/restored. Numeric dispatch is the full 32-bit event value: exactly1,2,3 recognized, every other value (including negative/high values) delegates `100bf310(M,event)` and returns. There is no final RNG after the base branch.

### Event1

Call known `10087950` with this=M and five DWORD arguments in logical order:

`(float distance70.0 [428c0000], int damage30, DWORD bits80, playerOnly0, unused0)`.

Native caller reserves first slot with PUSH ECX and overwrites it with70.0; ECX had event pointer only before reloading M. It is not a sixth argument and not an event-pointer argument to the melee helper. Callee RET14h (20 decimal) is established in the previous complete helper contract.

If EAX hit private pointer is NULL, return immediately: no RNG/sound. Otherwise call engine RandomLong(-5,5) at102230b0 (SDK enginefuncs index90) and compute pitch with DWORD ADD100 (decimal). Then call100fc9f0 using **fresh own V after RNG**:

`(M.V.edict20c, channel1, "weapons/sledgehammer/sledgehammer_hitbody.wav", volume1.0, attenuation0.8f [3f4ccccd], flags0, pitch)`.

The literal is at101aaf38. No manual target health clear or Killed callback in event1. The ordinary melee helper already calls virtual TakeDamage for positive integer damage; its returned pointer is not a bool proving damage was accepted.

### Events2 and3

Same five-slot melee helper call except integer damage=1. Preserve returned target T in EDI across RandomLong and sound calls. NULL T returns without sound or kill. NonNULL T invokes the identical pitch/sound logic above first. After sound returns:

- reload T.V, set DWORD T.V.health164=0 at100247cf;
- reload T.vptr and own M.V;
- call T.virtual6c(M.V,1) at100247e0 with ECX=T;
- return without checking result or looking up T again.

Thus the sequence is **melee damage1 → hit-body sound → forced health0 → Killed(own pev,1)**. It is not just a one-damage attack and does not rely on that one damage becoming lethal. There is no local IsPlayer, IsAlive, class/team, takedamage or ownership gate. `playerOnly0` expressly leaves the helper's player-only gate inactive. Do not claim this is guaranteed player-only execution or guaranteed corpse/gib spawn. Helper may already have killed/deleted T; saved T is not revalidated afterward, nor is there protection against callbacks changing T.pev or M.pev. Fresh reads are part of original ordering.

### Known helper boundary

`analysis/server-monster-melee-geometry/contract.md` fully defines10087950: original hull trace, multiplayer last accepted TraceModel hit replacement, private-pointer return, positive integer damage converted to float, virtual64 delivery and five-DWORD ABI. Reuse that contract. Do not replace it with a new nearest-hit trace or infer hit success from HP changes. Damage mask80 corresponds SDK DMG_CLUB, but its final effect remains the target override's responsibility. Base event fallback100bf310 and ambient sound dispatcher100fc9f0 are already reviewed support.

## 10024850 — IgnoreConditions

ECX=M, no stack arguments, plain RET. CALL100bf880(M); OR full EAX,300; RET. EAX preserves every other inherited bit. No own activity, timing, health, weapon mode or random gate; no own field write. 300 is SDK light/heavy damage condition masks100|200 (`schedule.h`), not a direct suppression of received HP damage. Base100bf880 still performs hunger/cinematic logic from `analysis/server-monster-controls/contract.md`; do not replace the inherited result with a constant300.

## 10024f70 — TakeDamage with impulse and linked target forwarding

ECX=M; stack `(inflictor entvars*, attacker entvars*, float damage, DWORD bits)`; RET10h (16 decimal). Final EAX is returned directly from1008bc50, not void/bool normalization. Stack is aligned to16 with EBP retaining original arguments. No early immunity, alive/deadflag, effects, frags, skin or damage-budget guard is present in this derived body. In particular it differs from main CBookSimon10070c30 and Sawer10028210 despite shared impulse code.

### Exact bits2 branch, 10024f79..10025111

CMP complete bits DWORD with2; only exact equality takes impulse/scale. Bits3,82, etc. bypass this local special path even if they contain bit2. For all other bits, effective damage is the original float bit pattern copied by MOVSS. Null inflictor is not dereferenced on that branch locally, though downstream callees may dereference it.

Exact2 reads inflictor without NULL check and constructs delta using own V.origin and inflictor absmax/absmin, not attacker origin:

`dx = f32(V.origin.x - f32(f32(I.absmax.x + I.absmin.x) * .5f))`

same for dy,dz. Own V is snapshotted for the initial position reads; all three delta values are formed before DamageForce. Constants `.5f@101a1dd8`, `1.0f@101a1390` and `double .3@101a1378` were independently read from PE bytes.

Length order is `s = f32(f32(f32(dy*dy) + f32(dx*dx)) + f32(dz*dz))`; promote s to double. UCOMISD(0,s)/JA at10025029/2d selects libm1016be90 only for ordered s<0. Otherwise SQRTSD including NaN; result narrows to f32 length at1002503d. No FMA or alternative summation order.

UCOMISS length,0 followed by LAHF/TEST AH,44/JP implements **ordered equality to zero** for the special vector. If length is ±0, direction=(+0,+0,+1), with X supplied by zero-initialized local, Y explicitly zeroed, Z loaded1. Otherwise, including unordered NaN, compute reciprocal=f32(1.0f/length), multiply each delta component by it with f32. NaN is not turned into the fallback vector. Infinite magnitude may yield reciprocal0 and infinity*0 NaNs; underflow-to-zero may select fallback; the code adds no finite/clamp checks.

Next10087da0(ECX=M, original damage), one stack float, returns ST0 and consumes4. This is the already reviewed DamageForce: volume=f32(f32(size.y*size.x)*size.z), double73728/volume * originalDamage *5, f32 result, cap only ordered force>1000; no negative/zero-volume validation. At100250c3 FSTP narrows force to float32. Direction locals survive callback; **own V is reloaded after DamageForce** at100250c0 and supplies current velocity.

Velocity components are `f32(f32(direction.axis*force)+current V.velocity.axis)`. XY written as one QWORD at10025105, Z DWORD at1002510a. These are additions, not replacements or impulses based on frametime. Damage is reduced separately using promoted original float and **double0.3 MULSD**, then CVTPD2PS at1002510d: `effective=f32(f64(originalDamage)*double(.3))`. It is not MULSS0.3f. The original incoming damage slot is not rewritten; effective is saved in a local at1002511b for both subsequent deliveries. Velocity is changed even if base damage later rejects the call.

### Linked target lookup and pre-lethal output

At10025118 reload own V; read `V.message1d8`, resolve with current G.stringbase, call10118590(NULL,name). This happens **on all paths**, not only exact bullet2 and not only nonzero message. No local empty-name guard, no frags mode gate. Known resolver may interpret special names/aliases, then targetname fallback (`server-targets`); do not rewrite it as a bare classname search. Preserve returned linked private T in ESI until forwarding.

NULL T skips all linked actions and proceeds to own base damage. NonNULL T:

1. Call T.virtual78() with no args, save returned pointer H in a local. This is the class-dependent monster conversion/identity hook, not a boolean or assumed universally equal T.
2. Regardless of H/null or lethality, call10118460(NULL,"player") (`101a2130`), saving returned private P. It selects a classname through the known wrapper, not attacker/current local-player identity, and may returnNULL.
3. Reload own V and compare effective damage against **own** V.health164 at10025172. COMISS effective,health / JB skips the output if effective<health **or unordered**. Equality qualifies; ±0, negative/Inf follow the same ordered comparison. No positive-damage condition. Then require H!=NULL, P!=NULL, and H.m_iszTriggerTarget334!=0 in that order.
4. If all gates pass, FireTargets10101ff0(S+H334,P,P,USE_TOGGLE3,float0). Stringbase is reloaded after the preceding lookups. The already reviewed targets contract supplies alias enumeration/Use semantics. This is a pre-damage callback, based on the derived caller's health snapshot; it can occur even if actual target/base damage later does something else.
5. **Only after FireTargets returns**, set saved H.m_iTriggerCondition330=0, then saved H.m_iszTriggerTarget334=0. Do not clear before callback to create an invented reentrancy guard. H is saved and not reacquired through virtual78. Reload own V after these stores.

MONSTER field names330/334 are supported by native table10216e08 through `server-monster-hearing/contract.md`. No reads of linked target health or trigger condition330 appear in the gate. If any gate fails, no output/trigger-field clearing occurs; the own V pointer loaded before the comparison is carried to the next owner read.

### Forward linked damage, then always call own base

For T!=NULL, after the optional trigger block:

- reload T.pev at100251de;
- read own V.edict20c (fresh own V if FireTargets ran, otherwise the earlier pointer);
- write T.V.owner19c = own edict at100251f0; this is a persistent assignment, no restoration afterward;
- reload T.vptr, ECX=T, call T.virtual64(original inflictor, original attacker, effective damage, original bits) at100251fd.

This owner write precedes the virtual call and can change downstream behavior. No check that T!=M, different class, alive, or nonrecursive; self/alias cycles are possible and locally unguarded. Original inflictor/attacker are **not replaced with M.pev** just because owner is set. T's EAX is ignored. Linked callback may change own state; no initial gate/normalization/lookup is repeated afterward.

Always call1008bc50(ECX=M, original inflictor, original attacker, locally saved effective damage, original bits) at10025217, even if T was NULL or linked damage returned0. Effective is reloaded from local after linked callback, not taken from clobbered XMM0. Return base full EAX and RET16. Do not hand-implement this as health subtraction: known base includes damage/freeze/dead/impulse/death/AI behavior, and original flags remain intact. Linked and own base deliveries are sequential independent effects, not a return-early redirect.

## Evidence links and limits

Full canonical source paths: `decompiled/server/partial-pass/functions/0x10024720.c`, `0x10024740.c`, `0x10024850.c`, `0x10024f70.c`. Bodies/index bounds matched independent native capture and all998 bytes; no partial unread tail in these four entries.

Existing support reused, not recounted: server-monster-melee-geometry, server-monster-damage, server-monster-controls, server-monster-hearing, server-targets, server-ambient-routing, server-booksimon-combat. SDK eiface independently maps102230b0 to pfnRandomLong; cbase.h maps bits2/80 to DMG_BULLET/DMG_CLUB; schedule.h maps300 to LIGHT_DAMAGE|HEAVY_DAMAGE. Numeric masks remain authoritative if reconstruction uses different headers.

Still outside this independent audit: this class's callback-install sites and vtable RTTI binding (parallel lifecycle/AI review), actual map aliases/target configuration and lifetime during callbacks, MDL event timing, engine traces/RNG/audio behavior, unmasked hardware FP exceptions, full libm exceptional path, runtime equivalence. No executable native-subset fixtures were added for these four bodies in this subtask; static bytes/control flow/ABI are the evidence, not a claim that the original DLL was run.
