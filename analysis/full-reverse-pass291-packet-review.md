# PASS291 final independent packet review

Result: **PASS**

Accepted frozen manifest SHA256: **e9ac600e3dbde3d6c6dbde3127179c73fc103eb16a8726b54d01c0e3d0e834b6**.

Scope: final `analysis/server-slowerstuck` packet, all 57 files including the manifest (56 bound content files), root contract/verifier, 15 retained REA outcomes, 15 merged notes, three author peer reports, and guarded `analysis/local/finish_fullpass291.py`. This reviewer authored C and independently reviewed A earlier. B semantics rely on its separate independent full-body peer, whose report and frozen bindings were read. C is accepted through its separate independent B peer; this final root audit does not relabel self-review as independent author review.

## Accepted root artifacts

| File | SHA256 |
|---|---|
| analysis/server-slowerstuck/manifest.json | e9ac600e3dbde3d6c6dbde3127179c73fc103eb16a8726b54d01c0e3d0e834b6 |
| analysis/server-slowerstuck/verify.py | 80cbf0b753e207f2618938c78a35b96b6bcc4ba95158f9252e93b1e0c059da1f |
| analysis/server-slowerstuck/contract.md | 2cfc70b3f99a6c5dd46ebdd1aab579405b204dcf6dca0fe3a94f879c573ca51a |
| analysis/server-slowerstuck/notes.json | 75488d04b377e3a605b6109a27e69e1569cc02656e9052c8e2482205383bb385 |
| analysis/server-slowerstuck/scope.json | 08a7e487cac612495e8b1e83749bea536621ba205a1560996e1d686685b4b364 |
| analysis/server-slowerstuck/native.json | 156944b9164b4f18c13c73b71049073170b0122ac6fc9525188eadd99cd11169 |
| analysis/server-slowerstuck/rea-summary.json | b624408a14d624a174729fc846cac487034fee59bcb05e57f55c4de6c7b14e28 |
| analysis/local/finish_fullpass291.py | 313afad645605cd0d802d275e90375105bc4aa967dbdd47d0edfe03126b5bffb |

No frozen packet, central catalogue, progress file, historical evidence, shared VM, original resource or game file was edited. This report is the only file written by this final review. The integration script was read, not executed.

## Root verification and provenance

The verifier checks evidence beyond consistency between generated JSON fields. It opens the SHA-pinned original PE32, parses its section mapping, compares each primary's actual bytes and hashes, validates canonical source hashes and header ranges, and freshly disassembles complete primary/support ranges with byte continuity and exact normalized instruction comparisons. Raw pins and dependencies are checked against original PE/source data. Four capture replays recompute their results; three decoded-instruction fixture replays must reproduce the frozen reports exactly. Manifest inventory and hashes are exact, and final packet SHA/size/mtime preservation is enforced. The descriptor loop now uses `field_count`, so it no longer overwrites the primary instruction count; the actual independent run reports 603.

Identity assertions require CSlowerstuck allocation 36c, actual vptr 101b9dd8, parent 101a4a3c, 145 slots and 12 own overrides, using original slot values. Those 12 entries plus factory, direct AttackSound and export close the 15-body scope. Export ordinal 704 / monster_slowerstuck targets 100727c0 through the retained 100730b0 thunk. Slot 64 is TakeDamage 10073040; slot 60 inherits TraceAttack 1008c4d0 and slot 134 inherits Think 100c0430. No copied CZombie Think or TraceAttack body receives credit. Three shared zombie skill bindings and all 49 inherited descriptors are pinned and replayed; these supporting facts are not additional primary bodies.

The classifier checks 14 adjacent intervals: 13 nonempty padding intervals and one zero-length interval. No unindexed helper is inferred from this local group, nor is broader binary completeness claimed. The previous PASS290 omitted-helper limitation remains open. A minor WORKBOARD wording ambiguity was corrected in the integration script after replay: it now explicitly says 13 padding intervals plus one zero-length interval. Independently reversing that single text replacement reproduces the previously reviewed script SHA256 94ea6439989e1af2d996b1a0330ccea91c38a2f379b0ed59f33308c616ec774f exactly. No executable logic or packet file changed; the final script hash above binds the corrected wording.

Read all 15 REA procedure_info normalized outcomes and checked operation, original-target digest, evidence ID, entry/bounds and scope agreement. Each retained body is available and contiguous; the verifier checks its original inclusive range and byte extent. No unindexed error or retry is concealed in this packet: the summary has exactly 15 successful indexed observations and an empty unindexed list. REA verification retains input_unchanged=true, queries_succeeded=true, target_executed=false and cleanup exit code 0. No new REA query was issued by this reviewer.

All 15 merged notes were read and independently compared with the ordered A8 + B4 + C3 author notes. They use subsystem `monsters`, have unique original addresses and existing evidence paths, and preserve native widths, ABI, callback reloads and uncertainty. All three peer PASS reports bind all seven frozen files of their respective groups. The independent B report explicitly retains exact bits==2 TakeDamage scaling and post-callback argument reloads, custom Killed bookkeeping, constant-false ShouldGib, two potentially distinct Classify calls, and ordered cooldown comparisons.

## Independent execution and preservation

Executed `python -B -X utf8 analysis/server-slowerstuck/verify.py --replay` with PYTHONDONTWRITEBYTECODE=1. Exit 0; parsed stdout exactly equals `analysis/local/fullpass291-packet-proof.json`:

- 15 primary bodies, 2,150 native bytes, 603 decoded instructions.
- 198 raw pins, 31 dependency records, 15 fresh REA bodies and 15 notes.
- All seven stdout replays PASS: shared native capture, A/B/C support captures and A/B/C fixtures.

Metrics remain A 96 cases / 2,121 steps / 127 of 127 instructions; B 1,824 / 81,772 / 331 of 336; C 91 / 6,684 / 140 of 140. Combined: 2,011 cases, 90,577 steps and 598 of 603 primary instruction addresses. A includes four expected symbolic NULL faults. B's five absent instructions at 10072c4f, 10072c51, 10072c56, 10072c57 and 10072c58 are retained as static-only under the pinned constant-false ShouldGib; no invented true result is used to inflate coverage.

Independent outer snapshots compared SHA256, byte size and nanosecond mtime of 65 files before and after the replay: all 57 packet files, three central files, three original binaries, the immutable VM and the integration script. Every tuple remained identical. All 886 historical baseline hashes match both before and after. The current catalogue REVIEW dictionary exactly equals the 4,404-entry prepass snapshot, and all author prior-REVIEW snapshots are exact subsets. Git remains on main at the baseline HEAD. Original server/client/engine hashes are preserved; no DLL/game execution occurred.

## Integration guards and truthful accounting

Read all three modes of the guarded integration script, including the final exact pending-set check. Prepare requires the unchanged baseline and historical/original hashes, 4,404 exact prior REVIEW bodies, 15 unique disjoint new notes, matching packet proof/state, and final peer acceptance of the manifest. Integrate rechecks these inputs before the notes import. Verify compares every prior REVIEW body exactly, each new generated block against its canonical note, all evidence paths, counts and percentages, catalogue idempotence, tests and a post-integration packet replay. It also checks the user's queue-cleanup requirement directly: pending must equal all FUNCTION keys minus REVIEW keys, contain 4,365 addresses and contain none of the 15 newly reviewed addresses.

Independent preintegration counting gives 8,784 address records and 8,896 saved C files, of which 4,516 currently belong to the 4,404 reviewed records. Each of the 15 new records contributes exactly one C file. Therefore the proposed postintegration totals are:

- REVIEW records: 4,404 + 15 = **4,419 / 8,784 (50.31%)**.
- C files attached to reviewed records: 4,516 + 15 = **4,531 / 8,896 (50.93%)**.
- Pending saved address records: 8,784 - 4,419 = **4,365**.

These are validated expected postintegration totals, not a claim that this reviewer ran the import. The script's exact pending comparison and final counts will verify the actual resulting catalogue. Compilable reconstructed-source percentage stays null/unassessed; native helper analysis outside the saved-C inventory is not silently included in either denominator or numerator.

## Limits

No blocking mismatch found. Acceptance is for this bounded static-analysis packet and its guarded integration plan. Engine/virtual/allocator behavior remains explicitly mocked, finite decoded instruction coverage is not exhaustive path/state proof, and original runtime, visuals, sound, complete save/load parity and compilable-source reconstruction were not tested or claimed. Symbolic NULL faults preserve observed native behavior without executing a crashing DLL. The 49 inherited descriptors are layout evidence, not proof that all runtime state is serialized. No game files or original resources were changed.
