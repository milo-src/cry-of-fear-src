# Linked virtual callback — numeric result variants

Three complete pending local server bodies, **74 bytes / 29 instructions**:

| Entry | Bytes/instructions | Numeric result after normal callback return |
|---|---|---|
|10078510|28 / 11|`(callbackEAX & 2) | 8`; NULL link gives10|
|100b3ea0|28 / 11|`(callbackEAX & 2) | 8`; NULL link gives10|
|100b2c90|18 / 7|16, whether linkNULL or callback returned|

Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`, read as data only. Full bytes, native disassemblies and canonical source hashes are retained per entry. No indirect target implementation is reviewed anew.

## Selection and identity limits

Before integration, canonical8000-file scan with catalog4516 reviews found10 full28-byte matches of already reviewed1001e610; eight were already reviewed, leaving10078510 and100b3ea0. It found five full18-byte matches of already reviewed1001e660; four were already reviewed, leaving100b2c90. `scope.json` freezes all matching address lists, selected sources/hashes and catalog SHA. Replay uses that scope after catalog changes. Existing anchor disassemblies are included solely as context, not additional review credit.

No owning class, original field/method name, named capability constant or runtime caller is inferred from identical code. The existing anchor packet's class identities do not transfer to these three entries just because bytes match. This inventory covers the canonical saved corpus, not all possible executable addresses.

Separate [native ownership links](links.md) establish `10078510` in CSuicider,
`100b2c90` in CRecharge, and `100b3ea0` shared by CCycler, CGenericCycler and
CCyclerProbe tables. Four decoded factories corroborate concrete vptr stores;
the CCycler table has no established factory store in this bounded investigation.
The catalog names CSuicider_ObjectCaps, CRecharge_ObjectCaps and
CyclerFamily_ObjectCaps are analytical labels with these binding limits.
Supporting factories do not receive additional REVIEW credit.

## Shared linked-call prefix

Read DWORD[receiverECX+14] once, replacing ECX with link L. If L==NULL, skip virtual dispatch. Otherwise load L.vptr, then call slot40 with ECX=L and no explicit arguments pushed. CALL writes its normal return address to stack. There is no local frame, own nonvolatile-register write or own object/global store. Invalid receiver, L, vptr or slot pointer is not safely validated; callbacks can have side effects, fault or not return.

After callback return neither receiver/link nor vptr is reread. The meaningful callback must remain even when its result is masked or discarded. There is no allocation/free/second call or rollback. The wrapper promises the described EAX result only on a normal return path, not survival of arbitrary invalid pointers or callbacks.

## 10078510 and100b3ea0 — mask2 then OR8

Each is byte-identical to1001e610:

`8b491485c9740c8b01ff504083e00283c808c3b80200000083c808c3`

NonNULL path calls link.virtual40, ANDs returned full EAX with2, then ORs8 and plainRET. This yields exactly8 if bit1 is clear, or10 if bit1 is set. Other bits, including sign/high bits, are discarded; this is not a truthiness conversion. In particular callbackEAX=0 or1 gives8;2,3 orffffffff gives10.

NULL path loads EAX=2, ORs8, plainRET: result10. **Missing link and callback-returned zero therefore differ** (10 versus8). No callback runs on the missing-link path. Final AND/OR operations affect arithmetic flags; no flag-preservation guarantee exists. Both exits are plainRET, with no RET-immediate explicit-argument cleanup. No additional symbolic meaning for bits2 or8 is claimed here.

## 100b2c90 — discard result and return16

Byte-identical to1001e660:

`8b491485c974058b01ff5040b810000000c3`

Both NULL and normal callback paths reach MOV EAX,10h then plainRET. Callback result is ignored; the callback itself remains observable. This cannot generally be replaced with a constant-return stub. No other numeric mask or clamp occurs.

MOV does not set flags. NULL path retains flags from TEST ECX,ECX; nonNULL path retains the callback's resulting flags (the local MOV/RET do not overwrite them). This is not a promise to preserve incoming caller flags. The same incoming register/stack and pointer validity boundaries as the shared prefix apply. There is no RET-immediate cleanup or own explicit-argument load; actual dispatch signature requires separate caller/class evidence.

## Verification

`python -B -X utf8 analysis/server-linked-capability-variants/capture.py --verify` checks original DLL hash, exact frozen-source hashes and saved boundaries, equality to the two anchor byte strings, full contiguous disassembly and instruction counts. It retains separate addresses rather than collapsing duplicate code into one identity. The selection catalog is provenance; it is not required to remain unchanged during replay.

These are complete local static reviews. No DLL loading/execution, instruction-interpreter tests, game/visual tests, source restoration or deployment is claimed. Indirect target behavior, runtime ownership/lifetime, private symbols, symbolic bit meanings and runtime reachability remain unresolved by this packet. Static class bindings are separately established by links.json. No game source/resources or catalog files are edited by the authoring step.
