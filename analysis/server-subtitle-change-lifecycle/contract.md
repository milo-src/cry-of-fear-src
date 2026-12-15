# CSubtitleChange — factory, export and save lifecycle

Four complete local server bodies, **241 bytes / 96 instructions**: factory `10076f80` (92), Restore `10077150` (49), Save `10077190` (95), export `100772d0` (5). Original server SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `native.json` retains complete body bytes/disassembly/source hashes plus native identity and descriptor pins. No DLL execution or game changes.

Together with [configuration/spawn/use](../server-pending-entity-followup/contract.md), this describes the local CSubtitleChange chain: entity export → private-data factory → key `linechange` → integer LineToChange → save/restore and Use conversion into CSubtitle.CurrentLine. Parent classes, serializer, engine callbacks and actual map activation remain separate dependencies. This is not a claim that every virtual method or all runtime behavior is newly recovered by these seven local bodies.

## Native identity

Factory successful allocation writes vptr `101bb148`. RTTI locator `101fbfc4` points at type descriptor `1021db34`, string `.?AVCSubtitleChange@@`. This vtable contains +38→Save10077190 and +3c→Restore10077150. Native class label `CSubtitleChange` is at `101bb264`. Private method names below are analytical role names, not recovered original private symbols.

Descriptor `10212e18` is one16-byte entry: typeDWORD=10, name pointer→`LineToChange`, object offset=dc, signed16 count=1, flags16=0. Existing serializer contracts establish type10 as a raw DWORD/integer field. This is **integer CSubtitleChange.LineToChange**, distinct from **float CSubtitle.CurrentLine** at the same offset in a different class. The factory allocation sizee0h makes this the final DWORD of that concrete allocation; local factory code does not initialize its value.

## 10076f80 — CSubtitleChange_GetOrCreatePrivateObject

Native cdecl accepts one stack entvars pointer V, preserves EBP/ESI, uses plain RET and returns the private-object pointer in full EAX on normal success. Ghidra's void declaration and `iRam00000004` expression obscure this successful return ABI.

If V==NULL, call engine function pointer `10222f9c()` with no arguments. A nonNULL returned edict D makes V=D+80h. A NULL return leaves V=NULL; execution proceeds to reading DWORD[V+20c], so there is no safe early NULL return. The local stack copy of the input argument is updated, not the caller's variable passed by value.

Let D=DWORD[V+20c]. If D!=NULL and DWORD[D+7c] is nonNULL, return that existing private pointer immediately. No vtable/class check, no LineToChange initialization, no write of existing object's pev and no Spawn occurs. If either D or private data is NULL, call engine pointer `10223044(D,e0h)`; the local body permits D=NULL to reach this callback.

If allocation A is nonNULL, write DWORD[A]=101bb148 then DWORD[A+4]=V, and return A. These are the only successful object stores. Engine zeroing/ownership/lifetime is not established by this body. If allocation returns NULL, explicit XOR EAX,EAX is followed by MOV[EAX+4],ESI; attempted write at address4 precedes RET. This is an unsafe native failure path, not clean NULL-return handling. No destructor, freeing, rollback or post-construction gameplay setup is performed here.

## 100772d0 — subtitle_linechange export

The actual PE export table maps ordinal751, name `subtitle_linechange`, to100772d0. Complete scan covers846 function slots and846 named entries; none of the other three primary entry addresses is directly exported. This is a code export, not a PE forwarded-export string.

The entire local body is five-byte E9 rel32 to10076f80. It preserves incoming registers, flags, stack arguments and caller return address, creates no frame and no additional return address, performs no call/return/write itself. Factory return EAX, cdecl stack cleanup responsibility, failure behavior and callbacks are inherited unchanged. Saved C expands the factory but does not mean factory statements reside in this five-byte entry. Entry and target remain separate address records without duplicate claims of two allocation implementations.

## 10077150 — CSubtitleChange_Restore

ECX=entity, one stack context R; EBP/ESI saved, RET4 on all normal exits. First invoke `10017f30(entity,R)`. Test full EAX. If zero, immediately return that zero and skip own descriptor. Parent side effects can already have occurred: its separately reviewed model fixup can execute after a read failure. No transaction or rollback is added.

If parent EAX is nonzero, reload the context pointer from this function's argument slot, set ECX=R, and invoke `10117010("CSubtitleChange", entity,10212e18,1)` with four stack arguments. The core reader consumes those arguments; wrapper RET4 consumes its own context. Return core reader's full EAX unchanged, not a normalized flag and not void.

Own field block contains exactly LineToChange integer+dc. There is no own validation, clamp, reset, float conversion, Spawn or playback after reader return. Core reader handles token lookup, field clearing and decoding according to its independent contract; a returned1 does not certify every record or callback succeeded. Parent ENTVARS/BASE fields and their reference remapping are dependencies, not additional fields invented for this own descriptor.

## 10077190 — CSubtitleChange_Save

ECX=entity, one stack context W; EBP/ESI/EDI saved, RET4 on all normal exits. Save entity/context in ESI/EDI, call `10018000(entity,W)`, test full EAX; parent zero is returned immediately without own WriteFields. Parent may already have emitted data or run virtual+14 callbacks, so zero does not imply no effects.

After nonzero parent result, freshly load entity.pev and globalvars pointer `10223188`; read targetname string_t at pev+1d0 and global string base at globalvars+98. If targetname offset!=0 choose base+targetname; otherwise choose base+DWORD[pev+0] classname. This tests the numeric offset, not whether the pointed string is empty. The pointer snapshots for this local selection are not taken before the parent callback.

Invoke `1011adc0` with ECX=W and five stack arguments `(diagnosticOwnerName,"CSubtitleChange",entity,10212e18,1)`. Core writer RET14h consumes these arguments. The wrapper returns its full EAX unchanged then RET4. The owner name is diagnostic context; it does not replace the field-block name and is not an output filename.

The own block represents integer LineToChange as raw DWORD under type10; it is not saved as CSubtitle's float field and it is not converted via Use's CVTDQ2PS path. Existing serializer omits all-zero fields when computing/writing records; reader clearing is separate. This wrapper neither snapshots all entity state nor checks writer diagnostics/capacity, and has no rollback/retry. Core writer normal EAX1 can include diagnosed errors, so do not equate this return with a verified complete save. It does not open/write/close an entire savegame file itself.

## Verification and limits

Remaining concrete local entry: bounded vtable slot+40 points to `10077140`,
which still has no REVIEW at this stage. The previous packet's native.json
contains this pointer. Therefore the seven reviewed local bodies must not be
reported as every method in the class. Factory/export/Save/Restore gaps listed
in the preceding packet are closed here; its historical capture stays unchanged.

`python -B -X utf8 analysis/server-subtitle-change-lifecycle/capture.py --verify` replays original DLL SHA, complete contiguous body decoding, saved C range/source hashes, RTTI/vtable/descriptor/literal pins and actual PE export scan. Dependency document hashes fix the versions used: parent-tree, serializer, subtitle-main lifecycle and prior CSubtitleChange key/spawn/use packet.

All four primary addresses were confirmed pending before proposing REVIEW. The primary evidence establishes local ABI, control flow, call ordering, stores and identity links; parent functions/core readers/writers are not credited again. No interpreted tests, runtime DLL execution, visual verification, compiled restoration or deployment is claimed. Unknowns include actual map activation, entity/private-data lifetime, parent callbacks, engine allocation and full save-container/runtime behavior. The local failure cases are static findings, not observed crashes.
