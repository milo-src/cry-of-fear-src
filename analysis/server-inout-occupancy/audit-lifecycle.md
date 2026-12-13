# PASS269 — CInOutRegister / CTriggerInOut lifecycle and persistence

Static original-byte audit only. Original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native instructions of all eight bodies were read. No game/DLL execution, builds, resources or historical/catalog edits. Companion JSON pins original raw bytes, full vtable comparisons, descriptors, RTTI, exports and canonical source hashes. All eight addresses were absent from global REVIEW markers when checked.

## Exact body scope

| Entry | End exclusive | Bytes | Proposed role |
|---|---|---:|---|
|10107a70|10107acc|92|CInOutRegister_GetOrCreatePrivateData|
|10108490|101084ec|92|CTriggerInOut_GetOrCreatePrivateData|
|1010f530|1010f561|49|CInOutRegister_Restore|
|1010f7f0|1010f821|49|CTriggerInOut_Restore|
|1010fc10|1010fc6f|95|CInOutRegister_Save|
|10110030|1011008f|95|CTriggerInOut_Save|
|10115d30|10115d35|5|inout_register_ExportFactoryThunk|
|10115ef0|10115ef5|5|trigger_inout_ExportFactoryThunk|

Total482 bytes. Other Trigger controls and register-list methods belong to sibling audits, not this body coverage. Address/offset notation is hex; counts, export ordinals and byte lengths are decimal unless stated otherwise.

## Native identity and complete slot comparison

CInOutRegister factory allocates0xec, writes vptr101e2004. COL102019c0 → TypeDescriptor1021fac0 `.?AVCInOutRegister@@`, CHD102019d4 → base array102019e4, count3. Own base descriptor102019f4 includes two bases: CPointEntity descriptor101f8430/type1021c5d4, then CBaseEntity descriptor101f83c4/type1021c59c. Correct comparison vptr is CPointEntity101a249c, not direct CBaseEntity. All71 slots compared: only +38=1010fc10 Save and +3c=1010f530 Restore differ from inherited10018000/10017f30. Spawn/KeyValue/caps/control dispatch remain inherited. Boundary at101e2120 is next COL10201964, not a72nd method.

CTriggerInOut factory allocates0x18c, writes vptr101e2124. COL10201964 → type1021faa4 `.?AVCTriggerInOut@@`, CHD10201978 → base array10201988, count6. Chain: CTriggerInOut, CBaseTrigger, CBaseToggle, CBaseAnimating, CBaseDelay, CBaseEntity. Correct comparison is CBaseTrigger101e1640. Both complete tables have **72** slots: +11c=100102d0 is a real inherited slot. True boundary +120=101e2244 starts literal CInOutRegister. All72 comparisons yield exactly seven own overrides: Spawn+2c10110e70, KeyValue+341010d190, Save+3810110030, Restore+3c1010f7f0, GetState+5c1010b5e0, Think+e010112930, Touch+e410113290. There is no own Use/caps override. Own persistence calls the inherited CBaseToggle implementations10102b20/10102890; being the immediate CBaseTrigger subclass does not imply a separate BaseTrigger serialization body.

## Factories10107a70 /10108490

Both are cdecl(entvars*V), plain RET, full EAX object result, preserve ESI/EBP. InitialV saved in ESI; caller argument slot is reused for V/result. If VNULL, call CreateEntity10222f9c with no arguments, nonNULL edict gives V=edict+80. Then edict=[V+20c]; if edict nonNULL and edict.private7c nonNULL, return existing private pointer unchanged. No vptr/type/owner verification, reinitialization or replacement occurs on existing path.

Otherwise call PvAllocEntPrivateData10223044(edict,size), two cdecl DWORD, cleanup8; even NULL edict is passed. On success write only vptr and newObject+4=savedV, then return EAX. Register sizeec/vptr101e2004; Trigger size18c/vptr101e2124. There is no constructor/base constructor, explicit zeroing, register sentinel creation, EHANDLE setter, classname write, Spawn or lifecycle initialization in either factory. Allocator behavior remains an external dependency.

Failure paths are not safe returns: CreateEntityNULL leavesVNULL then reads[20c] at10107a91/101084b1. AllocationNULL sets EAX0 and writes savedV to[4] at10107ac6/101084e6. Existing-private path jumps past those writes to10107ac9/101084e9. Saved C's merged `iRam00000004` and void signature must not replace the exact native path/EAX semantics.

## Persistence metadata

Every own descriptor has count1 and flags0. Block names are literal CInOutRegister101e2244 / CTriggerInOut101e2264. These are separate from diagnostic owner labels.

| Table entry | Type decimal | Name pointer / literal | Object offset |
|---|---:|---|---|
|1021a190|3|101dfd8c m_pField|dc|
|1021a1a0|3|101dfd98 m_pNext|e0|
|1021a1b0|4|101d2b10 m_hValue|e4|
|1021a1c0|1|101e0058 m_iszAltTarget|180|
|1021a1d0|1|101dfda0 m_iszBothTarget|184|
|1021a1e0|3|101dfdb0 m_pRegister|188|

Type1 is string_t serialization; type3 maps private object references through saved entity identities; type4 uses EHANDLE resolution/setter with edict+serial, not a persisted raw private pointer. Existing `analysis/server-serializer/contract.md` establishes these operations. Generic widths at1021b140 are4 for types0..4, but **native type4 extent is8**: m_hValue occupiese4..eb, matching Register allocationec. WireID width4 must not shrink the in-memory EHANDLE to4. Generic zero-check/clear uses4*count, so these wrappers cannot claim complete handle clearing, valid references or successful pointer relinking on every restore. Root/link descriptors persist references, not recursive inline list bodies or transactional ownership.

## Restore1010f530 /1010f7f0

Thiscall(M,reader), RET4, preserve originalM inESI; all exits propagate full EAX. Register calls10017f30(M,originalReader), Trigger10102890(M,originalReader). Parent EAX0 returns immediately; every nonzero value continues. After parent, reload reader from caller slot[EBP+8] intoECX, then ReadFields10117010(block,originalM,table,3), four arguments, callee cleanup16. Register uses101e2244/1021a190; Trigger101e2264/1021a1c0.

Reader is fresh after parent, unlike cached writer below; an adversarial parent changing caller context can therefore change derived reader, without claiming the real parent does that. Neither wrapper normalizes nonzero results, checks reader after the call, invokes Spawn/Touch/Think, rebuilds list nodes, initializes default sentinel, dispatches targets, repairs handles, validates cycles or rolls back partial parent/reader state. Saved C omits explicit reader receiver and EAX return.

## Save1010fc10 /10110030

Thiscall(M,writer), RET4; ESI saves originalM, EDI caches original writer before parent. Register calls10018000(M,writer); Trigger10102b20(M,writer). Full EAX0 short-circuits. On nonzero, reread M.pev, G=[10223188], S=[G+98], and pev.targetname1d0. Raw nonzero handle selects S+targetname; zero selects S+pev.classname0. Zero test is on handle, not empty string content. 32-bit addition wraps and has no validity/range guard.

ECX=cached originalEDI even if caller argument changes; WriteFields1011adc0(ownerLabel,block,originalM,table,3), five arguments, callee cleanup20. Constants are same as corresponding Restore. Full helper EAX is returned unmodified on either label branch. No own object writes, list traversal, register validation, allocation or target dispatch. Parent chain may have side effects and generic writer's normal EAX1 can coexist with diagnostics/overflow; success is not a durability guarantee. No rollback occurs on failure. Existing serializer and interdoor-lifecycle contracts document inherited CBaseToggle→Animating→Delay→Entity serialization, not extra new coverage.

## Exports10115d30 /10115ef0

Original PE export inout_register, ordinal637 decimal, name1020f330, VA10115d30: exact bytes`e93b1dffff`, tail JMP10107a70. trigger_inout, ordinal784 decimal, name1020fc70, VA10115ef0: bytes`e99b25ffff`, tail JMP10108490. Both exactly five bytes, no separate RET or extra argument. Cdecl input, caller cleanup and EAX result flow unchanged through factory. Expanded saved C is factory pseudocode at a thunk, not another native allocation algorithm; neither export calls Spawn or initializes occupancy.

## Reconstruction limits

Names/types come from native RTTI/save metadata/export literals, with ABI/order corrected from full original instructions. Unknown allocator initialization/lifetime, serializer identity table preparation and engine save/load orchestration remain explicit dependencies. This audit proves the eight wrapper bodies and class ownership; it does not prove a valid complete saved-list roundtrip, complete class/game reconstruction or safe malformed-input handling. No lifecycle fixtures are claimed by this report.
