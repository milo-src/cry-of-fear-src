# PASS258 independent CStaticDecal lifecycle audit

Original server hl.dll SHA256 independently checked: 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Bounded original objdump compared against existing partial-pass C: [10092260,100922bc), 92 bytes; [1009f1f0,1009f218), 40 bytes. Export [100aa810,100aa815), 5 bytes, was also inspected natively in PASS257. Static only; no DLL/game execution or common-file changes.

## Factory 10092260

Cdecl(entvarsPointer), plain RET; EAX returns the private object on normal success or reuse. ESI is preserved. ECX is scratch, not a this argument. The function writes its incoming stack argument slot; an invariant-arguments fixture would be incorrect.

1. Copy input V into ESI and back to the argument slot. If V is NULL, call CreateEntity at 10222f9c. Nonnull result sets V = edict + 80h. NULL leaves V = 0. Write V back into the argument slot, then immediately dereference V+20c. Failed CreateEntity therefore has no graceful NULL return: the next access is address 20c.
2. Read D = V.containingedict. If D and D.private+7c are nonnull, return that existing private pointer with no object writes, no allocation and no type validation. The requested class does not replace an existing object's vtable.
3. Otherwise call PvAllocEntPrivateData(D,DCh) through 10223044. Size is 220 decimal. Push size then edict; caller cleans eight bytes. D may be NULL. Keep V in preserved ESI across this callback. Write allocator result to the original incoming argument slot at 100922a1.
4. On nonnull allocation, write object+0 = 101c2f90 and object+4 = saved V, return allocated EAX. Only eight bytes are explicitly initialized. No memset, base constructor, Spawn, Precache, classname assignment, removal, or explicit engine-private publication store is present.
5. On allocation NULL, 100922b4 XOR EAX,EAX followed by 100922b6 MOV [EAX+4],ESI is a REAL original low-address write. In an ordinary process this faults at address 4. Do not invent a safe NULL return. Synthetic mapped-low-memory behavior is not a real allocation-policy claim.

The Ghidra iRam00000004 reconstruction is wrong only in branch scope: it merges an apparent low-address read/write into ordinary existing-private reuse. Native reuse jumps directly to 100922b9 and performs neither. Only failed allocation actually writes address 4; there is no corresponding native low-address read.

ESI retains the original/resolved V even if allocation callbacks mutate the caller's stack argument. Success subsequently overwrites that stack slot with the allocated pointer. Existing-private reuse leaves the resolved V in it. Failed allocation sets it to zero before the invalid write. Allocation zeroing and publication into edict.private are engine responsibilities, not proved by these local instructions.

## Export 100aa810

Raw bytes E9 4B 7A FE FF are a single relative tail JMP 10092260. It forwards the same cdecl argument, stack and EAX result without adding a frame or checks. Existing env_static_decal pseudocode expands the entire target factory despite its own five-byte body range. Do not treat this expanded C as another independent implementation or attribute all factory writes to the thunk body.

PE export env_static_decal, the actual jump, and the factory's immediate vptr store prove the map-class bootstrap chain.

## Spawn 1009f1f0

Thiscall ECX=object, no stack arguments, plain RET, no external calls. Exact order:

1. Read V=[ECX+4], write DWORD V+10c = 0 (SOLID_NOT).
2. Reread V, write DWORD V+108 = 0 (MOVETYPE_NONE).
3. Reread V, OR DWORD V+118 with 80h (EF_NODRAW), preserving other bits.

There is no effects replacement, pointer guard, velocity clear, model/bounds/relink, scheduling, precache, message send or base Spawn. Geometry is sent later through virtual+118 described in PASS257. EAX incidentally contains the final V; no semantic return is established. The three fresh reads matter under unusual aliasing; there are no callbacks that would normally mutate V between them.

## Field, API and class pins

Vptr 101c2f90 is already proven by PASS257 RTTI as CStaticDecal -> CPointEntity -> CBaseEntity. Exact relevant cells:

| Cell | Slot | Target |
|---|---|---|
|101c2fbc|+2c Spawn|1009f1f0|
|101c2fc4|+34 KeyValue|1000dba0, already REVIEW|
|101c30a8|+118 recipient initialization|1009bc60, PASS257|

Factory 100922a8 stores immediate vptr 101c2f90; 100922ae stores pev. Previous RTTI pins: vtable[-4] at 101c2f8c, COL 101fd3b4, type descriptor 1021e1a0 containing .?AVCStaticDecal@@.

Native ENTVARS table 1021aae0 uses 16-byte descriptors:

| Descriptor | Type | Field | Original offset |
|---|---:|---|---|
|1021ac90|10|solid|10c|
|1021aca0|10|movetype|108|
|1021acd0|10|effects|118|

These early fields agree with the vendored SDK. Later original netname1d4 and containingedict20c differ from stock SDK; use the established original layout rather than transplanting offsets. SDK common/const.h gives SOLID_NOT0, MOVETYPE_NONE0, EF_NODRAW128. The 32-bit edict layout agrees at private+7c and entvars+80: free0, serial4, area8 (two pointers), headnode10, num_leafs14, leafnums18 (48 shorts), freetime78.

SDK enginefuncs_s baseline 10222f48, pointer stride4: CreateEntity slot21 -> 10222f9c; PvAllocEntPrivateData slot63 -> 10223044. These callbacks are cdecl; the native caller's ADD ESP8 corroborates allocation ABI. CreateEntity receives no explicit arguments. No implicit engine this pointer is required.

## Known inherited behavior and boundary

KeyValue1000dba0 is already reviewed. Existing server-subtitle-multiple-keyvalue/contract.md describes movewith -> object+18 via AllocString, skill -> object+60 via atoi, style -> object+64 via atoi, matched handled1 and unknown handled0. CStaticDecal uses this inherited slot directly. None of these three new bodies supplies a custom dir/decal-name parser. Its sender reads standard V.skin and V.netname; generic map-key assignment belongs to existing engine dispatch and ENTVARS evidence.

Use existing player-map-bootstrap/contract.md for all-entity virtual+118 dispatch in 100f1f30; do not requeue it. No canonical Spawn source is missing: partial-pass/functions/0x1009f1f0.c is the actual complete body. Factory and export C are also present, with the noted decompiler limitations. Nearby CEnvPos_Sky/CEnvPos_World RTTI alone is not a reason to count new functions; their old graphics contracts need catalog checks first.

## Independent fixture review

Read parent analysis/server-staticdecal-lifecycle/native_tests.py: 107 cases / 1187 steps reported by parent. Branch enumeration correctly covers supplied/null V, edict/private presence, allocator success/failure, export tail jump, failed CreateEntity, incoming stack-slot overwrites, preserved V across callback mutation, and Spawn bit preservation. Actual instructions drive all branches; engine callbacks are explicit mocks. The verifier stops BEFORE the native invalid read at 10092281 or invalid write at 100922b6, asserts operand/address and does not execute a real fault. Existing-private branch is verified write-free; allocated payload beyond the first eight bytes is checked unchanged. No substantive issue found. Full allocator zeroing, runtime fault handling or gameplay reachability are appropriately not claimed.
