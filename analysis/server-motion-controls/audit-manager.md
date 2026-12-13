# PASS270 — Motion manager and its real motion worker

Static full-C/full-native audit of four pending bodies in original server hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `p270_manager.json` retains exact PE bytes, independent byte-matched objdump, canonical source hashes, literal bytes and both out-of-body switch tables. No DLL/game execution, resources or shared catalog changes. Four bodies3210 bytes/882 instructions; no executable native-subset fixtures claimed for the large worker.

|Entry|Exclusive end|Bytes|Instructions|Role|
|---|---|---:|---:|---|
|10109510|101095d5|197|57|CMotionManager_CreateThreadForTarget|
|1010ed60|1010ed81|33|11|CMotionManager_PostActivateStartUnnamed|
|10111c20|1011271d|2813|753|CMotionThread_ThinkApplyTranslationAndRotation|
|10113920|101139c7|167|61|CMotionManager_UseEnumerateTargets|

Addresses/offsets hex. M=manager, W=worker, A=activator/context, T=affected target private pointer; V=[object+4], G=[10223188], S=[G+98]. W.dc expression for translation, W.e0 translation mode, W.e4 expression for angular operation, W.e8 angular mode. EHANDLE W.ec/f0 stores context edict/serial; W.f4/f8 stores target edict/serial. These two handles are different roles, not two copies of target.

## Worker identity and closure boundaries

CreateThread calls **10107bf0**, native allocationfc/vptr101e38b0. RTTI COL10201f98/type1021fcc8 spells CMotionThread. The genuine worker owns Think10111c20, Save1010fd30..1010fd8f95bytes and Restore1010f5f0..1010f62149bytes; factory10107bf0..10107c4c92bytes. Identity/persistence/factory are the sibling lifecycle scope. The map export named motion_thread10115d50 instead jumps to already-reviewed CPointEntity factory10047fd0. It is not proof that map-created motion_thread objects get the CMotionThread vtable. Manager creates the actual worker directly and does not go through that export.

All transitive expression/handle/parent-motion helpers described below already have REVIEW. No additional unreviewed full-body dependency was needed beyond these four and the worker lifecycle family identified above. Native jump-table support is outside Ghidra body:10112720 fiveDWORDs→10111ce0,10111e0c,10111f10,10111fbb,101120cc;10112734 fourDWORDs→1011223e,1011232d,10112462,101125da. These tables are raw support, not extra functions or extra body bytes.

## 1010ed60 — PostActivateStartUnnamed

Thiscall M, no stack args, plainRET. If raw V.targetname1d0 is nonzero, returns without a callback. Zero loads M.vptr and calls its virtuale8 using **ECX=M, activator=M, caller=M, useType1/ON, value+0f**, fourDWORDs consumed by Use RET16. No string content check: a nonzero handle resolving to an empty string still suppresses automatic Use. No own field mutation, timer, named-target lookup or target guard; Use implements that behavior.

The correct lifecycle role is post-Activate/OverrideReset-style hook at slot48, not the main Activate slot44. Existing native Activate10017250 checks M74, writes its one-time latch, calls Attach10017bc0, then fresh-vptr tailJMP48 at1001728a..91 (server-map-callback-links contract). This method does not itself enforce the latch; direct calls can repeat it. No useful EAX return contract: named path leaves loaded pev, dispatched path leaves callback result.

## 10113920 — UseEnumerateTargets

Thiscall(M,activator,caller,useType,value), RET10h. Only first arg is read; caller/useType/value ignored. EDI caches M; when target nonzero EBX caches original activator and ESI current target. Initial raw V.target1cc==0 returns immediately, without reading activator or diagnostics. Otherwise cdecl Find10118500(NULL,S+target,A), cleanup12. This is the existing locus-aware name enumeration helper; name syntax is not merely literal targetname.

First resultNULL: fresh G/S and M.pev target/targetname supply AlertMessage1022303c(4, literal101e3c00, S+targetname, S+target), fourDWORDs/cleanup16. The exact diagnostic is `motion_manager "%s" can't find entity "%s" to affect` plus newline. It describes current names after lookup callback, not necessarily the original query. No missing format arguments were found in this path. Then return.

For each resultT: call10109510(this=M,T,A), RET8. Afterwards reload G/S and M.pev.target, then Find10118500(previousT,S+currentTarget,A), cleanup12. Repeat untilNULL. Only the initial query has a target-handle-zero gate and missing-result diagnostic; after each create callback even changed target0 is converted as S+0 and queried. Search criterion can change between iterations; activator remains cached. PreviousT is passed after creation/scheduler/diagnostic effects without renewed serial/lifetime validation. No duplicate suppression, thread registry, iteration bound, stop/OFF interpretation, toggling or rollback. Every accepted Use creates another worker per result. Helper result is ignored; search continues even if a mocked factory returnsNULL. Saved C omits full Use ABI; it must not become a one-argument caller-cleanup function.

## 10109510 — CreateThreadForTarget

Thiscall(M,T,A), RET8, caches M=EDI,T=EBX,worker=ESI. If initial M.pev.spawnflags lowBYTE bit1 is set, AlertMessage(1,literal101e3c38,S+T.classname,S+T.targetname), fourDWORDs/cleanup16. Exact diagnostic `DEBUG: Creating MotionThread for %s "%s"` plus newline. Target is directly dereferenced in this debug path; no guard. Debug callback occurs before factory and later manager fields/activator reads.

Call cdecl10107bf0(NULL), cleanup4. ReturnedNULL skips all initialization; however the real factory has unsafe allocation-failure store before returning, so this local guard does not establish safe actual OOM behavior. NonNULL worker: read current incoming stack A at[EBP+c] and assign to EHANDLE W.ec with10017740; then assign cachedT to W.f4. Actual setter has no external callbacks; it copies edict/serial, and NULL entity clears bothDWORDs. Assignment of a nonNULL entity with NULLedict preserves previous serial (known helper semantics).

Copy M.dc→W.dc, M.e0→W.e0, M.e4→W.e4, M.e8→W.e8 in that order. W.pev is loaded before these sequential stores and retained inECX; then fresh M.pev.spawnflags fullDWORD→cached W.pev.spawnflags. Native does not restrict to debugbit or independently initialize other worker pev fields. Reads/stores between these copies have no external callbacks. Finally fresh W.vptr virtual8(this=W,rawfloat+0), oneDWORD. This schedules via inherited parent-aware helper, does not directly invoke Think or Spawn, write classname, set Think callback field or link W back to M. The virtual method override already identifies its Think. Expressions/flags are copied snapshots: later M changes do not automatically update W. Context/target are serial handles, but manager itself is not retained as owner handle. No exclusivity or cleanup of preexisting workers is implemented.

## 10111c20 — Think prelude, expiration and ABI

Thiscall(W), no stackargs, plainRET; EBP frame30h, preserves EBX/ESI/EDI. Initial EDI=W, ESI=&W.ec, EBX=&W.f4 once context succeeds. Locals are heavily reused: saved W atEBP-4 is overwritten only on branches that do not later need that backup; Ghidra's int-pointer locals are not actual pointer arithmetic for vector components.

First HasMatchingEdict10017780(&W.ec), short-circuit then same(&W.f4). Eitherfalse→expiration. If W.pev.spawnflags bit1 fresh is set, AlertMessage(1,101e39dc `motion_thread expires\n`) with twoDWORDs. Then load current W.vptr, write W.Think78=101028e0 SUB_Remove, call saved-vptr virtual8(W,0.1f exact3dcccccd), return. No immediate free or target-velocity reset. Deadline/duration does not cause expiration here: only handle validity gates. ContextNULL therefore expires even if the target is valid. Invalid handle does not get cleared by the checker.

If both valid: **schedule virtual8(W,+0f) before all calculations/debug**, then continue. It is a request through parent-aware scheduler, not proof of per-render-frame execution or recursive immediate Think. Callback side effects can affect subsequent flags, handles and expressions. Handle validity is not rechecked after scheduling or expression/setter callbacks; individual resolutions can returnNULL and later dereferences are not guarded. Valid edict/serial never guaranteed nonNULLprivate in the first place.

Fresh debugbit→resolve target twice100177a0, cache first pev for targetname, second pev for classname, fresh S; AlertMessage(1,101e39f4,S+second.classname,S+first.targetname), fourDWORDs. These helper resolves are separate reads with no actual callbacks inside EHANDLE. After optional diagnostics translation is considered, then angular phase independently. A skipped/unknown translation mode does not suppress angular phase. EAX is incidental to the last operation; no success boolean.

## Translation dispatch and exact formulas

If raw W.dc==0 skip translation. Otherwise unsigned W.e0>4 skips translation: negative integers also go to default. Case selection happens once before optional debug calls; each case uses the selected algorithm even if callbacks later alter mode. Expressions are reread after pre-debug Alert where native does so, before expression helper invocation. CalcPosition100b8110 and CalcVelocity100b8240 both use cdecl(out,diagnosticOwner=W,context=Resolve(W.ec),expression=S+W.dc), EAX=out. The expression pointer is pushed before resolving context; do not model it as another EHANDLE argument. Numeric and lookup paths, fallback vector, parsing errors and callbacks are those existing helpers; their result is always consumed, not a local success flag.

Let f32 denote one native scalar SSE rounding step; dt is G.frametime+4 loaded AFTER the expression or angle-conversion callback in the relevant integration branch. It is not globals.time or a fixed0.1. XYZ components use separate MULSS then ADDSS, no fused multiply-add, normalization, speed clamp or finite-value validation.

|Mode / target|Native operation supplied to setter|
|---|---|
|0→10111ce0|CalcPosition result as new world origin. Cdecl100c4550(Resolve(W.f4),x,y,z).|
|1→10111e0c|q=CalcVelocity; sample dt once; d[i]=f32(q[i]*dt); fresh resolved target origin O; request f32(O[i]+d[i]) to100c4550.|
|2→10111f10|CalcVelocity result directly to100c4ed0(Resolve(W.f4),x,y,z), the **relative linear velocity** setter.|
|3→10111fbb|q=CalcVelocity; sample dt once; d[i]=f32(q[i]*dt); fresh target world velocity V; request f32(V[i]+d[i]) to relative setter100c4ed0.|
|4→101120cc|Resolve target first and cache its pev pointer, then CalcPosition destination P with current context/expression; AFTER callback read cachedpev.origin O; request f32(P[i]-O[i]) to relative setter100c4ed0. No dt, normalization or arrival-distance guard.|

Every setter takes one entity pointer plus THREE float DWORDs by value, cdecl cleanup16. There is no vector-pointer setter ABI. Cases1/3 reuse three caller stack argument slots after CalcVelocity by cleanup4, overwriting their contents with resultXYZ; this is intentional stack storage, not lingering expression arguments passed to MoveWith. Case4 caches the old target pev before CalcPosition but reads its origin afterward; if callback swaps handle/private/pev, the difference can be computed against cached oldpev while the setter target is a fresh resolved object.

The known relative linear setter adds parent.pev.velocity to supplied request, propagates to child tree, then sets root velocity. Thus mode3 on a parented target can add parent velocity even though its request already included sampled world velocity; do not silently turn it into conventional world acceleration. Mode4 is proportional position difference, not destination divided by frametime. World-origin setter updates parent-relative offset and child positions through existing MoveWith/engine routines.

After origin modes0/1 setter, fresh debugbit optionally logs resulting origin, then resolve target again and AND target.pev.flags1a8 withfffffdff, clearing FL_ONGROUND200h. This is after target callback/diagnostic, not before moving. Cases2/3/4 share fresh optional velocity debug and do not clear groundflag here. Debug calls can mutate flags/expressions/handles before angular phase; W itself remains cached.

For integrated modes1/3, native multiplies X,Y,Z in order then reads target O/V components Y,Z,X, adds Y,Z,X, stores stack Y,Z,X. Formula table preserves per-component arithmetic; this ordering matters for alias/callback fidelity even though no external call lies between the three adds. Mode4 loads computed P.Y/Z/X, subtracts cached O.Y/Z/X, stores Y/Z/X, then resolves target for setter. Translation cannot be reconstructed solely from Ghidra's omitted vector arguments.

## Angular phase

After translation side effects, freshly read W.e4; zero→return. Fresh unsigned W.e8>3→return, including negative values. Dispatch table is10112734; subsequent callbacks do not cause redispatch.

Modes0/1 call CalcVelocity(out,W,Resolve(W.ec),S+W.e4), copy its XYZ to local direction, cache W.pev.spawnflags in localDWORD, then call10108b60(this=&direction, rhs=10222f34). This helper returns0 only for all three **ordered equal** components against that mutable global vector, and1 on first inequality or NaN. Global vector is loader-initial-zero virtual data, not proven immutable runtime zero. +0/-0 compare equal; a NaN direction takes conversion path under maskedFP exceptions. There is no vector-length epsilon test. If equal, optionally AlertMessage(1,101e3a88 `Zero velocity, don't change angles\n`) using the cached debugbit, and return; prior scheduler request and translation changes remain.

- Mode0→1011223e: if unequal, optionally debug current angles using cachedflag; call cdecl1011a8d0(outStackXYZ,&direction), engine VecToAngles bridge. Supply those XYZ directly to100c48e0(freshResolveTarget,x,y,z), world-angle setter. No caller-side pitch flip, angle normalization or frametime scaling.
- Mode1→1011232d: same direction gate/debug; VecToAngles into localvector, then sample fresh dt; compute f32(angleVector[i]*dt), fresh target current angles, add each, and call100c48e0. It integrates the Euler angles returned by VecToAngles, not the raw direction and not shortest-arc interpolation.
- Mode2→10112462: ParseVector1011a590(out,S+W.e4), cdecl2DWORDs; this is raw parser (possibly random range), not entity-expression CalcVelocity/context lookup. After optional debug, sample dt; compute parsedAngularRate*dt then add freshly resolved current angles, call100c48e0. No zero-vector comparison or VecToAngles.
- Mode3→101125da: ParseVector1011a590, optional debug current angularvelocity; copy parsedXYZ by value and call100c4b90(freshResolveTarget,x,y,z), **relative angular velocity** setter. No dt. Existing helper adds parent's angularvelocity and propagates before final root store.

After modes0/1/2 world-angle setter, fresh W.pev.spawnflags debugbit optionally logs resulting target angles. Mode3 similarly logs resulting angularvelocity. No local wrap/clamp/zeroing of the other motion channel, no stop after one update, no CancelThink and no worker destruction on a successful/unknown/empty-mode tick. Both expressions0 still leave the scheduled worker alive while handles remain valid.

Modes1/2 component integration: X/Y/Z products first, then target Y/Z/X loads and Y/Z/X adds, then output X/Y/Z stores at10112547..50. All temporary rounding is float32 SSE, not x87 extended arithmetic. NaN/infinity generally flow through arithmetic; only the direction-equality helper imposes an explicit floating-point comparison. Engine VecToAngles and parent-motion behaviors remain their own bounded contracts.

## Debug varargs, fresh reads and residual limits

Every from/to vector log obtains target componentZ, thenY, thenX through **three separate EHANDLE resolutions**, converts each float to double using CVTPS2PD/MOVSD and pushes it. Final AlertMessage ABI is(type1,format,doubleX,doubleY,doubleZ),32 bytes total/cleanup20h. This accounts for the arguments Ghidra hides or assigns to EHANDLE getter calls. No missingvararg was found in the worker's full native log paths. Pre-translation logs reread W.dc afterward; other pre/post debugflag checks follow the exact case flow above. Mode0/1 angular pre-debug uses cachedflag, while post-set debug uses freshflag. Diagnostic engine callbacks can affect state; actual EHANDLE getter operations themselves have no callbacks.

Expression helpers can invoke virtual calculations/diagnostics and can produce fallback results; scheduling and MoveWith setters can have callbacks/tree effects. No revalidation or transactional rollback surrounds these boundaries. Repeated manager Uses can run multiple workers against one target, in engine scheduling order not established here. Context lifetime, target deletion, engine frametime/VecToAngles, allocator attachment and parent-tree integrity remain external. Original update semantics are preserved even where counterintuitive: relative velocity wrapping, raw parser for angular2/3, global-vector equality and creation by direct worker factory despite map export to PointEntity.

Dependencies in JSON: server-handles, server-targets, server-map-callback-links, server-parent-tree, server-queue-b/contract-parent, server-calculation-resolvers, server-teleport-gravity, server-calc-velocity-polar. Full four bodies and all branch tables were read and byte-matched. No runtime equivalence, restored compilable implementation or whole-worker fixture coverage is claimed.
