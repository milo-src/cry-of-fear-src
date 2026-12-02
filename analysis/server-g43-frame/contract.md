# G43: ironsight transitions and per-frame state order

Pass195, static original server hl.dll SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Three new full primary bodies:100437f0 Exit,10043ad0 Enter,10043dd0 ItemPostFrame. Two full support bodies:1000f390 duration,100f5da0 movement flag. Five C/five native ranges. No game execution, port/resource changes or runtime parity claim.

W=this weapon;P=[W160];V=[P4];WV=[W4]. Offsets/addresses hex, values decimal. W128 motion state,W12c motion animation deadline,W140 special sequence state,W144 required cancellation presses,W148 current presses,W178 iron byte,W1a4 pending reload byte,W1cc/1d0/1d4 primary/secondary/tertiary deadlines,W1d8 idle deadline,W1e4 clip,W1f0 reload flag. These field roles come from the linked native lifecycle and callers; not every producer is reconstructed. CG43 vptr101b00e8:Enter12c→10043ad0,Exit130→100437f0,frame158→10043dd0,Begin178→10045090,End17c→10045220,Reload1c0→10044d60,animation198→1011f5d0,random idle1d4→100435b0 (empty).

Dependencies: [G43 lifecycle](../server-g43-lifecycle/contract.md), [Glock script and ironsight](../server-glock-iron-entry/contract.md), [base frame](../server-item-lifecycle/contract.md), [screen effects](../server-client-effects/contract.md). Do not replace G43 order or clip-dependent animation choices with FAMAS/VP70 templates. Existing contracts remain historical snapshots; current queue below supersedes only these three pending entries.

## 0x100437f0 — CG43_ExitIronsightReloadScriptAndAnimate

Thiscall W,plain RET, no local entry guards. Re-reads four script keys from current stringbase+W110 through P.100dff70, even though outgoing view offsets will be zero. Keys in order:ironsight_forward,right,up,zoom. Initial lookup scans bytes through NUL without a NULL/length guard; if nonempty, performs a second fresh lookup rather than retaining the original value. Empty strings leave the corresponding prior field unchanged.

Nonempty first three keys use1016f5ec numeric conversion returned in ST0 then FSTP float32 to W17c/180/184. Zoom uses1016b55e integer conversion→W188. Ghidra wchar_t annotations do not alter the observed byte-string scan. Owner,script string_t and global stringbase are reloaded before each lookup; it is not one immutable script snapshot. Conversion failure/range policy belongs to the existing parser/CRT dependencies; no local clamping or error fallback here.

Sends MSG_ONE at current P.V.edict,ID10226668:COORD0,COORD0,COORD0,BYTE0,BYTE0,End; then fresh P.V.edict ID102265cc:COORD350,BYTE0,BYTE0,End. No ID validation. Unlike G43 Holster, final byte of the first message is0, not1. Writes fresh V.fuser4+274=90.0. No direct server fov write is proven by this fuser4 assignment.

Fresh clip==0 selects sequence17,otherwise16;virtual198(seq,1,0). After callback writes W178=0,then one fresh time converted float→double,adds double0.3,rounds float32 and copies to W1d4,W1d0,W1cc. Negative/nonzero clip uses loaded animation. No local W1a4 clearing.

For idle deadline:push current P.V.weaponanim21c,then engine GetModelPtr10223070 takes only fresh WV.edict;caller removes4 bytes and passes returned model plus the retained sequence to1000f390. Return ST0 duration plus newly read G.time via x87 FADD,FSTP→W1d8. Duration derives from selected model/sequence,not fixed0.3. No rollback/lifetime checks around callbacks.

## 0x10043ad0 — CG43_EnterIronsightReloadScriptAndAnimate

Thiscall W,plain RET. Same four-key lookup order,nonempty re-query,byte scans and conversion policies as Exit:forward/right/up float32→W17c/180/184,zoom signed integer→W188;missing values retain their old fields. No local checks for owner,clip,deadlines,phone,motion or special state; wrapper/frame callers own those gates.

MSG_ONE ID10226668 writes current W17c/180/184 as three COORDs,then W188 through WriteByte and BYTE1. Field reads happen between engine calls,not one payload snapshot. Then ID102265cc sends COORD350,BYTE0,BYTE0. Afterwards fresh signed W188 is converted with CVTDQ2PS to float32 and stored V.fuser4+274. Network zoom is byte-width while local float derives from the full signed integer,so these representations can differ; no range check here.

Fresh clip==0 selects animation21,otherwise20;virtual198(seq,1,0),then W178=1. Reads fresh time,double+.3→float32 into tertiary,secondary,primary deadlines. Idle deadline independently uses current player weaponanim and WV model duration plus fresh time in x87,with correct one-argument GetModelPtr/two-argument duration ABI. It does not force the script zoom into V.fov or change reload state itself.

## 0x10043dd0 — CG43_ItemPostFrameOrderedReloadIronSpecialMotion

The body runs derived stages in this exact order,then always calls common1011d560 once. Normal early exclusions jump to that final common call,not out of the weapon frame. The common frame may mutate clip,reload flags,input and timers after all these local checks. This entry is three logical systems sharing W128/W140; preserve order and fresh/saved reads.

1. Read motion state into ECX. If W128==2 and W1f0==0,write W128=0 and set saved ECX=0. This reset occurs before common reload completion; when common frame clears W1f0 later,the state reset waits for the next derived frame.

2. Pending reload first:BYTEW1a4!=0,P1ee8==0;one now snapshot,COMISS/JA excludes ordered future P1ee4,W1cc,W1d0,W1d4. Equality and unordered pass these individual time exclusions. Saved motion state must0,W140==0. If iron byte nonzero,clear W178 before virtual130 Exit and retain W1a4. Otherwise clear W1a4 before virtual1c0 Reload. Thus an exit frame does not also perform the pending reload in the same branch; newly written exit deadlines gate later work.

3. Hold-to-aim release:requires fresh W128==0,W140==0 and strict ordered now>each of W1cc/1d0/1d4 (COMISS now,deadline/JBE rejects equal/unordered). CvarGetFloat("ironsights_toggle") narrowed ST0→float32 must ordered-equal0, W178!=0, and `(V.button184 | P.released22b4 | P.pressed22b0)&40==0`. A release-edge bit itself therefore postpones exit while that bit is present. Clear W178 before calling virtual130. This local release block exists in G43 and is not the FAMAS frame layout.

4. Fresh special state W140==2:ScreenFade(P,(0,0,0),0.5,0.5,128,0) every frame through this branch. If pressedDWORD[P22b0]&801,increment W148 once;RandomLong(5,9) first supplies frequency,second supplies amplitude,each integer→float32. ScreenShake(origin,secondRandom,firstRandom,floatbits3e19999a≈0.15,2). RandomLong(0,2)==2 adds a pitch RandomLong(0,15)+90 and plays weapons/mobile/punch_swing.wav on channel0,volume1,attenuation0.8,flags0. Compare current W148 and W144 signed;>=calls virtual17c End. No amount of held input without pressed bits is counted here.

5. Fresh W140==1:save W128 in ECX. If saved state!=0 and strict ordered now>W12c,choose clip==0 before timer writes;write primary=float32(double(now)+.33),idle=float32(double(freshNow)+.35),state0,motionDeadline=float32(double(freshNow)+.33),then animation32 loaded/33 empty,virtual198(seq,1,0). Native flags from the earlier clip CMP survive intervening MOV/SSE instructions and choose the animation;do not reread clip after timer writes. Otherwise if a fresh strict ordered now>W12c and saved state==0,write W140=2 then virtual178 Begin. Two branches are exclusive in this stage. State2 cancellation above may have already reset W140 before this test.

6. Save owner in EDI and compute horizontal speed S:float32(vx*vx),float32(vy*vy),float32(sum),convert double,sqrt,convert float32. Negative double comparison selects1016be90 helper;otherwise SQRTSD including unordered path. Save S on stack. No z component. Exclude motion section if W1f0!=0,W140!=0,W128==2 or not strict ordered now>W1cc;all still reach common frame. S is computed before these gates and remains the main speed snapshot despite later animation callbacks.

7. Query100f5da0(savedOwner):full EAX0/1 from BYTEP3aa. If true,iron byte0,and strict ordered now>W1d4,then only state0 enters state5. Set W128=5 before animation34 loaded/35 empty. Duration D is rounded to float32 from1000f390. Primary=float32(double(D)*double.5+double(freshNow));motionDeadline=float32(D+freshNow) via ADDSS. No secondary/idle writes. If the combined gate fails and state==5,animate32/33;primary=ADDSS(D,freshNow),state0,idle=ADDSS(D,another freshNow). Other states remain;passing the gate with nonzero state goes directly to subsequent run checks.

8. Run entry:requires saved S ordered>0 (JBE rejects equal/unordered),fresh V.flags&40000 and W128 neither5 nor1. It does not repeat the iron/tertiary/flagP3aa checks from stage7. Set state1 before animation34 loaded/35 empty;primary uses double half-duration formula,motionDeadline uses ADDSS(D,freshNow),no local secondary/idle writes. State5 just exited in stage7 may immediately enter state1 here if these conditions hold;newly changed primary deadline is not retested at this stage.

9. Run loop:refresh owner and retain it in EDI. Require flags40000,saved S ordered>0,state1 (not5),strict ordered now>W12c. Recompute fresh horizontal speed with the same float32-square/double-sqrt process. Ordered fresh speed==0 jumps over loop animation;unordered is not equal and can pass that final test. With nonzero/NaN fresh speed choose animation30 loaded/31 empty,derive D,refresh owner in EDI after helper calls,and set W12c=ADDSS(D,freshNow). This fresh speed does not replace saved S for the exit test.

10. Run exit:using retained EDI owner,proceed if flags40000 absent OR ordered saved S<=0. With flag present,COMISS(0,S)/JB skips exit for positive or unordered S. Require strict ordered now>W12c and state1 (not5). Animate32 loaded/33 empty;get D;primary=ADDSS(D,freshNow),state0,idle=ADDSS(D,another freshNow). Actual model duration is used;the .33/.35 constants belong only to stage5 special preparation. It does not write secondary,tertiary or a new motion deadline.

All five motion duration call sites preserve the proper stack ABI:sequence retained beneath the one-argument GetModelPtr call,then1000f390(model,sequence). Support checks signed sequence<numseq without lower-bound guard,frames>1 then float32(frames-1)/fps;no fps-zero guard. Per-frame durations are first narrowed to float32 before ADDSS/double-half expressions;Enter/Exit use ST0+x87 time. P3aa is a raw movement-state byte here;its complete producer is a separate player contract. Final common frame1011d560 is not replaced or conditionally omitted.

# Queue after Pass195

Closed G43 Enter10043ad0,Exit100437f0,ItemPostFrame10043dd0. Next detailed native refinements for existing Primary10044690/Reload10044d60 cards;then other pending weapons/monsters,event/spread producers. Missing model sequences,script parser/CRT boundary behaviour,shared frame completion,all producers and runtime equivalence are not inferred from these three bodies. Shell quantity producer/save question remains open. Historical notes unchanged;new static REVIEW entries only.
