# Player BYTE +1ea4: transition protection link

Static follow-up to `analysis/server-stranger-player-effect`. No new REVIEW,
no implementation, no target execution. Original field name remains unknown.

## Result

The gate that suppresses the Stranger player effect is also set during inter-door
transition sequences and blocks both Player TakeDamage and TraceAttack. A useful
**proposed behavioral name** is `transitionProtectionGate_1ea4`. It is not a
Stranger-specific immunity flag and not proven to be a universal invulnerability
flag. This result narrows the old packet's explicit unknown; the frozen packet
and historical reviews remain unchanged.

## Exact direct-displacement sites

All addresses below are original server `hl.dll` VAs. `gate_capture.json` pins
the binary SHA256, saved C SHA256, complete byte ranges and native instructions
for each containing body. Capturing a complete body does not assert a complete
new semantic review of that body.

| Access VA | Containing entry | Operation and proven local role |
|---|---|---|
|10048ceb|10048cb0|Set BYTE to 1 after successful `100125e0` lookup of the door's user; before optional sound/fade and sequence setup. Existing catalog name CInterDoor_StartSequence.|
|1004bbd2|1004bb90|Set BYTE to 1 after the same player-factory lookup; before `1004b7d0("door_open")` and coop sequence setup.|
|1004c29d|1004c100|Set BYTE to 1 for each nonnull result of `10119680(clientIndex)` in the changelevel preparation loop, before black ScreenFade(.5,2,255,5).|
|100483e4|10048070|Clear BYTE on successful CInterDoor::EndSequence destination path, after relocation/angle/flag updates and before ending sound/fade. Does not execute on every early return.|
|1004af78|1004ad10|Clear BYTE in CInterDoorCoop::EndSequence's successful destination path; not unconditional on invocation.|
|100a7b2c|100a7990|Clear BYTE in CCofTeleport player branch after successful target resolution and relocation. The separate named-entity branch does not perform this store.|
|100e5ab5|100e59f0|Clear BYTE in existing CBasePlayer_KilledEntry sequence. Not evidence of spawn/reset/save-load policy.|
|100e96ee|100e9230|Clear BYTE in existing CBasePlayer_MultiplayerKilledEntry sequence.|
|100e258e|100e2560|Nonzero BYTE takes early return from Stranger effect, without clearing activation, timer or shared heartbeat latch.|
|100ebd75|100ead70|Nonzero BYTE plus nonnull rules pointer, nonzero rules virtual+20 and nonzero player virtual+bc ensures bit0x80 of pev+118 is set, writing only when it was previously clear. Other PostThink paths remain outside this follow-up.|
|100f603b|100f6030|Nonzero BYTE jumps directly to zero-result TakeDamage exit100f64da.|
|100f6955|100f6950|Nonzero BYTE jumps to TraceAttack epilogue100f6a09, before hitgroup recording/scaling/accumulation.|

The three writes of1 and five writes of0 are **BYTE writes**, not DWORD resets.
Saved pseudocode may express the same location as `(intPointer+0x7a9)`; its byte
address is `base+4*0x7a9 = base+0x1ea4`. A raw textual search for `0x1ea4`
alone misses eight of these twelve saved C occurrences.

## Object provenance and limits

The two door start/end paths obtain the affected pointer through100125e0, the
factory linked to CBasePlayer in the previous packet. Its existing-private
branch does not RTTI-check the input. Thus this is a player-directed engine
path, not a proof that every arbitrary pointer passed to that factory has the
right class. The teleport player branch explicitly requires virtual+d0 success
and the same factory; the named entity branch remains distinct.

The coop changelevel loop is weaker as a type guarantee:10119680 checks
`0 < index <= globalvars.maxClients`, obtains engine edict10223068(index),
requires nonnull edict and its first DWORD zero, and returns private at+7c.
It does **not** call IsPlayer or a dynamic cast. Do not assign player-field
meaning to arbitrary other-class offsets merely because they equal1ea4.

The direct-displacement inventory uses linear `objdump -d` output and contains
exactly12 matching instructions, each cross-checked against mapped original PE
bytes and the corresponding saved function boundary. It is not an exhaustive
alias/dataflow search: bulk zeroing/copying, computed addresses, serialization,
indirect/runtime writes and unrecognized code are not excluded. In particular,
no spawn initialization or save/restore lifetime is inferred from absence of a
direct reset. Runtime ordering, visual transition behavior and full caller
semantics have not been tested. Existing catalog names supply navigation labels,
not recovered original member declarations.

## Reproduce

`python -B -X utf8 analysis/server-stranger-state-followup/gate_capture.py`

This reads the original DLL and14 saved C bodies, hashes them, byte-checks full
native ranges, and emits JSON to stdout. It imports the frozen read-only PE/
disassembly helper without modifying it. The saved JSON is compared with a
fresh capture by `gate_verify.py`; neither command loads or executes the DLL.
