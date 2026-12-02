# Player frame/control utilities and CDeadHEV — PASS175

Original server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static reverse only: ten complete primary C/native bodies, two complete supporting bodies, four bounded caller windows with their C files as context. The large callers are not declared fully analysed. Original binaries were not executed or changed. Scripts retain reproducible PE bytes, descriptors, RTTI, import/export records and branch tables. No independent analyst peer or runtime parity claim.

Offsets hexadecimal. P=player; E=entity private; V=[E+4] entvars; G=[10223188]. Native PLAYER descriptors name P+229c m_iWeaponFlash and +252c m_pActiveItem; MONSTER +308 m_flNextAttack and +31c m_bloodColor. ENTVARS names identify origin+8,yaw_speed+b0,body+114,effects+118,sequence+12c,health+164. Proposed function names are navigation, not recovered author symbols unless stated.

## Connections and open work

Player vptr101a4da8 +10c points to Illumination100e2a30. CDeadHEV vptr101dbd68 +34 points to KeyValue100e52a0, +2c Spawn100f4a90, +140 Monster_InitializeCorpsePhysics100c0370. Its inherited Save/Restore are100c1ec0/100c19a0. RTTI independently binds the classes; both descend through CBaseMonster/CBaseToggle/CBaseAnimating/CBaseDelay/CBaseEntity. The dead object's own pose field368 is not part of the 207 PLAYER descriptors and is not assumed to be a player field.

PreThink caller100ef2d0 at100f0215 calls ItemPreFrame100e5000 after MakeVectors; frame gate complements the already analysed ItemPostFrame100e4f80, which also handles camera/tank/impulses. The pre-frame helper does not repeat those gates. Four caller windows establish only their local ABI and uses, not entire PreThink, ClientCommand, spawn-selection or dualweapon algorithms.

The direct camera-field search in the previous investigation found literal writes/reads in1005ca00/100e4f80 only. This does not resolve generic allocation, serialization, pointer arithmetic or cleanup. Camera lifetime and client fuser consumption remain open. No scope or counter is closed merely because a search returned no more direct matches.

## 0x100e2a30 — CBasePlayer_Illumination_UpperClampWeaponFlash

Thiscall P, plain RET, full EAX integer: engine GetEntityIllum(P.pev.containingedict), ADD P.m_iWeaponFlash+229c with32-bit wrapping, then signed CMOVG clamps values strictly above255 to255. Player vtable+10c binds this override.

There is no lower clamp, saturation before addition, float conversion, ownerNULL guard or brightness write. Negative results survive; signed overflow of ADD wraps at the machine level before signed comparison. This is the entity illumination query plus weapon-flash contribution, not a flashlight projection or RTX shader. Callback10222f84 is pfnGetEntityIllum in the native engine table; field name is native save metadata.

## 0x100e3010 — CBasePlayer_InventoryCheckCommand_NoOp

One-argument no-op: complete native body C2 04 00, RET4. Does not read the argument or this, does not update inventory, and does not establish an EAX/AL boolean result. Ghidra void(void) omits its stack cleanup.

Bounded ClientCommand window1001b7dd..1001b811 compares command against exact `inventorycheck`, obtains Cmd_Argv(1), calls atoi1016b55e, leaves that integer on the stack, resolves player via factory100125e0(entvars), then calls this no-op with ECX=result. The numeric argument is ignored. Command-side conversion/factory effects still happen; the no-op does not make the entire command side-effect-free. Full ClientCommand10018d60 is outside this packet.

## 0x100e4bf0 — CBasePlayer_IsDualWeaponPriorityId_1_2_10_13

One stack DWORD, RET4; input ECX is unused. Returns boolean in AL only: true for exact IDs1,2,10,13, false otherwise. Native DEC input; unsigned compare with12 accepts original1..13, then13 selector bytes at100e4c20 index a two-target DWORD table100e4c18. This is a real jump table, unlike the virtual tail dispatches in other entries.

Selector bytes are0,0,1,1,1,1,1,1,1,0,1,1,0; target0=100e4c0a sets AL1, target1=100e4c10 clearsAL. Other bits of EAX are not a full integer boolean contract. Input0 and negative values fail the unsigned range after DEC; arithmetic wraps for INT_MIN and still rejects it. No inventory lookup, weapon mutation or class validation in this helper.

Bounded caller100e08b0..100e08f7 passes weapon IDs during pair ordering and tests only AL, shortly before literal `weapon_dualweapon`. Additional saved callers include100dcb10 and100de990; their complete semantics are not newly claimed. The proposed priority-group name describes this consumer; exact numeric set is established even without assigning weapon names to all IDs.

## 0x100e4e50 — CBasePlayer_SteamGroupLowIdPredicate_DynamicCount

One stack low-ID DWORD, RET4, ignores incoming this, boolean result only in AL. Calls imported steam_api.dll!SteamFriends at IAT101a11ac; first returned pointerNULL exits false. Subsequent fresh interface pointers are notNULL-checked. Calls virtual2c, requires signed count>0, initializes index0, then fresh SteamFriends/virtual2c and requires signed count>0 again.

For each index: fresh interface, virtual30(hidden out8bytes,index) fills local low/high DWORD. Requires `(high & 00f00000h)==00700000h` and low==argument. Success writes AL1; EAX upper bytes remain007000h from the masked high DWORD, so decompiler integer00700001h is incidental, not the boolean API. On failure paths XOR AL,AL preserves upper bits of the last pointer/count; don't reconstruct a full EAX==0 predicate.

After every nonmatch increments index, calls fresh interface virtual2c again, and continues while signed index<new count. This uses a dynamic count, unlike the fixed-first-count scans previously analysed in player-role-mp5/server-multiplayer-flow. Interface count may change during traversal; no local snapshot, negative-count normalization, loop bound, output initialization or laterNULL guard is added. Only selected high bits are compared, not the full64-bit ID. Exact Steam interface version and live membership are external dependencies; virtual callbacks are proven, SDK names for them are not required here.

Full supporting consumer100dc080 gates weapon ID27: tests AL for supplied lowIDs46ae0a, thenbaa96, then rules helper100af7e0, returning false only if all three arefalse; other IDs pass. Thus this generic low-ID predicate participates in original MP5 availability. No account data was queried, no service call executed, no access rule changed.

## 0x100e4ef0 — SpawnPoint_IsStateTwoAndNoOtherPlayerWithin128

Cdecl(player,spot), plain RET/fullEAX0 or1. Calls spot.virtual58(player) and requires full return exactly2. Then iterates101186b0(previous,spot.pev.origin,128.0f). Any returned entity with virtualD0()!=0 and private pointer different from supplied player rejects the spot; reachingNULL returns1. The spot origin is reread for each iteration.

No player/spotNULL guards, IsAlive test, observer filter, line-of-sight test, team rule or origin!=zero check inside this helper. The nearby player may be dead; self is ignored by private-pointer equality. Virtual58 is the state-with-context interface used by master checks, not a generic nonzero IsTriggered assumption. Bounded spawn-selector window100df4c4..100df4ea passes a candidate from exact `info_player_deathmatch` lookup and tests fullEAX; additional spawn selection and subsequent zero-origin checks remain in its caller100df180.

Full support101186b0 converts previous private→edict (orNULL), calls engine FindEntityInSphere(start,origin,radius), checks returned edict and EntOffsetOfPEntity!=0, and returns edict.private+7c directly. A returned edict with NULL private stops this caller's traversal; helper does not skip it to seek later entities. Consequently success means no other player was found through this iterator, not a proof of all-space occupancy. Sphere boundary/spatial implementation remains engine-owned.

## 0x100e5000 — CBasePlayer_ItemPreFrame_AttackDeadlineGate

Thiscall P, no stack args. COMISS(P.m_flNextAttack+308,current time), JA returns only for ordered deadline>time. Equality, less and unordered pass with masked FP exceptions. Then reads activeItem+252c;NULL returns. Otherwise switches ECX to item and tail-jumps item.virtual154 (ItemPreFrame interface).

Ghidra's condition <= misses unordered behavior and its jumptable warning is a virtual dispatch, not unresolved switch cases. No owner assignment, camera Think, tank/specTank, ImpulseCommands or alive check here; those must not be copied from ItemPostFrame100e4f80. External caller may already apply gates. Native caller100f0215 in PreThink100ef2d0 establishes ECX=P; concrete item callback remains dynamic. No timing field is changed by this body.

## 0x100e52a0 — CDeadHEV_KeyValue_Pose

Thiscall E, stack KeyValueData*, RET4. Exact case-sensitive NUL key `pose` at101dbfac: converts valueK+8 with atoi wrapper1016b55e, writes fullDWORD E+368, sets K.handled+c=1 and returns. Unknown key forwards the sameE/K to inherited monster handler100bf970 without independently clearing handled.

CDeadHEV RTTI/vtable+34 proves ownership; adjacency to player code does not make this a player handler. NoNULL guard, range clamp0..3, parse-success flag or immediate animation update. Negative/out-of-range values are stored unchanged. Inherited handler handles TriggerTarget/TriggerCondition/m_iClass/m_iPlayerReact/m_iStartAlert and further forwards; detailed contract is server-monster-hearing. Local pose368 is later consumed by Spawn's unchecked pointer-table index.

## 0x100d9f60 — CDeadHEV_Factory_Alloc36C

Cdecl(entvars*V), plainRET, EAX private pointer. VNULL→CreateEntity→if successful edict+80. Reads V.containingedict+20c; existing nonNULL edict.private+7c returns unchanged with no type check. Otherwise PvAllocEntPrivateData(edict,36Ch), writes vptr101dbd68 and private+4=V.

Failure paths preserved: failed CreateEntity leavesNULL before reading+20c; failed allocation XORsEAX then writesV to[EAX+4]. Existing-private return does not write address4; Ghidra merges paths misleadingly. No explicit zero-fill/constructor chain, pose initialization, Spawn, model load or corpse scheduler in the factory. RTTI: CDeadHEV→CBaseMonster→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity. Export100fa150 tail-jumps here.

## 0x100f4a90 — CDeadHEV_Spawn_UncheckedPoseAndCorpseInit

Thiscall E: model wrapper10116990("models/player.mdl"), then engine SetModel(V.edict,same string). Fresh V stores effects=0,yaw_speed=8.0,sequence=0,body=1; loads E.pose+368, writes E.m_bloodColor+31c=247, indexes DWORD pointer table10218cd8+4*pose without bounds check, and calls LookupSequence1000e9b0 with selected name.

Four retained table entries0..3 point to `deadback`, `deadsitting`, `deadstomach`, `deadtable`. These are four verified strings, not a runtime bounds check. Negative/out-of-range pose reads outside that four-entry table before any sequence error check. Sequence result is stored directly; only exact−1 triggers AlertMessage(1,"Dead hevsuit with bad pose\n") and sequence=0. Other negative values are not locally rejected; LookupSequence normal absent-name result is−1, NULL model returns0 as previously proven.

Finally sets V.health=8.0, restores ESI and tail-jumps virtual140; concrete CDeadHEV table points to Monster_InitializeCorpsePhysics100c0370, already analysed in server-monster-initialization. That inherited code supplies collision/dead physics and scheduler; this Spawn is not the whole corpse lifecycle. Local yaw_speed/health constants are float32 41000000h. There is no own ResetSequenceInfo before the tail call and no sequence duration lookup; downstream initialization can overwrite fields. Model data availability and actual rendered pose were not tested.

## 0x100fa150 — monster_hevsuit_dead_ExportTailFactory

PE export monster_hevsuit_dead ordinal691; complete native body E9 0B FE FD FF is a5-byte tail jump100d9f60. Preserves factory's cdecl argument/return; no additional allocation or Spawn occurs here.

Ghidra expands the factory's body into this C file, so copying both bodies as separate allocation stages would be wrong. Native export name/ordinal/RVA and displacement are retained. The export/class remains in the shipped CoF binary; this proves availability in the module, not that any particular map instantiates it.
