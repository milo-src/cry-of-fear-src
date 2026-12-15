# CRecharge actions — Use, Off and Recharge

Three complete local server bodies: Use100b2ee0..100b316a inclusive (651bytes), Off100b2cb0..100b2d45 (150bytes), Recharge100b2d80..100b2da2 (35bytes). **836 bytes / 209 instructions**. Original server SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; original DLL only read as data. `actions_native.json` retains complete bodies, canonical C hashes, native float/literal pins and bounded RTTI evidence.

Off and Recharge names are actual PE exports: ordinal217 `?Off@CRecharge@@QAEXXZ`, ordinal236 `?Recharge@CRecharge@@QAEXXZ`. Use is linked through vtable101cebb8+e8 with CRecharge RTTI; method role name is analytical. This table's slot8 is captured, but its eventual scheduling behavior belongs to its separate helper contract. No game execution or interpreted instruction tests.

## State and callback boundaries

The local offsets are authoritative: private+180 next-charge deadline (float32); +184 recharge delay (signed DWORD); +188 remaining charge (signed DWORD); +18c sound state (signed DWORD); +190 shared sound deadline (float32); +e4 two-word entity handle; +78 think callback pointer. The companion [lifecycle contract](lifecycle_contract.md) pins native save descriptor names: +180 m_flNextCharge, +184 m_iReactivate, +188 m_iJuice, +18c m_iOn, +190 m_flSoundTime. The friendly labels here describe those observed roles; other callback-role labels remain analytical. Entvars+134 is frame, +16c on activator is tested as a signed DWORD (high bit set), +1c0 on resolved player is armorvalue. Do not replace the high-bit condition with an arbitrary nonzero inventory check.

Handle assignment10017740 uses ECX=this+e4 and the activator argument;100177a0 uses the same embedded handle and resolves private data with edict/serial validation. Every resolver call below is separate; no strong reference, stable pointer, lifetime or nonNULL guarantee is established. The called sound wrapper is100fc9f0. Its volume/sentence/engine behavior remains external; numbers below are wrapper arguments, not guaranteed final audio output.

## 100b2ee0 — Use

Thiscall ECX receiver; four incoming stack arguments consumed by RET10h; only first (activator P) is read. EBP/EBX/ESI/EDI saved. No NULL activator guard precedes reading P.pev.classname plus global string pool. Exact case-sensitive NUL comparison against `player` is performed inline; mismatch returns with no own object state updates. This is a classname test, not initially a virtual predicate or alive check.

Read signed remaining charge. If <=0, assign receiver.pev.frame=1.0f then call Off(this). Afterwards reload charge and globalvars pointer. If charge remains<=0, take denial path; if callbacks made it positive, continue normally. Thus an empty device can invoke stop/recharge scheduling before denial and state must be reread.

With positive charge, read fresh P.pev+16c. If signed value>=0, take denial path. If negative, invoke receiver.virtual+8(0.25f), then assign think+78=Off. Callback writes to this think pointer are therefore overwritten afterwards. Load next-charge deadline and fresh global time, COMISS(deadline,now), JAE returns when ordered deadline>=now. Equality is throttled. **Unordered comparison does not take JAE and proceeds**, under masked floating exceptions; this is not equivalent to an ordered `now > deadline` condition. COMISS can trap on NaN if invalid exceptions are unmasked.

Assign this+e4 handle from P, resolve it, and call resolved object's virtual+d0. There is no NULL check before the vptr load. Full EAX==0 returns; nonzero enters sound/armor actions. This predicate is later than classname, scheduling and handle assignment. No explicit health/alive check exists in this local body. The caller-supplied other three Use arguments are ignored.

### Sound state machine

Read current sound state S at+18c. If S==0, write S=1 before calling100fc9f0(receiver.pev.edict,3,`items/suitchargeok1.wav`,0.85f,0.8f,0,100). Volume bits3f59999a, attenuation3f4ccccd. After sound returns reload global time and sound state, then write shared sound deadline+190=`float32(double(now)+doubleLiteral0.56)`. The preserved literal is binary64, not an ADDSS float constant.

If the loaded/reloaded sound state is exactly1, compare current global time against+190. COMISS(now,deadline)/JB skips when now<deadline **or unordered**; ordered equality permits transition. Write S=2 before calling the loop wrapper100fc9f0(edict,6,`items/suitcharge1.wav`,0.85f,0.8f,0,100). Other state values do not run this transition. No loop-state reset occurs in the successful Use tail. Sound callbacks can mutate charge, handle, state, time or pev; later reads occur as shown and earlier guards are not rerun.

### Armor/charge update

Resolve the embedded handle again and read resolved.pev. Compare literal100.0 against armor+1c0. COMISS(100,armor)/JBE skips update for armor>=100 or unordered; only ordered armor<100 proceeds. This allows negative and negative-infinite values; there is no lower clamp.

For update: decrement the receiver's **current** signed DWORD charge by one with native wrapping DEC (no fresh positivity guard), then resolve handle again. Read that result's current armor, add1.0 using ADDSS, and store to that same freshly resolved pev. Resolve handle again to compare its armor against100; if ordered >100, resolve yet again and store literal100.0 to that result's pev. Equality/unordered skip the clamp. These are up to four independent armor-path resolutions including the initial check; callbacks/lifetime changes must not be collapsed into one cached player pointer. There are no NULL checks before their dereferences. The initial predicate success is not repeated for later results.

Even if armor was already full or unordered and no charge was consumed, the successful tail refreshes global time and assigns next-charge+180=`float32(double(now)+doubleLiteral0.1)`. It then returns. If the decrement reaches zero, this body does not immediately call Off again; that depends on later callback/use scheduling. No health increment, own damage call or network update exists here.

### Denial path

The denial path is entered for still-empty charge after Off or nonnegative activator field+16c. It uses globalvars pointer cached at entry or refreshed immediately after Off, then loads current time. COMISS(now,soundDeadline)/JB returns for ordered now<deadline or unordered; ordered equality allows denial.

Write shared sound deadline=`float32(double(now)+doubleLiteral0.62)` **before** calling100fc9f0(edict,3,`items/suitchargeno1.wav`,0.85f,0.8f,0,100). The denial path does not update next-charge+180 or start the successful armor path. The same+190 field gates startup-to-loop and denial sounds; they are not independent timers. All floating conversion/add/store steps follow actual SSE/MXCSR rounding and exception behavior, without fast-math reassociation or assumed saturation.

## 100b2cb0 — Off

Thiscall receiver, no explicit arguments, ESI saved, plain RET. If signed sound state>1, call100fc9f0(receiver.pev.edict,6,`items/suitcharge1.wav`,0.0f,0.0f,flags20h,pitch100). This is a stop request with raw wrapper arguments, not a local audio implementation. State1 does not stop that sample; negative states also skip. After any callback, unconditionally write state+18c=0, overwriting callback changes to this field.

Load rules pointer from10222ee4. Only when pointer nonNULL **and charge equals exactly0**, call rules.virtual+c0 with ECX=rules and no explicit args. Negative charge does not qualify. Convert returned ST0 through helper1013df50; store full resulting signed integer to+184 before checking it. No use of an old configured+184 precedes this call. Rules callback may change charge, but the equal-zero guard is not reevaluated after it.

If converted delay>0, convert signed integer to float via MOVD/CVTDQ2PS (MXCSR rounding), call receiver.virtual+8(delayFloat) using fresh vptr, then assign think+78=Recharge **after** callback. Otherwise assign think+78=101028d0 (existing SUB_DoNothing entry). RulesNULL or charge!=0 also assign SUB_DoNothing but leave+184 unchanged. No own timer cancellation/store, refill, frame reset or sound-deadline reset is added on these fallback paths. A callback can have external scheduling effects; think pointer assignment does not establish a full scheduler contract.

The supporting124-byte1013df50 conversion helper has49 instructions and is not new primary REVIEW credit. It consumes ST0. If feature DWORD102328ec>=2 (signed), FISTTP stores truncation-toward-zero signed32; masked invalid conversions yield integer-indefinite80000000. Fallback extracts extended sign/exponent/mantissa, returns integer magnitude truncation with sign for ordinary representable finite inputs, returns0 for magnitude<1, and selects80000000 for overflow/unsupported representations. Fallback invalid path FCOMP reads float32 bitsffffffff (a quiet NaN operand), so invalid-operation behavior is material. Its FRNDINT/FCOMP/FISTTP paths affect x87 state/exceptions; do not model it as a side-effect-free portable C cast for all NaN/invalid modes. For ordinary finite1.9, resulting delay1 is converted back to float1.0; the original fractional part is not scheduled.

## 100b2d80 — Recharge

Thiscall receiver, no explicit args, plain RET; no callbacks. CVTTSS2SI converts current float32 global10226870 to signed integer with truncation toward zero, independent of MXCSR rounding selection (exceptions still apply). Store to charge+188. Then fresh pev read, frame+134=0; finally think+78=101028d0. Negative capacity is not clamped; masked NaN/overflow produces80000000 and is stored. No sound, deadline or sound-state reset occurs. Global capacity provenance belongs to lifecycle/skill dependencies; this local code does not hardcode a refill amount.

## Evidence and scope

`python -B -X utf8 analysis/server-recharge-lifecycle/actions_capture.py --verify` replays original DLL SHA, complete saved primary ranges, native bytes/disassembly, constants, sample names, RTTI/slots, actual export names and dependency hashes. Constants0.56/0.62/0.1 are pinned as binary64; armor100/step1 as binary32. Member/engine callbacks and global data lifetimes remain dependencies; no instruction interpreter, game process, visual test, source deployment or full gameplay parity is claimed.
