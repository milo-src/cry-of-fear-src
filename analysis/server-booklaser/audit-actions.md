# PASS259 — независимый разбор CBookLaser: actions / metadata

Static only. Original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Прочитаны все семь saved partial C, все семь native bodies. Локальные objdump `analysis/local/p259_actions_<address>.asm` сверены по каждому байту и непрерывности с PE через `index_evidence.pe_metadata`; 1460 bytes total. Бинарник не исполнялся. Никаких изменений игры / shared catalog / historical contracts.

W=this, WP=[W+4], P=[W+160], V=[P+4], G=[10223188]. Все offsets hex. `Anim(n)` = current W.virtual198(n,1,0); direct PE slot101aa990+198 binds1011f5d0. Concrete CBasePlayer slot101a4da8+228 binds100e01e0: hidden output vec3, return output pointer EAX, RET4; result origin+view_ofs. Shared exact support contracts: server-branch-weapon/contract.md, server-camera-photo/contract.md, server-client-effects/contract.md, server-glock-deploy/contract.md, server-action-weapon/contract.md, server-glock-frame/contract.md. Не пересчитывать helpers как новые.

## Bounds / proposed names

| Entry | End exclusive | Bytes | Proposed name |
|---|---|---:|---|
|10023760|100237c0|96|CBookLaser_GetItemInfo|
|10023670|10023756|230|CBookLaser_Deploy_StopEffectsAndDefaultDeploy|
|100237c0|100238f5|309|CBookLaser_Holster_StopEffectsAndLockPlayer|
|10024160|10024404|676|CBookLaser_PrimaryAttack_StartContinuousFire|
|100244b0|100244b3|3|CBookLaser_SecondaryAttack_NoOp|
|100245e0|1002466c|140|CBookLaser_WeaponIdle_AnimationZero|
|10024500|10024506|6|CBookLaser_ShouldWeaponIdle_True|

Raw-byte SHA in same order: 162afbb9de5f34fe48302b68f8d20912ac90edbf870b975ee728fbf609280ed6; bfb8e612838ca2457f30173251a325c2b29a45415f78b3a86d614086ca3faf38; 8e115bf30e780913a9c8ceaf80619048f75f372c6d6daee130124174d83ad83c; bc3f7a44fbd9ad097e325a8b90feb76eefe45445b708bb547440f02eedbc97b6; b6cbececf1b07e74f37d57710c68c31f0b92cb08d51093252b321b07542e177b; dcbcbb1c0967de4e1d768dfc8c10bde6328c1a1af251b6a1d3121bcc8128b5b0; 2db31f4e09597946e56e859813bfdad7046d457c32332c3a882654d1e3ffdf67.

## Common timing and sounds

`deadline01(now)` precisely float32(double(float32 now)+double constant0.1@101a1df8). Native CVTPS2PD/ADDSD/CVTPD2PS, not ADDSS with0.1f. Raw double9a9999999999b93f. `deadline2(now)` ADDSS constant float2.0@101a1380, raw00000040. Do not combine independent time loads across callbacks.

Duration request in Holster/Primary/Idle: push current P.pev.weaponanim(+21c), push current WP.edict(+20c), engine GetModelPtr10223070(edict) only ONE argument, ADD ESP4, push returned model, call1000f390(model,sequence), ADD ESP8. Sequence is the second argument of duration helper, not second engine argument. Then x87 ST0 duration + fresh G.time by FADD, round once to float32 via FSTP. Saved C incorrectly displays only one argument to duration and two to engine. Support duration returns0 for NULL model, signed index>=numseq, frames<=1; negative index/fps0 are not guarded; see existing contract.

`burn` literal101aac20 = weapons/booklaser/flamethrower_burn.wav; `end`101aac48 = weapons/booklaser/flamethrower_end.wav; `ignite`101aac70 = weapons/booklaser/flamethrower_ignite.wav. All sound calls100fc9f0 are seven cdecl arguments, cleanup1c. Stop: current P.edict,channel1,burn,volume0,attenuation0,flags20h,pitch100. End: current WP.edict,channel1,end,volume1,float0.8,flags0,pitch100. Distinct emitter entity for end sound is real. Play burn/ignite both use current P.edict,volume1,attenuationfloat0.8,flags0,pitch100; channel burn1, ignite0. Core sound wrapper and actual engine callback lifetime remain their own contracts.

## 0x10023760 — CBookLaser_GetItemInfo

thiscall(W,out), RET4, EAX1. Exact writes in order: out+18=(WP.classname DWORD+G.stringBase98), out+08=0, +0c=-1, +10=0,+14=-1,+1c=-1,+00=2,+04=0,+20=25decimal,+28=1. SDK ItemInfo maps these to name, ammo1/maxAmmo1,ammo2/maxAmmo2,maxClip,slot2,position0,id25,weight1. out+24(flags) NOT WRITTEN; cannot infer0 without caller initialization. No args validation, ID read from W168, ammo granting, allocation, or status failure. Name is borrowed string-base pointer. Fixed writes are not safe against arbitrary out aliasing W/pev/globals.

## 0x10023670 — CBookLaser_Deploy_StopEffectsAndDefaultDeploy

thiscall(W), plain RET; meaningful EAX is DefaultDeploy helper result, despite saved C void. If BYTE W1f8!=0, stop burn on current player then end sound on fresh weapon edict. If W1f8==0 no sound. In either case write BYTE W1f8=0, then fresh time deadline01→current WP.fuser2(+25c). Send MessageBegin(8, runtime KillWpnPart ID at10226660,0,current P.edict), WriteByte(0), MessageEnd. Native cleanup14h combines four Begin args and one WriteByte; no payload args to MessageEnd.

Then DefaultDeploy1011c1a0(ECX=W,view=`models/weapons/booklaser/v_booklazer.mdl`@101aabe0,world=`models/null.mdl`@101a9af4,anim2,extension=`crowbar`@101a9b48,0,0). Helper RET18h; wrapper returns its complete EAX unchanged. Its own CanDeploy/model/time behavior in existing server-glock-deploy contract. Wrapper doesn't clear P5d0 light bit10h, does not call Anim3 or set P308, does not undo preceding sound/reset/message when helper fails. Clearing fire state is unconditional, but sound uses entry byte before callbacks.

## 0x100237c0 — CBookLaser_Holster_StopEffectsAndLockPlayer

thiscall(W), no consumed stack arguments, plain RET (not RET4; any hypothetical SDK int parameter is not read/cleaned here). Entry BYTE W1f8 controls same two stop/end sound callbacks. Regardless: first write deadline01(freshnow)→WP25c; then capture current P, set BYTE W1f8=0, clear only P5d0 bit10h via ANDffffffef; preserve other light mask bits. Order differs from Deploy: timer before state reset. Re-read P for KillWpnPart dest8/BYTE0 message. Always send, even already inactive.

Anim3 then obtain duration for current player weaponanim/current weapon model (not hardcoded seq3: callbacks can alter player/model/anim). Write fresh current P308=float32(x87duration+fresh G.time). P308 is the player next-attack lock from shared contracts. No local primary/secondary/idle deadline changes, removal of weapon, health/ammo handling, or success result; EAX after epilogue happens to hold current P, not a declared Boolean. No callback error tests or rollback.

## 0x10024160 — CBookLaser_PrimaryAttack_StartContinuousFire

thiscall(W), plain RET. Gate1 COMISS(W1cc,G.time), JA exit: reject only ordered primary deadline>now; equality and unordered NaN continue with masked FP exceptions. Then DWORD W128==0, DWORD W140==0, BYTE W1f8==0, in that short-circuit order. Nonzero states exit. Does NOT check W1d0/W1d8, ammo, player water/alive/stamina, owner NULL or callbacks. No recheck of gates after external calls.

Successful path exact order:

1. MakeVectors10119320(current P.pev+74), i.e. native v_angle location per existing weapon contracts, forwarded engine callback. Then current P.virtual228(&localVec). This initial result is immediately overwritten and unused locally, but the virtual call still occurs and may have effects.
2. Overwrite local vector with float32 RGB(255,0,0). ScreenFade10119c00(current P,&RGB,0.2f,0.0f,alpha64,flags0). No branch on outcome. Fade support may reject recipient; weapon progression continues. First vector-query output is NOT fade origin.
3. Prepare four pending stack scalars amplitude5.0f,frequency0.5f,duration0.2f,radius25.0f. Re-read P and call virtual228(&same localVec), one hidden-output arg ONLY, not5args as saved C. It overwrites RGB with eye position for concrete CBasePlayer. Use returned EAX pointer in ScreenShake10119de0(returnedPointer,5,.5,.2,25), cleanup14h. It is not necessarily &localVec for overridden virtual returning other pointer. First eye query, fade, second eye query, shake must remain ordered.
4. Anim1. Fresh now snapshot produces deadline01 once, store W1d0 then W1cc same bits. Fresh current player weaponanim/weapon edict→GetModelPtr→duration. W1d8=float32(x87duration+fresh G.time).
5. Fresh now ADDSS2→WP.fuser1(+258). Fresh now deadline01→WP.fuser2(+25c). These time reads and output WP pointers are distinct native reads (no callback between them but faithful alias/thread model should not invent snapshot sharing).
6. Play burn(current P.edict,ch1), then fresh owner play ignite(ch0). Set BYTE W1f8=1 AFTER both sound callbacks; OR current P5d0 with10h. Original code reads P immediately before setting state byte then writes captured P mask. No ammo consumed and no trace/damage directly in this function; continuous frame does that later.
7. Send KillWpnPart to current P using destination8 (MSG_ONE_UNRELIABLE), originNULL, BYTE1; End. Name notwithstanding this1 is original activation payload. Then fresh P MessageBegin(1,Particle runtime ID10226490,0,P.edict). MessageBegin occurs before obtaining weapon entity index.
8. IndexOfEdict10223064(current WP.edict); WriteShort(EAX), WriteString(`aurora/booklaser.aur`@101aac9c), WriteByte(1), WriteString(`models/weapons/booklaser/v_booklazer.mdl`), WriteShort(0), MessageEnd. The short truncation belongs engine writer. Particle dest1 is MSG_ONE, unlike earlier dest8. Do not substitute player index for weapon index, nor attach resource to world model.

ABI stack subtlety: burn cleanup1c occurs before ignite; ignite seven arguments remain until later ADD ESP40h100243ba combines ignite28+KillBegin16+KillByte4+ParticleBegin16. Subsequent ADD ESP18h cleans IndexOfEdict4 plus five writer arguments20. These are not additional hidden API args. MessageEnd has no parameters. Return isn't success1.

## 0x100244b0 — CBookLaser_SecondaryAttack_NoOp

Exact bytes C2 00 00 = RET0. No reads, writes, call, or EAX definition. Thus it preserves incoming EAX; not `return 0`. Receives ECX under vtable dispatch but does not touch it. No alternate melee/fire toggle.

## 0x100245e0 — CBookLaser_WeaponIdle_AnimationZero

thiscall(W), plain RET. Call clock1011ab20(), round returned ST0 to float32 local. COMISS(W1d8,localClock)/JA rejects only ordered future; then read fresh G.time once into XMM1, gate W1cc and W1d0 against SAME snapshot, each COMISS/JA. Equality/unordered pass all three under masked FP exceptions. No check of W128/W140/W1f8, player buttons, phone, owner, or ammo. Passing gates calls Anim0, then current player weaponanim/current weapon model duration as above, sets W1d8=float32(x87duration+fresh now). No writes W1cc/W1d0, statebyte, or lights. Animation callback can change current P before duration lookup; helper/time reloaded. Failed gate has no action beyond clock call.

## 0x10024500 — CBookLaser_ShouldWeaponIdle_True

Exact MOV EAX,1;RET. No read, write, or branch. Virtual1cc predicate binding as established by sibling weapon contracts; this does not prove common-frame will call Idle for ID25. Existing common frame1011d560 gate restricts specific tail idle calls to ID17; own ItemPostFrame routing must establish the concrete CBookLaser idle invocation, separately.

## Facts / residual scope

These full bodies and ABI are established statically. Damage6rays/range400, active-state release, repeat sound, sprint interactions belong10023900 and aren't inferred here. Engine audio/particles and client KillWpnPart interpretation, model duration resource matching, complete base frame scheduling, actual multiplayer delivery and runtime visual fidelity remain separate evidence. Recovered original calls are preserved even where results appear unused. FP statements assume masked exceptions; no claim about changed MXCSR/x87 ambient modes. No NULL owner/pev/out protection is invented. All message IDs remain runtime globals; numeric registration order is not fixed wire ID.
