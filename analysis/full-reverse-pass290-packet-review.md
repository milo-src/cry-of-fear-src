# PASS290 final independent packet review

Result: **PASS**

Accepted frozen manifest SHA256: **76102b0fbc0bad4775cd7bec50c6e53025cf2265586a092d4bb1c72a874cc410**.

Scope: final `analysis/server-zombie-slower` packet, all59 files including the manifest (58 bound content files), root contract/verifier,21 retained REA outcomes,19 merged notes, three independent author peers, and guarded `analysis/local/finish_fullpass290.py`. This reviewer authored C and independently reviewed A earlier; B semantics rely on its separate independent full-body peer, whose report and frozen bindings were read. The final review checks packet/root integration claims and does not present self-review of C as independent author acceptance; C has its own independent B peer.

## Root artifacts bound by this acceptance

| File | SHA256 |
|---|---|
| analysis/server-zombie-slower/manifest.json | 76102b0fbc0bad4775cd7bec50c6e53025cf2265586a092d4bb1c72a874cc410 |
| analysis/server-zombie-slower/verify.py | eca0bf2c934e140da3f0dd917a3c932c6eac3004d76ff5c44fa956e35aab46da |
| analysis/server-zombie-slower/contract.md | ef37db6561160a5549bb8978ed73fbfb7b07d3f3899e2b3ce4753997d2a2573b |
| analysis/server-zombie-slower/rea-summary.json | 7cb47743260f2c94361d1c19d39a7446f7bef769c4199385d8947cd87a9ddf17 |
| analysis/server-zombie-slower/notes.json | 81df6fb05d949f43b3595e6d7c4776c604fab657b4b32e532e5897d60c1d3f68 |
| analysis/local/finish_fullpass290.py | 48dbee311ed105752cc12903060eb6058e44c0952e84264b8a36d676a7296a32 |

No frozen packet, historical evidence, catalogue, progress file, shared VM, original resource or game file was edited. This report is the only file written by the final review. The integration script was read, not executed.

## Verifier and provenance review

The verifier is substantive, not a JSON-to-itself success check. It requires an exact manifest inventory; reopens the original SHA-pinned PE32; parses the real section map; validates native byte hashes and canonical C header ranges; freshly disassembles every complete primary/support interval and checks byte continuity plus normalized instruction arrays. Source/dependency and raw-pin hashes are checked against current filesystem/original PE data. During replay, four captures recompute native/support data and three fixture scripts interpret fresh decoded instructions, returning reports that must match the frozen metrics. Its final snapshot compares packet hashes, sizes and modification times and rechecks the original DLL hash.

Explicit identity invariants enforce one CZombie class, allocation36c,145 slots, actual original parent/derived slot values and14 overrides. The19-body scope closes over those14 entries plus factory, direct attack sound, zero sound gate and two exports. Both export names/ordinals and three skill producer bindings are constrained; capture replay independently rebuilds their RTTI/export/string/native windows. The inherited descriptor table and other supportive metadata are PE-pinned and replayed; they are not counted as new primaries.

The native gap classifier correctly retains17 padding gaps and the single664-byte nonpadding interval722a8..72540. It explicitly separates637 bytes/150 instructions, surrounding padding and16 bytes of switch data. The helper has source=null, canonical_source_present=false and credit0. The whole-interval reference scan is reproduced: four own switch DWORDs plus one E8 byte candidate at724d4, which is not an instruction boundary and sits within the confirmed MOV at724d2. Neither root contract nor verifier converts absence of a direct stored/call reference into proof of unreachable code. No fictitious C body or relationship to ordinary Killed execution is introduced.

Read all19 successful REA normalized body outcomes and independently checked their operation, original-target digest, available/contiguous body extent and scope membership. The two error records were inspected as errors: procedure_info and procedure_pseudo_code for722b0 each report remote procedure_not_found against the same target digest. Their metadata/operations and summaries agree. `queries_succeeded:false`, original input unchanged, target_executed:false and REA cleanup exit0 are retained. The successful19-body total excludes these two failed lookups. No same-request retry or new provider query was made by this review.

All19 merged notes were read, match the11 A plus8 B author notes exactly, use subsystem `monsters`, and point to existing canonical/support/contract evidence. No C helper note is inserted into the primary list. The three peer PASS reports bind every frozen author artifact: seven A, seven B, six C. Their limitations and specific static-only addresses survive in the root contract and verifier.

## Actual independent replay and outer immutability

Ran `python -B -X utf8 analysis/server-zombie-slower/verify.py --replay` with PYTHONDONTWRITEBYTECODE=1. Exit0; parsed output exactly equals the retained root packet proof:

- 19 primary saved bodies /2,847 native bytes /786 decoded instructions.
- 224 original raw pins,40 dependency records,19 fresh successful REA body observations,19 notes.
- Manual omitted helper637 bytes /150 instructions, zero new C/REVIEW credit.
- All seven stdout replays PASS: shared body capture; A/B/C support captures; A/B/C decoded fixtures.

Fixture metrics remain A634 cases/26,699 steps/251 of256; B1,179/65,619/529 of530; C124/44,492/150 of150. Primary coverage is780/786; the five statically impossible gib-action instructions and one ordered-negative squared-length CRT fallback remain explicit. C's helper coverage is additional native analysis, never primary C credit. External calls remain mocks and finite address coverage is not exhaustive state/path equivalence.

Independent outer snapshots compared SHA256, size and nanosecond mtime of all59 packet files and the three central files before/after the replay: identical. All884 historical baseline hashes still match. The current central catalogue REVIEW dictionary exactly equals the frozen4385-entry pre-pass snapshot; the checked fixed author REVIEW snapshots are exact subsets of it.

Central hashes at review, unchanged:

| File | SHA256 |
|---|---|
| decompiled/FUNCTION_CATALOG.txt | b4b32f29d68c05f5321b0097e1ddf16a49802be170d29aa312a1a6fa851afff3 |
| decompiled/PROGRESS.json | d7646dfdbd942a4977a6341cc148870c3c0e764407f2122f7689ba86964059fa |
| tools/catalog_decompiled.py | 2c15dae997eb30e6ddf19deedf4cc45204bac04547cd119242c984a766205888 |

## Integration guards and count audit

Read all prepare/integrate/verify paths of the bound integration script. Prepare guards branch main/HEAD, all historical and central hashes, original server/client/engine DLL digests, exact existing REVIEW bodies,19 unique disjoint new notes,19 represented C files, packet proof/state and the final-manifest-bound peer. Integration rechecks those baselines before changing only the workboard/catalog navigation and invoking the existing notes importer. Post-verification requires exact preservation of all4385 prior reviews,19 canonical newly generated blocks, monsters classification, existing evidence paths, accurate record/file totals, source-reconstruction percent=null, catalog tests/idempotency and another complete packet replay. Original binary hashes and scoped git changes are checked. No game deployment, commit, credit reset or source reconstruction is performed by these paths.

Independently counted the current catalogue records and per-record C-file lines, rather than accepting the proposed totals alone:

| Measure | Before | New | Expected after |
|---|---:|---:|---:|
| Reviewed address records |4385|19|4404 of8784 =50.14% |
| C files within reviewed records |4497|19|4516 of8896 =50.76% |
| Pending saved address records |4399|-19|4380 |

All19 new keys are present in the saved catalogue and absent from the prior REVIEW map. The helper722b0 contributes0. The denominator8896 is saved C files, not original source lines or full binary completeness. The script and root contract clearly leave the percentage of compiling, behaviorally equivalent reconstructed source unassessed. An empty saved-corpus queue alone is explicitly not considered proof of full binary coverage.

## Decision and accepted limits

No blocking finding was identified. The bound packet and guarded integration are accepted for static-analysis documentation import only. This acceptance does not assert that integration already ran; postintegration verification remains the root's next step. It does not certify playable reconstructed sources, full runtime behavior, dependency transitive execution, all FP modes, rendering/audio, real allocation or object-lifetime safety. No original DLL/game execution occurred. The helper's absent provider entry and unknown real incoming path remain open and visible.
