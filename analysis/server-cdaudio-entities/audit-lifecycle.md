# PASS267 CDAudio entities: independent lifecycle/identity audit

Original server `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C and every native instruction read for seven lifecycle bodies,375 bytes. All decoded byte rows matched original PE section mapping. No DLL/game execution, builds, commits, resource or historical-packet changes. Companion JSON preserves exact source hashes/ranges, original ASM, raw RTTI/tables/descriptors and export metadata. Addresses/offsets hex; ordinals decimal; ends exclusive.

## Trigger identity and own methods

Factory10107f50..10107fac,92 bytes,size180,vptr101e1b24. COL102017fc/type1021fa28 `.?AVCTriggerCDAudio@@`; CHD10201810/BCA10201820 count6. Chain: CTriggerCDAudio→CBaseTrigger→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity, contained counts5..0, PMD(0,-1,0), attr40h. Base descriptors1020183c/102016cc/101f8694/101f8640/101f85f0/101f83c4 respectively.

Correct reference CBaseTrigger vptr101e1640,COL10201690,type1021f9ac. All72 entries compared; table size120h, followed at101e1c44 by `TriggerCDAudio - Track %...`, not a method. Exactly three own virtual overrides:

| Slot | Entry..end | Bytes | Base |
|---|---|---:|---|
| +2c Spawn |10110b70..10110b75|5|1000e220|
| +e4 Touch |101130e0..10113101|33|1000e2b0|
| +e8 Use |10113b50..10113b58|8|1000e2e0|

No own KV/Caps/Save/Restore override. Spawn is a true5-byte tail JMP, not expanded InitTrigger implementation. Export `trigger_cdaudio`,ordinal765,10115e00..10115e05,tail10107f50. Direct helper1010eb60..1010eb86=38 bytes belongs to separately audited activation logic.

## Target identity and own methods

Factory10107e30..10107e8c,92 bytes,sizeDC,vptr101e1c8c. COL10201858/type1021fa48 `.?AVCTargetCDAudio@@`; CHD1020186c/BCA1020187c count3. Chain CTargetCDAudio→CPointEntity→CBaseEntity, descriptors1020188c/101f8430/101f83c4, contained counts2/1/0, PMD(0,-1,0),attr40h.

Correct CPointEntity reference vptr101a249c,COL101f8468,type1021c5d4. All71 entries compared; size11ch,next DWORD at101e1da8 is102018a8 next COL. Exactly four differences:

| Slot | Entry..end | Bytes | Base |
|---|---|---:|---|
| +2c Spawn |10110ae0..10110b1c|60|10102c40|
| +34 KeyValue |1010cb40..1010cbb4|116|1000dba0|
| +e0 Think |10112800..101128a3|163|1000e2a0|
| +e8 Use |10113b40..10113b48|8|1000e2e0|

ObjectCaps1000df40 is inherited CPointEntity and already REVIEW, not a new own body. No own Save/Restore/extra serialized field or base-delay storage implied. Export `target_cdaudio`,ordinal755,10115d90..10115d95,tail10107e30. Direct helper1010eaa0..1010eabf=31 bytes; common dispatcher1010eac0..1010eb5b=155 bytes assigned separately.

Full natural family is14 previously PENDING address records/811 bytes (existing FUNCTION entries with no REVIEW blocks). This report fully audits only seven lifecycle bodies/375 bytes. Touch/Use/Think, two activation helpers and dispatcher have separate full audits; their identity/ranges in JSON do not claim independent full review here.

## Factories and exports

Both factories cdecl(entvars*V),plain RET,EAX existing/new object. ESI caches V; EBP preserved. NULL input calls CreateEntity engine cell10222f9c,index21 decimal,noargs; nonNULL edict→V=edict+80h. NULL creation leaves ESI0 then attempts read[20c] (Target10107e51/Trigger10107f71). Read edict=[V+20c]; nonNULL edict.private7c returns existing object immediately, no class/vptr check, pev replacement, allocation, Spawn or field initialization.

Otherwise PvAllocEntPrivateData10223044(edict,size),two cdecl args/cleanup8,even if edictNULL. Target sizedc/Trigger180. Caller stack argument slot reused for V and allocator result. Success writes only concrete vptr and object+4=savedV. AllocationNULL sets EAX0 and still writes savedV to[4] (Target10107e86/Trigger10107fa6), not a graceful failure. Ghidra `iRam00000004` merges the existing-private path incorrectly; native existing branch skips the bad write. No constructor/base-constructor,zero-fill, track/radius defaults, engine attachment guarantee or Spawn. Saved C void signature loses native EAX return.

Export native tails: Target10115d90 `e99b20ffff`→10107e30; Trigger10115e00 `e94b21ffff`→10107f50. Five bytes each; ABI/result inherited from factory, no own RET or duplicate allocation. Original PE exports independently verified names/ordinals755/765.

## Target KeyValue1010cb40

thiscall(M,K),RET4,116 bytes. EDI preserves M,ESI preserves K. K+4 key,K+8 value,K+c handled. Full inline unsigned-byte NUL strcmp with exact literal101c19b0 `radius`, two-byte loop,case-sensitive. No alias/prefix/case folding or NULL guard. Recognized key pushes rawK.value to cdecl numeric wrapper1016f5ec,cleanup4. Existing server-env-sound independently pins this19-byte wrapper and narrow-string(value,NULL) forwarding to1016da44; Ghidra wchar_t* annotation is not proof of wide input. Complete CRT locale/error/overflow parsing remains external.

After numeric callback, fresh M.pev is loaded into EAX before rounding. FSTP DWORD[EBP+8] rounds x87 result to float32 and overwrites caller K argument slot; MOVSS copies to freshpev+148. Then original K+c=1. The original K in ESI survives stack overwrite and callback; field store occurs before handled, relevant to aliasing. Neither negative/NaN/Inf values nor parsing errors get local validation/clamp/default. No scheduling, track parsing, message sending or memory allocation occurs here. EAX incidental; not a normalized status.

Unknown key directly calls1000dba0 CBaseEntity KeyValue with original M/K,callee cleanup4 then ownRET4. It does not delegate to CBaseDelay, force handled or parse radius on mismatch. Parent handler effects remain its own contract.

## Target Spawn10110ae0

thiscall/noargs,plain RET,60 bytes. In order: current M.pev.solid10c=0; reread M.pev then movetype108=0; reread M.pev then float32 scale148. No callback between those reads/writes; raw rereads still matter under pathological object/pev aliasing. COMISS(scale,+0 native101a1370)/JBE skips scheduling for ≤0 and unorderedNaN under masked invalid exceptions. Positive ordered value,including+Inf,dispatches fresh M.vptr+8 with one float32 argument1.0 bits3f800000 and ECX=M. Existing1000e1f0 forwards(delay,0) to10017110 parent-aware scheduler; no unconditional globals.time+1 assumption.

No CPointEntity Spawn/baseSpawn,InitTrigger,SetModel,no-draw flag,trace, player lookup,track dispatch or callback pointer assignment. No own default radius. EAX incidental; no postcallback object write. COMISS may fault on NaNs if invalid exceptions unmasked; no silent-total-NaN semantics claimed.

## Trigger Spawn10110b70

Exact5 bytes `e90bafffff`: tail JMP1010ba80 CBaseTrigger_InitTrigger, thiscall originalM/noargs. All local behavior is tail delegation; no additional helper call, callback assignment or track action. Expanded Ghidra C is inherited helper pseudocode and must not be counted as five-byte-thunk native implementation.

Existing server-trigger-physics/activation contracts describe InitTrigger: compares angles against writable shared vector, optional SetMovedir10102b80, solid1/movetype0,SetModel and showtriggers visibility behavior with callback freshness. Shared original vector is not assumed literalzero, nor does this class add extra hides. Helper is already REVIEW; do not recount or claim renderer/runtime visibility testing.

## Native field descriptors

Original PE descriptors, count1/flags0 unless otherwise stated:

| Address | Raw16 bytes | Meaning |
|---|---|---|
|1021ad20|0000000050521e104801000001000000|FIELD_FLOAT scale@148,name101e5250|
|1021ac90|0a00000088151e100c01000001000000|FIELD_INTEGER solid@10c,name101e1588|
|1021aca0|0a0000000c521e100801000001000000|FIELD_INTEGER movetype@108,name101e520c|
|1021adc0|00000000c4521e106401000001000000|FIELD_FLOAT health@164,name101e52c4|
|10211850|0b000000105f1a107c00000001000000|FIELD_FUNCTION type0bh=11 decimal,m_pfnTouch@7c,name101a5f10|

Thus Target radius is stored in repurposed pev.scale148; track wrappers use originalhealth164, and writingM+7c concerns touch-member callback, not the immutable derived virtualTouch table slot. Exact wrapper effects belong to separate helper/control reports. Native descriptors take precedence over portable SDK offset guesses.

## Boundaries

No own persistence wrappers are newly present in these classes; inherited object/entvars persistence may still save repurposed fields. The factories do not prove allocator zeroing, runtime lifetime or valid entvars. Helpers/scheduler/CRT/renderer/music playback behavior remain linked evidence rather than inferred success. Machine JSON distinguishes full lifecycle audit from coordination-only metadata. No fixtures or runtime verification of these seven lifecycle bodies are claimed here.
