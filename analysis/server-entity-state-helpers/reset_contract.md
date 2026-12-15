# 100278b0 — relink origin, hide and reset view angles

Complete primary body [100278b0,100278f7): 71 bytes, 19 decoded instructions.
Support-only complete SetOrigin bridge [10119fe0,1011a023): 67 bytes, 22 instructions.
Static read-only original hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641.
No DLL execution, emulated instruction fixtures, engine tests or implementation.

## Identity and scope

`Entity_RelinkHideAndResetViewAngles` is a behavioral proposed name, not a recovered class or private symbol. The body resembles marker Spawn bodies (for example reviewed boat markers10023290/100232e0), but similarity and adjacency are insufficient to assign an owning class or assert Spawn dispatch. Saved C names it FUN_100278b0. Fresh whole PE-backed section byte scans found no absolute DWORD encoding of100278b0 and no E8/E9 rel32 byte pattern targeting it in .text. These negative scans do not prove dead code, lack of computed callers, or complete callgraph coverage. Class identity, entry reachability and spawn lifecycle remain unresolved. No concrete virtual+d0 binding can be asserted for this receiver.

## Primary exact contract

Thiscall-shaped ECX receiver M, no explicit stack arguments, preserves ESI, plain RET100278f6. No meaningful status return: final EAX contains raw third component loaded from shared vector10222f3c. Valid object/pev pointers are assumed; no null guard or local recovery.

1. Save M in ESI; read V=[M+4] once and form A=V+8 (origin pointer). PUSH A at100278b9, PUSH M at100278ba, CALL10119fe0 at100278bb, caller cleanup8. Saved C incorrectly omits these explicit arguments; native fixes the call to SetOriginBridge(M,A). A is the pre-helper origin address, not a copied vector and not recomputed after callbacks.
2. After helper returns, reload V=[M+4] at100278c0; store DWORD[V+10c]=0 (solid). This follows helper effects even if helper changed M.pev.
3. Reload V=[M+4] at100278d0; store DWORD[V+118]=0x80 (effects). This is overwrite, not OR: other effect bits are discarded.
4. Reload V=[M+4] at100278dd once for both following stores. Load raw QWORD shared10222f34 into XMM0, store to V+74; then separately load DWORD10222f3c into EAX and store V+7c. These are bitwise copies into v_angle, not float arithmetic or V.angles50. No shared vector snapshot or atomic 12-byte operation is promised.

The source vector lies wholly in the zero-fill virtual tail of .data. File-backed raw bytes do not exist; loader initial zero-fill does not prove runtime constancy. Therefore do not simplify these reads to perpetual zero constants. Native save descriptors pinned in reset_native.json establish origin+8, angles+50, v_angle+74, solid+10c and effects+118; SDK constants convention identifies solid0/SOLID_NOT and effects128/EF_NODRAW. These stores do not by themselves prove all collision/rendering behavior in the live engine.

No local SetModel, Precache, bounds/movetype assignment, timer scheduling, Think/Touch/Use assignment, player lookup, damage or sound. These exclusions concern this body's own instructions, not arbitrary callback side effects. It relinks an existing position, not selecting another entity or moving a player to a new marker.

## SetOrigin bridge10119fe0 (support, not a newly reviewed record)

Cdecl arguments `(M,A)`, caller cleanup8, preserves EBP/ESI, ordinary RET. First call M.virtual+d0 with ECX=M; test the full EAX result. A is loaded from the argument slot after that call. If nonzero, copy QWORD[A] to M+618 and DWORD[A+8] to M+620. If zero, skip those copies. There is no null validation. Predicate identity and exact concrete binding are external; do not assume the zero-return marker binding for this unidentified primary receiver.

Then reload M.pev regardless of predicate result. Call engine function pointer[10222fb8] with `(fresh V.edict20c,A)` (PUSH A then PUSH edict), clean8, return. The same incoming A is used, even if virtual+d0 changed M.pev; the pointed vector data are not pre-copied before the predicate. Engine SetOrigin behavior/relinking is external. This wrapper cannot be replaced with just `pev.origin=...` without losing the callback and conditional entity cache writes. No follow-up writes or return interpretation inside the bridge; main reset writes happen only after it returns.

## Evidence and replay

`reset_capture.py` imports the immutable SHA-pinned PE/objdump helper and recaptures every byte of both complete ranges, checks all named native field records/string pins and zero-fill section extent, and retains source-C hashes. `reset_native.json` contains exact disassembly, bytes, SHA256 and bounded reference scan metadata. Replay: import reset_capture, call capture(), compare its returned JSON structurally with reset_native.json. This verifies capture reproducibility, not runtime equivalence. Prior related context: analysis/server-boat-markers/contract.md and analysis/server-boat-markers/verify.py. No catalog editing performed by this worker.
