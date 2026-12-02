# G43: lifecycle, melee, holster and special actions

Pass194. Original server hl.dll SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Static only; no target execution, resources, port, builds or commits. Fifteen new primary bodies and four full support bodies are retained as19 C/19 native ranges. The remaining G43 frame/ironsight bodies and older fire/reload cards are separate work, not declared complete here.

W=this weapon; P=[W+160]; V=[P+4]; WV=[W+4]. Hex offsets/addresses; decimal counts/times. CG43 vptr101b00e8 is anchored by RTTI. Slots: Spawn2c→10044f40,Precache30→100445d0,ItemInfo13c→100435c0,Deploy144→100434d0,Holster14c→10043640,Begin178→10045090,End17c→10045220,chain180→10045550,Melee1a8→10044e60,IronPressed1ac→100453b0,Idle1c4→10045470,RandomIdle1d4→100435b0. Enter12c→10043ad0,Exit130→100437f0,ItemPostFrame158→10043dd0 remain pending. Primary1a4→10044690/Reload1c0→10044d60 retain earlier reviews pending a detailed native refinement.

Dependencies: [common Deploy](../server-glock-deploy/contract.md), [FAMAS native support and scheduler distinctions](../server-famas-lifecycle/contract.md), [frame/message conventions](../server-famas-frame/contract.md), [actual player pushback](../server-player-pushback/contract.md). These links establish shared helpers, not identical weapon behaviour. Full support1000f390 duration,100dfea0 direction-copy,100ea240 named player sequence and1000d5a0 eye position were read again. Exact branch flags and raw constants take priority over simplified Ghidra C conditions.

## 0x10043390 — CG43_FactoryReuseOrAllocate

Cdecl(entvars*),plain RET. Resolves existing private data or allocates0x1fc bytes, writes vptr101b00e8 and W+4=entvars. Export weapon_g43@10045570 tail-jumps here; no local Spawn/Precache call.

NULL argument calls CreateEntity10222f9c and uses edict+80h only if nonNULL. Then reads V.pContainingEntity20c, reuses nonNULL D.private7c without RTTI/initialization and returns its pointer in EAX. Otherwise AllocEntPrivateData10223044(D,0x1fc); success initializes only vptr/pev. The native reuse branch does not write Ghidra's misleading iRam00000004 global.

Failed CreateEntity leavesNULL V before read[20c]; failed allocation executes XOR EAX,EAX then MOV[EAX+4],ESI. Neither failure is a safe normal return. Zero-filled remaining fields depend on engine allocation, not this constructor body.

## 0x100434d0 — CG43_DeployClipDependentAnimationAndPlayerModel

Thiscall W,plain RET propagating full EAX from1011c1a0. Writes W128=0 and DWORD W140=(oldW140==666). ClipW1e4==-666 becomes0; effective clip0 chooses draw sequence1, every other integer chooses0.

The empty/nonempty branch is selected before rules callback. Both paths query rules10222ee4 only when nonNULL; virtual20()==0 orNULL selects models/null.mdl; nonzero selects police/models/weapons/g43/p_g43.mdl. No clip recheck after callback, no first-draw voice or random choice. This differs from FAMAS deployment.

Each of four endpoints calls1011c1a0(W,"models/weapons/g43/v_g43.mdl",selectedPlayerModel,selectedSequence,"onehanded",0,0):six stack DWORDs,callee RET18h. Common helper may apply custom viewmodel override. W128/W140/clip writes are not rolled back if helper rejects deployment. No health/owner/finite/underwater guards in this body.

## 0x100435b0 — CG43_RandomIdleNoOp

The entire native body is RET0 (C2 00 00). CG43 slot1d4 points here: no RNG, animation, timer write, or calls. Unlike the FAMAS RandomIdle this callback is intentionally empty in this binary.

EAX is untouched, so it is not a predicate returning0. This body is three bytes, not a missing or failed decompilation. Shared caller semantics remain separate.

## 0x100435c0 — CG43_GetItemInfo

Thiscall(W,ItemInfo*out),RET4,EAX1. Writes eleven DWORD fields: slot4,position0,primaryName pointer101b0394="g43",maxPrimary40,secondaryNameNULL,maxSecondary-1,name=stringbase+WV.classname,maxClip10,id26,flags0,weight5. Also writes W168=26 before output id26.

No rules-dependent carry override here; this descriptor's40 is distinct from ammo pickup's MP request limit30. No output NULL or size checks and no resource lookup. The inventory-chain virtual180 returns1 separately; slot4,chain1 and id26 are different values with different consumers.

## 0x10043640 — CG43_HolsterCancelSpecialStateAndResetIron

Thiscall W,plain RET. If W140!=0, clears W78 Think,W148 cancellation presses,W140 before ScreenFade(P,(128,128,128),0.5,0,255,0). After callback uses fresh P.V and clears fuser3+260 only on ordered equality10.0; NaN/other values remain. If initial W140==0, this entire cancellation block is skipped.

Then if fresh BYTE W178!=0 sends MSG_ONE using current player edict,ID10226668:COORD0,COORD0,COORD0,BYTE0,BYTE1,End; follows with ID102265cc:COORD350,BYTE0,BYTE0,End. These are the established Ironsight/CameraZoom layouts; no ID-validity check. Afterwards fresh P.V.fuser4+274=90.0 and W178=0. It sends its own reset rather than calling virtual130; no iron-dependent attack deadlines are written here.

Fresh clip==0 selects animation8,otherwise7,virtual198(seq,1,0). Only after animation reads fresh G.time and owner; computes float32(double(floatNow)+double1.05) and writes P308. No W idle/primary/secondary deadline or W128 reset in this tail. Common weapon scheduler is not called, and clearing W78 in the first block does not itself clear stored nextthink. No lifetime guards around callbacks.

## 0x100445d0 — CG43_PrecacheModelsShellAndFireSound

Precache helpers in order:10116990(view g43),10116990(world g43),10116990(models/null.mdl); if W16c!=0 call10116940(W16c),then if freshW170!=0 call10116940(W170). Next models/shell.mdl resultEAX is stored to W1f8 before precaching models/w_9mmclip.mdl and weapons/item_get.wav.

If rules!=NULL and virtual20()!=0 additionally precaches police/models/weapons/g43/p_g43.mdl. Always finishes with10116a30("weapons/g43/g43_fire.wav"). SuicideShot uses different "weapons_new/g43/g43_fire.wav"; preserve both paths rather than normalizing them. No allocation, animation or default clip assignment here; successful resource loading is not runtime-verified.

## 0x10044e60 — CG43_MeleeScheduleAndNamedPlayerAnimation

Reads one now snapshot. Rejects ordered W1cc>now or W1d0>now via COMISS/JA; unordered deadlines pass these branches. Requires W128==0,W140==0,BYTEW178==0. COMISS(0,P21f0)/JAE rejects ordered stamina<=0;NaN passes. No threshold15 or local stamina debit.

Calls P.virtual8(floatbits3e6b851f≈0.23f), then fresh owner P78=100e8b40. Player scheduler8→1000e1f0 delegates generic scheduling through virtual4; this is distinct from weapon8→1011f680. The callback later consumes stamina and searches sphere40 as documented in server-player-pushback, so scheduling alone does not guarantee execution or a hit.

Fresh clip0 selects animation27,otherwise26,virtual198(seq,1,0). Then fresh P calls100ea240("m16_melee",0), preserving the original m16-prefixed sequence name even for G43. Finally reads fresh time,ADDSS float1.0 once and copies the same result to W1d8,W1d0,W1cc. No tertiary deadline update.

Full helper100ea240(P,name,byte gait),RET8: resolves sequence via1000e9b0;exact -1 returns. Resets frame when current V.sequence12c differs or Pfc==0. Nonzero gait would write V.gaitsequence130 and P504 duration deadline; this call passes0,so skips that branch. Always derives P4f4 from model/sequence duration and fresh time; if sequence differs,sets sequence,frame0,then1000e9e0. Native GetModelPtr10223070 takes only edict; previously pushed sequence remains for1000f390(model,sequence). No RNG or physical impulse is implemented by this animation helper.

## 0x10044f40 — CG43_SpawnDefaultsAndClipSentinel

Writes WV.classname as pointer101b02e0="weapon_g43" minus stringbase; calls virtual30 Precache. Uses W170 custom world string_t if nonzero, otherwise models/weapons/g43/w_g43.mdl, then engine SetModel. Writes W168=26 and reads fresh WV.frags168 as float.

Ordered frags>0 →CVTTSS2SI defaultAmmo; fractional values truncate and out-of-range conversion retains native x86 semantics. Otherwise (including NaN) defaultAmmo10. Only ordered frags==-2 writes W1e4=-666;NaN does not set sentinel. W1f4 receives selected defaultAmmo. Sets W198=floatbits4019999a≈2.4,W158=30,W15c=31.

If W110==0, repeats pointer101b030c="inventoryitems/weapons/weapon_g43.txt" minus current stringbase until resulting string_t!=0. A nonzero W174 then overrides W110. Using saved WV pointer from after SetModel writes renderfx160=99; sets BYTEW13c=1, W10c=default world model string_t even if custom world model selected earlier. Tail JMP1011d150 FallInit, no second own epilogue or local ammo grant. No weapon runtime behaviour is inferred from these defaults alone.

## 0x10045090 — CG43_BeginSuicideClipDependentSequence

Schedules W.virtual8(4.0f),sets W78=10045320,then fresh clip0 selects animation37,otherwise36 via virtual198(seq,1,0). Weapon8 concrete1011f680 uses1011ab20 time plus delay, writes W58/WV.nextthink. This body does not itself set W140 to active state2 or verify owner/clip/cooldowns.

After animation clears W148,RandomLong(10,15)→W144 cancellation threshold. ScreenShake at fresh P.V.origin with amplitude12,frequency100,duration2,radius1000. ScreenFade(P,(255,0,0),2,0,125,0),then fresh V.fuser3=10. Calls P.100f3d90(string_t("suicide"),0) for hint handling.

RandomLong(0,2):0/1/2 selects suicide_panic1/2/3.wav;out-of-range returns without sound. EmitSound on fresh P.V.edict channel2,volume1,attenuation0.8,flags0,pitch100. Prior state/scheduler/effects remain regardless of RNG out-of-range. None of these callbacks are rolled back.

## 0x10045220 — CG43_EndSuicideResetAndDelay

Unconditionally clears W78,W148,W140 before ScreenFade(P,(128,128,128),0.5,0,255,0). Then fresh V.fuser3 is cleared only when ordered equal10.0. No automatic clear of other fuser3 values or nextthink.

Clip0→animation1,otherwise0,virtual198(seq,1,0). After animation,first fresh float32(now+1.0) via ADDSS→P308;second fresh float32(now+1.0) is copied to W1d8/W1d0/W1cc. These are separate clock reads; this body uses scalar float addition. No tertiary deadline/iron/W128 updates.

## 0x10045320 — CG43_SuicideShotOrEmptyCancel

PE export ?SuicideShot@CG43@@QAEXXZ,ordinal304;thiscall W. If W1e4!=0 (including negative) writes fresh P.V.health=0,then P.virtual6c(P.V,1). Does not consume clip, emit ordinary bullet trace or roll back on death-handler refusal.

After death callback reloads P, stages end argument1 and entityP;P.virtual104 fills stack Vector. Calls10116a40 with eight DWORDs:sample"weapons_new/g43/g43_fire.wav",0,1,vectorXYZ by value,P,1;caller ADD ESP,20h. This is the established PlaySFX ABI, not a three-argument sound call suggested by Ghidra. No unused RandomLong here. Player104 concrete1000d5a0 writes float32(view_ofs+origin) componentwise to hidden output and returns its pointer,RET4; the vector is eye position, not bare origin.

If clip==0 calls W.virtual190 EmptySound,then fresh time converted float→double plus double0.25→float32 stored W1b0. Reloads vptr before this arithmetic,restores ESI,and tail JMP[savedVptr+17c] with ECX=W to EndSuicide10045220. No generic ammo check or dry-fire primary delay here; cancellation supplies its own deadlines.

## 0x100453b0 — CG43_IronPressedToggle

One now snapshot;COMISS/JA rejects ordered future W1cc,W1d0,W1d4;unordered passes. Requires W128==0,W140==0 and pressedBYTE[P22b0]&40. Reads CvarGetFloat("ironsights_toggle") through ST0→float32.

If cvar ordered equal0 and W178 already nonzero,returns. Nonzero orNaN permits toggling;zero while off permits entry. Writes BYTEW178=!oldByte before calling virtual12c Enter when oldByte0,otherwise virtual130 Exit. No direct animation/FOV/timer writes here beyond iron flag. Enter/Exit bodies remain separately pending; this wrapper's completion must not mark them complete.

## 0x10045470 — CG43_WeaponIdleClipAndIronSequences

First calls100dfea0(P,&localVector,floatbits3db27eb6),RET8;full helper copies G.v_forward into output,ignores ECX and second argument. Local vector is unused afterwards; this is not a spread computation or MakeVectors update.

Then one time snapshot and ordered-future COMISS/JA checks W1d8,W1cc,W1d0;requires W128==0,W140==0. BYTEW178/clip choose sequences:hip loaded9,hip empty10,iron loaded18,iron empty19. Any nonzero clip is treated loaded. Calls virtual198(seq,1,0).

After animation reads fresh P.V.weaponanim21c, pushes sequence;engine GetModelPtr10223070 consumes only fresh WV.edict. Caller removes4 bytes then pushes returned model and calls1000f390(model,sequence);removes8. Support duration checks nonNULL model and signed sequence<numseq,not sequence>=0; frames>1 →float32(frames-1)/fps,otherwise0. No fps-zero guard. Return ST0 duration plus freshly read G.time via x87 FADD,FSTP→W1d8. No primary/secondary timer changes in this idle body.

## 0x10045550 — CG43_InventoryChainOne

CG43 virtual180 returns full EAX1 with MOV EAX,1;RET. This selects inventory linked-list chain1 through the established player inventory caller (P2514+4*1=P2518),not weaponID26 or ItemInfo slot4.

No fields,callbacks or conditions. Keep distinct from ItemInfo and from a generic true predicate when reconstructing call sites.

## 0x10045570 — weapon_g43_ExportTailFactory

PE export weapon_g43 is exactly E9 JMP10043390,size5. It forwards the existing cdecl entvars argument without stack adjustment. The factory contract above owns allocation/reuse/failure semantics.

Expanded Ghidra C here duplicates the factory; it does not prove a second allocator,implicit Spawn or constructor call. Export ordinal is retained in evidence.json and independently checked against PE exports.

# Remaining queue

Close only these15 new entries. Next G43 Enter10043ad0/Exit100437f0/ItemPostFrame10043dd0; detailed refinement of Primary10044690/Reload10044d60,then other unreviewed classes. The focused shell-quantity search has not established a specific amount producer; raw message/iuser1 writers and save interactions remain open rather than being inferred from ammo spawning. Runtime parity,model sequence contents,network reception and audio remain unverified. Original game untouched.
