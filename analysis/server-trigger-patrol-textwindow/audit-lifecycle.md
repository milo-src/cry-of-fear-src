# PASS265: independent native lifecycle and class identity audit

Original server `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and bounded objdump instructions read for eight lifecycle bodies below; every decoded byte compared to original PE mapping. Original DLL never loaded/executed. Addresses and offsets hex; export ordinals decimal. No game, resource, catalog or historical packet changes.

## Identity, exact boundaries and pending scope

`101159f0` is CTriggerSetPatrol Use, export `trigger_startpatrol`, not ChangeEnemy. Factory10108910 allocates f0 and writes vptr101e3538. COL10201ef8 DWORDs=(0,0,0,1021fc88,10201f0c); TypeDescriptor1021fc88 is `.?AVCTriggerSetPatrol@@`. CHD10201f0c=(0,0,3,10201f1c). BCA10201f1c contains descriptors10201f2c/101f85f0/101f83c4, respectively CTriggerSetPatrol/CBaseDelay/CBaseEntity. Their types1021fc88/1021c668/1021c59c, contained-base counts2/1/0, PMD=(0,-1,0), attributes40h. Native bounded table is 11ch bytes/71 entries; next DWORD69725443 begins `CTriggerSetPatrol` literal. All71 entries compared to actual CBaseDelay vptr101a3478: six differences only, +2c10111180 Spawn, +341010d820 KeyValue, +3810110210 Save, +3c1010f930 Restore, +401010ea70 ObjectCaps, +e8101159f0 Use.

`10115a60` is CTriggerTextWindow Use, export `trigger_textwindow`, not a generic client-command entity. Factory10108a30 allocates dc and writes vptr101e4318. COL102021c0 DWORDs=(0,0,0,1021fdb0,102021d4); TypeDescriptor1021fdb0 is `.?AVCTriggerTextWindow@@`. CHD102021d4=(0,0,2,102021e4). BCA102021e4 contains102021f0/101f83c4, types1021fdb0/1021c59c, contained counts1/0, PMD=(0,-1,0), attributes40h. Direct base is CBaseEntity, not CBaseDelay. Correct CBaseEntity reference vptr is **101a2360**, COL101f8398, TypeDescriptor1021c59c `.?AVCBaseEntity@@`; COL raw `0000000000000000000000009cc52110ac831f10`. Reference101df4f0 belongs to CInfoMoveWith and must not be used as the CBaseEntity table. Comparing all71 entries against101a2360 gives exactly two differences: +401010ea80 ObjectCaps versus base1000df20; +e810115a60 Use versus base1000e2e0. No own Spawn/KeyValue/Save/Restore: inherited1000e220/1000dba0/10018000/10017f30 already reviewed. At TextWindow+11c=101e4434 is next COL pointer1020220c, not a class literal or extra method.

Complete primary scope is **12 existing PENDING records /714 bytes**: SetPatrol eight/471 bytes and TextWindow four/243 bytes. This independent lifecycle audit covers eight bodies/331 bytes; two Use bodies and two persistence bodies belong to separate independent audits. Class identity does not reclassify inherited helpers as newly reviewed.

|Entry|End exclusive|Bytes|Meaning|Native SHA256|
|---|---|---:|---|---|
|10108910|1010896c|92|SetPatrol factory|50077e0bffe0d2398d5898474296e37d2aeca14de71f11846e2906847a031682|
|10108a30|10108a8c|92|TextWindow factory|6a3a3221e34170bbe9670a20caf578efd34d46cc865467eec4866610422b0cfb|
|1010d820|1010d888|104|SetPatrol KeyValue|5008e0372757e848e8f6e04db2587cf578b50e076169313e8e0e3ec772acd211|
|1010ea70|1010ea7f|15|SetPatrol ObjectCaps|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|
|1010ea80|1010ea8f|15|TextWindow ObjectCaps|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|
|10111180|10111183|3|SetPatrol Spawn|b6cbececf1b07e74f37d57710c68c31f0b92cb08d51093252b321b07542e177b|
|10115fb0|10115fb5|5|trigger_startpatrol export, ordinal798|aec99ee8aed476489708d0c14671415a7a84c733de2bbd2bf1f94ec0876535ab|
|10115fe0|10115fe5|5|trigger_textwindow export, ordinal803|4f6ff6b7073f56da5ecf1d81e7534162c48297d20153bdfedfa42788d6435a10|

Other independently assigned primary bounds:1010f930..1010f961 Restore49;10110210..1011026f Save95;101159f0..10115a5c Use108;10115a60..10115ae3 Use131. All12 checked PENDING in FUNCTION_CATALOG before integration.

## Factories and exports

Both factories are cdecl(entvars*V), plain RET, EAX existing/new object; saved C void declaration loses result. ESI preserves V, EBP frame preserved, caller stack argument reused for intermediate V/result. NULL input calls engine CreateEntity cell10222f9c, index21 decimal, no arguments. A nonNULL returned edict yields V=edict+80h. NULL leaves ESI0 then attempts read[20c]: not graceful failure. NonNULL input skips entity creation. Read edict=[V+20c]; if nonNULL and edict.private7c nonNULL, return existing EAX without checking vptr/class, rewriting pev, allocation or Spawn.

Otherwise PvAllocEntPrivateData cell10223044(edict,size), two cdecl arguments/cleanup8, even if edictNULL. Sizes are f0 for SetPatrol and dc for TextWindow. Result is stored in caller argument slot. Success writes concrete vptr then object+4=savedV; no constructor/base-constructor, field defaults, zero-fill, classname assignment or Spawn. AllocationNULL zeroes EAX and still writes savedV to[4]: native fault, not return0. Bad creation reads10108931/10108a51 and bad allocation stores10108966/10108a86. Ghidra `iRam00000004` merges the existing-private branch incorrectly; native existing-object branch skips the bad write. Engine allocation/attachment/initialization and object lifetime remain external contracts.

Exports are actual five-byte E9 tails, not separate expanded factory implementations:10115fb0 bytes `e95b29ffff` ->10108910;10115fe0 bytes `e94b2affff` ->10108a30. Cdecl input/result/caller cleanup are inherited unchanged. Export ordinals verified from original PE name/ordinal/function arrays:798 and803 respectively.

## SetPatrol KeyValue1010d820

thiscall(M,K), RET4, EDI saves M/ESI saves K. K+4 key, K+8 value, K+c handled. Inline unsigned-byte full NUL strcmp reads exact original literal101dfe28 `m_iszPath`, two-byte loop, case-sensitive. No alias, prefix, case folding, length bound or NULL guards. It is an entity path-name setting; no disk-file operation follows.

Match calls cdecl AllocString10223054(rawK.value), cleanup4. Full EAX (including0/high-bit) stored M+ec at1010d867, then K+c=1 at1010d86d. Saved M/K survive callback; field-before-handled ordering matters for aliasing. No numeric parsing, pool conversion, old string release or success check. No target lookup, route building or enemy mutation in this body. Mismatch passes original K and this to direct CBaseDelayKeyValue101023c0 at1010d87d; callee cleanup4 then wrapper RET4, no local forced handled/status. Prior server-queue-b contract supplies delay/killtarget delegation and1000dba0 fallback. EAX is incidental rather than a normalized Boolean.

## ObjectCaps1010ea70 and1010ea80

Both identical15-byte thiscall/no-stack-args bodies: load linked pointer[ECX+14]; if nonNULL call its fresh virtual+40 with linked pointer as ECX; then XOR EAX,EAX and RET. Callback result/mask discarded, but callback side effects preserved. Zero return on all normal paths, no capability OR/AND or DONT_SAVE flag. Linked type not proven; no self-cycle, null-vptr or callback-lifetime protection. No M reread after callback. These are not side-effect-free constant-zero functions.

## SetPatrol Spawn10111180

Exactly C20000 RET0, three bytes. No calls, object/global reads or writes and no EAX initialization. Cannot infer clearing path, registering callbacks, scheduling Think, target firing or default initialization. TextWindow uses already-reviewed shared1000e220 with same no-op bytes; not an additional own Spawn record.

## Reconstruction limits

Original bytes establish ABI/order/pointer behavior, table ownership and linkage. They do not prove allocator zeroing, runtime entity liveness, complete engine callbacks, UI behavior or original game equivalence. No fresh native fixture assigned for these lifecycle bodies; independent Use/persistence fixtures elsewhere are bounded and do not execute the DLL. Support helpers already reviewed are reused without recounting.
