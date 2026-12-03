# PASS259 independent CBookLaser frame audit

Original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 independently checked. Full original span [10023900,100240d1): 2001 bytes, 483 objdump rows including byte continuations, range SHA256 a60c6c63d812e4d457d136e55524f718c0d8bde43fd18a202a863efa373566fc. Every original byte matched; full native body compared with existing partial-pass/functions/0x10023900.c. No DLL execution or gameplay reconstruction. No fixture execution claimed for this report.

Notation: W=this, P=[W+160], V=[P+4], WV=[W+4], G=*10223188, now=float[G]. Offsets hex. The parent pins CBookLaser vptr101aa990, slot158. This is a thiscall with no stack arguments and plain RET. Saves ESI/EDI, aligns ESP to8, restores through EBP. Every normal path calls known1011d560(W) at100240c6 before returning; this is CALL, not tail JMP. Its return is not normalized. No whole-frame owner/alive/ammo/stamina guard.

## Active beam and released attack: 1002390d..10023bb1

Only the active prefix checks PNULL: BYTE W1f8!=0 AND P!=NULL. Then reads P22b4 | P22b0 | V.button184 and tests bit1. This is a union of three input fields, not just current button. No other bit opens this gate.

If bit1 is absent:

1. Set BYTE W1f8=0 BEFORE virtual198(1,1,0) on W.
2. Read fresh now, compute f32(double(now)+double0.1). Store same result W1d0 then W1cc. W1d4 and P308 untouched here.
3. Obtain current animation duration by the special ABI described below. Add fresh now to ST0 using x87 FADD and store directly into W1d8 (no caller intermediate duration narrowing).
4. Reread P, clear P5d0 bit10h; reread P/V for MessageBegin(MSG_ONE_UNRELIABLE8,global10226660,NULL,P.edict). WriteByte0, MessageEnd. Existing usermessage-registry names this ID KillWpnPart, declared payload size1.
5. Reread P/V, call100fc9f0(P.edict,channel1,burnPath,volume0,attenuation0,flags20h,pitch100). This is a sound-stop request. Then read WV fresh and call100fc9f0(W.edict,channel0,endPath,1.0,0.8,flags0,100). Owner edict and weapon edict differ.
6. Continue common speed/motion handling; no early frame return.

If bit1 remains set:

- Strict ordered now > WV.fuser1+258 permits burn sound. COMISS/JBE rejects equality and unordered NaN under masked exceptions. Sound100fc9f0 uses player V captured at prefix input check, channel1,burnPath,1.0,0.8,flags0,pitch100. After callback reread G/time and WV; write WV258=f32(now+2.0) via ADDSS. Sound outcome is not checked. If not due, WV pointer remains the earlier read for the next gate; after sound it is reloaded.
- Independently reread now; strict ordered now > WV.fuser2+25c permits damage. Same equality/NaN rejection. A burn refresh does not itself block damage unless its callback changes relevant state.
- Call current P.virtual228(hidden Vector*out), obtaining source. Reload P; call100dfea0 with ECX=P, stack(hidden directionVector*out, floatbits3db27eb6). This is approximately0.0871557444, not a byte argument. Helper ABI has hidden result storage; support semantics belong to existing player-aim contracts.
- Call seeded bullet10088ca0 with ECX=current P and exactly17 DWORD stack arguments (RET44h): hidden spread-output pointer; count6; sourceXYZ by value; directionXYZ by value; spreadXYZ each3d32aae3 (approximately0.0436200015); distance400.0 (43c80000); kind32h; tracerFrequency0; signed integer damage5; attacker=current P.pev; seed=current P2288. Attacker and seed are read before final ECX reload. No ammo debit, explicit recoil, RNG call, damage-result branch or use of returned spread in this body. Six pellets, not32 pellets or damage50.
- After bullet callback, fresh now and WV; write WV25c=f32(double(now)+double0.1). No repeated active/input guard after source/aim/bullet callbacks.

Known server-bullet-traces contract establishes kind32h suppresses impact decals and bubble trail in seeded callee; this is a cross-link, not another newly reviewed bullet body. Full collision/damage behavior remains that existing contract.

Literals verified directly from PE: double0.1 at101a1df8, double0.5 at101a1e48, float2 at101a1380, burnPath101aac20='weapons/booklaser/flamethrower_burn.wav', endPath101aac48='weapons/booklaser/flamethrower_end.wav'.

## Animation/model duration ABI

Every duration call first PUSHes fresh P.V.weaponanim+21c, then PUSHes WV.edict+20c and calls engine GetModelPtr10223070. ADD ESP4 removes only the edict argument, leaving sequence. PUSH returned model; call1000f390(model,sequence). This is NOT a two-argument GetModelPtr. The sequence snapshot precedes GetModelPtr callback; the returned model follows it. Engine slots and duration helper are already reviewed support.

Virtual198 always receives three DWORD arguments (sequence,1,0), including branches where Ghidra omits arguments. Known callee returns animation duration through x87 ST0. Released-attack branch adds now with x87 before FSTP to W1d8; all movement duration branches FSTP to float32 d first and then use scalar SSE arithmetic. Do not silently unify their operation sequence.

## Common speed and outer motion gates: 10023bb1..10023c35

Always reread P into EDI and immediately dereference P+4, even if prefix skipped because PNULL. The earlier guard is not a whole-body NULL guard.

Save speed s = f32(sqrt(double(f32(f32(vx*vx)+f32(vy*vy))))), using V.velocity20/24, not velocityZ. A negative ordered sum takes known fallback1016be90; otherwise SQRTSD including NaN. Normal finite squared sum cannot be negative, but fallback remains in native. Saved speed is a stack snapshot across later callbacks. Large values may overflow toInf; tiny values may underflow to0.

Motion suffix allowed only if DWORD W1f0==0, DWORD W140==0, W128!=2, AND strict ordered now>W1cc. Failure goes directly to base frame. Speed computation occurs even on failure. W1f0 corresponds to shared reload state; keep other opaque fields raw unless separately named by existing descriptor support.

Call known JustJumped100f5da0 on the saved EDI player. Existing server-glock-frame proves fullEAX0/1 from BYTE P3aa and does not clear the latch. Read W128 after that callback. All subsequent motion blocks are sequential, not a switch. Timers modified by an earlier block are not subjected to the outer primary gate again.

## Jump transition

When JustJumped nonzero and current stateW128==0:

- Store W128=5 BEFORE animation(4,1,0).
- After animation, test current BYTE W1f8. If nonzero, perform cancellation sequence below.
- Get current sequence duration, narrow d to float32. Write W1cc=f32(double(d)*0.5+double(now)). Reload G/time; write W12c=f32(d+fresh now). No W1d8 write in this branch.

When JustJumped zero and current state==5:

- Animation(6,1,0), get d=f32duration.
- W1cc=f32(d+now); reload G/time; W128=0; W1d8=f32(d+fresh now).
- W12c untouched. No active-latch cancellation here.

When JustJumped true but state!=0, neither jump entry nor state5 exit runs. This is the actual branch shape, not independent if predicates.

## Motion entry

After jump processing, require saved s ordered>0, fresh player V.flags1a8 bit40000h set, and state neither5 nor1. Then W128=1 BEFORE animation(4,1,0). After callback, perform cancellation below iff current W1f8 nonzero. Get d=f32duration; W1cc=f32(d+now), then W12c=f32(d+fresh now). Unlike jump start, primary wait is FULL duration, not half. Jump exit can setstate0 and enter this block during the same frame. Do not rename40000h as FL_DUCKING based on stock expectations; preserve known original flag evidence.

### Cancellation shared by jump-entry and motion-entry only

After animation(4), if W1f8 still nonzero: fresh now and WV, write WV25c=f32(double(now)+0.1); then clear BYTE W1f8; reload P/V and call known1001e990(P.edict,1,burnPath). Existing server-ambient-routing proves this wraps100fc9f0 with volume0/attenuation0/SND_STOP20h/pitch100. Reread P, clear P5d0 bit10h, then fresh recipient for KillWpnPart(0) MSG_ONE_UNRELIABLE. No endPath sound and no immediate secondaryW1d0 update. After message end, the duration work uses fresh P/WV and G/time. Do not merge this with released-attack cancellation: order, animation, sound tail and deadline writes differ.

## Motion loop and stop

Loop stage rereads P into ECX and snapshots it in EDI; reads V. Require flag40000h set, saved s ordered>0, state!=5 and state==1, strict ordered now>W12c. Recompute fresh speed from this V with the same SSE/double sqrt sequence. UCOMISS freshspeed,0; LAHF; TEST AH44; JNP skips ONLY ordered equality. Nonzero and masked NaN permit animation(5,1,0). Thus initial s must be orderedpositive, but fresh NaN after earlier callbacks can still loop. Animation callback, duration d=f32, then W12c=f32(d+now). After duration callback reload EDI=current P for stop stage. If no loop animation, keep the P snapshot taken before loop tests. W1cc/W1d8 untouched by loop.

Stop stage uses that EDI player and its freshly loaded V.flags. If flag40000h absent, speed is irrelevant. If flag present, compare0 against SAVED s and JB skips stop for positive OR unordered s. Therefore stop continues only for ordered s<=0 with flag present; initial savedNaN is not a generic stop condition. Require additionally strict ordered now>W12c and state==1 (explicit state!=5 check precedes it).

Stop animation(6,1,0), d=f32duration; W1cc=f32(d+now); reload G/time; W128=0; W1d8=f32(d+fresh now). W12c untouched. Then CALL1011d560(W). That already-reviewed shared frame can further alter state and invoke attacks in this same frame; derived stores are not asserted final gameplay state.

## Precision, native/decompiler corrections and limits

- All ordinary cooldown tests use COMISS now,deadline/JBE, hence strict orderedgreater only. Equality and masked NaN fail; unmasked floating exceptions are outside this static analysis.
- Stop's COMISS0,savedSpeed/JB and fresh loop's UCOMISS-not-ordered-zero are different NaN rules; ordinary C inequalities in the decompilation must not be uniformly substituted.
- C casts of stored timer values toint are decompiler typing artifacts. Native stores float32 bits to timer fields, not numeric integer conversions.
- Frame records no explicit reserve/clip decrement; any such action in common frame/downstream functions is separate. Attack can damage before motion gates, because active prefix runs first.
- Saved velocity speed, saved JustJumped player, current owner rereads, saved EDI for stop, and pre-pushed sequence are distinct snapshots. No null/lifetime/reentrancy guard protects callback mutation of owner or model.
- Full native body and literals were read and byte-checked. No instruction interpreter fixture was added by this analyst; complete modeled callback/FP checks belong to parent packet. Hardware x87 precision, external GL/engine behavior, sounds and animation appearance are not runtime-validated.
- Known support reused: server-bullet-traces10088ca0; server-glock-frame100f5da0 and1011d560; server-ambient-routing1001e990/100fc9f0; server-axe duration ABI and analogous motion contract. None counted again.
