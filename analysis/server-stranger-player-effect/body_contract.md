# PASS294: receiver Stranger proximity effect — complete static body audit

Scope: `100e2560`, 1,222 bytes / 304 native instructions. This report covers the full saved body and canonical C. It provides **no executed-instruction coverage, fixtures, DLL execution or full-system restoration claim**. The proposed name is descriptive, not an original symbol recovered from debug data.

## Exact behavior

1. Thiscall(this), complete100e2560..100e2a26 exclusive1222B/304 instructions; no explicit arguments, plain RET, preserves EBP/EBX/ESI/EDI, aligns ESP to8 and restores via EBP. Return EAX is not a defined result. Entry calls virtual slotbc and tests full EAX; then requires BYTE[this+1f04]!=0 and BYTE[this+1ea4]==0. Early returns do not clear either flag, timer or global latch. Offset names remain descriptive/numeric, not recovered original declarations.

2. Iterates101186b0(start,this.pev+8,250.0f), first startNULL and subsequent start the original enumerated object. This support helper returns only the next engine sphere result private pointer; a NULL private can terminate iteration, and engine spatial criteria are external. Each next call reloads this.pev/origin. Candidate virtualbc must return nonzero. Its fresh pev+20c is converted branchlessly to edict+80 orNULL, then classname DWORD plus globalvars+98 stringbase is compared byte-exact to monster_stranger. NULL edict is NOT safely rejected: native subsequently dereferences address0. The comparison reads two bytes per loop, terminates at NUL, and has no length guard.

3. After exact classname, candidate virtual78 returns a separately cached object Q; NULL Q is skipped. ResolvePrivateObject10017790(&Q[184]) must equal this. Then fresh BYTE[Q+180]&20 must be0 and BYTE[Q+9] must be0. Native sets local BH=1 before computing distance. Thus accepted Q with zero/NaN/out-of-band distance still keeps this.byte1f04 active; BH means qualifying relationship/flags, not a successful fade/damage. Q.pev and this.pev are reloaded after the resolver. No own pev/handle lifetime safety is established.

4. Distance uses float32 differences Q.origin minus this.origin; float32 squares accumulated as (dy*dy+dx*dx)+dz*dz, converted to double, SQRTSD then rounded to float32. UCOMISD zero,sum and JA selects CRT1016be90 only for ordered negative sum; unordered takes SQRTSD. Negative sum cannot arise from ordinary masked finite squares/sums; no runtime fixture or FP trap claim. Ordered COMISS checks select disjoint (200,300], (100,200], (75,100], (0,75] bands. Exact0 and NaN select none; infinity selects none. Search radius is250 while top band ends300: preserve both, do not silently clamp or claim actual engine reachability.

5. Each selected band always calls10119c00(this,&localBlackRGB,0.5f,1.0f,alpha,0), cdecl cleanup24, regardless of timer/latch. Alpha respectively64,96,128,192. Prior frozen support identifies UTIL_ScreenFade; no rendering/client execution is established. Distance is spilled at stack+14 and reloaded after each of the first three fade calls, with boundary constants refreshed; it is not recomputed after callback movement. Sequential band tests retain native order rather than an invented nearest-monster aggregation.

6. Before each fade, a new interval is armed only if ordered fresh global time > FLOAT[this+1f00], BYTE[10226474]==0 and local BL==0. Equality/NaN fail COMISS/JBE. Top band writes global latch1, BL1, rereads time from the already loaded globalvars pointer, and stores ADDSS(time,1.0f). Second band same write order with reread time, double+0.75 then float32. Third/fourth bands use the already captured time, set BL1, store float32(double(time)+0.5 or0.25), then write latch1. BL survives callbacks in EBX and limits new arming to one per invocation; the latch is a shared byte, timer is per receiver. No multiplayer independence or reentrancy guarantee.

7. After enumeration, BH==0 clears only BYTE[this+1f04]. Even after that clear, a fresh ordered time > timer plus nonzero global latch emits100fc9f0(fresh this.pev.edict,channel0,stranger/st_hearbeat.wav,1.0f,0.8f,flags0,pitch100), cdecl cleanup28, then unconditionally clears latch AFTER the sound callback. Exact resource spelling is hearbeat. Sound is delayed until timer expiry; it is not emitted directly when BL is armed. Callback time/state changes can make both sound and damage happen in the same invocation.

8. If BL!=0, two separate engine1022305c(0) calls occur, each cdecl cleanup4 and NULL-toNULL/nonNULL-to-edict+80 conversion. First converted result is kept in EDI as attacker; second becomes inflictor. After the second callback, load FLOAT[10226830] and fresh this.vptr; virtual slot64(this,secondResult,firstResult,damage,0) consumes16 argument bytes. No zero/negative/NaN clamp or health recheck exists here. Damage is once per successful arming invocation, not per candidate and not gated by heartbeat emission. Engine calls may return different values; no merging is valid.

9. Static body audit only: original PE bytes, complete native disassembly and canonical C compared; no decoded-instruction fixtures, native execution or coverage claimed. Direct support calls101186b0/10017790/10119c00/100fc9f0 use frozen pre-pass REVIEW meanings. Indirect slotsbc/78/64 concrete dispatch, engine callback1022305c runtime behavior, field1ea4 purpose, damage global10226830 producer, global latch other writers, client presentation and actual caller schedule require separate supporting evidence; do not infer original names from offsets.

## Complete call inventory

| Call site | Target | Arguments / role / limit |
|---|---|---|
|100e2574|this virtualbc|No explicit arguments; full-EAX gate. Concrete implementation requires receiver identity evidence.|
|100e25ab,100e295f|101186b0|cdecl(start, fresh origin pointer,250.0f), cleanup12; frozen Entity_FindNextInSphere support.|
|100e25c3|enumerated virtualbc|No explicit arguments; full-EAX candidate gate.|
|100e2633|enumerated virtual78|No explicit arguments; returned Q NULL-checked; original method name not assigned here.|
|100e2646|10017790|thiscall(&Q+184), serial-checked private resolver; compare pointer to receiver.|
|100e26b8|1016be90|Compiler CRT negative-sqrt fallback; XMM0 double input/result as used by this body, not a proven general ABI.|
|100e2759,100e2800,100e28a6,100e2943|10119c00|cdecl(this,blackRGB*,.5f,1f,64/96/128/192,0), cleanup24.|
|100e29c1|100fc9f0|cdecl(edict,0,hearbeat,1f,.8f,0,100), cleanup28; wrapper may apply its separately documented attenuation/side effects.|
|100e29d6,100e29ef|engine pointer1022305c|Two independent cdecl(0), cleanup4. Edict-to-entvars conversion only, no private pointer resolution here.|
|100e2a1c|fresh this virtual64|thiscall(inflictor,attacker,damage,0), callee cleanup16; return ignored.|

There are 15 static CALL sites. Every indirect call remains an explicit dispatch boundary; no hidden constructor, extra timer scheduler, sound-at-arming call or extra damage loop is introduced.

## Native and literal evidence

Independent PE section mapping and fresh `objdump -d -Mintel --insn-width=16` matched the full range, every instruction/address and contiguous decoded bytes. Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Native range SHA256: `b43b37fe81c66825c7748ae8f6072d576995c137b2471b60f5558077390e06f1`.
Canonical C SHA256: `61202facb53a5c2ff6c2c32114c5d3f673b718e31d2e2f95f3505756f6cfbd33`.

Independent original-PE literals:

|Address|Bytes|Meaning|
|---|---|---|
|101a1f28|00004843|float200|
|101a9730|00009643|float300|
|101a1f1c|0000c842|float100|
|101cac38|00009642|float75|
|101a1390|0000803f|float1|
|101a1e60|000000000000e83f|double.75|
|101a1e48|000000000000e03f|double.5|
|101a1e18|000000000000d03f|double.25|
|101db3a8|6d6f6e737465725f737472616e67657200|17-byte NUL-terminated monster_stranger|
|101a8fbc|737472616e6765722f73745f68656172626561742e77617600|25-byte NUL-terminated stranger/st_hearbeat.wav|

String SHA256 respectively `9a7d000c3cf0d95d52b005c6dc835b73b4a6228140bfa4c7fbe6ebfcd04f7d5d` and `02411f0966863e9ebf06ca000fbf8b97c9b184071ab7ffd39c712352f4c67411`. Mutable values10226474/10226830 are not treated as constant initial values. Helper meanings were read from fixed `analysis/local/fullpass294-prior-reviews.json`; final support capture and independent review remain parent-owned work.

## Reconstruction constraints

Do not translate this into a simple per-player periodic damage timer: the latch is global, fade requests are independent of arming, any qualifying relationship keeps activation even without a distance band, the first arming candidate fixes this invocation's interval, and sound occurs on later expiry. Do not repair original NULL dereferences or reorder callback-sensitive reads while claiming equivalent behavior. Pseudocode omits fade arguments and obscures the exact width/FP/indirect-call ABI; the native contract above takes precedence. The original source declarations, historical names and runtime visual result are not recovered by this pass.
