# PASS285 — CRifle identity and native ABI

Original DLL read only; no target execution. Three new primary bodies total124 bytes/25 instructions. Factory10065db0 is previously REVIEW and contributes92 bytes/35 instructions of support, never new credit. The full primary packet is19 bodies/4769 bytes/1120 instructions. Hexadecimal addresses and offsets; ordinary counts decimal. W=weapon, V=[W+4], G=[10223188], S=[G+98].

## Native class and dispatch

Factory allocates210h bytes and stores vptr101b7470. COL101fb788, type1021d8a4 (`.?AVCRifle@@`), CHD101fb79c, base array101fb7ac prove CRifle→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity; all six descriptors mdisp0,pdisp-1. All118 slots are compared with actual parent101a7804. Seventeen differences:2c Spawn67e50,30 Precache67160,38 Save1011f3e0,3c Restore1011eba0,13c ItemInfo66260,144 Deploy65ef0,14c Holster662e0,158 Frame66540,178 ScriptedStart67fa0,17c ScriptedStop68120,180 InventoryIndex685a0,1a4 Primary67260,1a8 Secondary67d80,1ac Toggle682a0,1c0 Reload678b0,1c4 Idle68490,1d4 Fidget66190. Short targets have prefix100. Standard aim slots12c/130 are inherited, not own overrides. Table boundary101b7648 begins `weapons_new/rifle/rifle_fire.wav`, not another slot.

Seven original PE exports, independently pinned name/address/ordinal cells: DoReload90→10065fe0, InsertBullet151→100664b0, PostZoom226→10066f60, RifleEjectBrass252→10067b90, SuicideShot310→10068210, Zoom371→10068520, weapon_rifle833→100685c0. Six decorated callback names explicitly identify CRifle. Interleaved CRifleAmmo entries10065e10,65e70,67240,67f70,685b0 are excluded.

Own persistence table1021b680 has four count1/flags0 descriptors: Raised106 BOOLEAN12, WaitingToReload208 BOOLEAN12, WantToEjectShell200 INTEGER10, NextShellEjectTime204 TIME15. Inherited ITEM table1021b188 also names Raised106 (record20), plus scripted State140, ButtonsNeeded144, ButtonsPressed148 (records9/10/11,INTEGER10). Serializer BOOLEAN12 copies four bytes, whereas gameplay uses BYTE accesses: keep these widths separate. The immutable weapon-persistence contract proves the serializer; this packet pins metadata only.

Six previously REVIEW bodies stay support-only: Factory10065db0, Frame10066540, Primary10067260, Reload100678b0, Restore1011eba0, Save1011f3e0. **OPEN: Frame's existing REVIEW covers a hold-breath/HP/stamina subset, not its complete2577-byte body.** Its complete reload/eject/zoom scheduling logic still needs full native audit. Earlier Primary/Reload summaries likewise do not prove whole-body or runtime parity. This packet does not silently promote them to complete.

## 0x10066260 — CRifle_GetItemInfo_AndSetWeaponId

Fills ItemInfo and sets the native weapon id11. Complete113-byte thiscall body [10066260,100662d1), ECX=W, one output pointer, DWORD EAX1 and RET4.

Before any output write, loads V.classname and adds S with 32-bit wrap. Exact ordered DWORD stores: out18=name;08=101b77fc (`rifle\0`);0c=50;10=NULL;14=-1;1c=5;00=4;04=0;24=0;W168=11;out20=11;out28=5. Eleven output fields are name, primary ammo, max ammo, secondary ammo, max secondary, max clip, slot, position, flags, id, weight. There is no ammo lookup or capacity validation. Native store100662b0 writes0xb to W168 between output flags and output id.

The code has no alias guard: out=W140 makes the final weight5 overwrite W168; out=W160 makes the id11 weapon write overwrite output ammo pointer08. Because all input dereferences precede stores, out=W does not cause a later pev reload. EBP/ECX/EBX/ESI/EDI preserved; EDX resolved name pointer. Fixtures compare full byte memory and all12 store events, including wrapped names and aliases. Invalid-pointer behavior is not sanitized or exhaustively enumerated.

## 0x100685a0 — CRifle_InventoryChainIndex1

Complete6-byte body [100685a0,100685a6): MOV EAX,1; RET. No receiver read, calls or memory writes; flags preserved. Actual slot180 selects an inventory chain, not animation or weapon id. Independently pinned consumer [100e2410,100e242c) includes CALL[weapon.vptr+180] immediately followed by MOV ESI,[player+EAX*4+2514]. This distinguishes index1 from ItemInfo slot4, position0 and weapon id11. The rest of the consumer remains prior support, not another new review.

## 0x100685c0 — Export_weapon_rifle_Factory

Original PE ordinal833 is exactly5 bytes: JMP10065db0, no wrapper CALL or frame. Factory support [10065db0,10065e0c) is fully read again. It copies incoming pev into ESI/caller argument. NULL input calls CreateEntity via10222f9c; nonNULL edict gives pev=edict+80h. Then dereferences pev+20c. A NULL CreateEntity result therefore faults; it does not safely returnNULL.

NonNULL edict with privateData+7c returns it without allocation or object writes, leaving caller argument=resolved pev. Otherwise PvAllocEntPrivateData via10223044(edict,210h), caller cleans8. Returned pointer replaces caller argument. Nonzero result receives vptr101b7470 and object+4=pev; no base constructor, Spawn or weapon-state initialization. Failed allocation zeroes EAX and still stores pev at address4. EBP/ESI restored, EBX/EDI unaffected, plain RET leaves caller argument. The export inherits this ABI. Symbolic fixtures retain low-address writes and sparse-memory faults without running the DLL.

## Fixtures and limits

fixtures_identity.py:112 cases/2140 interpreted steps/60 of60 instructions across three primary and one support body;16 NULL-pev fault cases. Only engine CreateEntity/PvAllocEntPrivateData are mocked. Complete original decoded instructions, stack canaries, ordered byte memory and flags are checked. This is bounded static interpretation, not allocator/engine/runtime equivalence or compiling restored source. No game resources, graphics or executable implementation are changed.
