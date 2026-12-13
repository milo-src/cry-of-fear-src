# PASS292 independent C peer — CSpitter resources, persistence and identity

Result: **PASS**

Independent review of the final frozen author packet, 2026-12-13. Static original-artifact analysis only. The original DLL was read but never loaded or executed. No game resources, canonical C, historical analysis, catalogue or author files were changed by this peer. The only peer output is this file.

## Read and independent native verification

Read the complete five canonical C bodies and every native instruction, the full C contract, all five notes, capture and both fixture implementations, fixed prior evidence and their frozen reports. Canonical C remains decompiler pseudocode, not original source or authority for calling convention.

| Entry | Role | Bytes | Instructions |
|---|---|---:|---:|
| 10073940 | Precache | 194 | 49 |
| 10073a10 | Restore | 49 | 20 |
| 10073a50 | Save | 95 | 40 |
| 10073ab0 | SetYawSpeed | 14 | 3 |
| 10073ac0 | Spawn | 386 | 91 |
| Total | Five saved bodies | 738 | 203 |

Independently parsed DOS/NT/section headers and translated original VAs into file-backed PE offsets; checked all 167 raw pins, including their offsets, bytes and SHA256. Fresh objdump output was compared instruction by instruction and byte-contiguously for all five primary ranges, the complete omitted 100731a0 helper (82 bytes / 25 instructions), and all four support ranges (103 instructions): 100c1ec0, 100c19a0, 1000e1f0 and 1000eb70. Full source and native hashes agree. All 20 dependency hashes and 17 frozen REVIEW blocks agree with the pre-PASS292 snapshot, without depending on the mutable catalogue.

Independently decoded CSpitter RTTI and parent chain, allocation378h/vptr101ba038, all 145 slots and 15 overrides against CBaseMonster. Override entries plus factory, activation, inactive-think and export give the exact 19-entry saved scope. Export enumeration has 846 named entries/function slots and exactly the three retained CSpitter bindings (ordinals3/147/705). Checked the full skill-producer raw/source hash and the exact PUSH sk_spitter_health / CALL100fc6c0 / FSTP10226738 window; no identity is inferred from neighboring globals. Unpacked all 49 inherited and two own 16-byte descriptors from original PE bytes, including names, offsets, types, counts and flags.

## Behavioral audit

- Precache preserves the native body-model string-ID fallback and wrapped string-base addition, five model and eight sound calls in exact order, fresh resource-pointer reads after callbacks, ignored results, and delayed cdecl cleanup. The trailing seven stack arguments are not extra parameters to later calls.
- Restore gates on full EAX from base100c19a0 and reloads the reader argument afterward; Save caches its writer before base100c1ec0 and obtains fresh targetname/classname and global string base afterward. Both pass through the derived call result with native RET4 cleanup. Type10 fields m_iActivated370 and m_iActivating374 are raw four-byte integers, without bool normalization or time relocation. Prior serializer evidence explicitly distinguishes clearing, all-zero omission, diagnostic-only failures and lack of rollback. Absence of368/36c is limited to these own plus 49 inherited descriptors, not an assertion about every possible persistence mechanism.
- SetYawSpeed stores exact42f00000 (120), with no cvar or callback. Spawn's aligned-stack ABI, fixed bounds(-12,-12,0)/(12,12,72), ordered-zero-only health replacement, preservation of negative/NaN/nonzero health, and XMM spill across bounds all match native code.
- Spawn directly requests appearidle and does not call MonsterInit13c. Sequence success can reach yaw120 through its existing helper contract, while its failure path differs. It clears activation fields before a freshly loaded scheduler virtual, writes InactiveThink after that callback, precaches temporary acidspit, then calls controller(1,0) and discards its x87 return. Post-callback mutations and reused argument stack slot are represented explicitly; no invented final correction or transitive engine execution is claimed.
- The complete omitted helper caches this, computes pitch RandomLong(-5,5)+100 modulo32, obtains RandomLong(0,1), freshly reads the selected attack sound and pev.edict, then calls EmitSound with channel2, volume1, attenuation.8, flags0 and pitch. Its name/reachability are not established from adjacency or sound names.

## Omitted helper / inventory boundary

Checked all 18 interfunction intervals: 17 are padding, while73192..73200 contains14 INT3 bytes, the82-byte helper, then14 INT3 bytes. Independent overlapping DWORD and E8/E9 candidate scans over every file-backed section found no target in731a0..731f2. No retained own slot or named export references it. This bounded negative scan is not proof of dead code, unreachable behavior, or absence of computed/external references.

There is no canonical server 0x100731a0.c. Read and hash-checked both root-retained REA error files019/020: both are duplicate procedure_info attempts with identical No procedure exists outcomes. They are not independent provider observations or a pseudocode request. Root flagged the earlier provenance wording; the author corrected the contract and the matching capture/support provider_inventory field. This final peer binds those corrected files. The helper receives zero additional saved-C REVIEW credit.

## Exact replay and preservation

Ran final `python -B -X utf8` stdout-only replays of c_capture.py, c_fixtures.py and c_helper_fixtures.py; all resulting JSON objects equal their frozen counterparts exactly. Checked an outer snapshot of 70 paths before and after the final replays: SHA256, size and nanosecond mtime unchanged. This covers all nine author files, native/scope, root REA evidence, original DLL, canonical source/dependencies, prior snapshot and immutable shared VM. The earlier independent PE verification and replay had the same preservation result; the only intervening author changes were the specifically requested provenance correction.

| Replay | Cases | Decoded steps | Covered / total instructions |
|---|---:|---:|---:|
| Five primary functions | 350 | 12,139 | 203 / 203 |
| Omitted helper | 16 | 400 | 25 / 25 |

Read the fixture assertions and mocks rather than accepting counters alone. Tests cover callback-visible reader/writer differences, labels and wrapping, full-width return values, descriptor-field mutation without rollback, exact resource ordering, fresh pev/string-base/vtable/resource reads, health exceptional values, activation/scheduler ordering, controller x87 balance, helper pitch wrapping and callback mutation. Nonvolatile registers, return/argument cleanup and explicit mock boundaries are checked. The base engine, sequence/resource/scheduler/controller/serializer behavior remains mocked; no real save I/O, audio or gameplay was executed.

## Frozen SHA256 bindings

| Artifact | SHA256 |
|---|---|
| c_capture.py | `913bec47cef202811d35c1cdcab8d412760164b78b0328ed4d5a067163bac1a8` |
| c_support.json | `8cb6b8594b2b56650c85d08548307038b56b148babb964330db8df932925107e` |
| c_contract.md | `cb24402ba2c146b608d1d76101625daebe90826161eea507a4b4d414d0b1a6ac` |
| c_notes.json | `7603cc9d9f5aa0410a7d4e923c850ad93af2a319685fc6f94fce99a55efd9130` |
| c_prior_reviews.txt | `c8eeb3afa26f9508e88ee2c982dc95b4ebc0b0e346ccd15aa1a65ec45a7d45b1` |
| c_fixtures.py | `3a41f2bc01685b40d8e5edf9d438f5466c8f163552872a6f3f8abb54d8ced2c3` |
| c_fixtures.json | `b581d46a0b3494f3273d8b41f02c32c38b76ee9a0eef287b7cef99875b783f20` |
| c_helper_fixtures.py | `dd9bf38d2784559e401189653d0e0cf61869d8169575cd3a8262e7fad10fb698` |
| c_helper_fixtures.json | `e1efa082a999ba6e479cf63437fc831202d3ee23658c41cd89134b89b17dc301` |
| native.json | `054d0c91a7a16afe6a1fdb82c075e2436e563a4c8066af31bd88fee166ee467e` |
| scope.json | `e2d29dc92de973fe5fde8a283d15777759cfacb9a5b14adb2a5be6e4fc393f8a` |

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Immutable shared native VM SHA256: `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.

## Limits and disposition

No remaining acceptance blocker in the bounded C scope. Full instruction coverage in finite mocked cases does not establish exhaustive state/path equivalence, arbitrary invalid-pointer safety, exceptional unmasked FP behavior, target runtime parity or original source recovery. Supporting functions retain their prior scoped evidence; no new review credit is assigned by this peer. The omitted helper remains native-only and unindexed. Stop after this finite peer; no new packet or game changes are authorized by this report.
