# PASS287 unindexed native candidate1006a220

Status: DISCOVERY / unresolved reachability; zero REVIEW credit, no denominator change.

Fresh REA `procedure_info` and `procedure_pseudo_code` both explicitly returned `No procedure exists at the requested address: ram:0x1006a220`. All35 indexed function boundary queries succeeded separately. The error concerns Ghidra's function inventory; it does not mean these PE bytes are absent or non-code. Retain the failed queries and do not silently relabel the overall capture all-success.

Scout bounded objdump and independent root native read show103 contiguous bytes1006a220..1006a286 inclusive. Native SHA256 a0734ec54b5a122ac20b1273eef7163986463571609e356bb10aa5c4b9b3cc10. The full assembly is in p287-candidates.json/unindexed_candidates. No canonical saved C was created. No complete source signature/class/reachability claim.

Observed local behavior, conditional on entry at1006a220 with valid ECX=this: preserve ESI=this; load pev=this+4. Call EmitSound100fc9f0(pev.edict,channel2,literal101b7d4c,volume0,attenuation0,flags20hex,pitch100decimal), cdecl28-byte arguments. Reload this+4 after that call and issue the same argument tuple with literal101b7d68. Clear the outgoing28 bytes, restore ECX=this and ESI, then tail-JMP10102c50 with the original caller frame. The two literals are the roof-boss mouth-idle sounds pinned by scout. Tail target's existing reviewed name is CBaseEntity_UpdateOnRemove; it is a separate inherited cleanup contract and does not itself free the entity.

This supports a provisional descriptive label `StopMouthSounds_ThenBaseUpdateOnRemove`. It does NOT prove that CRoofBossHead's current vtable dispatches here: scout found no matching own slot/export, exact absolute DWORD or direct E8/E9 candidate references. That bounded absence is not a proof of dead code; encoded/computed pointers or alternate entry may remain. Do not assign CRoofBossHead_UpdateOnRemove as a recovered original symbol without more evidence.

Next research: examine Ghidra load-image/executable-block and function-boundary observations; inspect available static function-definition tooling on an immutable analysis snapshot, and wider relocation/reference channels. Do not execute the original DLL or modify it to force the decompiler. Preserve this item outside the reviewed queue until its boundary/signature/links have sufficient provenance.
