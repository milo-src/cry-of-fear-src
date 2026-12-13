# PASS266 — CTriggerOnSight state query and edge-driven Think

Static original-binary audit. Both full canonical C bodies and every native instruction were read; no target DLL execution or game/resource changes. Before this pass, `decompiled/FUNCTION_CATALOG.txt` marks both entries `не разобрана`; no existing contract/notes review was found. This report does not edit or count shared catalog entries.

Original binary: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`; SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

| Entry | End-exclusive native range | Bytes | Native SHA256 | Canonical C SHA256 |
|---|---|---:|---|---|
| State query | 1010b600..1010b624 | 36 | 94e6907bac1d71c4b7b5ecf8e49846ee89b1f88a6e114ec4afeacd235869d2eb | bed0618990f186d8e1e939d01e1934171688a49ec26e14983380856a1a1190ed |
| Think | 101129a0..10112a94 | 244 | 6a9a8f202c2ed353285e3ced691e13bea7aca31fa4090336d4fa9bbcfabe47d4 | f7233e2fc6b711c4b9b6e17992a17f825cee6bdb2356139854258db75de8bb25 |

Canonical sources: `decompiled/server/partial-pass/functions/0x1010b600.c` and `0x101129a0.c`. The fixtures independently map the original PE sections and check all 280 original instruction bytes before interpretation.

## Identity and shared contracts

Coordinated lifecycle audit identifies **CTriggerOnSight**, vptr101e2f58, COL10201d38, TypeDescriptor1021fbe8; CBaseDelay → CBaseEntity. State query is slot **+5c**, Think slot **+e0**. Scheduling slot **+8 = 1000e1f0** is inherited. This report relies on the separate lifecycle audit for full RTTI/vtable coverage.

The saved C and native body of1000e1f0 were additionally read: it forwards the supplied float bits and correctionMode0 to virtual+4, then RET4. Existing scheduler dependencies: `analysis/server-bubbling-lifecycle/contract.md`, `analysis/server-queue-b/contract-parent.md`, and `analysis/server-boat-boarding/contract.md`. This is relative scheduling through the parent-aware scheduler; it is not an unconditional direct assignment of globals.time+delay, a synchronous Think invocation, or proof of a fixed wall-clock frequency.

`10115b30` is the current selector/visibility aggregator audited by root; its correctness is not inferred here. `10101ff0` is the already-reviewed FireTargets helper in `analysis/server-targets/contract.md`; its alias/context enumeration and target-name prefixes can affect downstream dispatch. Calls below are the exact supplied helper arguments, not a guarantee of how every named receiver finally reacts.

## 1010b600 — state query

Thiscall ECX=M, no stack arguments read, plain RET. Read V=[M+4], then capture full spawnflags DWORD at V+1a4.

- If captured flags contain **10000h**, call10115b30 with this=M. Normalize its **full EAX** through NEG EAX; SBB EAX,EAX; AND EAX,2: zero yields0, every nonzero value (including80000000/ffffffff/100) yields2.
- Otherwise do not call the selector: logical shift of captured flags by14 bits followed by AND2 returns2 exactly when **8000h** was set, otherwise0.

The query does not schedule, dispatch targets, or update the cached latch. Selector side effects remain possible on the dynamic path. It does not reread flags after that callback. Return2 is the active state result, not a normalized Boolean1. There is no null pev guard. Return instructions at1010b61c/1010b623. The absence of a local prologue is consistent with volatile-register use and no own stack parameters.

## 101129a0 — polling Think and transitions

Thiscall ECX=M, no stack parameters, plain RET. Save original M in ESI. First call fresh M.virtual+8 with float bits **3dcccccd** (approximately0.1). Then restore ECX=M and call selector10115b30. Always schedule before the selector, including paths that will emit no events; this Think does not inspect the query-mode bit10000h.

After the selector, fetch fresh V=[M+4]. Let sensed mean full selector EAX!=0 and latched mean fresh V.spawnflags&8000h!=0. Four branches:

| Sensed | Latched | Calls after selector | Final local latch operation |
|---|---|---|---|
| false | false | none | none |
| true | true | none | none |
| true | false | FireTargets(S+V.target1cc,M,M,3,+0.0f), then FireTargets(freshS+freshV.noise1f0,M,M,1,+0.0f) | freshV.spawnflags OR8000h |
| false | true | FireTargets(S+V.noise1ec,M,M,3,+0.0f), then FireTargets(freshS+freshV.noise1f0,M,M,0,+0.0f) | freshV.spawnflags ANDffff7fffh |

Original native ENTVARS descriptors independently prove these field names: 1021aea0→type10/name101e5350 `spawnflags`/offset1a4/count1/flags0; 1021af40→type1/name101e54c8 `target`/offset1cc/count1/flags1; 1021afc0→type17/name101e53e8 `noise`/offset1ec/count1/flags0; 1021afd0→type17/name101e53f0 `noise1`/offset1f0/count1/flags0. No portable SDK offset assumption is needed. For clarity the table's `noise1f0` means the field at offset1f0, not the field named noise at1ec. Their generic descriptor sound type17 does not change this caller's direct use as target-name strings. Use arguments3/1/0 correspond to TOGGLE/ON/OFF under the existing use-enum contract. The first helper receives the edge-specific name; the second receives the common ON/OFF name. Both activator and caller are **this trigger M**, not a seen entity returned by the selector. Float payload is raw DWORD0. No entity result is used as activator.

Each FireTargets receives five cdecl DWORD arguments. Native stack reuse is intentional: after the first call ADD ESP,10h removes four DWORDs but leaves the zero-value slot to be overwritten/reused for the second call; after the second ADD ESP,14h balances all arguments. No missing fifth argument should be inferred from decompiler calls. ESI restores; RET at10112a2a or10112a93. EAX is incidental and not a success Boolean.

## Callback ordering, freshness, and limits

The edge decision uses flags **after scheduler and selector callbacks**. First name uses the current V and current global pool at that point. After the first FireTargets, the second name uses a fresh M.pev and global G/string base. After the second FireTargets, the latch bit is changed on another **fresh M.pev**. Other flags on that final object are preserved by OR/AND. If callbacks change pev or flags, the final latch follows that current state; there is no old-flags snapshot restoration.

Crucially, the latch is changed **after both dispatches**. Callbacks can observe the old latch and can reenter before it is updated; no in-progress flag, depth guard, or guaranteed once-only transition dispatch appears. The second dispatch and final latch update are not conditionally cancelled if the first callback changes state. The body does not re-run the selector between the two events, check FireTargets results, guard empty string handles, validate named entities, or use inherited delay/killtarget. Unchanged sensed/latch state causes no local latch write or event, but scheduling and selector still occur. External callbacks may of course write state even on those paths.

The polling request does not guarantee eventual execution, lifespan, safe callback deletion, a fixed exact10Hz timing, or visibility semantics. Those belong to scheduler, selector, target dispatch, and engine lifecycle contracts. No local rollback exists if a callback fails or destroys the object.

## Native instruction fixtures

`analysis/local/p266_control_fixtures.py`: **PASS 210 cases / 4,530 interpreted native-subset steps / all79 instructions covered**. Includes every return boundary and explicitly applies plain RET's4-byte effect after checking the actual instruction, return sentinel, and next caller word.

Query matrix: six flag patterns (none, each mode/latch, both, high bit, all bits) × five selector returns (0,1,100,80000000,ffffffff) × ordinary/selector-mutation contexts =60 cases. Think matrix: same flags/results × five callback-mutation stages (none, scheduler, selector, first dispatch, second dispatch) =150 cases. Independent expectations check exact events/arguments, volatile-register clobbering, fresh pev/pool/name reads, wrap arithmetic, late latch update, preserved non-latch bits, untouched earlier pev, call order, callee-saved registers, and stack restoration.

The shared frozen VM's NEG handler omits flags. This fixture locally handles the **actual NEG EAX instruction** with subtraction flags and CF=(oldEAX!=0), then executes the captured SBB/AND. The old VM file is untouched; using its uncorrected NEG would falsely return0 on nonzero selectors. The override uses a unique importlib module and executes one captured instruction at a time; it does not replace these functions with mirrored high-level models.

Scheduler, selector, and FireTargets internals are explicit mocks. Actual recursive reentry is not executed; late-latch visibility and pointer/flag mutation are observed under bounded callbacks. These checks do not prove selector truth, engine timing, dispatch recipient behavior, or original runtime safety.
