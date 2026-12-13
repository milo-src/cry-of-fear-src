# PASS292 final independent packet review

Result: **PASS**

Accepted frozen manifest SHA256: **a0df10f8a51f960927968526005643eabcd0a19fd9a7256ab38ab3687a0db0e8**.

Scope: final `analysis/server-spitter` packet, all65 files including its manifest (64 bound content files), root contract/verifier,21 retained REA outcomes,19 merged notes, corrected author peers, and guarded `analysis/local/finish_fullpass292.py`. This reviewer authored C and independently reviewed A earlier. B's full semantic audit is provided by its separate independent peer, whose report and final bindings were read. C's author acceptance comes from its separate independent B peer; this final root audit does not relabel self-review as independent author review.

## Accepted root artifacts

| File | SHA256 |
|---|---|
| analysis/server-spitter/manifest.json | a0df10f8a51f960927968526005643eabcd0a19fd9a7256ab38ab3687a0db0e8 |
| analysis/server-spitter/verify.py | 7ed5b6280ef81f8593d39a1b6cbf6c3abd5d3f6a6524016934dcc04746e99c5e |
| analysis/server-spitter/contract.md | 6bb50039d4b0cdb97f06a98b05b028652cc8336268c656894593b9834ca31fa1 |
| analysis/server-spitter/notes.json | ea34afa2f8e12ae68f5c305417ecd7d78939ee3317b1bc7d7676ac5dd2fbf3e0 |
| analysis/server-spitter/scope.json | e2d29dc92de973fe5fde8a283d15777759cfacb9a5b14adb2a5be6e4fc393f8a |
| analysis/server-spitter/native.json | 054d0c91a7a16afe6a1fdb82c075e2436e563a4c8066af31bd88fee166ee467e |
| analysis/server-spitter/rea-summary.json | 16233866be1cafe01bf44e32a5ad613140517f26d14d7d462ac2498a1a695396 |
| analysis/local/finish_fullpass292.py | bbc4f9d7945c25f13a083ca18c6ff6fc8c1c2023bcaad95a4b8dd0f6a580635c |

This report is the only file written by the final review. Frozen packet, original binaries/resources, canonical sources, shared VM, historical evidence and central catalogue were not edited. The integration script was read, not executed.

## Root verifier and evidence

Read the complete root contract and verifier, including the native helper/gap checks omitted from the first truncated tool display. The verifier checks substantive original-artifact evidence rather than accepting JSON-to-itself claims: exact manifest inventory and hashes; fixed original DLL SHA; actual PE32 section mapping; original byte hashes, canonical source/header bounds, fresh objdump instruction arrays and byte continuity for all19 primary bodies and supportive ranges. Raw pins, dependency sources, descriptor names/layouts and full derived/parent vslot values are checked from original data. Capture replay rebuilds evidence, and decoded fixture replay is compared with the frozen reports.

Identity assertions close the scope over15 CSpitter overrides plus factory, activation callback, inactive callback and entity export. Allocation378, vptr101ba038,145 slots, parent101a4a3c, exports3/147/705, sk_spitter_health binding, two own type10 integer descriptors and49 inherited descriptors agree. TakeDamage64 versus inherited TraceAttack60 and own Think134 are distinguished. The root contract correctly uses targetname atpev+1d0 for Save's diagnostic owner label and preserves Restore's fresh reader versus Save's cached writer. It does not turn the two activation flags into time descriptors or claim that all object state is serialized.

All18 adjacent intervals are checked byte-for-byte. Seventeen are padding;73192..73200 contains14 CC, the complete82-byte/25-instruction helper731a0..731f2, then14 CC. The helper is independently decoded, has source=null and explicit zero REVIEW credit. The verifier independently repeats the all-file-backed-section, overlapping DWORD and E8/E9 byte-candidate scans into the entire helper interval; none are found. Neither verifier nor contract converts this bounded absence into proof of dead code or invents a normal gameplay caller.

All19 successful REA observations were separately inspected through normalized results and asserted against original digest, operation, evidence ID, entrypoint, available contiguous ranges and exact body byte totals. Both missing-helper files019/020 are explicit errors for **procedure_info**, not pseudocode. Their identical SHA256 is `98d1bc5c4a3843ac2496c6bb96e6c24241e0fecb14bcc769f8a0dc4e8082e27f`; both requests in retained request.json are the same procedure_info lookup of ram:0x100731a0. Their diagnostics identify the original target SHA and remote procedure_not_found. The final contract, capture/support provider_inventory and C peer correctly explain that duplicate requests are not independent provider evidence. No new query or retry was issued by this reviewer. REA verification correctly retains queries_succeeded=false, input_unchanged=true, target_executed=false and cleanup exit0.

Read all19 merged notes (A10+B4+C5) and independently checked exact equality with the final author lists, unique scope membership, monsters classification and existing evidence paths. No helper note appears among the credited19. All three peer PASS reports bind their complete final artifact lists: seven A, seven B and nine C. B's resolved NULL-private versus unguarded-pev distinction and C's resolved duplicate-REA provenance are preserved in final notes/contracts and their peer hashes. Exact low-level behavior and runtime/mock limitations remain in the detailed contracts.

## Actual independent replay and preservation

Ran `python -B -X utf8 analysis/server-spitter/verify.py --replay` with PYTHONDONTWRITEBYTECODE=1. Exit0; parsed stdout exactly equals the retained root `fullpass292-packet-proof.json`:

- 19 saved primary bodies /3,199 bytes /873 instructions.
- 206 raw pins /52 dependency records /19 successful fresh REA observations /19 notes.
- Separate omitted native helper82 bytes /25 instructions /zero saved-C credit.
- All eight stdout replays PASS: shared native capture, three support captures, three primary fixture scripts and separate helper fixture.

Primary metrics are A1,007 cases/39,037 steps/246 of251; B556/30,297/418 of419; C350/12,139/203 of203. Combined primary total is1,913 cases,81,473 steps and867 of873 instruction addresses. A's four expected symbolic NULL faults remain included and explicit. The six static-only instructions are A's five constant-false ShouldGib branch instructions and B's negative-square-sum CRT fallback at10073d0c. They are not forced reachable to inflate coverage. The separate helper adds16 cases/400 steps/25 of25 only to native evidence, not primary progress.

Independent outer snapshots compared SHA256, size and nanosecond mtime of **131 distinct files** before/after replay: all65 packet files, three central files, three original binaries, integration script,19 canonical primary sources and deduplicated support dependencies including immutable VM. Every tuple remained identical. All888 historical baseline hashes match both before and after. The central REVIEW dictionary exactly equals the fixed4,419-entry prepass snapshot; every author prior-REVIEW block is an exact subset. Git remains on main at the baseline HEAD.

Original binary hashes were independently required, not just compared before/after: server751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641; client e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360; engine9dd34e536c4bb7cda3bc1bc4f0f5f6163687566a16f35c0ea0be59f93da62875.

## Integration guards and count audit

Read all prepare/integrate/verify modes. Prepare checks original/historical/central baselines, all4,419 exact prior REVIEW bodies,19 unique new entries disjoint from prior, actual source membership, immutable author snapshots and bound packet proof/state. It requires the final peer to accept this manifest. Integrate rechecks baselines, packet and peer before the notes import. Verification compares every prior REVIEW body exactly, each new generated block to canonical notes, monsters categorization, evidence paths, totals, percentages, idempotent catalogue generation, tests and a post-integration packet replay. Pending must equal all FUNCTION keys minus REVIEW keys, have4,346 entries and contain none of these19 new records. This directly checks the user's queue-cleanup requirement.

Independent counting of current catalogue records gives8,784 address records and8,896 saved C files. The4,419 current REVIEW entries cover4,531 C files. Each of the19 new entries has exactly one C file;731a0 has no canonical server C file and no new note. Expected postintegration totals are therefore:

- REVIEW: **4,419+19=4,438 /8,784 (50.52%)**.
- C files attached to reviewed records: **4,531+19=4,550 /8,896 (51.15%)**.
- Pending saved address records: **8,784−4,438=4,346**.

These are validated expected postintegration totals; this reviewer did not execute the import. The script's final checks will verify the actual changed catalogue. Static review percentages are not labelled as compilable-source recovery. `source_reconstruction.percent` remains null/unassessed. The new native-only helper demonstrates why a future empty saved queue would still not prove complete coverage of the original binary.

## Limits and disposition

No remaining blocker found in this finite packet/integration review. Original game or DLL execution, resource mutation, actual audio/visual/network/save-container behavior and compilable-source parity were not tested or claimed. Engine/virtual/allocator/normalizer/serializer calls remain explicit mocks, and finite instruction coverage is not exhaustive state/path equivalence. FP traps, arbitrary pointer lifetime and recursive callbacks remain bounded by each author contract. Duplicate missing-procedure observations add no independent corroboration or new C credit. Stop after this report; no next batch is authorized by this acceptance.
