# PASS260 — CBookSimonSledgehammer lifecycle / identity audit

Original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Eight whole saved partial C bodies read; bounded objdump for all 8 saved analysis/local/p260_lifecycle_<entry>.asm. All 581 bytes matched contiguously against an independent DOS/NT/PE section mapping with struct, not package capture/index_evidence. No original DLL loading/execution; game/resource/shared catalog unchanged. M=this, V=[M+4], G=[10223188], S=[G+98]. Offsets are hexadecimal.

## Identity, own entries, inherited entries

Factory stores vptr101aacb8. COLpointer101aacb4→101f9510;20 raw bytes0000000000000000000000009ccb211024951f10. TypeDescriptor1021cb9c/name1021cba4 '.?AVCBookSimonSledgehammer@@'. Hierarchy101f9524 raw00000000000000000600000034951f10 (six base descriptors, array101f9534). Pointer sequence from vtable+0 through+240 lies in .text; next DWORD+244=68207325 ASCII. This is a bounded pointer-run inventory, not mathematical proof of all virtual methods or the whole class definition.

Class-specific entries in this pointer run (all in root's 15 target set): +2c10024e00 Spawn; +3010024c70 Precache; +5010024700 Classify; +5410024720; +6410024f70; +6c10024860; +11c10024740; +134100249d0; +170100246e0 CheckRangeAttack1; +174100246f0 CheckRangeAttack2; +1b010024ca0; +1c010024dc0 SetYawSpeed; +1dc10024850. Thirteen own methods plus factory10024680/export10025230. No additional own local10024680..10025235 pointer in this run. Other seven body semantics are delegated elsewhere; no closure claim from this report alone.

Inherited +38 Save100c1ec0, +3c Restore100c19a0, +34 KeyValue100bf970, +13c MonsterInit100c0200. Therefore do not invent class-specific Save/Restore table here. Engine/base saved fields remain governed by already reviewed parents. Raw table shows no dedicated override at Save/Restore. Remaining nonvirtual/alias/callback and entirebase behavior are not proven by a vtable scan.

## 0x10024680 — CBookSimonSledgehammer_EnsurePrivateFactory

[10024680,100246dc),92 bytes; cdecl(entvarsPointer),plain RET, preserves EBP/ESI. Copies input to ESI and writes the same value to argument[EBP+8]. NULL input calls CreateEntity[10222f9c]; nonNULL result sets ESI=edict+80, otherwise ESI remains0. Writes selected entvars pointer back into the input stack slot. Reads containing edict=[ESI+20c]; nonNULL edict whose [edict+7c] private pointer nonzero returns that EAX immediately with no RTTI check, vptr or pev updates. Ghidra merged iRam00000004 statement is not executed on this reuse path.

Otherwise allocates PvAllocEntPrivateData[10223044](edict,368h=872bytes),cdecl cleanup 8. Stores result into original argument stack slot; successful allocation writes ONLY vptr101aacb8 and object+4=selectedESI,returns EAX. No constructor chain, memset, spawn, initialization of own fields or publication of edict.private in this body. Allocator zeroing/ownership external.

Create failure attempts read[0+20c] at100246a1; allocation failure XOR EAX,EAX then attemptedwrite[0+4]=ESI at100246d6. These are native fault sites, not a safe NULL return, not runtime fault tests. Native engine call failure policy/reachability unknown.

## 0x10025230 — monster_booksimonsledgehammer_ExportThunk

[10025230,10025235),5 bytes E9 4b f4 ff ff→JMP10024680. Forwards original argument and return address with no own setup, guards or Spawn; factory supplies normal EAX return. ExpandedC is decompiler callee expansion, not another 92-byte implementation or double allocation. Root pins export name/ordinal via PE.

## 0x100246e0 — CBookSimonSledgehammer_CheckRangeAttack1_False

[100246e0,100246e5),5 bytes XOR EAX,EAX;RET8. ECX and two stackDWORDs are not read; always returns 0 while the callee discards 8 bytes, matching inherited CheckRangeAttack1(float dot, float distance), slot170. Do not copy Ghidra zero-argument prototype. Does not itself disable all damage or melee attacks.

## 0x100246f0 — CBookSimonSledgehammer_CheckRangeAttack2_False

[100246f0,100246f5),5 bytes identical XOR EAX,EAX;RET8 but distinct entry andslot174. Same ignored two arguments; native return 0 regardless of distance, angle or class state. It is not alias address to Attack1.

## 0x10024700 — CBookSimonSledgehammer_ClassifyOverrideOrSeven

[10024700,10024711),17 bytes;thiscall, no stack arguments, plain RET. Reads DWORD[M+350] intoECX; EAX7; TESTECX,ECX; CMOVNE EAX,ECX. Nonzero override returnedverbatim (includingnegative/out-of-rangeint), otherwise7. No validation/clamp/rulescallback. SDKcbase.h labels7 CLASS_ALIEN_MONSTER, but classname does not imply returnedCLASS_PLAYER or humanclassification. ECXclobbered byfieldread, allowedvolatile. Exact rawfieldname neednotbeinvented; inherited state contracts mapclassification asavailable.

## 0x10024c70 — CBookSimonSledgehammer_PrecacheModel

[10024c70,10024c9f),47 bytes;thiscall, no stack arguments, plain RET. Read V.model string handle+b8. Nonzero builds S+handle; zero selects default literal101aaf68 'models/booksimon.mdl'. Exactly one cdecl call10116990(selectedpath),cleanup 4 via POP ECX,returns incidental helper EAX. No fallback after resource failure, no muzzleflash/sounds/particles precached here. Shared helper10116990 is resource-checking wrapper, not guaranteed model availability. Unlike CBookSimon10070000 this body does not add sprites/muzzleflash.spr. The actual model resources are unchanged.

## 0x10024dc0 — CBookSimonSledgehammer_SetYawSpeedFromCvar

[10024dc0,10024df4),52 bytes;thiscall, no stack arguments, plain RET. Calls engine CVarGetFloat[1022302c]('cof_monsterhumanyawspeed'@101aaf1c),cdeclcleanup 4. ST0→FSTP f32 local; CVTTSS2SI signed int32 truncation toward zero; MOVD to XMM; CVTDQ2PS signed int→float32; write fresh V.yaw_speed+b0. This loses fractional part; negative values are not clamped. CVTT ignores the rounding mode for integer conversion but final float conversion uses the SSE rounding mode; ordinary default nearest is assumed only for examples. Under maskedinvalid, NaN/infinity/out-of-range producesINT_MIN then float−2147483648; functiondoes notconfigureFPexceptionmask. No frags/activity gate unlike CBookSimon setter. Always calls the cvar query afresh; no caching.

## 0x10024e00 — CBookSimonSledgehammer_Spawn

[10024e00,10024f66),358 bytes. Thiscallnoargs,plain RET; aligns stack to 16 with EBX saved, preserves EBX/EBP/ESI. Ordered effects:

1. Current virtual30 Precache. Afterwards read fresh V.model+b8; choose S+nonzero handle ordefault101aaf68. SetModel[10222f50](captured V.edict20c,path),cdecl cleanup 8. No classname write/ALLOC_STRING ormodel result guard.
2. CVarGetFloat[1022302c]('cof_monsterhumanscale'@101aaf80). Round ST0 to a f32 local, CVTTSS2SI into signed int32 k. Build maxs=(f32(k),f32(k),72),mins=(f32(NEG32(k)),same,0). NEG occurs in 32-bit integer before float conversion. Calls 1011a030(current V,&mins,&maxs),cdecl; cleanup16 combines three bounds args plus the still-live cvar argument. This is collision half-width, not uniform model scaling. No clamp: e.g negative k produces inverted XY bounds; INT_MIN negates to itself, so both sides negative under masked invalid/overflow. +Z72 remains constant.
3. Fresh V.solid10c=3(SOLID_SLIDEBOX),fresh V.movetype108=4(MOVETYPE_STEP), M.bloodColor31c=f7h(247). Direct thiscall SetBodygroup1000eb40(M,0,4),then 1000eb40(M,1,0),each RET8. Native component helpers from server-animation-state contract; model contents/bodygroup validity external.
4. After bodygroups read fresh V.health164. UCOMISS against local zero; LAHF; TEST AH,44h; JP skips. Thus only ordered +0/−0 stores float50.0(42480000). Nonzero positive, negative, infinity and NaN preserve health. Important default 50, not 100 from ordinary Book Simon. An unmasked FP exception for NaN is not modeled. After the store reread V, otherwise retain the previous V.
5. Set retained V.view_ofs178=(0,0,28). First two via MOVQ; third scalar. M.fieldOfView208=float0.5; M.monsterState224=0; M.capabilities304=340h. SDK mask340=USE40|AUTO_DOORS100|OPEN_DOORS200; no HEAR80 added here. State/fields may change during the next callback.
6. Current virtual13c MonsterInit100c0200(M), then regardless of the normally returned value, directly SetBodygroup1000eb40(M,2,1). This order means bodygroup2 is applied AFTER base initialization. No local early return based on the MonsterInit outcome. The last helper result is not a meaningful Spawn boolean.

No localnosimon/globalmode writes, bossHUD/music, weapon selection, ownSaveblock, ownerreset orwhole-object zeroing. The generic MonsterInit is already reviewed analysis/server-monster-initialization/contract.md; initialization/rendering/scheduling side effects follow that contract rather than being assumed identical to the initial stores above. Spawndoes notcall this class Yaw setter directly; inherited initialization can invoke virtual methods. No claims this report alone fully restores actor AI, melee or damage.

## Byte counts and range SHA256

10024680..100246dc 92 af3ed5ef7b2d2c20baa516eddafea369002e7751d739a8fd011fa3f35bea3fc4
10025230..10025235 5 23c37eba625e20036847a0621698e382dbc577d4b3fc3cdd5f1bd50935f9ed64
10024e00..10024f66 358 1f803e4b3e01b91ebeea69503c917f80d557bd732be4de8c8198b653dd00d722
10024c70..10024c9f 47 157091c46da4bc9c2d13cca907a1ad868720fefc37f3bdbcd5eb6e80a12f5775
10024dc0..10024df4 52 84fc91ff68000b366aad6e02ab30a1b1b68bb4406ec4a4df7c2161b67dd74fd8
100246e0..100246e5 5 3df6af1ec778d46a61b8d7160523ba89fe1af814222acb1175be5a7b1748e06b
100246f0..100246f5 5 3df6af1ec778d46a61b8d7160523ba89fe1af814222acb1175be5a7b1748e06b
10024700..10024711 17 7f1ee53a29326f2046c30aecdf9354d3c1eb1c1c3c20e9ba0bc2ac6a5404e9f1

No fixture interpreter execution claimed here; exact native byte verification and manual branch/ABI audit. Parent capture and other agents provide independent checks.
