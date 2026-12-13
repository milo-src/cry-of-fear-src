# PASS282 — CSwitchblade identity and ABI

Root independently read all nineteen canonical C and complete native bodies: 4585 bytes /1189 instructions. Identity subset below: six bodies,118 bytes /42 instructions. Original DLL only read; never executed. The source reconstruction percentage remains unassessed.

## Native class and dispatch

Factory stores vptr101bb808. COL101fc0c4,type1021db8c,CHD101fc0d8 bind CSwitchblade→CBasePlayerWeapon→CBasePlayerItem→CBaseAnimating→CBaseDelay→CBaseEntity; all mdisp0,pdisp-1. All118 slots and actual parent101a7804 are captured. Table ends101bb9e0 at literal weapon_switchblade, not an additional virtual pointer. Sixteen overrides include previously reviewed Save1011f4a0/Restore1011ec20; these are not new reviews. Other changed slots:2c Spawn7a360,30 Precache79ea0,13c ItemInfo798b0,144 Deploy792e0,14c Holster79920,158 Frame79990,1a4 Primary79f50,1a8 Secondary7a2d0,1b4 Rage7a110,1b8 RageNeed7a2b0,1bc floatGetter79910,1c4 Idle7a440,1cc ReturnOne7a350,1d4 Fidget79560. Inherited19c is1011f640 WeaponBody; this is body, not skin.

Native descriptors1021b700/710 identify b_KnifeStance204(type12) and m_iBloodAmount1f8(type10); gameplay uses byte204 while persistence uses its own type width. Player1f08 remains an offset-based counter: already reviewed player melee-hit callbacks produce it, Deploy/Frame consume it, Holster decrements it. No invented named player field. The exported BloodFingerprint method below does nothing.

## 0x10079270 — CSwitchblade_ResolveOrCreatePrivateData

Resolves existing knife private data or allocates208h bytes and binds the actual CSwitchblade vtable and entvars pointer; returns the private pointer.

Complete92-byte cdecl body [10079270,100792cc), one caller-owned argument slot, plain RET. Incoming pev copied to ESI and back to the argument slot. NULL input calls engine CreateEntity via10222f9c; nonNULL result resolves pev=edict+80h. Then stores resolved pev back in caller argument and dereferences pev+20c. NULL CreateEntity is NOT safely returned: original dereferences NULL+20c. NonNULL edict with existing privateData+7c returns it without allocation, vptr rewrite, or pev assignment, leaving caller argument=resolved pev.

Otherwise call PvAllocEntPrivateData via10223044(edict,208h), caller cleans8. Returned pointer replaces caller's argument slot. Nonzero result receives vptr101bb808 and object+4=pev; no base constructor, stance, blood, clip, deadlines or Spawn is executed here. Allocation failure zeroes EAX and still stores pev at address4, not a safe NULL return. EBP/ESI restored; EBX/EDI unaffected. Both export aliases below use exactly this ABI. Symbolic sparse-memory tests explicitly report fault paths and low-address writes; they do not justify executing those paths in the engine.

## 0x100792d0 — CSwitchblade_BloodFingerprint_NoOp

Exported method BloodFingerprint has no effects in this binary: its complete body is RET0.

Three bytes c2 00 00, PE export ?BloodFingerprint@CSwitchblade@@QAEXXZ ordinal21. No memory read/write, no engine call, no blood update or fingerprint rendering; ECX is not dereferenced and EAX is unchanged. Caller return address alone is consumed; zero immediate means no additional stack arguments are removed. Do not invent a return bool from residual EAX. This body is not one of the118 virtual slots.

## 0x10079910 — CSwitchblade_Virtual1BC_ReturnFloat075

Returns the native float0.75 in x87 ST0 through actual virtual slot1bch.

Seven bytes [10079910,10079917): FLD DWORD[101a9720], RET. Constant raw0000403f independently pinned as0.75. No receiver access, arguments, integer register writes, comparison or memory stores. EAX is not the return channel; an initially empty x87 stack gains one value. Exhausted x87 stack/exception mode and downstream gameplay meaning are outside the bounded fixture. Slot identity is proved; do not rename this to inventory width or another assumed feature.

## 0x1007a350 — CSwitchblade_Virtual1CC_ReturnOne

Returns DWORD1 through actual virtual slot1cch, without reading the knife instance.

Six bytes [1007a350,1007a356): MOV EAX,1; RET. No arguments, calls or memory side effects; ECX and arithmetic flags unchanged. Native table distinguishes it from inventory-related slot180h and float slot1bch. Caller semantics beyond this constant hook remain outside the body; integer1 must not be conflated with a float in ST0.

## 0x1007a4c0 — Export_weapon_knife_SwitchbladeFactoryAlias

PE export weapon_knife ordinal823 forwards directly to the same CSwitchblade factory as weapon_switchblade.

Five-byte JMP10079270 at1007a4c0, no wrapper CALL or extra stack frame. Incoming cdecl argument, existing-private branch, allocation size208h, caller argument mutation and unsafe NULL paths are those of the complete factory above. Alias does not choose a different class/model: Spawn subsequently writes weapon_switchblade classname.

## 0x1007a4d0 — Export_weapon_switchblade_SwitchbladeFactory

PE export weapon_switchblade ordinal836 forwards directly to CSwitchblade private-data creation/resolution.

Five-byte JMP10079270 at1007a4d0, independently verified from relative displacement and original export name/ordinal/address arrays. No separate constructor or call to Spawn. Tail-jump preserves caller's return address and exposes the same caller argument rewrite as factory. All three native exports and both factory aliases are pinned from original PE, not inferred from saved filenames.

## Fixtures and limits

fixtures_identity.py executes decoded instructions using the immutable earlier VM with two explicit engine mocks.132 cases /2062 steps /42 of42 instructions.24 NULL-pev fault cases included; allocation-zero address4 write recorded symbolically. Float tests assume initially empty x87 stack. Every other getter has no external calls. Full game, compiling source recovery, resource/animation parity, engine allocation and floating exception modes are not tested.
