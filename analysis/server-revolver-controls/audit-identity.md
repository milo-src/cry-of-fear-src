# PASS284 — CRevolver identity, ItemInfo and native ABI

This identity audit covers four fully read canonical C/native bodies,216 bytes /60 instructions. The complete pending packet has twenty bodies,6496 bytes /1548 instructions; the other sixteen are audited separately. The original DLL was only read. Offsets and addresses below are hexadecimal, ordinary counts decimal. W is weapon private data, V=[W+4], G=[10223188], S=[G+98].

## Native class and dispatch

Factory stores vptr101b703c. COL101fb6dc,type1021d870,CHD101fb6f0 identify CRevolver→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity; all six base records have mdisp0,pdisp-1. All118 slots and actual parent101a7804 are captured and compared. The next bytes at101b7214 are weapon_revolver, not another virtual pointer. Eighteen overrides:2c Spawn657a0,30 Precache64b90,38 Save1011f380,3c Restore1011eb60,12c AimEnter64070,130 AimExit63de0,13c ItemInfo63c90,144 Deploy63bc0,14c Holster63d10,158 Frame64320,178 SuicideStart65910,17c SuicideStop65a90,180 InventoryIndex65d80,1a4 Primary64c60,1a8 Melee656a0,1ac AimToggle65c10,1c0 Reload65270,1c4 Idle65ce0. Short target addresses have prefix100. Fidget1d4 is inherited1001e060, not an own override.

Five original exports: ReloadInsert ordinal242→10065430, ResetCylinder244→10065660, SetCylinder266→10065760, SuicideShot309→10065b80, weapon_revolver832→10065da0. Save/Restore and Primary/Reload were previously REVIEW; they remain support, never four additional new reviews. Historical Primary/Reload summaries do not by themselves prove full runtime parity.

Five own persistence descriptors at1021b590: m_bReloading+1fc BOOLEAN12, m_bWantToEndReload+1fd BOOLEAN12, m_bInsertBullet+1fe BOOLEAN12, m_flInsertTime+200 TIME15, m_iRotation+1f8 INTEGER10. All count1/flags0. Native serializer type12 uses four bytes, so serialized ranges overlap; this does not change the actual gameplay BYTE/WORD access widths. See immutable server-weapon-persistence packet for serializer evidence. Inherited ITEM table1021b188 records9/10/11 independently pin m_iSuicideState+140, m_iSuicideButtonsNeeded+144, m_iSuicideButtonsPressed+148, all INTEGER10/count1. Do not mix weapon offsets with entvars or player offsets.

## 0x10063a80 — CRevolver_ResolveOrCreatePrivateData

Resolves existing private data or allocates208h bytes and binds the actual CRevolver vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [10063a80,10063adc), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls CreateEntity via10222f9c; nonNULL result supplies pev=edict+80h. Resolved pev replaces caller argument, then pev+20c is dereferenced. A NULL CreateEntity result is not safely returned: original dereferences address20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite or pev assignment, leaving caller argument=resolved pev.

Otherwise PvAllocEntPrivateData via10223044(edict,208h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b703c and object+4=pev; no base constructor, Spawn, clip or deadlines initialization occurs. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected. Symbolic fixtures preserve those faults/low-address writes without executing the DLL.

## 0x10063c90 — CRevolver_GetItemInfo_AndSetWeaponId

Fills the native ItemInfo output and sets this weapon's id to21; returns DWORD1 with RET4.

Complete113-byte thiscall body [10063c90,10063d01), ECX=W and one stack pointer. It reads V.classname+S before any output writes, including when output aliases W. Exact store order: output18=name pointer;08=101b72d8 ammo literal;0c=50;10=NULL;14=-1;1c=5;00=4;04=0;24=0; W168=21;output20=21;output28=5. These are eleven ItemInfo DWORDs plus one weapon field write. Existing item metadata/layout gives name/primary ammo/maxammo/secondary ammo/maxsecondary/maxclip/slot/position/flags/id/weight respectively. No secondary-ammo lookup or capacity validation occurs here.

The ammo literal is non-ASCII: NUL-terminated bytes f0e5e2eeebfce2e5f0e0. CP1251 interpretation would be «револьвера», but the code stores the exact pointer and does not declare or convert an encoding. Do not substitute a generic SDK ammo string. All12 writes, their order, return channel and stack cleanup are checked. Aliasing output=W+140 makes the final weight5 overwrite W168; output=W+160 makes W168=21 overwrite the earlier ammo-pointer output08. There is no alias guard or final id repair. EBP/ECX/EBX/ESI/EDI preserved; EDX contains the resolved name pointer. NULL/invalid output behavior is not sanitized or exhaustively modeled.

## 0x10065d80 — CRevolver_InventoryChainIndex1

Returns the native integer inventory-chain index1 through actual virtual slot180h.

Complete6-byte body [10065d80,10065d86): MOV EAX,1; RET. No receiver access, arguments, calls or memory side effects; arithmetic flags unchanged. It is not a suicide animation index or boolean capability. Previously reviewed consumer100e2410 has the independently reread/raw-pinned28-byte prefix [100e2410,100e242c): CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This establishes use as a complete inventory index, distinct from ItemInfo slot4, position0 and weapon id21. This packet does not re-review the rest of that consumer or claim exhaustive callers.

## 0x10065da0 — Export_weapon_revolver_Factory

Original PE export weapon_revolver ordinal832 forwards directly to the CRevolver private-data factory.

Complete5-byte JMP10063a80, no wrapper CALL or extra frame. Original export name, ordinal and address arrays plus relative displacement are independently pinned. Inherits factory's caller argument mutation, existing-private branch,208h allocation and unsafe NULL paths. It does not call Spawn or directly choose an alternate model.

## Fixtures and limits

fixtures_identity.py interprets original decoded instructions with only CreateEntity/PvAllocEntPrivateData explicitly mocked.112 cases /2140 steps /60 of60 instructions;16 NULL-pev fault cases. ItemInfo verifies12 ordered writes and full byte memory, including aliases and wrapped classname pointer arithmetic. Getter tests stack cleanup and flag preservation with ignored receiver/input EAX. This is bounded static interpretation, not running the original DLL or proving compiling source/full game/engine allocator equivalence.
