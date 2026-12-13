# PASS283 — CShotgun identity, ItemInfo and native ABI

Root read all twenty canonical C bodies and all native instructions, 6669 bytes /1597 instructions. This identity subset contains four bodies,216 bytes /60 instructions. The original DLL was only read. Offsets and addresses below are hexadecimal, ordinary counts decimal. W is weapon private data, V=[W+4], G=[10223188], S=[G+98].

## Native class and dispatch

Factory stores vptr101b8e9c. COL101fbaac,type1021d998,CHD101fbac0 identify CShotgun→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity; all six base records have mdisp0,pdisp-1. All118 slots and actual parent101a7804 are captured and compared. The next bytes at101b9074 are weapon_shotgun, not another virtual pointer. Nineteen overrides:2c Spawn6e720,30 Precache6de40,38 Save1011f440,3c Restore1011ebe0,12c AimEnter6d0f0,130 AimExit6ce20,13c ItemInfo6ccc0,144 Deploy6cb70,14c Holster6cd40,158 Frame6d3e0,178 SuicideStart6e870,17c SuicideStop6e9f0,180 InventoryIndex6ecf0,1a4 Primary6df20,1a8 Melee6e620,1ac AimToggle6eb70,1c0 Reload6e3e0,1c4 Idle6ec30,1d4 Fidget6cc00. Short target addresses have prefix100.

Four original exports: LolShell ordinal170→1006dc90, ShellInsert267→1006e6f0, SuicideShot311→1006eae0, weapon_shotgun834→1006ed10. Save/Restore and Primary/Reload were previously REVIEW; they remain support, never four additional new reviews. Historical Primary/Reload summaries do not by themselves prove full runtime parity.

Four own persistence descriptors at1021b6c0: m_flNextReload+1fc TIME15; m_fInSpecialReload+1c8 INTEGER10; the exact duplicate m_flNextReload+1fc TIME15; m_flPumpTime+1c4 TIME15. All count1/flags0. The duplicate is original data and is not removed. Inherited ITEM table1021b188 records9/10/11 independently pin m_iSuicideState+140, m_iSuicideButtonsNeeded+144, m_iSuicideButtonsPressed+148, all INTEGER10/count1. Do not mix weapon offsets with entvars or player offsets.

## 0x1006ca00 — CShotgun_ResolveOrCreatePrivateData

Resolves existing private data or allocates204h bytes and binds the actual CShotgun vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [1006ca00,1006ca5c), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls CreateEntity via10222f9c; nonNULL result supplies pev=edict+80h. Resolved pev replaces caller argument, then pev+20c is dereferenced. A NULL CreateEntity result is not safely returned: original dereferences address20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite or pev assignment, leaving caller argument=resolved pev.

Otherwise PvAllocEntPrivateData via10223044(edict,204h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b8e9c and object+4=pev; no base constructor, Spawn, clip or deadlines initialization occurs. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected. Symbolic fixtures preserve those faults/low-address writes without executing the DLL.

## 0x1006ccc0 — CShotgun_GetItemInfo_AndSetWeaponId

Fills the native ItemInfo output and sets this weapon's id to4; returns DWORD1 with RET4.

Complete113-byte thiscall body [1006ccc0,1006cd31), ECX=W and one stack pointer. It reads V.classname+S before any output writes, including when output aliases W. Exact store order: output18=name pointer;08=101b91e0 ammo literal;0c=50;10=NULL;14=-1;1c=5;00=5;04=0;24=0; W168=4;output20=4;output28=20. These are eleven ItemInfo DWORDs plus one weapon field write. Existing item metadata/layout gives name/primary ammo/maxammo/secondary ammo/maxsecondary/maxclip/slot/position/flags/id/weight respectively. No secondary-ammo lookup or capacity validation occurs here.

The ammo literal is non-ASCII: NUL-terminated bytes e4f0eee1eee2e8eae0. CP1251 interpretation would be «дробовика», but the code stores the exact pointer and does not declare or convert an encoding. Do not substitute a generic SDK buckshot string. All12 writes, their order, return channel and stack cleanup are checked. Aliasing output=W+140 makes the final weight20 overwrite W168; output=W+160 makes W168=4 overwrite the earlier ammo-pointer output08. There is no alias guard or final id repair. EBP/ECX/EBX/ESI/EDI preserved; EDX contains the resolved name pointer. NULL/invalid output behavior is not sanitized or exhaustively modeled.

## 0x1006ecf0 — CShotgun_InventoryChainIndex3

Returns the native integer inventory-chain index3 through actual virtual slot180h.

Complete6-byte body [1006ecf0,1006ecf6): MOV EAX,3; RET. No receiver access, arguments, calls or memory side effects; arithmetic flags unchanged. It is not a suicide animation index or boolean capability. Previously reviewed consumer100e2410 has the independently reread/raw-pinned28-byte prefix [100e2410,100e242c): CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This establishes use as a complete inventory index, distinct from ItemInfo slot5, position0 and weapon id4. This packet does not re-review the rest of that consumer or claim exhaustive callers.

## 0x1006ed10 — Export_weapon_shotgun_Factory

Original PE export weapon_shotgun ordinal834 forwards directly to the CShotgun private-data factory.

Complete5-byte JMP1006ca00, no wrapper CALL or extra frame. Original export name, ordinal and address arrays plus relative displacement are independently pinned. Inherits factory's caller argument mutation, existing-private branch,204h allocation and unsafe NULL paths. It does not call Spawn or directly choose an alternate model.

## Fixtures and limits

fixtures_identity.py interprets original decoded instructions with only CreateEntity/PvAllocEntPrivateData explicitly mocked.112 cases /2140 steps /60 of60 instructions;16 NULL-pev fault cases. ItemInfo verifies12 ordered writes and full byte memory, including aliases and wrapped classname pointer arithmetic. Getter tests stack cleanup and flag preservation with ignored receiver/input EAX. This is bounded static interpretation, not running the original DLL or proving compiling source/full game/engine allocator equivalence.
