# PASS261 — CCrab lifecycle and separate CGib ObjectCaps

Original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Nine assigned primary bodies total780 bytes: full saved C read and exact native bytes checked contiguously against independent DOS/NT/PE section mapping. Supporting TraceAttack1002b6b0 adds100 bytes audited for class identity; its detailed gameplay report belongs to the combat agent. Native scratch captures: analysis/local/p261_lifecycle_<entry>.asm. No DLL loaded/executed, game/resources/catalog unchanged. M=this, V=[M+4], G=[10223188], S=[G+98]. Addresses and offsets hexadecimal.

## Identity and scope

Do not infer class name from model. Factory1002a880 writes vptr101ac5a0; vtable[-4]101ac59c→COL101f982c,20 bytes 000000000000000000000000accc211040981f10. TypeDescriptor1021ccac, name1021ccb4 '.?AVCCrab@@'. CHD101f9840 bytes00000000000000000600000050981f10. This is CCrab, default model slower2, skill category krypande.

Bounded vtable code-pointer run +0..240; next DWORD+244=65646f6d ASCII. Own entries in run: +2c1002b0e0 Spawn; +301002afa0 Precache; +501002aa20 Classify; +601002b6b0 TraceAttack; +641002b4c0; +6c1002ad60; +11c1002aa40; +1341002aed0; +1701002aa00 RangeAttack1; +1741002aa10 RangeAttack2; +1c01002b0a0 Yaw; +1dc1002ace0; +2301002a940; +2381002af30. Root's target set should include these14 methods plus nonvirtual helpers separately. This pointer run does not establish all nonvirtual methods or arbitrary aliases.

Inherited +34 KeyValue100bf970, +38 Save100c1ec0, +3c Restore100c19a0, +13c MonsterInit100c0200. No CCrab-specific save override or descriptor table is established. CCrab+40 is inherited1000df20.

IMPORTANT separate class: 1002af10 is CGib::ObjectCaps, not CCrab. Sole exact preferred-VA LE32 occurrence of1002af10 across raw PE sections is101ac4c0 = CGib vtable101ac480+40. CGib factory1002a8e0 writes that vptr and is ALREADY REVIEWED (server-monster-gore-creation and server-gib-collision); do not recount. Its COL101f97e0 names '.?AVCGib@@'. Physical placement of1002af10 among Crab functions does not change ownership.

Original PE export directory10208af0: monster_crab string1020f60b, name index680, ordinal index680, exported ordinal681, function target1002b720. Native thunk goes to1002a880. TraceAttack1002b6b0 is positively CCrab slot60; adjacency alone was not used to assign it.

## 0x1002a880 — CCrab_EnsurePrivateFactory

[1002a880,1002a8dc),92 bytes. Cdecl(entvars*), plain RET; EBP/ESI preserved. Copies input to ESI and writes it into argument[EBP+8]. NULL input calls CreateEntity[10222f9c](); nonNULL return chooses edict+80 as selected entvars, otherwise retainsNULL. Selected pointer written back into argument slot. Reads containing edict[ESI+20c]; nonNULL edict whose private[+7c] is nonNULL returns that private pointer in EAX without checking class, resetting vptr or updating pev.

Otherwise calls PvAllocEntPrivateData[10223044](edict,36ch=876bytes), cdecl cleanup8; stores allocator result into original argument slot. Nonzero result gets only vptr101ac5a0 and object+4=selectedESI, then is returned in EAX. No constructor chain, Spawn, memset or ownfield initialization. Engine allocator zeroing/linkage is external.

Failed CreateEntity leads to attempted read[0+20c] at1002a8a1. Failed allocation explicitly XORs EAX to0 then attempts write[0+4]=ESI at1002a8d6. These are native access sites, not graceful NULL-return branches. Existing-private path jumps directly to epilogue and does NOT access address4 despite misleading merged Ghidra iRam00000004 pseudocode. No actual failure was induced in the game.

## 0x1002b720 — monster_crab_ExportThunk

[1002b720,1002b725),5 bytes E9 5b f1 ff ff→JMP1002a880. Effective cdecl argument/return forwarding, no own initialization or Spawn call. Expanded saved C reflects decompiler callee expansion, not a second92-byte implementation.

## 0x1002aa00 — CCrab_CheckRangeAttack1_False

[1002aa00,1002aa05),5 bytes XOR EAX,EAX;RET8. Two stack DWORDs (float dot/distance per inherited slot170) and ECX ignored; always0. Ghidra no-argument prototype omits native8-byte callee cleanup. This does not disable melee.

## 0x1002aa10 — CCrab_CheckRangeAttack2_False

[1002aa10,1002aa15),5 bytes identical instruction semantics but distinct slot174/entry. Always0; ignores two arguments and RET8.

## 0x1002aa20 — CCrab_ClassifyOverrideOrSeven

[1002aa20,1002aa31),17 bytes; thiscall, no args, plainRET. Return raw DWORD[M+350] when nonzero, otherwise7. Native reads intoECX, sets EAX7, TEST/CMOVNE. Negative/out-of-range overrides are not clamped. SDK labels7 CLASS_ALIEN_MONSTER; do not rename based on visible humanoid model.

## 0x1002af10 — CGib_ObjectCapsDontSave

[1002af10,1002af22),18 bytes; thiscall, no args, plainRET. Loads parent pointer [this+14] intoECX. If nonNULL calls parent's virtual40 with ECX=parent and no stack arguments. It then unconditionally overwrites EAX with80000000 (SDK FCAP_DONT_SAVE) and returns. Parent's returned bits are discarded, not ORed into final mask; parent's side effects still happen. No read of original this after callback, no local null check on parent's vptr or function pointer, no stack adjustment. With parentNULL no callback and same mask. Identity is CGib even though packet also covers CCrab.

## 0x1002afa0 — CCrab_PrecacheModelSoundsAndGibs

[1002afa0,1002b09f),255 bytes; thiscall, no args, plainRET; preservesESI. Select current V.model+b8 nonzero→S+handle, else default101ac7e4 'models/slower2.mdl'. Call cdecl model helper10116990(selected), cleanup4. Then six unsigned count loops read one DWORD pointer per iteration from mutable tables, each sound call10116a30 with cleanup4. Order and exact paths:

| Table | Count | Literal pointers and paths |
|---|---:|---|
|102120b8|3|101ac2dc slower/hammer_strike1.wav;101ac2f8 strike2;101ac314 strike3|
|102120c4|3|101ac330 slower/hammer_strike_wall1.wav;101ac350 wall2;101ac370 wall3|
|102120d0|2|101ac390 slower/hammer_miss1.wav;101ac3a8 miss2|
|1021209c|2|101ac3c0 slower/slower_attack1.wav;101ac3dc attack2|
|102120a4|3|101ac3f8 slower/slower_alert10.wav;101ac414 alert20;101ac430 alert30|
|102120b0|2|101ac44c slower/slower_pain1.wav;101ac464 pain2|

Abbreviations in table retain the same full directory/base stem and .wav extension; root raw capture pins complete strings. Total15 sounds, not17. Each table slot is read freshly immediately before its call, so callback mutation can affect later samples. After sounds, two model-helper requests10116990(101ac7f8 'models/slower_headgibs.mdl') then10116990(101ac814 'sprites/head_burst.spr'), combined cleanup8. Overall3 model requests plus15 sound requests. Results neither validated nor saved; incidental EAX final model-helper result is not a reliable class initialization status. No fallback on custom-model load failure. Shared helper may reject missing/empty/inline model names; resource availability is not proved by these requests.

## 0x1002b0a0 — CCrab_SetYawSpeedFromCvar

[1002b0a0,1002b0d4),52 bytes; thiscall, no args, plainRET. Engine CVarGetFloat[1022302c]('cof_monsterhumanyawspeed'@101aaf1c), cdecl cleanup4. ST0→FSTP f32local→CVTTSS2SI signedint32 truncation→MOVD/CVTDQ2PS signedint→f32→fresh V.yaw_speed+b0. Fractional component discarded; no positivity clamp or activity/frags gate. Masked invalid/overflow conversion producesINT_MIN thenfloat−2147483648; function does not set exception masks or SSE rounding mode. Native identical bytes to previous setter10024dc0 but distinct class entry; do not assume float input is copied directly.

## 0x1002b0e0 — CCrab_SpawnModelShortHullAndSkillHealth

[1002b0e0,1002b22b),331 bytes; thiscall, no args, plainRET; stack alignment16 with savedEBX, preservesEBX/EBP/ESI. Ordered effects:

1. Current virtual30 Precache; afterwards read freshV.model+b8, select custom S+nonzero handle or default slower2. Engine SetModel[10222f50](capturedV.edict20c,path), cdecl cleanup8. No classname write or result gate.
2. Engine CVarGetFloat('cof_monsterhumanscale'@101aaf80). RoundST0 tofloat32; CVTTSS2SI signedint32 k. Build mins=(float(NEG32(k)),same,0), maxs=(float(k),same,36). NEG occurs in integer32 before conversion. Height is36 (42100000), NOT72 of the previous BookSimonSledgehammer. Call1011a030(currentV,&mins,&maxs), cleanup16 including older cvar argument. No clamp: negativek invertsXYbounds; INT_MIN negates to itself, making bothXYbounds negative under masked invalid conversion. This sets collision half-width, not model uniform scaling.
3. FreshV.solid10c=3; freshV.movetype108=4; M.bloodColor31c=247. Unlike preceding actor's Spawn there are NO bodygroup calls here.
4. Read freshV.health164 and UCOMISS zero; LAHF/TESTAH44/JP skip. Only ordered ±0 loads rawf32 global10226818 and writeshealth. Negative, positive, infinity and NaN health retained. Global is not a constant and not clamped. Existing server-skill-refresh/skill-writes.tsv line61 maps sk_krypande_health→10226818 via CALL100afc16/FSTP100afc1b in RefreshSkill100af810. Therefore cite the alreadyreviewed producer; no new entry or inferred slower3 health. If global contains0/NaN/negative, caller copies it as is. After store reloadV, otherwise retain priorV.
5. Set retainedV.view_ofs178=(0,0,28), firsttwo viaMOVQ; M.fieldOfView208=float.5; M.monsterState224=0; M.capabilities304=340h. SDK mask USE40|AUTO_DOORS100|OPEN_DOORS200; no addedHEAR80.
6. Call currentvirtual13c MonsterInit100c0200, then epilogue. No post-init bodygroup or local fallback. Init may change state; stores above are not guaranteed final runtime values. Known MonsterInit's lifecycle remains its existing contract.

No local own Save/Restore block, ownfield+368 initialization, bossHUD/music, RNG or player-owner reset. Generic callbacks/resources/skill initialization order are external; this body alone does not establish complete actor behavior.

## Supporting TraceAttack identity only

1002b6b0 native100 bytes, vtableCCrab+60. Reads V.takedamage170; if not ordered zero (includingNaN under masked exceptions), copies trace+34 hitgroup to M21c. Always forwards sevenDWORD stack arguments to base1008c4d0 using ECX=this, then RET1c. Detailed target/trace effects belong to combat agent. No inference that neighbor CGibObjectCaps belongs to the same class.

## Body hashes

1002a880..1002a8dc 92 fde3734d7ad08e53ff746124cae0e6a95d6b1143e10edb99d18331b87eec086b
1002afa0..1002b09f 255 bb3c41a6a49a9264e0484d2269819c80f9a62f67074b50c3709aa58f3060e63d
1002b0a0..1002b0d4 52 84fc91ff68000b366aad6e02ab30a1b1b68bb4406ec4a4df7c2161b67dd74fd8
1002b0e0..1002b22b 331 4cd6135434705ab664cf877b0a8b98dc75a5f58da9ffdc23ab2826181a782302
1002aa00..1002aa05 5 3df6af1ec778d46a61b8d7160523ba89fe1af814222acb1175be5a7b1748e06b
1002aa10..1002aa15 5 3df6af1ec778d46a61b8d7160523ba89fe1af814222acb1175be5a7b1748e06b
1002aa20..1002aa31 17 7f1ee53a29326f2046c30aecdf9354d3c1eb1c1c3c20e9ba0bc2ac6a5404e9f1
1002af10..1002af22 18 80103b65f8ea60f42bbeb401d973a1448799f47005154463a555521b716e810b
1002b720..1002b725 5 d851e336a3afb13e3869baba3217372f272a12f2ec679668b9b3d5ae8dfc07fb
support1002b6b0..1002b714 100 8c4f552f49db12a4f609e0433bf787dd4023c8a24c0118a6dd05a86c0893f5d2

No fixture results claimed in this report; independent byte and ABI audit only. Allocation policy, original engine/helper implementations, resource availability and end-to-end equivalence remain distinct from local body analysis.
