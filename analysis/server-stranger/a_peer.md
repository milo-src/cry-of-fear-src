# PASS293 A — independent peer review

Result: **PASS**

Reviewer: `/root/rifle_c_peer285`, independent of author A. This is the bounded
six-function A review; it does not self-review the reviewer's C author work.

## Frozen artifact binding

| Artifact | SHA256 |
|---|---|
| a_contract.md | 49abcbd7074b774de3753235cd0c7f0cafeafa10805663eb722ce82ff4649f66 |
| a_notes.json | 136239350714beae7df8c23cb522d8b01ba1dc5d9b9e736dada9bc496259ba30 |
| a_support_capture.py | e52c900d930ca9b6ac3ddf64f5653328207f8dbd4a16f7c1622c69a16d03d952 |
| a_support.json | ccbb38c2f0ff94622b0fd05bbbe609625d92c29f7401d224adf206eb253bb9ca |
| a_prior_reviews.txt | 09805772f4efc78c3d05d3c77215b591257e708dac096ee356fb58aae7eb7a25 |
| a_fixtures.py | 5ae8598dd2c7742a480fa9ca207cc636a7dc69a6cd581c6bbccc17cda1fe9a54 |
| a_fixtures.json | e5c4e093c17562b40e3ea584dd0de9937ef443dfc10ed2849ee2a06a91f93a51 |
| native.json | a5839b794e8cda76df111b64bb3b422498539ce810c5c73b720a0148433002b8 |
| scope.json | 0bea1f190d0bcacdb99db6987cc1fc91570f24ac5856f3091dd831fcba5c837e |

## Performed checks

Read all six complete canonical C bodies and every native instruction, the full
author contract, six notes, support capture, fixtures and retained report/prior
blocks. Entries: 10075f30,10075f90,10075fe0,10076000,100760d0,100766e0;
361 bytes/114 instructions. Independently mapped original PE sections, checked
original binary SHA, primary bytes/hashes and C bounds/hashes, and ran fresh
objdump for every body. Decoded instructions and all boundary lengths match.
Independently checked nine raw pins, six dependency hashes and three prior blocks
against the frozen pre-PASS293 review snapshot. Four actual vslots and float2 bits
were re-read from PE, not accepted from author prose alone.

Executed both stdout-only commands with `python -B -X utf8` and
`PYTHONDONTWRITEBYTECODE=1`: `a_support_capture.py`, `a_fixtures.py`.
Parsed results exactly match their retained JSON. Actual fixture outcome:
559 cases =555 completed +4 symbolic NULL faults; 8809 decoded steps;
114/114 instruction addresses, missing[]. An outer snapshot verified unchanged
SHA256, size and nanosecond mtime for 26 distinct files: seven author artifacts,
scope/native/identity support, all six canonical primary sources, six dependencies,
original server DLL and three central files. Only this peer report was created.

## Findings and semantic checks

No blocking defects or author corrections required.

- Factory uses cdecl frame and full EAX; existing private object is returned without
  validation/reset. Allocation requests36c, only stores vptr/pev. The failed-create
  read20c and failed-allocation write4 are real native paths retained as symbolic
  faults. Ghidra's misleading void/low-address rendering was not copied into the
  proposed contract. Export is exactly a five-byte JMP into the same factory.
- Alert slot230 performs one RNG(0,0), channel1 and fixed pitch100. Death slot22c
  performs RNG(-5,5), wrapping add100, then RNG(0,0), channel2. Staged sound tail is
  not part of RNG arguments. Both load fresh pev/edict after callbacks; no sample
  name is promoted to a proven runtime repeat scheduler.
- Classify reads DWORD350 once, returning nonzero override or numeric7 through
  full EAX. It neither normalizes to boolean nor uses a second field load.
- IgnoreConditions preserves the base mask across fresh activity/global reads.
  Activity30 uses ordered deadline>=now to OR300; activities26/27 use strict
  now>deadline before float32(now+2) write at368. Equality/unordered behavior and
  high-bit base masks agree with COMISS/JB/JBE, including callback changes. The
  native offset is368, not the preceding class's36c.
- Fixtures interpret freshly decoded instructions rather than replacing these
  bodies with semantic Python implementations. Unknown callbacks fail; listed
  engine/audio/allocation/RNG/base-mask boundaries are explicitly mocked. Stack,
  return marker/canary, nonvolatile registers and FPU balance checks are meaningful.

## Limits

Finite instruction coverage is not exhaustive path/state equivalence. Exceptional
NULL paths are sparse-memory interpreter events, not native process observations.
The engine, allocator, audio, RNG and inherited AI implementation remain mocked;
invalid sample indices, arbitrary pointer aliasing/lifetime/reentrancy and unmasked
FP exceptions are not validated. No original DLL/game execution, visual/audio test,
compilable-source completeness claim or new catalog credit follows from this PASS.
