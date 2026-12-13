# PASS266 CTriggerOnSight: lifecycle and native ownership

Static original-only audit. Binary `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C and every original decoded instruction read for the four lifecycle bodies; bytes matched through section-based PE mapping. No DLL execution, game/resource changes, builds or commits. Companion `p266_lifecycle.json` stores exact original bytes, full bounded objdump for lifecycle, source paths/hashes, RTTI/raw metadata and all candidate ranges. Ends are exclusive; addresses/offsets hex and export ordinal decimal.

## Identity and owned method boundaries

Factory10108670 allocates ec, writes vptr101e2f58. COL10201d38, TypeDescriptor1021fbe8 `.?AVCTriggerOnSight@@`; CHD10201d4c, base-array10201d5c, count3. Own base descriptor10201d6c has type1021fbe8, contained bases2, PMD(0,-1,0), attr40h, hierarchy10201d4c. Inherited descriptor101f85f0 is CBaseDelay (type1021c668, contained1, PMD0/-1/0, attr40h);101f83c4 is CBaseEntity (type1021c59c, contained0). All71 bounded vtable entries compared to actual CBaseDelay101a3478: exactly four differences below. Next DWORD after11ch is ASCII `trig` at101e3074, beginning `trigger_onsight can't find player!?\n`, not another method.

| Slot | Own entry | End | Bytes | Baseline |
|---|---|---|---:|---|
| +2c Spawn |10110f80|10110ff3|115|1000e220|
| +40 ObjectCaps |1010ea50|1010ea5f|15|1000df20|
| +5c state query |1010b600|1010b624|36|1000d9e0|
| +e0 Think |101129a0|10112a94|244|1000e2a0|

No own KeyValue, Save, Restore or Use overrides. Slots+34/+38/+3c remain CBaseDelay101023c0/10102ac0/10102850; no own save descriptor inferred. Scheduling slot+8 remains1000e1f0, and+4=10017110. Export `trigger_onsight` ordinal792, VA10115f60, tail to10108670. Factory10108670..101086cc=92 bytes; export10115f60..10115f65=5.

Direct-call class chain adds predicate10109a20..10109c36=534 bytes and selector10115b30 with **two canonical ranges**10115b30..10115c2b=251 plus10115c30..10115c7d=77, total328. The gap10115c2b..10115c30 is not body evidence. Thus full class pass is8 PENDING records /1369 original bytes. All8 have FUNCTION but no corresponding REVIEW block at audit time. This lifecycle audit covers only factory/caps/Spawn/export, four records/227 bytes. Control/predicate/selector full audits are separate; JSON identity/ranges do not assert their complete analysis here.

## Factory10108670 and export10115f60

cdecl(entvars*V), plain RET, EAX existing/new private pointer; saved void pseudocode loses result. ESI caches V. NULL V calls CreateEntity engine cell10222f9c, index21 decimal, no arguments; nonNULL edict produces V=edict+80h. NULL creation leaves ESI0 then attempts read[20c] at10108691. Read edict=[V+20c]; if edict and private7c nonNULL, return existing EAX without checking class/vptr, replacing pev, allocating or spawning.

Otherwise PvAllocEntPrivateData10223044(edict,ec), two cdecl arguments/cleanup8, even with NULL edict. Original caller argument slot is reused for V and allocator result. Successful allocation writes only vptr101e2f58 and object+4=savedV; no constructor/base constructor, zeroing, spawnflags/default angle, scheduling or Spawn call. AllocationNULL forces EAX0 and still writes savedV to[4] at101086c6: not safe return0. Ghidra `iRam00000004` incorrectly merges existing-private branch with that invalid write; native existing branch jumps directly to epilogue.

Export native bytes `e90b27ffff`, five-byte JMP10108670, inherits cdecl stack/result semantics with no separate RET or allocation. Export name/ordinal verified from original PE name/ordinal/function arrays. Expanded C export is not a second independent implementation.

## ObjectCaps1010ea50

thiscall/no-stack-args, plain RET,15 bytes. Load linked pointer M+14; if nonNULL invoke linked fresh virtual+40, ECX=linked. Finally XOR full EAX,EAX. Callback side effects remain despite ignored capability result. No capability OR/AND, DONT_SAVE flag, self-cycle/null-vptr guard, or M reread after callback. Linked concrete class/lifetime not established by this body. This is not a side-effect-free constant-zero function.

## Spawn10110f80

thiscall/no-stack-args, plain RET,115 bytes. ESI caches M. Initial V=[M+4]. If V.target1cc==0 AND V.noise1ec==0, OR V.spawnflags1a4 with10000h, preserving other bits; no schedule callback. Otherwise dispatch M.fresh virtual+8 with exactly one float32 argument bits3f800000 (1.0), retaining this in ECX. It does not clear an already-set10000h bit on this path and does not assign m_pfnThink itself. Concrete slot8=1000e1f0 forwards(delay,0) to slot4=10017110, the existing parent-aware scheduler. Do not equate this call unconditionally with gpGlobals.time+1; movetype/parent scheduler choice remains shared contract.

After the branch/callback reread M.pev into ESI, then load float32[V+1b4]. Thus scheduler mutation of M.pev affects subsequent angle input/output. Compare via COMISS against native float zero101a1370; JBE skips angle conversion for negative, signed zero, or unordered under masked-invalid ordinary mode. COMISS may raise invalid on NaNs if FP invalid is unmasked; no silent total-NaN safety is claimed. Skipping leaves prior V+164 unchanged. Positive infinity passes comparison; no angle maximum, finite check or clamp exists.

For positive ordered input, MULSS with float32 0.5 at101a1dd8, then CVTPS2PD (low lane is relevant), MULSD with double pi at101a13a0 `182d4454fb210940`, DIVSD by double180 at101a13a8 `0000000000806640`; call1016bb00 with double XMM0, return double XMM0, CVTSD2SS then store float32 to captured V+164. Formula with explicit rounding: float32(cos((double(float32(input*0.5f))*pi)/180.0)). No stack argument for cos; no x87 return. SSE rounding/FTZ/DAZ and CRT exceptional-input behavior remain inherited environment, not ideal-real arithmetic. The same captured V pointer is used for store after cos. No error-return check.

Existing `analysis/server-pm-foundation/contract.md` independently identifies1016bb00 as CRT cosine through fallback1018290f FCOS and original `cos` string. Its complete CRT approximation/FP-environment correctness is not newly closed here. Saved Ghidra shows local dVar3 surviving an untyped FUN_1016bb00 call; native explicitly replaces XMM0, so storing angle itself is wrong.

## Exact original ENTVARS field names, not portable SDK guesses

Native original serializer descriptors settle offsets. All are16 bytes/type,nameptr,offset,packed count1/flags0; literal names read from PE:

| Descriptor | Name pointer / name | Offset | Raw bytes |
|---|---|---|---|
|1021adc0|101e52c4 health|164|00000000c4521e106401000001000000|
|1021add0|101e52cc frags|168|00000000cc521e106801000001000000|
|1021aee0|101e5370 max_health|1b4|0000000070531e10b401000001000000|
|1021aea0|101e5350 spawnflags|1a4|0a00000050531e10a401000001000000|

Consequently Spawn repurposes **max_health as the cone-angle input and health164 as the cosine threshold**. It does not write frags168 or pev.fov. The portable SDK header has shifted layout in this region and must not override original binary descriptors. The sight meaning is corroborated by the separately assigned predicate consumer; these native names do not imply player healing/damage semantics for this trigger.

## Reconstruction limits

Inherited lifecycle and parent-aware scheduler remain previously reviewed dependencies, not additional PASS266 records. The class uses no own post-ec storage or serialized field descriptor; that does not prove engine initialization, string validity, callback lifetime or safe allocator failure. No runtime or visual testing occurred. Companion JSON marks which bodies were fully audited here; other candidate ranges support coordination only. Control/selector/predicate reports and their bounded mocked instruction fixtures must be integrated separately before claiming complete class behavior.
