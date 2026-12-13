# PASS264 — CTriggerChangeTarget / CTriggerChangeValue lifecycle audit

Original server DLL `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full original native and canonical saved C independently read for nine assigned bodies. Instruction/continuation bytes checked against original PE with contiguous bounds. Static only; no DLL/game execution, resources, catalog or historical packet changes. Only this report was written.

Addresses/offsets hex. M=private object, V=entvars, K=KeyValueData. Engine indices are explicitly decimal where given. C++ class/export names below are original RTTI/PE strings; method labels are analytical reconstructions.

## Identity, exact pending list and bounded vtables

| Class | Factory | Size | Vptr | COL | TypeDescriptor | Hierarchy descriptor / base array |
|---|---|---|---|---|---|---|
|CTriggerChangeTarget|10108070|f0|101e3c68|10202038|1021fd04|1020204c /1020205c|
|CTriggerChangeValue|101080d0|f0|101e3dd0|10202088|1021fd28|1020209c /102020ac|

COL five DWORDs respectively `(0,0,0,1021fd04,1020204c)` and `(0,0,0,1021fd28,1020209c)`. Exact type strings at TypeDescriptor+8 are `.?AVCTriggerChangeTarget@@` and `.?AVCTriggerChangeValue@@`. Both hierarchy descriptors contain signature0,attributes0,numBaseClasses3 and the listed arrays. Derived descriptors1020206c/102020bc point to respective types, containedBases2, PMD(0,-1,0),attributes40h. Shared base descriptors101f85f0→type1021c668 `.?AVCBaseDelay@@` (containedBases1) and101f83c4→type1021c59c `.?AVCBaseEntity@@` (containedBases0) have the same PMD/attributes. Native inheritance is CBaseDelay→CBaseEntity for both classes.

Both vtables have71 code pointers in a bounded11ch-byte run. Immediately following each is text `CTriggerChangeTarget` / `CTriggerChangeValue`, beginning DWORD69725443 (`CTri`), not an additional method. All71 entries compared to CBaseDelay vptr101a3478: Target differs in six slots; Value differs in five. Importantly, Value+2c remains inherited1000e220: there is NO own pending Value Spawn body.

| Slot / role | Target entry → end exclusive (bytes) | Value entry → end exclusive (bytes) |
|---|---|---|
|factory|10108070→101080cc (92)|101080d0→1010812c (92)|
|2c Spawn|10110c20→10110c23 (3)|inherited1000e220; not new primary|
|34 KeyValue|1010ce90→1010cef8 (104)|1010cf00→1010cf68 (104)|
|38 Save|1010ff70→1010ffcf (95)|1010ffd0→1011002f (95)|
|3c Restore|1010f770→1010f7a1 (49)|1010f7b0→1010f7e1 (49)|
|40 ObjectCaps|1010ea00→1010ea0f (15)|1010ea10→1010ea1f (15)|
|e8 Use|10114680→1011475a (218)|10114760→101147d3 (115)|
|export|10115e30→10115e35 (5)|10115e40→10115e45 (5)|

All11 differing own virtual bodies were PENDING in FUNCTION_CATALOG when checked; two factories and two exports give **15 primary records /1056 body bytes** across the full planned pass. Save/Restore/Use are identified here but audited by other workers, not claimed fully read by this lifecycle report. Other bounded slots match CBaseDelay exactly; no new destructor, Precache, Think or inherited helper record should be counted.

Original export directory independently read:

- `trigger_changetarget`: ordinal769 decimal, VA10115e30, bytes `e9 3b 22 ff ff`, tail target10108070.
- `trigger_changevalue`: ordinal770 decimal, VA10115e40, bytes `e9 8b 22 ff ff`, tail target101080d0.

## Full assigned-body hashes

Nine bodies total435 bytes; source paths `decompiled/server/partial-pass/functions/0xADDRESS.c`.

| Entry | SHA256 original native range |
|---|---|
|10108070|daf0fa3d1f33e4e00a0045e36d74f5886c49d4f5382ac460ed9aa624c22f48cc|
|101080d0|83f931c227229b433b7b904b043dd06039ea8fd7e3307d91b192b686db70ec41|
|1010ce90|e08da2742adccacbbebe2ccf39f44aa0c8c15ae195244eb2ee2d281000c387b9|
|1010cf00|c69d44425387bad0c0bf04aa703b5d4b43e5245c1c1886d25088f6e84175caa2|
|1010ea00|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|
|1010ea10|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|
|10110c20|b6cbececf1b07e74f37d57710c68c31f0b92cb08d51093252b321b07542e177b|
|10115e30|bddeb7a279436e60d98b1d5e0d7766a7ac9f3d323501f6f9b8b29fd79d67f95e|
|10115e40|2a29301318d589c54dd7a8ad1cafa83edb03d0c56e6eab6ecb164ad4e7f6760b|

## Factories10108070 /101080d0

Same complete92-byte flow shape, independently checked, differing in installed vptr. One cdecl entvars* argument, plain RET. ESI saves V; caller argument slot is rewritten during processing. EAX returns existing/new private pointer on normal success, despite void Ghidra declarations.

1. NonNULL V skips CreateEntity. NULL V calls engine CreateEntity slot10222f9c (zero args; index21 decimal); nonNULL edict gives V=edict+80h. Null result leaves V0 and does NOT return safely: next native read is[NULL+20c].
2. Load edict=[saved V+20c]. If edict nonNULL and edict.private7c nonNULL, return that existing private pointer unchanged. No class/vptr check, pev refresh, reinitialization, allocation or write to address4 occurs on this existing-private branch.
3. Otherwise pass `(edict,0xf0)` to engine PvAllocEntPrivateData slot10223044, two cdecl DWORD arguments/ADD ESP8. Even NULL edict is forwarded; no local rejection. Result pointer overwrites caller argument slot.
4. NonNULL result: write concrete vptr (Target101e3c68 /Value101e3dd0), then result.pev+4=saved V, return EAX pointer. No constructor/base-constructor call, Spawn, KeyValue, zeroing, callback setup or field ec initialization. Do not infer allocator zero-fill from these wrappers.
5. NULL result: XOR EAX,EAX then MOV[EAX+4],ESI. Native attempts write address4, not clean return0. Target fault site101080c6, Value10108126. Failed CreateEntity read sites10108091/101080f1. An evidence-preserving model retains these bad-pointer paths; a deliberate repair would be a separately labeled behavior change.

Callee-saved ESI/EBP and stack restored on normal returns. Factory uses saved V after allocator, not a freshly recomputed engine pointer. Ghidra `iRam00000004` is associated with genuine allocation-failure store; its merged C expression falsely suggests a store on existing-private success. New private storage attachment/zeroing and CreateEntity behavior belong to engine contracts.

## Export thunks10115e30 /10115e40

Each is exactly one E9 tail JMP to its factory, preserving caller return address/stack. No own CALL/RET, allocation, Spawn or Use. Inherits factory's one-argument cdecl interface and observed result/failure paths. Export C expands factory logic and is not evidence of a second independent allocation implementation. No additional primary bodies beyond these two5-byte thunks.

## KeyValue1010ce90 /1010cf00

Each thiscall(M,K), RET4,104 bytes. M saved EDI, K saved ESI. K+4 is key pointer, K+8 value pointer, K+c full DWORD handled flag. Exact recognized literals from original PE:

| Class/body | Literal address | Exact key | Destination |
|---|---|---|---|
|Target1010ce90|101dfea4|m_iszNewTarget|M+ec|
|Value1010cf00|101dfeb4|m_iszNewValue|M+ec|

One inline complete case-sensitive strcmp loop, unsigned bytes, two bytes per loop. No prefix matching, case folding, alias `newtarget`/`newvalue`, numeric parse or special empty-key handling. Null K/key is not guarded; value pointer is not dereferenced by wrapper but is forwarded unchecked when recognized.

Matched key: push raw K.value, call engine AllocString10223054, ADD ESP4, store complete returned EAX into M+ec, then write K.handled=1. The stored field is engine string_t; no pool-base arithmetic, copying, resource lookup or successful-nonzero requirement. Zero/high-bit return is still stored and marked handled. Previous string ID is overwritten without a local free. M/K saved across callback; destination store precedes handled flag. No target entity mutation happens in KeyValue itself. Allocation callback may affect state, but it does not change retained destination M/K pointers.

Unknown key: push original K, restore ECX=M, call CBaseDelay_KeyValue101023c0 (callee RET4); then restore own registers and RET4 consumes outer argument. No local change to M.ec or K.handled before/after delegation. Existing catalog REVIEW and `analysis/server-queue-b/contract-extra.md` cover base delay→M.dc, killtarget→M.e0 and further delegation to1000dba0. Base behavior is reused, not counted as new. Return EAX is incidental allocator/base result; no normalized Boolean success API.

KeyValue functions themselves say only what string is stored. Full semantics of changing target/value at runtime belong to separate Use bodies; do not infer direct engine entity KeyValue calls, parsing or iteration from these storage wrappers.

## ObjectCaps1010ea00 /1010ea10

Two complete identical15-byte wrappers, thiscall(M), no input stack args, plain RET. Read linkedObject=M+14 into ECX. If nonNULL, load vptr=[linkedObject] and call virtual40 on that object with no stack arguments. Then XOR EAX,EAX and RET regardless of returned child mask. No OR/AND, cached result, post-callback M read or propagated child mask.

Zero result is guaranteed only on normal return. Callback side effects remain observable; wrapper is not replaceable by bare return0 if linkedObject exists. Linked pointer type is not established by this body alone. No null-vptr guard, self-cycle protection or local exception handling. ECX is volatile and cannot be promised restored after callback. With null linked pointer, no callback/vtable read occurs. Do not infer save exclusion from zero caps or mark this as DONT_SAVE flag; it is full mask0.

## Spawn10110c20 and inherited1000e220

Target own Spawn10110c20 is `c2 00 00` RET0: no reads/calls/stores, no EAX initialization. Called through virtual2c with no stack args. It does not initialize new target, classname, solid, delay, model, nextthink or callbacks.

Value has NO own override: slot2c is inherited1000e220, whose complete support body was also reread and is identical RET0. Already-reviewed `analysis/server-entity-predicates/contract.md` records that shared no-op. It is not a new primary/file to count. Neither class's Spawn establishes a default string_t; state depends on allocator/map KeyValue/Restore or prior contents.

## Boundaries for reconstruction

RTTI/export/class ownership and nine full lifecycle wrapper bodies are established, with15 pending primary records identified for combined pass. No engine allocations were executed; no original source symbols beyond RTTI/exports/strings are claimed. Inline strcmp input validity, engine AllocString intern storage and callbacks remain external assumptions. Value and Target have one extra DWORD at ec within sizef0; concrete source member layout, field initialization invariants and all runtime Use/save semantics require their separate contracts. Do not invent a Value Spawn or count inherited shared helpers again.
