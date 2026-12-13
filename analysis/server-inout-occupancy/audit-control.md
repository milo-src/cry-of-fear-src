# PASS269 — CTriggerInOut control bodies

Static full native/C audit of original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. No target execution, reconstruction, game/resource changes or new coverage of already-reviewed dependencies. M=this; H=M+188 register-head pointer; R=register object; T=other entity; K=KeyValueData; G=[10223188], S=[G+98]. Addresses and offsets hexadecimal.

| Entry | End exclusive | Bytes | Native SHA256 |
|---|---|---:|---|
| Spawn10110e70 | 10110ece |94|4b8ae8260b1ed71790356a7962d780bfc0783799b9175beadcbdbff1a18f4ce8|
| KeyValue1010d190 |1010d24b|187|73acb1dd7db3a0a15f3b2747410a088af6a5b43cc4fbeec3bd1a0ace6d2fe9a6|
| GetState1010b5e0 |1010b5f4|20|e2f8420fcc06b70c4c7fe1ca92a3a4fa48e0ac5e796bedb2999474f5dabe4ce0|
| Think10112930 |10112966|54|2eecb656f16e13d75f63a3af1b7972458c2e794a4d1ba3f56f5b0ae6d4a64303|
| Touch10113290 |101132df|79|30eb0925bbe9e3362b093b0d7bc127d0b7bd301acc754b4f71a6fdb6523fa58a|

Five canonical C files under `decompiled/server/partial-pass/functions/0xADDRESS.c`,434 bytes,148 native instructions. Before this pass Spawn/KV/GetState had catalog `не разобрана`; Think/Touch had `символ`, not REVIEW. Decorated original exports: Think ordinal325, Touch ordinal336. Full class/vtable/descriptors are audited separately by lifecycle agent. Register helpers10108d80/1010f070 are separate new primary bodies assigned to register agent, not implicit coverage here.

## Spawn10110e70

Thiscall/no stack args/plain RET10110ecd. ESI caches originalM. Calls existing InitTrigger1010ba80(M), then cdecl factory10107a70(NULL), one arg/cleanup4. Writes returned R into M+188 before further initialization. Calls EHANDLE assignment10017740 with ECX=R+e4 and NULL arg, callee RET4: clears edict and serial, not just one pointer.

After the handle helper, rereads M+188 and sets R+e0=0; rereads M+188 and writes R+dc=originalM; computes raw string_t `101e2254 - current S` modulo32 and, using fresh M+188 and its pev, writes classname at R.pev+0. PE literal101e2254 is exact `inout_register`. No engine AllocString call occurs for this classname. Adversarial mutation during the handle callback affects the later initialized head, but the handle operation itself receives the initially returned R+e4.

No returned-pointer NULL guard. Factory/EHANDLE failure can fault before a benign return. No local old-head cleanup, overwrite protection, explicit Think/Touch/Use callback assignments, timer cancellation/scheduling, target dispatch or default target-string initialization. InitTrigger's reviewed inherited behavior sets solid/movetype/model/showtriggers visibility; it does not install callbacks. The setup establishes a terminal sentinel with next0 and empty EHANDLE, ownerM. It is not a headless empty list: later control paths dereference head unconditionally. Allocator zero-fill/lifetime and repeated Spawn semantics remain external.

## KeyValue1010d190

Thiscall(M,K), RET4 on all three exits. EBX caches originalM, EDI caches originalK. Two full case-sensitive byte comparisons, unrolled two bytes at a time, require matching NUL; comparisons do not normalize case, accept prefixes or perform numeric conversion. No NULL/length guards. Exact PE strings:

- 101e0058 `m_iszAltTarget` → cdecl engine AllocString[10223054](K.value+8), cleanup4 → full returned EAX stored M+180 → K.handled+c=1.
- 101dfda0 `m_iszBothTarget` → same AllocString → M+184 → handled1.

Engine cell10223054 is table10222f48 slot67 decimal. Zero/error-like allocation results are stored and still marked handled; success is not tested. Owner/K are saved registers, so callback mutation of key/value members does not redirect the destination or original K handled write. No second read of value is needed after allocation. Repeated keys replace prior handles; resource ownership/freeing is external. EAX happens to retain allocator result on recognized paths, but declared callback is void.

Unknown key directly calls already-reviewed CBaseToggle_KeyValue10102480(originalM,originalK), then returns RET4; no pre-clear of handled and no own target update. Base parsing is a dependency, not reimplemented or newly counted. Case labels are own fields; this function alone does not determine enter/exit firing order (root audits those helpers).

## GetState1010b5e0

Thiscall/noargs/plain RET. Loads R=[M+188], then R.next+e0. NEG EAX; SBB EAX,EAX; AND EAX,2 yields **full EAX2 for any nonzero next pointer and EAX0 for zero**. Saved C's byte return is narrower than actual native result. No pointer validation, EHANDLE serial check, overlap/filter test, pruning, callbacks or time comparison. The value indicates a register chain beyond the terminal node, not proof all registrations are currently valid or geometrically inside. The following Think may prune stale registrations.

## Think10112930

Thiscall/noargs. Save originalM inESI; invoke prune1010f070 with ECX=current[M+188], no stack args. Unconditionally write its full EAX returned head to M+188; then test returnedHead+e0 immediately. A helper mutation of M+188 is overwritten by its returned pointer. No NULL guard or retry.

- next0: restore original M toECX and saved ESI, then **E9 tail JMP10017ad0 at10112950**. This is CancelThink, not a local CALL or noreturn operation despite saved C's terminal-call warning. Original caller return address/stack remain in place. Existing helper clears M.m_fNextThink58; only when parent14 and children1c are bothNULL also clears pev.nextthink104 and cached M5c. It does not remove trigger or clear its Think callback.
- next nonzero: fresh own vptr, originalM receiver, virtual+8(rawfloat3dcccccd=0.1f), one argument/callee consumes4; restore ESI and plain RET10112965. No existing-deadline guard in Think.

The register helper's recursive prune and exit callbacks happen before head replacement and timer action; callback mutation/lifetime is not transactionally guarded. Parent-aware scheduler semantics remain inherited, not proof of exactly10Hz gameplay processing. EAX on return is incidental to helper/scheduler. This control function does not directly fire targets.

## Touch10113290

Thiscall(M,T), RET4. ESI caches originalM, EDI originalT. Immediately dereferences T.pev without a T-NULL check; passes it to **already-reviewed10109c40(M,T.pev)**, callee RET4, and tests full EAX. Zero skips insertion/timer; any nonzero including4/8/high-bit values accepts.

The existing filter contract (`analysis/server-trigger-activation/contract.md`) is authoritative: own iuser1 disables; nonzero netname exact classname/targetname filter bypasses category flags; otherwise client/monster/pushable/other flag gates apply. No new local master, team, health, line-of-sight, useType or IsPlayer check is present. This dependency is not new coverage.

On acceptance reread M+188 after filter, call register insertion10108d80(currentHead,originalT), callee RET4. Then unconditionally write returned EAX head into M+188, overwriting any head mutation during insertion. Saved originalT is used, not a re-resolved EHANDLE or current caller argument. Insert/enter callbacks can already have occurred before the scheduling gate.

Zero XMM0, **COMISS(0.0f,M+58)/JB101132bf**. Positive deadline **or unordered NaN** skips the subsequent next-pointer dereference and scheduling. Ordered<=0, including signedzero and negativeinfinity, proceeds to returnedHead+e0; zero next skips, nonzero invokes fresh virtual+8(0.1f) on originalM. This is a gate on BASE m_fNextThink58, not pev.nextthink, and **not a comparison to current globals.time**: a positive overdue deadline also skips here. Think has no such gate.

No native NULL-head check; accepted path with nonpositive deadline may fault at returnedHead+e0 if helper returnsNULL. The positive/NaN gate can bypass that dereference but still storesNULL as head. There is no state rollback, immediate overlap validation in this caller, duplicate-check implementation, head lifetime guarantee or timer-return validation. All scheduling reads occur after insertion side effects.

## Register interpretation and limits

Separate helper audit confirms terminal sentinel organization: insertion can return a newly allocated node linked before terminal sentinel; duplicate/recursive paths can return original head. Pruning can discard entries and return a different head while retaining the terminal sentinel. Therefore control callers must store returned pointer rather than assuming an in-place list update. Exact EHANDLE/intersection/enter/exit callbacks belong to the register/root audits; this file does not independently claim those entire bodies reviewed.

Native literals independently read by PE section mapping:101e0058 bytes `6d5f69737a416c74546172676574` plusNUL;101dfda0 `6d5f69737a426f7468546172676574` plusNUL;101e2254 `696e6f75745f7265676973746572` plusNUL. Already-reviewed dependencies: InitTrigger in `analysis/server-changelevel-lifecycle/contract.md`, filter in `analysis/server-trigger-activation/contract.md`, BASE timer/handle definitions in parent-tree/queue-b contracts, Toggle parser10102480. No extra REVIEW count.

Independent original-instruction fixtures in `fixtures_control.py`: PASS213 cases/6456 steps/all148 instructions. Native DLL only read, never loaded/executed; helper mocks explicitly bounded. See companion notes. This is five analyzed wrappers, not complete restored gameplay or whole-class validation.
