# CBoat — boarding, exit selection and disembark

Pass201. Five full primary C/native bodies, fourteen full support bodies and a bounded Boat registration slice. Static analysis of original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. B denotes CBoat private data, V=*(B+4), P=*(B+118). All offsets hexadecimal. No target execution or changes to game resources. Full BoatThink, rowing, lifecycle and client Boat decoder remain separate work.

Native RTTI for vptr101a7eb8 identifies CBoat; slots4/8 are scheduler10017110/wrapper1000e1f0, 2c=Spawn100231b0,30=Precache10022ff0. The wrapper forwards delay and flag0 to virtual4, not a synchronous call of Think. Native ENTVARS descriptors identify origin8,velocity20,angles50,avelocity5c,body114,sequence12c,frame134,iuser1..4 at248..254. PLAYER descriptor m_pBoat380 has FIELD_EHANDLE type4; ANIMATING fc is DWORD m_fSequenceLoops. Boat110/114/118 are raw private pointer/state offsets, not entvars fields and not proven save descriptors. In the paths below, 110 is the selected exit object and118 the occupant. Field114 is cleared on entry; its full purpose is not established here.

## 0x10022690 — CBoat_BoatUseBeginBoarding

BoatUse принимает игрока в свободную лодку, блокирует управление и назначает отложенную посадку с затемнением.

Thiscall ECX=B, RET10h consumes activator,caller,USE_TYPE,value. Only activator is read; caller/useType/value have no local effect. NULL activator returns. NonNULL activator virtual+d0 must return nonzero, then DWORD B118 must equal0. These gates do not check health, distance, facing, multiplayer exclusivity across other boats or activator's existing m_pBoat handle. Named export ordinal25 independently confirms the CBoat::BoatUse signature; the predicate is the established IsPlayer slot, not a cast based solely on classname.

On success clear B110 and B114 first. Call100125e0(activator.pev); store full EAX in B118. This factory reuses edict.private7c without RTTI validation or allocates281c with player vptr/pev; its failure paths do not provide safe NULL handling. Immediately invoke100deff0(P,0): set P.pev.flags FL_FROZEN1000, copy shared vector10222f34..3c to player velocity and, if byte P1ed0!=0, clear it and P1ecc. This is not a request to pause all world simulation; shared vector runtime constancy is not proved by its PE zero-fill origin.

Set B78=Embark10022980, call B.virtual8 with float1.0, then fresh B118 receives ScreenFade10119c00(P,local RGB(0,0,0),duration1.0,hold5.0,alpha255,flags5). Wrapper1000e1f0 forwards (delay1,flag0) to virtual4; actual dispatch remains scheduler/engine work. Fade is sent after scheduling, with no success check or rollback. The Use callback B80 is not cleared here. Repeated Use normally fails on nonzero B118, but no object lifetime/reentrancy guard surrounds callbacks. No movement to a hiding spot, Boat message, music or m_pBoat assignment happens until Embark.

## 0x10022750 — CBoat_DisembarkRestorePlayerAndBoat

Высадка требует игрока и выбранной точки выхода; отправляет Boat=-1, переносит игрока, восстанавливает управление и очищает привязку к лодке.

Thiscall ECX=B, plain RET. If B118==0 OR B110==0, return with no writes, messages or rescheduling. Otherwise MessageBegin(MSG_ONE1,current Boat ID[10226640],NULL,P.pev.edict), WriteShort(-1), MessageEnd. Native registration100e6787..100e67a4 registers literal Boat with size−1 and stores returned runtime ID10226640. The sender payload is one SHORT; variable registration alone does not establish a broader protocol. Client interpretation and engine delivery are not verified here.

Next copy shared vector10222f34..3c into fresh V.velocity20 and V.avelocity5c separately; these are boat velocities, not player velocity. Send black ScreenFade(P,1,0,255,flags0). Call SetOrigin10119fe0(P,exit.currentV.origin8): it tests P.virtuald0, conditionally copies xyz to P618..620, then calls engine SetOrigin10222fb8. This helper is not replaceable by only assigning pev.origin. Then read exit.currentV.angles50..58 by value and call100c48e0(P,x,y,z), which forwards to100c4920 with flag1. This updates world angles/MoveWith-relative state under the existing parent contract; no local write to player v_angle74 or fixangle is present in Disembark.

Four separate signed DWORD-to-float32 CVTDQ2PS conversions read exit V.iuser1/2/3/4. Store first three to boat V.origin.x/y/z and fourth to boat V.angles.y. These are numeric conversions, NOT bit reinterpretations, and the boat and exit pev pointers are reloaded between operations. Boat position uses direct stores with no SetOrigin call at this point; do not silently substitute the exit's ordinary origin or add engine relinking. Call10023130(B,"idle"), set fresh V.body114=1, then100deff0(P,1) removes FL_FROZEN and conditionally cancels the fall-freeze timer. It does not restore a saved player velocity.

If fresh boat V.iuser3==1 exactly, set it to2 before100ea600(P,2.0): clear pending music path and loop, set stopFade2318=2 and pending2314=1, leaving playFade2320 untouched. All other iuser3 values skip music stop. Next clear bit8 of P2500 without altering other bits. Assign NULL through10017740 at ECX=P+380: clear both edict and serial of m_pBoat. This is a handle operation, not a raw pointer store to P380 alone.

Finally load B.vptr, clear B118 and B110, set B80=BoatUse10022690 and B78=BoatThink10021c40, call virtual8(delay0), then clear fresh V.iuser1=0. B114 is not cleared in this tail; B.iuser4, other player flags and unrelated music fields are preserved except for called-helper effects. The schedule occurs before the last iuser1 store. No engine sound stop for boat_idle.wav, hull fit/occupancy check, exit validity/serial check or rollback is visible in this body. Object pointers are reread after external calls without lifetime protection.

## 0x10022980 — CBoat_EmbarkBindOccupantAndCameraMessage

Отложенная посадка привязывает игрока к лодке, посылает Boat с её индексом, переносит игрока в hiding spot при наличии и запускает звук/музыку.

Thiscall ECX=B, plain RET. Sole local gate is B118!=0; no pending-state/health check. First set B80=BoatUse, B78=BoatThink and call virtual8(delay0). Then10118460(NULL,"boat_hide_spot") finds the first classname match via existing string-search helper; save result in EDI across message calls. No nearest/distance/targetname linkage to this boat is used. Even when no hide spot exists, the remainder proceeds.

MessageBegin(MSG_ONE1,Boat runtime ID,NULL,fresh P.pev.edict); IndexOfEdict10223064(B.currentV.edict); WriteShort(EAX); MessageEnd. Index lookup occurs after MessageBegin. Only if saved hide object is nonNULL, call10119fe0(fresh P,hide.currentV.origin8). No hide angles are copied. The Boat message is sent before teleport/handle assignment, and the scheduled Think precedes both. Recipient, occupant and boat are not snapshotted as an atomic transaction.

Call EmitSound100fc9f0(B.currentV.edict,channel4,"boat/boat_idle.wav",volume1.0,attenuation0,flags0,pitch100); sound success is not tested. Assign B through10017740 at ECX=fresh P+380: nonNULL boat edict is stored with its current serial; NULL edict stores pointer0 but preserves old serial. Native PLAYER m_pBoat descriptor corroborates the handle location. No other boat is detached by this code.

If fresh boat V.iuser3==0, set it to1 and queue100ea5c0(P,string_t("boat.mp3"),loop1,fade1.0). string_t is computed as literal101aa6f4 minus G.stringBase98, not an allocated string. This is a one-record pending request (path2310,loop231c,playFade2320,pending2314), not immediate MP3 playback; PostThink is the documented consumer. On disembark state1 becomes2, so subsequent boardings normally do not restart music unless another writer resets state. No broad claim about every map's writers follows.

Then black ScreenFade(P,1,0,255,flags0), set bit8 in P2500. If boat V.iuser4==0, set it to1 before10119810(P,text101aa700,style5,broadcastByte0). Literal bytes are pinned; CP1251 decoding is `Гребите при помощи клавиш движени\`; кнопка USE - причалить` (the embedded 0x60 byte is retained, not corrected). ProFont helper can skip NULL/virtuald4-false recipient, but the one-shot iuser4 flag stays set. No EnableControl(1) appears here: this path does not clear the freeze installed by BoatUse; the later Disembark path does, while other writers and BoatThink input handling remain separate. ScreenFade/client Boat implementation determines the visible transition and is not inferred as proven runtime parity.

## 0x10022b20 — CBoat_RequestExitLastMatchingSpot

Запрос выхода перебирает engine sphere results радиуса300 и назначает высадку на последнюю встреченную точку с точным classname boat_exit.

Thiscall ECX=B, plain RET. Require B118!=0 and B110==0 only at entry. Begin101186b0(NULL,B.currentV.origin8,300.0). For each returned private object, build classname pointer G.stringBase98+candidate.pev.classname0, compare against literal"boat_exit" with inline unsigned byte comparison in pairs until mismatch or NUL. Equality is case-sensitive and exact; no targetname, facing, visibility, walkability or explicit distance comparison is added locally.

On match, comparison EAX=0 seeds all three local color DWORDs. Store candidate into B110 BEFORE black ScreenFade(fresh P,1,5,255,flags5). Then B78=Disembark10022750 and virtual8(delay1.0). Crucially execution falls through to another sphere call using previous candidate as start and freshly loaded boat origin. The loop does NOT break and does NOT recheck B110==0 or occupant existence. Every matching result can overwrite B110, resend fade and reschedule. Under stable callbacks, final chosen exit is the last matching result in engine enumeration, not first/nearest; callback mutations can change the center/occupant during traversal.

101186b0 converts start private to edict, calls engine FindEntityInSphere10222f88, rejects NULL or zero EntOffsetOfPEntity, otherwise returns edict.private7c directly. It does not skip results lacking private data: NULL private terminates this caller's traversal. Engine spatial ordering/selection internals are outside this packet. No matches leaves all boarding state intact and does not schedule exit. No explicit velocity stop or EnableControl change happens here; those occur later in Disembark. Existing in-flight BoatThink, scheduler callback replacement and network playback remain separate contracts.

## 0x10023130 — CBoat_SetNamedSequence

Устанавливает анимацию лодки по имени с точным условием сброса frame; при отрицательном результате пишет диагностическое сообщение и sequence0.

Thiscall ECX=B, one stack name pointer, RET4.1000e9b0 gets model pointer through engine GetModelPtr and returns1000f530(model,name). Signed result>=0 is success, including0; all negative results fail. Success reads V.sequence12c: if different from index OR DWORD B.fc(m_fSequenceLoops)==0, clear V.frame134=0, reload pev. Otherwise preserve frame. Always assign sequence=index and call1000e9e0 ResetSequenceInfo, even for an unchanged looping sequence. No extra virtual yaw-handler is invoked by this boat-specific helper.

ResetSequenceInfo reads model again, updates B.ec frame rate/B.f0 ground speed through1000f290, derives loops as sequenceFlags&1 via1000e8b0, writes V.animtime138=G.time,V.framerate13c=1,B.f8=0,B.f4=fresh G.time. Full support wrapper bytes and existing animation contract are pinned; downstream model data existence and events remain a separate boundary.

Failure calls engine AlertMessage1022303c(type2,format101a988c,G.stringBase+V.classname,name). Literal is `%s has no sequence named:%f\n`, but native pushes a 32-bit name pointer for the final conversion, not a double. Preserve this format/argument mismatch in the reverse record rather than claiming a valid formatted error. After callback load fresh V and write sequence12c=0. Frame, metadata reset and framerate are not updated on that path. There is no NULL name/model guard in this wrapper beyond downstream lookup behavior.

# Queue and limits

Five new REVIEW entries only. Previously reviewed support functions are linked without recounting them; their old cards are preserved. Next: BoatThink10021c40, movement10022cd0/10022e60, turning10023030/10023070, hull update100230d0, lifecycle/exit-hide point classes and client Boat decoder. B114 semantics, generic save/lifetime behavior, input dispatch to RequestExit and all indirect writers are not closed by this packet. Native static calls establish order and payload construction, not runtime rendering or gameplay equivalence. No game code or assets were changed.
