# PASS265 — CTriggerSetPatrol persistence

Read both full canonical C files and complete original native bodies from `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static audit, no DLL execution or game/resource changes. Ends below are exclusive.

| Entry | Range | Bytes | Native SHA256 |
|---|---|---:|---|
| Restore | 1010f930..1010f961 | 49 | 945638e62ab347789330e18d6fa3011f22b0ddbe9c66e47880eaeea2c1cab935 |
| Save | 10110210..1011026f | 95 | da6ac206406953ef65b57833ac01f2ffe9bdb4de00f16ff8e83038ad7b69b100 |

Canonical sources: `decompiled/server/partial-pass/functions/0x1010f930.c` and `0x10110210.c`. Their void pseudo-signatures do not suppress the native EAX return propagation. The fixture independently maps original PE sections and matches every instruction byte in both ranges (144 bytes).

## Own table

**1021a270**, one 16-byte descriptor: `0100000028fe1d10ec00000001000000`. Layout decodes to type1 FIELD_STRING, name pointer **101dfe28 = m_iszPath**, object offset **ec**, count1, flags0. Block pointer **101e3654 = CTriggerSetPatrol**. All literals were read directly from the original PE. This is a string_t path identifier, not a serialized pointer to the chosen patrol entity or a full route graph.

## Restore1010f930

Thiscall ECX=M, one reader context on stack, RET4. Saves original M in ESI; calls CBaseDelay Restore10102850 with original reader. Parent EAX0 returns0 immediately; any nonzero EAX proceeds. After parent, reloads reader from `[EBP+8]` into ECX, then calls ReadFields10117010 with `(block101e3654, original_M, table1021a270, 1)`, callee cleanup16. Full helper EAX propagates, without boolean normalization. ESI/EBP restore; return instructions at1010f944/1010f95e.

No additional own field write, Spawn/Use call, route construction, target resolution, or rollback. The reader can write ec; the wrapper does not. Reentrant parent changes to caller context slot would affect derived reader, although actual parent rewriting that slot is not asserted.

## Save10110210

Thiscall ECX=M, one writer context on stack, RET4. Original M retained in ESI and original writer cached in EDI before CBaseDelay Save10102ac0. Parent EAX0 short-circuits; every nonzero EAX continues.

After parent, fresh `V=[M+4]`, `G=[10223188]`, targetname `[V+1d0]`, and string base `[G+98]` are read. Nonzero targetname yields `S+targetname`; zero uses `S+V.classname0`. Predicate is handle nonzero, not string contents; additions wrap modulo32 with no negative/invalid handle checks. No callback occurs between these fresh reads and derived writer.

Set ECX to cached original EDI writer, regardless of parent mutation to caller argument. Call WriteFields1011adc0 with `(owner_label, block101e3654, original_M, table1021a270, 1)`, cleanup20. Full EAX is returned; EDI/ESI/EBP restored; RET4 sites10110227/1011025c/1011026c. Owner label is diagnostic metadata, not an extra descriptor. No local numeric conversion or route snapshot.

## Coverage and failure boundaries

Already-reviewed CBaseDelay chain and serializer are linked through `analysis/server-toggle-persistence/contract.md`, `analysis/server-parent-tree/contract.md`, and `analysis/server-serializer/contract.md`. Delay fields dc/e0/e4 precede own ec; own type1 serializes string content and reconstructs its string_t handle. Parent and writer side effects are not rolled back by zero return. Nonzero WriteFields result alone does not guarantee output capacity or full valid save-file state. Do not equate Restore success with all runtime route/state invariants being restored.

TextWindow uses inherited CBaseEntity persistence and is outside these two newly audited wrappers; no new TextWindow-specific save table is implied or counted.

## Bounded fixtures

`analysis/server-trigger-patrol-textwindow/fixtures_save.py`: **PASS 256 cases / 5,120 native-subset steps**. Both complete original wrappers and exact16 descriptor bytes are independently PE-checked. Explicit CBaseDelay and generic reader/writer mocks cover zero/nonzero/high-bit/all-bit parent and derived returns; targetname handles0/1/80000000/ffffffff; ordinary versus parent mutations of caller context, pev, global pointer, pool base, and names.

Assertions cover full EAX, parent-zero bypass, cached Save writer versus fresh Restore reader, exact argument order/table/count, fresh label sources and wrap, preserved registers, caller return sentinel, next argument preservation, and actual encoded RET4 with explicit stack effect. Own ec remains unchanged only under no-op reader mock; no claim that real ReadFields leaves it unchanged. No actual save-file round trip, parent/helper execution, runtime DLL execution, or normal stack-slot mutation claim.
