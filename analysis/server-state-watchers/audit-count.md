# PASS271 — CWatcherCount controls

Static audit of the original server DLL, not a reconstruction or gameplay test. Read all four canonical saved C bodies and every native instruction. Independent PE section mapping confirms every objdump byte, without loading or executing the DLL. The companion JSON preserves complete bytes, assembly, individual native/C hashes and descriptor evidence.

Original: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

| Entry | End exclusive | Bytes | Role |
|---|---|---:|---|
| 10111240 | 1011125b | 27 | Spawn |
| 1010ea90 | 1010ea9f | 15 | ObjectCaps |
| 1010b630 | 1010b640 | 16 | GetState |
| 10112dd0 | 10112f55 | 389 | Think |

Total: 447 bytes, 132 decoded instructions. Catalog status before this pass: three small methods unreviewed; Think had a symbol, not a completed REVIEW. Lifecycle identity is independently documented by `p271_lifecycle.md`: vptr 101e0f5c, CWatcherCount → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity. The four slots are +2c, +40, +5c, +e0 respectively. Save/Restore are inherited and are not new work here.

Notation: M is the original receiver, V is its current `[M+4]` entvars, G is `[10223188]`, S is `[G+98]` string pool. Native descriptor proofs remove ambiguity from portable SDK layouts:

| Descriptor | Type | Name pointer / name | Offset | Count / flags |
|---|---:|---|---|---|
| 1021ae30 | 10 INTEGER | 101e5308 / impulse | 188 | 1 / 0 |
| 1021add0 | 0 FLOAT | 101e52cc / frags | 168 | 1 / 0 |
| 1021afc0 | 17 SOUNDNAME | 101e53e8 / noise | 1ec | 1 / 0 |

## Spawn 10111240

Thiscall, no stack arguments, plain RET. Loads the initial V, prepares float `0.5` (3f000000), writes V.solid(+10c)=0, then calls the current virtual +8 with M and that one float argument; the callee consumes four bytes. Scheduling observes the solid write. There is no post-callback write, explicit count initialization, latch clear, model assignment, InitTrigger or relink in this body. In particular it does not clear flag 200 or 8000. Allocator behavior must not be substituted for an explicit Spawn initialization. EAX is only incidental callback output.

## ObjectCaps 1010ea90

Thiscall, no arguments, plain RET. Loads linked object `[M+14]`; if non-null, invokes that object's virtual +40 with the linked receiver. It then zeroes EAX, discarding the entire callback result. Thus it always returns zero while preserving possible callback side effects; no cycle or null-vptr guard exists here.

## GetState 1010b630

Thiscall, no arguments, plain RET. Returns `(V.spawnflags >> 8) & 2`, i.e. full EAX 2 if bit 200h is set and zero otherwise. It reads neither the count, the threshold, nor initialization flag 8000h. Think sets 8000h but does not update 200h: GetState must not be reconstructed as a threshold comparison.

## Think 10112dd0

Thiscall, no arguments, plain RET. ESI retains M; EDI is a DWORD counter.

1. Calls current virtual +8 with float `0.1` (3dcccccd) before enumeration or state reads.
2. Calls cdecl 10118590(NULL, S + fresh V.noise), two arguments and eight-byte caller cleanup.
3. While the return is non-null, increments EDI with native DWORD wrap, then calls 10118590(previous return, S + fresh V.noise). Both V and G/S are reread on every iteration, including after the scheduler. There is no zero-handle check, entity dereference, class/health/state filter, duplicate guard or traversal cap in this wrapper.
4. After the terminating null return, rereads V and flags; processes initialization/change logic below.
5. After every target callback, rereads `[M+4]`, converts signed EDI to float32 and stores it in current V.frags(+168).

10118590 has an existing target resolver contract in `analysis/server-targets/contract.md`: special-name handling plus targetname fallback. This caller does not use context-aware 10118500 and supplies no activator argument. Callback mutations can change the name/pool used for subsequent enumeration. Real engine traversal, pathological cycles and billions of iterations are outside the fixtures.

### First observation

If flag 8000h is clear, the body ORs it into current flags, then rereads V. If low-byte flag 1 is clear, it only stores the count. Otherwise it compares **signed EDI** with **signed V.impulse(+188)**: count < threshold selects netname(+1d4); count >= threshold selects message(+1d8), then fires the selected target. The latch write precedes firing. A callback can clear or replace it; there is no later latch reassertion or bit-200 update.

### Subsequent observations and exact float comparisons

Let p be the prior float32 frags, c be float32(signed EDI), and q be signed impulse. Native conversion uses MOVD/CVTDQ2PS and comparisons use COMISS, not x87.

`COMISS(c,p); JBE` sends both ordered c<=p and unordered comparison to the second comparison. `COMISS(p,c); JBE` then suppresses dispatch for equal or unordered values. Consequently a NaN previous frags suppresses firing and is replaced by the final count. Ordered c>p enters the increasing path; ordered p>c enters the decreasing path. Infinities follow those ordinary comparisons. Float32 rounding may hide integer count changes beyond exact float32 precision; signed conversion follows DWORD counter wrap.

| Change path | Optional target and native condition | Following target |
|---|---|---|
| c > p | netname, only if signed count < q **and** p >= float32(q) | noise1(+1f0) |
| p > c | message, only if signed count >= q **and** float32(q) > p | noise2(+1f4) |

These are the actual, suspicious native conditions. Increasing uses CMP/JGE then COMISS(p,float(q))/JB; decreasing uses CMP/JL then COMISS(float(q),p)/JBE. Under a stable normal monotonic signed-int-to-float32 conversion environment the optional conditions contradict their enclosing change conditions: count<q gives c<=float(q), incompatible with c>p>=float(q); count>=q gives c>=float(q), incompatible with p>c and float(q)>p. Do not silently reverse the comparisons to implement an imagined intended threshold crossing. The two optional event blocks are fully statically inspected; fixtures do not force impossible condition flags to reach them. This is not a claim about arbitrary hardware faults or changing FP environments.

### Dispatch ABI, order and callback freshness

All target sends call cdecl 10101ff0 with exactly `(S + selectedHandle, M, M, 3 /* TOGGLE */, +0.0f)` and twenty-byte caller cleanup. The activator and caller are M, not an enumerated entity. There is no handle-zero gate: S+0 can be passed. Helper EAX is ignored.

Optional netname/message dispatch, if reached, occurs before noise1/noise2. After an optional callback the method reloads V before reading the following target, and each dispatch reads current G/S. Without that optional callback, the existing V is used for the following handle. At the final store it always reloads V, so a callback replacing pev redirects the count write. A callback's frags change is overwritten by the local counter; its latch/other flag edits remain. Reentry can observe the old frags while initialization is already latched; there is no transaction, rollback or lock. Next-think scheduling already happened even when enumeration is empty, the count is equal, or old frags is NaN.

## Verification and limits

`p271_count_fixtures.py`: **1,635 cases / 110,863 instruction steps / 108 of 132 instructions exercised**. Four complete native bodies are byte-checked and interpreted using a pinned historical subset VM. The remaining 24 instructions are exactly the interiors of the two contradictory optional crossing-event blocks, not missing capture ranges. See `p271_count_fixtures.md` for the matrix, external mocks and ABI checks. This is bounded instruction evidence, not execution of the original DLL or proof of whole-engine/gameplay equivalence.
