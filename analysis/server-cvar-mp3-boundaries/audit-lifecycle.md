# PASS268 CTriggerChangeCVar identity, lifecycle and persistence

Original server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Five own lifecycle/persistence canonical C bodies and every native instruction independently read:256 bytes. No DLL/game execution, resources/source/historical/catalog edits. p268_cvar_lifecycle.json pins original native bytes/ASM/source hashes, RTTI, full bounded vtables, exports and descriptor. Other two controls (419 bytes) have metadata only here and are separately audited; family total675 bytes,seven original bodies.

## Identity and actual inherited base

Factory10108010 writes vptr101e4028 and allocates1dc. Vtable predecessor101e4024 pointsCOL10202124, containing TypeDescriptor1021fd6c `.?AVCTriggerChangeCVar@@`,CHD10202138,BCA10202148,count2. Base descriptors10202154/101f83c4 establish direct CBaseEntity (TD1021c59c), not CBaseDelay,CPointEntity or CBaseTrigger. No multiple-base this adjustment (COLoffset0, PMD md0/pdFFFFFFFF/vd0).

All71 slots compared with CBaseEntity101a2360. Only these differ:

|Slot hex|Own|Base|Role|
|---|---|---|---|
|38|1010ff10|10018000|Save|
|3c|1010f730|10017f30|Restore|
|40|1010e9f0|1000df20|ObjectCaps|
|e0|101128b0|1000e2a0|Think, separate control audit|
|e8|10114550|1000e2e0|Use, separate control audit|

**Save/Restore direction is established by actual existing serializers, not assumed SDK slot order:**10018000/1011adc0 writes,10017f30/10117010 reads (server-parent-tree/contract.md;server-serializer/contract.md). Earlier conversational labels were corrected before this report/JSON; no historical file was changed.

Next bytes101e4144 begin `CTriggerChangeCVar`, not another method. Spawn2c=1000e220,KeyValue34=1000dba0,Precache30=1000df90 are inherited existing REVIEWs, no new own Spawn/KV. Direct base layout includes storedarray only afterdc; native allocation and descriptor endpoints coincide at1dc.

PE export trigger_changecvar ordinal767(name1020fb3e) points10115e10. Decorated `?Think@CTriggerChangeCVar@@UAEXXZ` ordinal324(name1020dce5) points101128b0, independently corroborating class/Think ownership without adding another body.

## 10108010 CTriggerChangeCVar_GetOrCreatePrivateData

[10108010,1010806c),92bytes. cdecl(entvars*V),plainRET,fullEAX existing/newobject; ESI preservesV. Writes its incoming stackargument slot as scratch. NULLinput calls CreateEntity10222f9c(),zero args; nonNULLedict setsV=edict+80h. Then reads V.containingedict20c. If edict nonNULL and edict.private7c nonNULL returns that private pointer unchanged: no class/vptr check,rewiring,buffer initialization or allocation.

Otherwise calls PvAllocEntPrivateData10223044(edict,1dc),two cdecl args/cleanup8,even if containingedictNULL. Incoming argument slot overwritten with allocationresult. Success writes only newobject.vptr101e4028 and newobject.pev=savedV; no constructor/baseconstructor/Spawn, storedarray initialization, cvar snapshot or callback assignment occurs in this machine body. Any zero-fill/attachment remains engine allocation behavior, not local writes.

CreateEntityNULL leavesVNULL and faults reading[20c] at10108031 (ordinary NULL-unmapped process). AllocatorNULL branches10108064,setsEAX0 then writes savedV to[4] at10108066: not a safe NULL return. Ghidra `iRam00000004` conflates this bad branch with existing-private path; native existing branch safely bypasses this store. ESI/frame restore on normal success/existing paths; original error behavior retained in audit, not repaired.

## 1010e9f0 CTriggerChangeCVar_ObjectCaps

[1010e9f0,1010e9ff),15bytes. thiscall/no stackargs,plainRET. Load linked private L=[M+14] intoECX. If nonNULL call L.virtual40() with L as receiver, no stackparameters; discard its result. Both paths XOR EAX,EAX and return0. Link read once; callback effects survive. Not simply a no-side-effect zero stub; not call-to-base ObjectCaps,not mask/orDONT_SAVE. No self-cycle/type/null-vptr guard; no local postcallback M accesses.

## Single native persistence descriptor

Table1021a3c0 has one16-byte record: type14 FIELD_CHARACTER,nameptr101dfec4=`m_szStoredString`,offsetdc,shortcount256,flags0. Native type-width table1021b140+14*4=1021b178 is1. Thus descriptor covers256 bytes [M+dc,M+1dc), ending precisely at allocated size. Count256 is not count255 plus forcedterminator, not FIELD_STRING/string_t relocation, and not256 separate descriptors. Wrapper does not trim/terminate/validate content. The fixed raw array may contain arbitrary nonterminated bytes; gameplay string handling belongs to separate controls.

Generic serializer may omit all-zero fields and has its own token/payload/error behavior. A descriptor size does not promise every save writes an unconditional raw256-byte disk segment or that reader input is safe. Generic reader/writer already reviewed, no recount. No own descriptor for cvarname,activeflag,nextthink beyond inherited entvars/base persistence; absence here does not prove absence in whole save.

## 1010f730 CTriggerChangeCVar_RestoreStoredString

[1010f730,1010f761),49bytes. thiscall(M,reader),RET4,ESI=M. Calls base **Restore10017f30** with original M and suppliedreader. FullEAX0 returns0 immediately, without own ReadFields. Any nonzero continues. Reader is then reread from caller[EBP+8] intoECX; callback changes to this slot affect receiver. ReadFields10117010(readerthis,block101e4144,originalM,table1021a3c0,count1),four stackDWORD/calleeRET10h. FullEAX passed outward without wrappernormalization.

No local ownarray/cvar writes outside generic reader, no forcedNUL,Spawn/Use/Think invocation,cvar lookup/reapply/restore command,flags clearing or rollback of already restored base. Callback replacement of M.pev does not change original object pointer passed to ReadFields. Base reader/model/bounds restoration effects remain existing dependency. Actual ReadFields normal result is0/1 with known mismatch and low-level read limitations; wrapper alone does not establish save fidelity.

## 1010ff10 CTriggerChangeCVar_SaveStoredString

[1010ff10,1010ff6f),95bytes. thiscall(M,writer),RET4,ESI cachesM,EDI caches initialwriter. Calls base **Save10018000(M,writer)**. FullEAX0 returns0; any nonzero proceeds. Unlike Restore, callerargument mutation by base does not replace cached writer.

After base callback read freshM.pev and global10223188.stringbase98. Select ownerlabel=stringbase+V.targetname1d0 if rawhandle nonzero, else stringbase+V.classname0; addition wraps32bit, no text-empty/null guard. These fresh reads have no intervening callback. ECX=cachedwriter; WriteFields1011adc0(ownerlabel,block101e4144,originalM,table1021a3c0,1),five DWORD/calleeRET14h. Both ownerlabel branches pass writer EAX onward; ownerlabel is not another saved descriptor. All original callee-saved registers/frame restored.

No snapshot of actual engine cvar here, no automatic restoring/applying cvar on successful Save, no local data rollback or NUL validation. Existing WriteFields returnsEAX1 on normalreturn even after some diagnostic/overflow conditions; passing through result does not guarantee durable/integral save. BaseSave itself may reconcile parent-aware timers before these fresh fieldreads; do not model it as inert bool.

## 10115e10 trigger_changecvar_ExportFactoryThunk

[10115e10,10115e15),5bytes, E9 FB21FFFF -> JMP10108010. Inherits factory cdecl(entvars*)/EAX/caller cleanup. No own RET,allocation or Spawn. Expanded Ghidra factory C is not another machine implementation. Exportdirectory and target pinned independently in JSON.

## Remaining boundaries

These five complete local contracts establish identity/allocation/dispatch slots and persistence ABI only. Think/Use, cvar mutation/commands/buffer limits and engine command processing are separate. Dynamic engine allocation/serialization integrity, malformed save handling, actual callback reentrancy, entity lifecycle scheduling and complete original-game equivalence are not executed or claimed.
