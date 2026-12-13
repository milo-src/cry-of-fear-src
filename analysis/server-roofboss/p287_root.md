# PASS287 root — identity, factories, persistence and small overrides

Status: full C/native author analysis, pending independent peer review and central integration. No REVIEW credit is added by this draft. `p287_root.json` pins 13 complete bodies / 643 bytes / 245 decoded instructions, 34 data ranges and current dependency reviews. Original server PE SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; target never executed.

## Identity and dispatch

RTTI/vtable/export comparison is recorded in frozen `p287-candidates.json` and `p287-scout.md`. Root independently checked factory immediates and pinned the complete tables, including preceding COL pointers. CRoofBoss: vptr101b7e08, CBaseMonster parent, 145 slots, allocation3a0. CRoofBossHead: vptr101b7adc, CBaseMonster parent, 145 slots, allocation370. CInfoRoofBossTarget: vptr101b8184, CPointEntity parent,71 slots, allocationdc. Own vslot differences are an observed closure, not proof that no private code remains elsewhere.

| Entry | Proposed name | Range bytes | ABI |
|---|---|---:|---|
|100685d0|Ensure_CInfoRoofBossTarget_PrivateData|92|cdecl(entvars*), full EAX, caller cleanup|
|10068630|Ensure_CRoofBoss_PrivateData|92|same|
|10068690|Ensure_CRoofBossHead_PrivateData|92|same|
|100686f0|CRoofBoss_Classify|17|ECX=this, RET, full EAX|
|10068710|CRoofBossHead_Classify|33|ECX=this, RET, full EAX|
|10069660|CRoofBoss_Restore|49|ECX=this, reader* stack, RET4, full EAX|
|100696a0|CRoofBossHead_Restore|49|same|
|100696e0|CRoofBoss_Save|95|ECX=this, writer* stack, RET4, full EAX|
|10069740|CRoofBossHead_Save|95|same|
|100697a0|CRoofBoss_SetYawSpeed|14|ECX=this, RET; meaningful result is memory write|
|1006a290|info_roofboss_target|5|tail JMP100685d0, preserves caller frame|
|1006a2a0|monster_roofboss|5|tail JMP10068630|
|1006a2b0|roofboss_head|5|tail JMP10068690|

## Factory sequence and decompiler corrections

The three 92-byte bodies differ only in allocation size/vptr immediates and addresses. They preserve EBP/ESI, take `pev` in `[ebp+8]`, and repeatedly overwrite that incoming argument slot; cdecl caller still owns it. Non-null `pev` skips CreateEntity. Null `pev` calls engine table10222f9c with no arguments, and a nonzero returned edict becomes `pev=edict+80hex`. A zero return leaves `pev=0`, followed by the actual read `[0+20c]`: there is no safe null return here.

Next read `edict=[pev+20c]`. With nonzero edict, a nonzero existing private pointer `[edict+7c]` returns directly in EAX, with no vptr/pev rewrite or allocation. Null edict or zero existing private data calls engine10223044(edict,size), cdecl cleanup8. The result is copied into the incoming argument slot. Nonzero allocation writes only DWORD vptr at+0 and pev at+4, then returns that object in full EAX. No constructor, Spawn, zero-fill or validation is performed by these bytes; allocator behavior stays external. Zero allocation executes `xor eax,eax; mov [eax+4],esi`: symbolic null write address4, not a null check that safely returns. Existing private-data reuse bypasses this write completely.

Ghidra marks these as void and can merge the existing-return and allocation-failure paths into `iRam00000004` assignments. Native proves the distinctions above. Five-byte public exports are unconditional JMP thunks, not separate 92-byte factories despite expanded pseudocode. Symbolic fixtures cover provided/null pev, existing/null edict/private data, success/null allocation, CreateEntity failure and both direct/export entry paths. Invalid symbolic reads/writes are reported as faults; no process fault was triggered.

## Classification and yaw

Boss Classify100686f0 reads the entire DWORD this+350, defaults EAX7, and CMOVNE returns the raw custom value if nonzero. No validation, sign/range normalization or dependency call. Head Classify10068710 reads pev at this+4, owner edict at pev+19c. Null owner returns13 without dereference. Otherwise `test BYTE [owner+228],8` selects12 if set,13 otherwise. With edict entvars beginning at80 and flags at entvars1a8, this is owner FL_CLIENT bit3; owner need not be a valid private object and this code does not test its serial/free flag. SDK names CLASS_PLAYER_BIOWEAPON12/CLASS_ALIEN_BIOWEAPON13 are contextual labels, numeric native behavior is authoritative. Boss7 must not be confused with CLASS_ALIEN_MILITARY5.

SetYawSpeed100697a0 loads pev and stores DWORD42b40000 (float90) at pev+b0 (yaw_speed). No timestep scaling or interpolation occurs in this wrapper. Returned EAX happens to retain pev, not an asserted source-level return contract.

## Save and Restore exact order

Restore69660/696a0: ECX=this, one stack reader, RET4. Save ESI=this; call CBaseMonster_Restore100c19a0(this,reader). EAX0 returns0 immediately. Any nonzero value, including high-bit values, continues with ECX=reader, then ReadFields10117010(label,this,table,count), returning its full EAX. Own block parameters are Boss label101b804c / table10212b30 / count12, Head label101b7d20 / table10212b10 / count2. The call consumes16 bytes. No derived cleanup, rollback, forced success or bool8 truncation follows it.

Save696e0/69740: preserve ESI=this and EDI=writer; call CBaseMonster_Save100c1ec0. EAX0 returns0. Otherwise reload current pev from this+4 and current globalvars from10223188, then current global string base at+98. DiagnosticOwner is base+pev.targetname1d0 if that ID is nonzero, else base+pev.classname0. These are native32-bit additions and can wrap; no string validation. ECX=writer, stack arguments are diagnosticOwner,label,this,table,count. WriteFields1011adc0 consumes20 bytes and its full EAX is returned. Both targetname/otherwise arms are explicit calls; no extra own field corresponds to diagnosticOwner.

Parent mutation is deliberately observable: fields/strings read only after the parent returns. Fixtures vary parent return0/nonzero, field result0/1/high bits, both name arms, and parent side effects changing string base/targetname. This validates call order and fresh reads, not execution of generic serializers.

## Exact own descriptors

Stride16: typeDWORD, namePointerDWORD, offsetDWORD, countWORD, flagsWORD. All14 counts1/flags0. No inference of packing from the pseudocode is needed.

|Class|Descriptor|Name|Object offset|Type|
|---|---|---|---|---:|
|Head|10212b10|m_flStopAttack|368|15|
|Head|10212b20|m_flFlySpeed|36c|0|
|Boss|10212b30|m_fNextAttackTime|370|15|
|Boss|10212b40|m_bHasAttacked|36c|12|
|Boss|10212b50|m_flNextShoot|374|15|
|Boss|10212b60|m_bStartingAttack|378|12|
|Boss|10212b70|m_vMoveTarget|38c|7|
|Boss|10212b80|m_bMoving|398|12|
|Boss|10212b90|m_fMoveTime|39c|15|
|Boss|10212ba0|m_flNextMoveTime|388|15|
|Boss|10212bb0|m_flNextIdleSoundTime|384|15|
|Boss|10212bc0|m_fNextAttackSoundTime|37c|15|
|Boss|10212bd0|m_bHasJustAttacked|380|12|
|Boss|10212be0|m_iZHeight|368|10|

Existing serializer contract establishes type0 float/raw DWORD;10 integer/raw DWORD;12 BOOLEAN/raw DWORD (not byte);7 vec3 without landmark adjustment;15 time relative to saved context time. Their decoding/error rules remain in `analysis/server-serializer/contract.md`. Boss368 integer and Head368 time are different class fields. Full model reconstruction must preserve upper bytes of bool storage where gameplay only writes BYTE, subject to separately analyzed consumers; do not silently substitute one-byte serialized bool.

## Dependencies and limitations

Existing CBaseMonster_Save100c1ec0 and Restore100c19a0 are cited by exact saved REVIEW snapshots. Restore resets inherited routing/schedule even after its own reader failure; a derived failure cannot roll that back. Core writer1011adc0 normally returns1 even after diagnostic/overflow conditions, and reader10117010 status does not represent every low-level error. This packet does not promote wrapper success to proof of safe save loading, atomicity or complete state persistence.

`p287_root_fixtures.py`:244 bounded cases,4622 decoded steps,245/245 root instructions visited. External CreateEntity/AllocPrivateData/base/field serializer calls explicitly mocked, no original code executed. Coverage is local and does not establish runtime parity, source compilability or whole boss completion. Source reconstruction percentage remains unassessed. New unindexed103-byte candidate1006a220 belongs to a separate discovery and is not included in these13 entries or counted as reviewed.
