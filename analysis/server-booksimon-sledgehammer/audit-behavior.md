# PASS260 — CBookSimonSledgehammer behavior: independent native audit

Original server hl.dll `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Read all3 canonical partial C and full original native ranges. Local files `p260_behavior_10024860.asm`, `p260_behavior_100249d0.asm`, `p260_behavior_10024ca0.asm` under analysis/local. Every byte and contiguity checked against original PE. Local Think dump includes one boundary INT3 at24c6f for inspection; it is NOT part of body. No DLL execution, no game/shared catalog changes.

M=this, V=[M+4], G=[10223188], S=[G+98]. Addresses and offsets hex; numbers explicitly decimal where relevant. These are native private/entvars offsets, not unmodified SDK struct offsets. Function/proposed names by bound behavior/slots, not claimed original PDB source names.

| Entry | End exclusive | Length | Range SHA256 |
|---|---|---:|---|
|10024860|100249c2|354|a4358aff055b17a42eaabc18da7d0bc35c9789caabac0cd649a50369e1c035d2|
|100249d0|10024c6f|671|469524ba9d20dbcc9cd74323119a977b4427aa6b6ea53c625b13c7b8ac3b2025|
|10024ca0|10024d86|230|04c518c19f5b42b94d1c767dfd63f6fe26a2dced9a373a25d0293632e60254fc|

Total1255 native body bytes. Captured original factory10024680 immediate at100246ca binds vptr101aacb8. Direct PE slots:6c→10024860 Killed;134→100249d0 MonsterThink;1b0→10024ca0 SetActivity;144→100876d0 BecomeDead;1c0→10024dc0 SetYawSpeed. Thus100249d0 is MonsterThink override, NOT PrescheduleThink. Shared CallMonsterThink10001160 tail-dispatches virtual134, as existing server-monster-initialization/attack-dispatch contracts prove.

## 0x10024860 — CBookSimonSledgehammer_Killed_StatsAndCorpse

thiscall(M,attackerEntvars*,gibPolicy), RET8. No normalized success Boolean. Low BYTE M.memory2ec &80h is the first gate. If already set, direct1008ac70(ECX=M,policy), which original bytes33c0c20400 implement unconditional EAX0/RET4. Thus repeated Killed immediately returns and does NOT read attacker. Native true branch goes direct10087940(M), but original ShouldGib can never take it;10087940 is itself C2 00 00 no-op. Do not invent SDK gib-policy handling from the apparent branch or mock true as a reachable original path.

First entry, memory bit absent:

1. Read attackerEntvars+20c without attackerNULL guard. If edict==NULL, call engine PEntityOfEntOffset1022305c(0), cdeclonearg/cleanup4. If resultedictNULL skip credit; if private at edict+7cNULL skip; otherwise save attacker private in EDI and call its virtuald0 withECX=private and no stackargs. Full EAXnonzero permits credit. No factory cast, IsAlive/health/distance/faction gate here.
2. If M200 bit04000000 set, INC attackerPrivate670; otherwise INC674. DWORD increment wraps. Counter names are not proved here and should remain offsets. Then obtain fresh V.classname and S, invoke100befc0(ECX=M,classnameString,attackerPrivate), two stackargs/calleeRET8. Both counters and helper happen BEFORE memory latch is set, allowing reentrant callbacks to enter the first-death path again. The helper's first argument is unused internally; existing server-monster-decisions contract establishes its own survival globals gates, drop/time calculation and notifications. The caller does not guarantee a reward and does not roll back increment on refusal.
3. Capture current V pointer in EAX, then OR fullDWORD M2ec with80h. Sound100fc9f0(capturedV.edict,channel1,`common/null.wav`@101a4068,volume1,float0.8,flags0,pitch100), seven cdeclargs/cleanup1c. Captured V is obtained before the latch write; no callback between, but preserve native write/read ordering.
4. After audio callback read fresh V; M180 conditions |=100h; M228 idealMonsterState=8. Read owneredict from that V.owner19c. NULL owner also goes PEntityOfEntOffset(0), not immediate skip. If owneredict/private nonNULL, call owner.private.virtual54(current M.pev), one stackarg andECX=ownerPrivate. It is owner death-notification, not attacker callback. Victim pev argument read immediately before call; no result check.
5. Direct1008ac70(M,policy) always0 as above. The preserved nonzero branch would call no-op10087940 and return; never runs under original helper.
6. Read fresh V.flags1a8 lowBYTE&20h. If set: clear M.Touch7c=0 BEFORE M.virtual144(); concrete slot100876d0 BecomeDead; then reread V. Known helper changes health to max_health*0.5, max_health5, takedamage1 and other corpse fields. Therefore do not silently replace this callback with health=0. Other overrides remain callback semantics.
7. COMISS(-99.0f@101ab020,V.health164)/JBE skips replacement for ordered health>=-99 and unordered NaN. Only ordered health<-99 writes DWORD+0.0. Equality-99 stays; -Inf resets, +Inf/NaN stay with masked exceptions. Write M228=8 again, RET8. Unlike generic1008a330 this function DOES NOT call100177b0 healthbar update after clamp.

Not present: direct baseKilled call, unconditional removal, Think cancellation, V.deadflag write, M.actualMonsterState224 write, flare latchV248 reset, Particle kill message or soundstop on flare channel3. `common/null.wav` channel1 does not by itself establish channel3 stop. Later general corpse/MonsterThink/engine behavior may affect persistence and remains its contract. Entry attacker null is unsafe on first kill, but unread on repeated kill.

## 0x100249d0 — CBookSimonSledgehammer_MonsterThink_FlareAndBase

thiscall(M), no input stackargs. Native tail at10024c67: MOVECX,ESI;POPESI;JMP100c0430. E9 at24c6a targets common MonsterThink, no CALL/RET in this wrapper. Body ends24c6f exclusive; boundaryINT3 not executed. Saved Ghidra "terminal call" wording is a flow-model artifact, not proof helper is noreturn. Every normal path reaches the tail with original caller return address and stack restored. No meaningful own EAX status.

First, if DWORD M218 idealActivity==1, write22decimal(16h). Other values unchanged. This occurs regardless of frags, enemy, flare latch, death state, or timer. M214 actual activity is untouched here.

If current V.iuser1(+248)==0: call10017780 with **ECX=&M184 enemy EHANDLE**, notECX=M (saved C omits this). Existing server-handles contract:10017ba0 resolves nonNULL edict whose serial+4 matches handle.serial+4;10017780 returns fullBOOL. This check is not enemy alive, classname, player, visibility, distance or nonNULLprivate. If false, skip initial flare actions. If true:

1. Write fresh V248=1; reread V and write V.renderfx160=68decimal(44h), rawDWORD. It is renderfx, NOT body114, and NOT a float assignment. Latch is installed BEFORE packets/sounds, no rollback if callbacks fail. This wrapper never resets it.
2. In exact order send FOUR Particle messages, each Begin(dest2=MSG_ALL,runtimeID10226490,originNULL,recipientNULL). For each separately reread M.pev.edict, call IndexOfEdict10223064(onearg), WriteShort(returnedindex), WriteString(resource), WriteByte0, WriteString(`models/booksimon.mdl`@101aaf68), WriteShort3, MessageEnd. Resource order: `aurora/signal.aur`@101aaf98, `aurora/blacksmoke.aur`@101aafac, `aurora/flare_sparks.aur`@101aafc4, `aurora/flare_glow.aur`@101aafdc. Repeated Begin and index calls are real; do not cache entity index or combine packets. Each model/resource pointer is literal; no asset modification here. Last SHORT3 is the literal attachment parameter; client visual attachment behavior is separate. Dest2 is ALL, not unreliable BROADCAST0.
3. Sound100fc9f0(current V.edict,channel3,`weapons/flare/flare_burn.wav`@101a8ac8,float0.3,float0.8,flags0,pitch100). Then freshV.edict channel2,`weapons/flare/flare_ignite.wav`@101aaff4,volume1,float0.8,flags0,pitch100. Both seven cdecl arguments; cleanup1c each. Order burn before ignite is native.
4. Fresh G.time float32 widened to double; add double6.9@101ab018 (raw9a99999999991b40), narrow tofloat32; write fresh V.teleport_time1b8. This is not ADDSS6.9f and not nextthink. The field's native name teleport_time is reused as flare audio deadline here.

Then, whether initial route ran or not: fresh G.time and currentV; COMISS(now,V1b8)/JBE skips when now<=deadline OR unordered. Only strict orderednow>deadline continues. Next require current V248!=0 (any nonzeroDWORD, not exact1). If true, emit same burn channel3 volume0.3/attenuation0.8/flags0/pitch100. After callback refresh now and currentV, write V1b8=f32(double(now)+double6.9). Equality/NaN do not loop; no catch-up while, only one repeat per wrapper invocation. No validation of enemy after latch activation. The initial route and later repeat condition are sequential, not exclusive else: normally newlywritten future deadline prevents repeat, but mutable time/alias state retains exact flow.

Finally unconditional tail commonMonsterThink100c0430. Existing server-monster-initialization has its complete local behavior/scheduling and server-monster-movement its Move; do not list whole baseThink as unknown or count it new. The wrapper does not schedule another think directly. No limit on flare lifetime, no ignite repeat, no extinguish/dead/frags guard here. CommonThink may subsequently modify state.

Message ABI stack: deferred cdecl cleanup is aggregate, not additional API arguments. First message40bytes; second Begin/index/short24 →ADDESP40h10024a9f clears64. Remaining secondwriters16+thirdfull40+fourthBegin16→ADDESP48h10024b37 clears72. Fourth index+fivewriters24→ADDESP18h10024b73. MessageEnd has zero args despite outstanding stack entries.

## 0x10024ca0 — CBookSimonSledgehammer_SetActivity_RemapAndSequence

thiscall(M,requestedActivity int32), RET4. First reads V.frags168; XORPSzero,UCOMISS,LAHF,TESTAH44h,JP earlyexit allow ONLY ordered exact+0 or-0. Any nonzero, ±Inf or NaN returns without own state changes or calls. This preserves the original frags gate. No later recheck after callbacks.

Accepted path first remaps M218 idealActivity fromexact1 to22, other valuesunchanged. Then maps requested int for LookupActivity via native table, while preserving originalrequested inEDI. Table bound unsigned(requested−1)<=29; underflow/outside fall back identity. Raw selector bytes10024d98 count30: [0,3,1,1,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2]. Pointer table10024d88:0→10024cfc,1→10024cee,2→10024cf5,3→10024d03. Exact map:1→22;3/4→48decimal(30h);30decimal(1eh)→31decimal(1fh); allothers unchanged. Negative/extreme requested are not rejected. SDK activity enum gives compatible labels idle→signal2, walk/run→idle_angry, melee1→melee2; numeric native mapping is authoritative, actual model labels/resource activities require separate asset verification.

Call1000e950(ECX=M,mappedActivity), calleeRET4, signedEAXsequence. FreshV and write M214=ORIGINAL requested, BEFORE resultbranch. Thus actual activity field is not mappedactivity and is changed even when lookupfails. Known helper GetModelPtr→weightedactivitylookup may callRNG; NULL model canreturn0 rather than-1. Do not change success check to exactnot−1: CMP EAX,ffffffff;JLE failure means ANY signednegative fails, all>=0 accepted.

Success: if currentV.sequence12c!=result OR DWORD Mfc(m_fSequenceLoops)==0, clear V.frame134=+0.0 then rereadV. If same sequence AND nonzeroloops, keep frame. In either case write V.sequence=result. Call1000e9e0(M) ResetSequenceInfo, then fresh M.virtual1c0(), concrete10024dc0 yawsetter. Reset executes even for same loopingsequence; yaw runs afterReset and can observe its state. No validation of indexbounds/model resources here.

Failure: AlertMessage1022303c(1,`%s has no sequence for act:%d\n`@101aaefc,S+currentV.classname,ORIGINALrequested), four cdeclargs/cleanup10h; aftercallback readfreshV and set V.sequence12c=0. Does not reset frame/sequenceinfo/yawspeed onfailure. M214 and possible idealActivityremap persist; no rollback. ReturnEAX is incidental, no meaningful status definition.

## Reused support / exact residual boundary

Read existing contracts: server-monster-death (ShouldGib false, GibMonster no-op, BecomeDead), server-monster-decisions (survivalreward), server-handles (EHANDLE), server-monster-initialization (actual/ideal fields,MonsterThink anddispatch), server-animation-state (LookupActivity/ResetSequenceInfo/Mfc), server-booksimon-combat (distinct original boss SetActivity), server-flier-death-damage/server-sawer-combat (statsABI comparison), server-client-effects and network/usermessage-registry (engine/messagebindings). None counted again. Direct PE pins verified the literalstrings, double6.9/float−99, jump/selector tables and ownconcretevtable mappings. Did not replace classbehavior with mainCBookSimon behavior: this classreally remaps3/4→48, unlike some gated unreachable code in mainboss.

No instruction-fixture/runtimeclaim in this report yet. Complete primary bodies have static coverage; client particle rendering/attachment actualassets, save-load roundtrip offlare latch/deadline, multiplayerlatejoin, ambientMXCSR, corpse-lifetime and gameplayfidelity require their own evidence. Sound/engine callbacks are external. In particular customKilled doesnotexplicitly stopflare, but absence of stop inthisbody is not proof everycorpseplaysforever.
