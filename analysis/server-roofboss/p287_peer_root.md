# PASS287 independent peer — root13 identity / factories / persistence

**PASS — no blocking behavioral or provenance errors found in the 13-body root packet.** Reviewed by `/root/rifle_c_peer285`, independently from the root author. This report grants no central REVIEW credit and changes no author, historical, catalog or game files.

## Frozen author identity

Original server PE: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

| Author file | SHA256 |
|---|---|
| p287_root.md | `ec752023439802247f02b010c6033ccf13057b8e12cfc0fee3349998995f73d6` |
| p287_root.json | `cc60671ff5b6b51badc095995f5eab63b599de5defcb4013561360de774ee2cd` |
| p287_root_capture.py | `3b6cab23d61581decf872abcd092cc2e3c98ab190e1b40ede5b2b5eb2be32f08` |
| p287_root_fixtures.py | `6feba97ec44fa6a526b5eeaaf3c70a8d0e519b459cdc4569f31756a145331abb` |
| p287_root_fixtures.md | `c6943e7c663863713942453afe4c8d8f40d3cb2354073995362d7618900b61a3` |

All five hashes remained identical across the review. The fixture normally writes its report; peer reran it with `Path.write_text` intercepted **only for its expected report**, asserted exact content equality, and suppressed that write. `sys.dont_write_bytecode=True` prevented Python cache writes. No capture rerun that rewrites the author JSON was performed. Original DLL was read as bytes only.

## Evidence actually checked

- Fully read canonical C and the complete native disassembly of all 13 bodies: factories100685d0/10068630/10068690 (92 B each), getters100686f0(17 B)/10068710(33 B), Restore10069660/100696a0(49 B each), Save100696e0/10069740(95 B each), yaw100697a0(14 B), exports1006a290/1006a2a0/1006a2b0(5 B each). Total643 B,245 instructions; no partial tail was promoted to full coverage.
- Read all five author files, including the complete fixture/oracles/mocks, and the complete scout narrative. Independently mapped original PE32 section raw offsets from DOS e_lfanew, optional-header ImageBase and section headers. Fixture rerun independently compared complete range bytes, SHA, objdump boundaries/instructions, canonical C hashes and all34 root raw pins. Peer separately verified all7 dependency source hashes (the fixture itself does not loop over dependencies).
- Independently reread all93 scout raw pins from the PE. Reconstructed COL→type descriptor→CHD→base array→24-byte base descriptor prefixes for all three classes, verifying names, base counts, PMD and attributes. CRoofBoss and CRoofBossHead each have six hierarchy descriptors and145 slots; CInfoRoofBossTarget has three descriptors and71 slots. Every current/parent vslot and override boolean matched original PE. Vptr/factory allocation associations are supported both by factory immediates and RTTI; not inferred from nearby strings alone.
- Independently decoded all14 own descriptors with `<IIIHH>` and resolved NUL names from original PE. Names/types/offsets/count1/flags0 match the author table and Save/Restore immediates. Head368 time/type15 versus Boss368 integer/type10 is correctly separated. Confirmed serializer type semantics against `analysis/server-serializer/contract.md`:0/10/12 are four-byte storage paths,7 raw vec3,15 relative time; BOOLEAN12 is not byte14. These are dependency contracts, not fresh reexecution of the serializer.
- Read all35 successful fresh `p287-rea/000..034-procedure_info.json` normalized boundary results; independently matched the13 root entries against exact inclusive body ranges and total bytes, non_contiguous=false. The two subsequent queries (`035-procedure_info.json`, `036-procedure_pseudo_code.json`) explicitly return **No procedure exists at ram:0x1006a220**. This provider limitation is retained; no saved C, new denominator entry, dead-code conclusion or procedure absence in the actual artifact follows from it.

## Behavioral / ABI conclusions

**Factories and exports.** Native confirms cdecl argument ownership, full EAX existing/private-result return, allocation sizesdc/3a0/370 and actual vptrs101b8184/101b7e08/101b7adc. The wrappers preserve ESI/EBP and can overwrite the incoming argument slot; that is not callee stack cleanup. Existing nonzero private data returns untouched. CreateEntity0 proceeds to read address20c; AllocPrivateData0 proceeds to write address4. The author correctly rejects Ghidra's misleading merged `iRam00000004`/void interpretation and does not invent a safe allocation-failure return. The three exports are5-byte JMP thunks preserving the caller's original frame, not duplicated factory bodies. No native constructor/Spawn/zero-fill is present in these wrappers; allocator side effects remain external.

**Classify and yaw.** Boss uses fullDWORD350, returning custom raw nonzero or7. Head checks nullable owner edict, then only BYTE owner+228 bit8, returning12/13; this is neither private-object validation nor health/lifetime checking. SDK const.h FL_CLIENT8 and cbase.h class12/13 labels are consistent; class5 is ALIEN_MILITARY, correctly not substituted for7. Yaw writes raw42b40000 to pev+b0; incidental EAX=pev is not asserted as a meaningful source return.

**Persistence.** Parent call comes first; parent EAX0 returns immediately, while any nonzero (including high-bit values) enters own block. ReadFields uses reader ECX and4 stack args/RET10h; WriteFields uses writer ECX and5 args/RET14h; wrappers RET4 and preserve their nonvolatiles. Own descriptor pointers/count12 or2/labels are exact. Save diagnostic name picks nonzero targetname1d0 else classname0, adds current global string base with wrap32, and does not mutate object state locally. Crucially V and G pointers are fetched after the parent returns. Parent mutations are therefore visible, as documented. BaseRestore routing/schedule side effects are not undone if derived ReadFields fails. EAX is propagated from field calls without source-level bool8 truncation or synthesized success. These wrappers do not establish serializer integrity/atomicity or safe loaded-object lifetime.

## Read-only fixture replay and independent supplements

Author replay: **PASS244 cases /4622 decoded steps /245 of245 instructions visited**. Group counts agree exactly with the saved report:24 allocation-null-write,48 completed factory,6 CreateEntity-null-read,72 Restore,72 Save,7 BossClassify,12 HeadClassify,3 yaw. Coverage includes the faulting symbolic memory instruction in30 fault cases; those cases deliberately do not reach RET. Thus245/245 is instruction visitation, not a claim that every symbolic failure safely returns. This distinction is already compatible with the author description.

The fixture executes actual decoded integer opcodes and jumps in a bounded shared interpreter, including real JMP thunks. Its branch set here has no unsupported SSE/x87 complications. External create/allocator/parent/field calls are explicit mocks with stack cleanup and volatile GPR clobbering. Null writes/read failures are Python symbolic faults, never target-process exceptions. Return status, argument order, touched memory, nonvolatiles and stack deltas are checked; existing-private bypass and partial initialization are not replaced by high-level factory semantics.

Two additional peer-only scenarios (not added to author totals) mutated **H4 and the globalvars pointer itself** during parent Save for both derived wrappers, changed the newly selected pev.classname and new global string-base, then verified the exact resulting WriteFields call. Both passed and confirm the documented fresh-pointer behavior beyond the author's stored fixture matrix (which mutates string-base/targetname within the original pointed objects).

## Explicit shortcomings / scope limits

- The author's fixture does not automatically revalidate dependency file hashes; this peer separately validated all7. Root integration should preserve that dependency check rather than treat fixture PASS alone as complete evidence freshness.
- Only local13-body contracts and RTTI/descriptor/vslot identity pass here. External engine allocation initialization, actual entity creation failures, save stream IO, generic serializer implementation, scheduler/gameplay integration and live behavior remain outside mocked fixture execution.
- Full native bytes and current provider boundaries do not restore original source text/types/compilability.245/245 instruction visitation is not runtime parity or a source-recovery percentage.
- The unindexed1006a220 candidate remains separately unresolved after both explicit REA no-procedure errors; no extra progress credit is warranted by this packet.
- Scout discovery closure is restricted to observed own vslots and named exports. It does not exclude other private helpers/callbacks.

No blocker requires modifying a frozen author file. New work performed by this peer is confined to this report. After saving, the peer stops; root owns central integration and limit monitoring.
