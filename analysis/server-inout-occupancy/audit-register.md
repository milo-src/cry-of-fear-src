# PASS269: CInOutRegister list and CTriggerInOut entry/exit dispatch

Independent full saved-C/native audit of four pending bodies, 497 bytes. Original hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `audit-register.json` contains exact contiguous native bytes, hashes, bounded objdump text, canonical-C hashes and dependency hashes. Every disassembly byte was checked through an independent PE section mapper against the original file. No DLL/game execution, resources, central catalog or historical packet edits. Proposed names describe evidence; they are not recovered source symbols.

## Primary boundaries

| Entry | Exclusive end | Bytes | Instructions | Proposed role |
|---|---|---:|---:|---|
|10108d80|10108e0c|140|46|CInOutRegister_InsertUniqueBeforeSentinel|
|1010ae40|1010aeb1|113|38|CTriggerInOut_FireEntryTargets|
|1010aec0|1010af2e|110|37|CTriggerInOut_FireExitTargets|
|1010f070|1010f0f6|134|39|CInOutRegister_PruneOutsideAndInvalid|

All four had no REVIEW when selected. The factory10107a70..10107acc (92 bytes) and persistence/class metadata belong to the lifecycle audit. Existing helper bodies below are dependencies, not additional new REVIEW entries.

R is a CInOutRegister object; H is its trigger owner; T is an entity private pointer; V=[object+4]; G=[10223188], S=[G+98]. R+dc is the raw owner pointer, R+e0 the raw next pointer, R+e4/e8 the edict/serial EHANDLE. Allocation size ec accommodates both EHANDLE DWORDs. Trigger fields H17c=master string_t, H180=exit target, H184=both enter/exit target, H188=list head. These are raw links except the explicit EHANDLE. A register entity's classname is the synthetic string_t `101e2254 - S`, with literal `inout_register`; no AllocString call occurs in insertion.

## 10108d80: insertion with recursive deduplication

Thiscall ECX=R, one stack argument T, RET4; full EAX returns the list head for this sublist. EBX preserves T, EDI preserves original R, ESI preserves the new node only on allocation path. No validity guard for R. First resolves `&R.e4` through already-reviewed10017790, compares full pointer to original T. Equality immediately returns R; no fresh owner read, callback or allocation. Equality includes NULL==NULL: a null input can match an invalid/empty handle. This is pointer equality after serial resolution, not edict equality or classname matching.

If unequal, reads current R.e0. Nonzero: recursively calls the same function with that next node and T, then overwrites original R.e0 with recursive EAX and returns original R. It does not check whether a nested callback changed that link during recursion; the returned head wins. Cyclic lists and unbounded depth have no protection.

At next==0, calls cdecl factory10107a70(NULL), cleans its one argument, caches returned new node N in ESI. It does not check the result. Assigns T to EHANDLE N.e4 via10017740(this=&N.e4,T), then stores N.e0=original R. Reads current R.dc and copies it into N.dc. Forms the classname offset from the current G.stringBase and writes it through current N.pev.classname. It then **rereads original R.dc** as ECX and directly calls entry callback1010ae40(T). Finally returns cached N regardless of callback EAX.

This inserts N immediately BEFORE the terminal node, not after it, and preserves the existing terminal as sentinel. For normal chain A->B->sentinel, inserting C returns A with B.next=C and C.next=sentinel. Initially sentinel-only insertion returns N to the caller. The outer caller must publish returned head. Entry callback is invoked before the enclosing recursive link/head assignment, so the new node is not yet reachable from the unchanged outer list head in ordinary call flow. No latch prevents entry targets from recursively touching/inserting again; nested callbacks can change lists and produce duplicates or lost links when outer stores return. This is an ordering observation, not a claim that a real map necessarily exercises it.

There is no local CanTouch, master, overlap, occupancy count, owner-null or allocator-failure check. Master is inside entry dispatch and controls target firing only; a closed master does not undo registration. New node fields and classname are set even when entry dispatch declines. Existing factory failure behavior and engine attachment/zero-fill remain lifecycle dependencies. The wrapper does not initialize arbitrary inherited fields, schedule N, or free any register.

## 1010f070: prune and delayed removal

Thiscall ECX=R, no stack args, plain RET; EAX is the surviving sublist head. ESI holds the current node as the loop advances; EBX/EDI are preserved despite not carrying semantic state. Reads EHANDLE bool10017780(&R.e4), a serial-valid edict test. If false and current R.e0==0, returns R untouched: this is the terminal sentinel rule. If false and next!=0, removes the current node from the returned chain without firing exit targets.

If handle bool is true, independently resolves private pointer10017790(&R.e4). Reads fresh R.dc as owner and calls already-reviewed10017d80(owner,T). This is inclusive absolute AABB overlap, no engine trace or category filter. EAX nonzero retains this node: reads current R.e0 and recursively prunes it, overwrites original R.e0 with recursive EAX, then returns original R. It does not test next for NULL before recursion. A valid occupied terminal node with next0 therefore violates the sentinel invariant and eventually dereferences invalid memory. There is no generic null-base case in this function.

If AABB result is zero, resolves the EHANDLE private pointer **again**, rereads owner R.dc and calls1010aec0(owner,resolvedT). The second resolution is the actual exit activator, not the earlier cached pointer used for bounds. Serial-valid edict can have NULL private data; the first valid bool does not protect the ensuing Intersects dereference. The implementation supplies no extra NULL or lifetime check. The real EHANDLE/bounds helpers have no target callbacks of their own; fresh reads are native facts, not an assertion that every possible mutation occurs spontaneously between them.

Both outside and invalid-nonterminal removal paths converge at1010f0b6: read current R.vptr into EAX; write R.Think78=101028e0 SUB_Remove; pass exact float32 bits3dcccccd (0.1) to saved-vtable virtual8(this=R), then **reread R.e0 after scheduler callback** and continue the loop at that pointer. A scheduler callback changing next controls which node is processed next. The vtable load precedes the Think store, but no external call intervenes. It neither immediately deletes R nor clears R.owner/next/EHANDLE/Touch. A true future deletion, timing and parent-aware scheduler semantics remain support contracts; 0.1 is an argument, not proof of exactly global.time+0.1.

Normal valid chain behavior preserves order, removes stale handles without an exit event, fires an exit event for each still-valid entity whose AABB no longer intersects, and retains the invalid terminal sentinel. Removal is scheduled even if exit master denies both events. A pending removal/lifetime flag is not examined. Reentry has no lock and later link assignments can overwrite nested edits. Missing sentinel, corrupted/cyclic links, removed owners and invalid private pointers are not repaired.

Bounds support10017d80 reads each pev once and rejects the first ordered separation B.absmin.x>A.absmax.x, then y,z, then A.absmin.x>B.absmax.x, y,z. Equal faces/edges/points overlap. With masked invalid FP exceptions NaN makes a given COMISS/JA separation false; it does not force outside. If all six comparisons fail to separate, the node stays. No additional NaN policy exists in prune; unmasked FP faults are not modeled as ordinary returns.

## 1010ae40 / 1010aec0: target callback ABI and ordering

Both are thiscall ECX=H, one stack activator T, RET4. ESI caches original H; EDI caches original T across callbacks. Both call cdecl10119060(H17c,T), cleanup8, and test full EAX. Zero skips everything else. Any nonzero performs TWO cdecl FireTargets10101ff0 calls with five arguments each. Master is tested once; mutation after the first target call does not trigger a second master check. There are no local writes to trigger membership/head, no CanTouch recheck, and no trigger enabled/health/overlap/occupancy gate.

Entry1010ae40:
1. Read fresh G/S and H184, call `FireTargets(S+H184, T, H, 1 /*ON*/, float32 +0)`.
2. After callback reread H.pev.target1cc, then fresh G/S; call `FireTargets(S+target, T, H, 3 /*TOGGLE*/, float32 +0)`.

Exit1010aec0:
1. Read fresh G/S and H184, call `FireTargets(S+H184, T, H, 0 /*OFF*/, float32 +0)`.
2. After callback reread G/S and H180; call `FireTargets(S+H180, T, H, 3 /*TOGGLE*/, float32 +0)`.

Both calls retain the original cached activator and caller despite modifications to incoming stack slots. The second name/base/pev values are fresh as stated; the first callback can affect them. There is no per-name string_t zero check: raw0 becomes S, leaving empty-name handling to FireTargets. Address addition wraps32 bits, no signed range validation. No target count is tested and no rule limits the both-target ON/OFF to first entrant/last leaver: every qualifying entry/exit helper call dispatches its first request.

The stack allocation `PUSH ECX; MOV [ESP],0` materializes the last float argument. First FireTargets has20 argument bytes; cleanup16 deliberately leaves its last value DWORD, then overwrites that DWORD with0 and pushes four others for the second call. Final cleanup20 restores the frame. It is not a four-argument overload or extra implicit parameter. Saved Ghidra C drops caller/useType/value and must not determine the reconstructed ABI. EAX is incidental: gated path retains master0; ungated path retains FireTargets' result state. No Boolean success normalization or useful return contract is established.

Existing Master contract10119060: master0/missing master can permit firing, exact normal master requires virtual58(context)==2; inversion and alternate-context syntax belong to that contract. Existing FireTargets resolves names/context, dispatches targets and flushes aliases with callbacks; synchronous reentry and mutations are therefore relevant. These wrappers do not implement delayed target scheduling themselves and do not roll back list changes if lookup/firing has no result.

## Existing10109c40: what it proves and does not prove

Reuse `analysis/server-trigger-activation/contract.md`, no new count. Thiscall(H,candidateEntvars), RET4, not normalized on all successes. H.pev.iuser1(+248)!=0 rejects before candidate dereference. If netname1d4 is nonzero, exact candidate classname or nonzero targetname match admits and bypasses category spawnflags. Otherwise category priority CLIENT8 / MONSTER20 / exact func_pushable / other returns respectively (~(spawnflags>>1))&1, spawnflags&1, spawnflags&4, spawnflags&8. It does not test master, AABB, alive, player virtual, direction, team, solid or visibility.

The filter is the Touch caller's admission policy. Neither insertion, prune nor the entry/exit wrappers call it. Thus changing enable/netname/category policy is not itself a reason for pruning existing members; retained membership is governed by serial validity and AABB intersection in the audited prune. Master affects target callbacks, not insertion/removal decisions. Trigger caller scheduling, GetState and save/restore are covered by the other PASS269 audits, not inferred from this filter.

## Evidence and limits

Dependencies: server-handles, server-entity-use-bounds, server-targets, server-trigger-activation, server-parent-tree contracts; their SHA hashes are in JSON. Full primary native text/C was read; all160 primary instructions/497bytes are represented and byte-matched. No runtime equivalence or original-source reconstruction claim. No new native-subset fixtures are claimed by this report. Actual engine allocator/edict lifetime, asynchronous scheduler execution, save/load validity of the sentinel/links and all malformed/reentrant map scenarios remain bounded by the referenced contracts and static evidence.
