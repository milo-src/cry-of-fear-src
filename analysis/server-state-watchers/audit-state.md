# PASS271 — CStateWatcher behavior, independent original-native audit

Original server `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. All saved C and every native instruction in the seven bodies below were read. Independent PE32 section mapping matched every objdump byte row, with no gaps or bytes outside the indexed bodies. `p271_state.json` contains exact source/native hashes, complete ASM/native bytes, seven raw table/string records and pinned dependencies. No original DLL function or game was executed.

The current catalog has no REVIEW for any of these seven addresses. They total **969 bytes /337 decoded instructions**. Tables and bounded CRT support are not additional primary functions.

|Entry|Exclusive end|Bytes|Instructions|Role|
|---|---|---:|---:|---|
|1010a930|1010aa79|329|112|Evaluate watched states with caller context|
|1010b5b0|1010b5c6|22|9|Evaluate with supplied context, return state0/2|
|1010b5d0|1010b5df|15|6|Evaluate with NULL context, return state0/2|
|1010c9c0|1010cb3e|382|134|Parse logic or append watched names|
|1010e9d0|1010e9df|15|7|Call attached caps for effects, return0|
|10110ab0|10110ad7|39|10|Make nonsolid and initially schedule when output target exists|
|10112750|101127f7|167|59|Poll, update remembered state and dispatch transitions|

## Shared raw layout and existing dependencies

This audit uses `M` for the watcher and `V=[M+4]` for its current entvars. `M+180` is the logic selector, `M+184` the signed count, and consecutive DWORDs from `M+188` hold watched string handles. Native `V+1a4` is spawnflags; `V+1cc` output target; `V+1d0` targetname; `V+10c` solid. Names/type/count descriptors and RTTI belong to the separate lifecycle audit; this report does not infer layouts from a stock SDK.

Existing REVIEW dependencies: `10118500` is context-aware first-target lookup, including `*locus` and alias handling (`server-targets/contract.md`); `10102930` is CBaseDelay output dispatch with delay/killtarget behavior (`server-queue-b/contract-extra.md`); `1011a760` strips a map-key suffix starting at the first `#`, with no destination capacity parameter (`server-save-dispatch/contract.md`). The inherited virtual8 scheduler is parent-aware; a call is not a direct Think invocation or an exact engine-frame guarantee. None of these helpers receives another REVIEW here.

## 1010a930 — evaluator

ABI is thiscall `(M, context)`, one stack DWORD, **RET4**, full EAX exactly0 or1 on normal return. EDI preserves M; EBX is the signed loop index; stack local `[EBP-8]` preserves the moving watched-handle pointer and `[EBP-4]` the one-true-seen flag. The latter starts0 and becomes1 on the first true input in logic4/5. EDX is explicitly reloaded from it on continuing paths, so the final return is not an accidental volatile-register dependency.

Initial signed `count<=0` skips lookup. Otherwise the pointer starts at M+188. Each iteration calls `10118500(NULL, S + *watchPointer, current caller context)`, with three cdecl DWORDs/cleanup12. G/S is fresh each iteration and the context is reread from `[EBP+8]` for each call. There is no nonzero handle, null-string, capacity or duplicate guard. **Only the first match for each entry is considered**: the resolver is always passed NULL as previous entity; there is no per-name enumeration.

A NULL result is **skipped**, not treated as false. A nonNULL result supplies ECX for its current `vptr+5c` no-argument virtual call; the full EAX state drives an unsigned0..4 switch. No watcher context argument is passed to the target GetState. The target's own no-context getter may therefore have different lookup behavior from the outer watcher context.

|Target GetState EAX|Boolean used by watcher|
|---:|---|
|0|`(fresh watcher spawnflags & 0x10) != 0`|
|1 or3|`(fresh watcher spawnflags & 0x20) != 0`|
|2|`(fresh watcher spawnflags & 0x08) == 0`|
|4|`(fresh watcher spawnflags & 0x80) != 0`|
|anything else, including negative values|false|

Flags are read **after** the target callback from fresh `[M+4]`. The mask0x40 is not used. State4 with0x80 set jumps directly to the true-input path; it does not depend on ESI being set to1. Full EAX outside unsigned0..4 takes false, including values whose low byte would otherwise resemble a known state.

The logic field is read after each target callback and again after the loop; it is not snapshotted. With unmodified configuration, the exact truth rules are:

|Logic|False input|True input|End of list / no resolved targets|
|---:|---|---|---|
|0 (AND)|return0|continue|1|
|1 (OR)|continue|return1|0|
|2 (NAND)|return1|continue|0|
|3 (NOR)|continue|return0|1|
|4 (exactly one)|continue|first: remember; second: return0|remembered flag|
|5 (not exactly one)|continue|first: remember; second: return1|inverse remembered flag|
|other|continue|continue|0|

Modes4/5 are **not parity XOR/XNOR**: three true inputs already stop at the second. Duplicate names can count the same entity twice. Missing targets do not force AND false or NAND true. A negative/zero count gives the empty result above.

After every non-short-circuited input, EBX increments and the pointer advances four bytes. The continuation compares EBX against **fresh signed M+184**. Reentrant callbacks can shorten or extend the scan, alter later watched handles/logic/flags/context, or change the watcher pev. There is no revalidated lifetime/serial, bounded16 enforcement, iteration cap, rollback or snapshot isolation in the evaluator. Abnormal negative/corrupted counts and pointer arithmetic are native32-bit behavior; ordinary map parsing's16 check is not a safety guarantee for this loop.

Three switch tables lie beyond the329-byte canonical body:

- `1010aa7c`,5 DWORDs: `[1010a9c0,1010a9ce,1010a998,1010a9ce,1010a9dc]`, target states0..4.
- `1010aa90`,5 DWORDs: `[1010aa45,1010aa1a,1010aa6e,1010a9f0,1010aa00]`, true-input logic1..5 after DEC and unsigned range check.
- `1010aaa4`,6 DWORDs: `[1010aa45,1010aa6e,1010aa6e,1010aa45,1010aa53,1010aa5e]`, end-of-loop logic0..5.

They are data support, not more code or another function.

## 1010b5b0 and1010b5d0 — both evaluate afresh

`1010b5b0` is thiscall `(M,context)`, forwards the caller DWORD to evaluator, then `NEG EAX; SBB EAX,EAX; AND EAX,2`, RET4. `1010b5d0` is thiscall `(M)`, pushes literal0 context, calls the same evaluator, then the same conversion and plain RET. Both return **full EAX0 or2**, not a byte-only result. The conversion accepts any nonzero evaluator result, though the audited evaluator itself returns0/1.

**Neither is a stored-state getter. Neither reads spawnflags0x200.** Both can invoke target lookup/virtual callbacks and all evaluator effects on every invocation. Lifecycle vtable binding determines the contextual versus no-argument role; do not infer caching from the short body.

## 1010c9c0 — KeyValue

ABI thiscall `(M,K)`, RET4. ESI caches originalM, EDI originalK, EBX initial `K.key` pointer. Frame allocates0x84 bytes: a128-byte buffer at EBP-84 and security cookie at EBP-4. Two case-sensitive exact NUL-terminated comparisons are inline, two bytes per loop. No pointer/length checks or case folding occur.

1. Exact `m_fLogic` (literal101dfc58): read K.value+8, cdecl call1016f5ec, consume its x87 ST0 via1013df50, store EAX→M+180, then K.handled+c=1. The input is parsed as floating point, **not atoi**. For ordinary finite representable inputs, the conversion truncates toward zero. It does not clamp to0..5. This124-byte CRT conversion helper was inspected as bounded support only; it is still pending and not a primary REVIEW. Full atof/locale/overflow, CPU capability and x87 exception environment equivalence is not asserted. The decompiler's wchar_t input annotation is not evidence that these ordinary map strings are wide strings.
2. Exact `m_iszWatch` (101e0ee0): test **signed** current count against16. If count<16, AllocString10223054(K.value), then append its EAX result as described below. Otherwise emit the non-warning limit diagnostic and return.
3. **Every other key**: same signed count check. If below16, call cdecl1011a760(cachedKey,localBuffer), then AllocString(localBuffer). The original K.value is ignored. The helper strips from the first `#`; even an empty resulting key is allocated. This path does not delegate to any base KeyValue handler. A name such as `m_iszWatch#1` follows this fallback and adds the key stem, not its value. No deduplication occurs.

Both append paths re-read M+184 **after allocation callback**, store `M+188+4*currentCount=EAX`, then INC DWORD M+184 and K.handled=1. The count is not revalidated after callback, and zero AllocString result is still appended. A negative count passes the signed limit check and indexes before the array. Aliased/corrupted object storage or reentrant mutations can change the index/count before publication. Buffer overflow is possible for a long unknown key before the first `#`; the cookie check occurs after copying/allocation/stores and does not provide an input bound.

Limit paths do not set or clear K.handled. Both call cdecl AlertMessage1022303c with six DWORD arguments/cleanup24:

`(1, format, cachedKey, S+freshV.classname, S+freshV.targetname, 16)`.

Exact-key format101e0eec: `%s: Too many targets for %s "%s" (limit is %d)\n`.
Fallback format101e0f1c: `WARNING - %s: Too many targets for %s "%s" (limit is %d)\n`.

All three return sites validate the cookie via1013dbb3. EAX is not a documented success indicator; K.handled and stored fields are the explicit outputs. No base-field recovery/default initialization follows from this wrapper.

## 10112750 — Think

Thiscall `(M)`, no args, plainRET. First call fresh vptr.virtual8(M,rawfloat0.1=`3dcccccd`). Only **after scheduling** snapshot `old = freshV.spawnflags &0x200` into EDI. Call evaluator(M,NULL), test full EAX, and set/clear bit0x200 in **fresh post-evaluation V**. Other flag bits survive this OR/AND.

Then reload M.pev and its flags, compare new0x200 against the pre-evaluation snapshot. If unchanged, return. If rising and flag0x02 set, return. If falling and flag0x04 set, return. Otherwise call existing10102930 with ECX=M and **three stack DWORDs** `(activator=M, type, value=+0f)`, calleeRET12. Type=3 when current flag0x01 is set; otherwise type1 on rising, type0 on falling. The native pushes the missing activator even where saved C lists only type/value.

The remembered bit is written before suppression checks and before dispatch. Suppressed transitions still update it. Controls come from flags after evaluator; scheduler mutations precede both the old-state snapshot and evaluation. No rollback occurs if dispatch fails or mutates watcher/targets. Existing output helper can delay, killtarget or invoke targets and supplies its own caller semantics; this wrapper does not replace those with a direct Use. It also does not test master, output target or count itself. Once Think is called, it schedules again even if output target is later cleared. Exceptions/reentrant recursion/lifetime are not guarded.

## 10110ab0 — Spawn

Thiscall `(M)`, no args, plainRET. Write `[currentV+10c]=0` (SOLID_NOT); reload V and test raw target handle1cc. Nonzero target→fresh vptr.virtual8(M,rawfloat0.5=`3f000000`); zero→return. A nonzero handle to an empty string still schedules. No movetype/effects/state/count initialization, immediate evaluation, parent Spawn or allocation occurs here. Spawn does not prime bit0x200 from current evaluator state.

## 1010e9d0 — ObjectCaps

Thiscall `(M)`, no args, plainRET/fullEAX0. Load M+14 into ECX. If nonNULL, call that object's vptr+40 with this=attachedObject, no stack args; ignore its return. Finally XOR EAX,EAX unconditionally. Effects of the optional virtual call are preserved, but no caps bits are inherited. This is not equivalent to deleting the call and returning0. Null attached pointer skips it.

## Limits and reconstruction implications

These seven bodies now have complete static contracts, not reconstructed/compiled source equivalence. Numeric parser/CRT exceptional behavior, native engine lookup and scheduler timing, concrete target GetState implementations, delayed target lifetimes and map reachability remain dependencies. The exact branch order must be retained: missing entries skipped, logic4/5 cardinality rather than parity, dynamic count/logic, both getters freshly evaluated, unknown keys as target names, and cached0x200 used only by transition polling.
