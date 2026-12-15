# Server tail entrypoints — exact local native contracts

This packet reviews 28 separately addressable saved entry bodies, totaling 140 bytes and 28 instructions. All consist exclusively of `E9 rel32`, an unconditional near jump to a previously reviewed target. It adds **zero newly reviewed full target bodies**. The target review snapshots retain their historical qualifications and are reference links, not new certification of the target implementations.

## Evidence and selection

Original server `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` is read as data only. The existing immutable `analysis/server-stranger-player-effect/capture.py` PE helper verifies its hash before mapping bytes. `capture.py --initialize` selected pending five-byte saved C ranges whose exact native opcode is E9 and whose computed target already has a REVIEW. That one-time selection catalog hash and count (4458 reviews) are retained in `scope.json`; subsequent `capture.py --verify` uses the frozen scope and `target_reviews.txt`, not a mutable catalog. Selection is bounded to the 8000 saved partial-pass server C files; it is not an exhaustive inventory of all DLL thunks.

`native.json` retains each source hash, complete five native bytes, range hash, objdump text and instruction, signed displacement, computed target, target C hash and frozen target REVIEW hash. Entry exports are read from the actual original PE name/ordinal/address tables (846 function slots, 846 named entries), not accepted from decompiler labels. There are 26 named exported entrypoints and two entries absent from the direct export table. None of these 26 is a PE forwarded export.

## Shared exact instruction contract

For each row, `target = (entry + 5 + sign_extend(rel32)) mod 2^32`. The single unconditional near jump changes the instruction pointer. It does not modify the general registers, ESP, ECX, arithmetic flags, argument stack or caller return address; it pushes no return address. No own CALL, RET, memory write, validation or local allocation exists. These statements describe the transfer itself, not eventual execution of the target.

The target receives exactly the original incoming register/stack state. Its ABI, return value, stack cleanup, side effects, callbacks, faults and possible nonreturn remain authoritative. Do not assign one cdecl/thiscall/void prototype to all entries, add a wrapper return frame, suppress the target, or normalize an EAX result based on the saved decompiler declaration. The two nonexport entries receive behavioral names only; owner, incoming callers and all private symbol identities are not inferred merely from a jump destination.

The saved Ghidra C may show the whole entity factory or another delegated operation expanded through the tail. Those statements belong to the target, not this five-byte local body. The frozen target reviews are contextual links and can be partial; this packet neither expands them nor upgrades their confidence.

## Exact entry → target mapping

| Entry | Target | PE export name | Existing analytical target name |
|---|---|---|---|
| `0x10020000` | `0x1001f1a0` | cof_keypadnew | `CKeypadNew_GetOrCreatePrivateObject` |
| `0x10020fd0` | `0x10020600` | camera | `CAnimatedCamera_GetOrCreatePrivateObject` |
| `0x10020fe0` | `0x10020660` | camera_model | `CAnimatedCameraModel_GetOrCreatePrivateObject` |
| `0x100235e0` | `0x100184a0` | boat | `CBoat_GetOrCreatePrivateData` |
| `0x100393d0` | `0x10038d60` | dualwield | `CDualWeaponRight_GetOrCreatePrivate` |
| `0x10047e90` | `0x10045580` | weapon_beretta | `CGlock_PrivateDataFactory` |
| `0x10047ea0` | `0x10045580` | weapon_glock | `CGlock_PrivateDataFactory` |
| `0x1004e340` | `0x1004db90` | item_key | `CKeyitemModel_Factory` |
| `0x1008f580` | `0x1008ce10` | func_door | `CBaseDoor_InstanceOrAllocate` |
| `0x1008f590` | `0x1008ced0` | func_door_rotating | `CRotDoor_InstanceOrAllocate` |
| `0x1008f5a0` | `0x1008ce10` | func_water | `CBaseDoor_InstanceOrAllocate` |
| `0x1008f5b0` | `0x1008ce70` | momentary_door | `CMomentaryDoor_InstanceOrAllocate` |
| `0x100aa2f0` | `0x100908e0` | cof_gamemenu | `CCofGameMenu_Factory` |
| `0x100aa790` | `0x10092020` | env_particle | `CParticle_ResolveOrAllocatePrivateData` |
| `0x100aa7e0` | `0x10091ba0` | env_shooter | `CEnvShooter_Factory` |
| `0x100aa850` | `0x10091d20` | gibshooter | `CGibShooter_Factory` |
| `0x100b2390` | `0x100b0f50` | grenade | `CGrenade_GetOrAllocatePrivateObject` |
| `0x100b9980` | `0x101028e0` | not exported | `CBaseEntity_SUB_Remove` |
| `0x100baf30` | `0x100bafb0` | not exported | `CRulePointEntity_Spawn` |
| `0x100fa160` | `0x100125e0` | player | `GetClassPtr_CBasePlayer_ReuseOrAllocate281c` |
| `0x100fc0a0` | `0x100fa1a0` | aiscripted_sequence | `CCineMonster_ResolveOrAllocatePrivateData` |
| `0x100fc0c0` | `0x100fa1a0` | scripted_action | `CCineMonster_ResolveOrAllocatePrivateData` |
| `0x100fc0e0` | `0x100fa1a0` | scripted_sequence | `CCineMonster_ResolveOrAllocatePrivateData` |
| `0x10102f80` | `0x10047fd0` | info_landmark | `CPointEntity_Factory` |
| `0x10102f90` | `0x10101a90` | info_movewith | `InfoMoveWith_FactoryBody` |
| `0x10115cc0` | `0x10107890` | fireanddie | `CFireAndDie_GetClassPtr_factory` |
| `0x10115d20` | `0x10047fd0` | info_teleport_destination | `CPointEntity_Factory` |
| `0x10115e20` | `0x10107770` | trigger_changelevel | `CChangeLevel_Factory_ReuseOrAllocate1C8` |

## Aliases and remaining limits

`weapon_beretta` and `weapon_glock` share the same target. `func_door` and `func_water` share the same target. `aiscripted_sequence`, `scripted_action` and `scripted_sequence` share one target. `info_landmark` and `info_teleport_destination` share one target. Their distinct export addresses are preserved rather than collapsed into duplicate credit for a factory implementation.

The local byte contract is complete for the declared five-byte saved ranges. It does not prove full target coverage, dynamic reachability, all indirect callers, original source type declarations, gameplay parity, or a runnable reconstructed game. No DLL was loaded/executed; there are no interpreted instruction test cases or runtime observations in this packet. No game resources, game source or deployment files are changed.

Read-only replay: `python -B -X utf8 analysis/server-tail-entrypoints/capture.py --verify`.
