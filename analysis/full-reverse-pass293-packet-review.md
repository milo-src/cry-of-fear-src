# PASS293 — independent final packet and integration review

Result: **PASS**

Reviewer: `/root/rifle_c_peer285`. Finite review of root's frozen packet and guarded
integration script. The reviewer authored C; independent `c_peer.md` by the B agent
supplies C's author-independent semantic review. This final audit does not replace
or claim independence for the reviewer's own author work. No integration mode was
executed. Only this local report was written.

## Accepted frozen bindings

| Artifact | SHA256 |
|---|---|
| analysis/server-stranger/manifest.json | 23a2e759922d2446d952fe19102fa2c7156fda7b48c4ace546b354ec13b864b1 |
| analysis/server-stranger/verify.py | 1f2653324b705a5a8471323a77636c653099b33b27cfa0c772e76de041f34c2e |
| analysis/server-stranger/contract.md | 74d4db64a02eebade829c249c11381c6e552661be27c3fc0763ffe0ea1474fe9 |
| analysis/server-stranger/notes.json | f2694895a27f1f722b2b311af8391cdb63474622c555eb96a21e24ac04503299 |
| analysis/server-stranger/deferred-lead.json | 363c8c6f577394ff20cdc1de487eb93d9f27669acc75878c56de3ed17d84d7f8 |
| analysis/server-stranger/rea-summary.json | b7a6de0472b3751c109903a2134ca518f726fad26fe25877484609df9e6cb266 |
| analysis/local/finish_fullpass293.py | 9178ab3978b05df8f4c1132d3260fe66c78ba0f76ed7d1683733aaa3a229f418 |

## Actual independent replay and preservation

Read root contract, full verifier, merged thirteen notes, all three peer reports,
manifest, REA inventory/request/provenance, deferred lead and entire integration
script. Independently ran:

`python -B -X utf8 analysis/server-stranger/verify.py --replay`

Actual stdout JSON exactly equals root's retained `fullpass293-packet-proof.json`:
PASS; target_executed=false; 13 primary bodies,1855 bytes,506 instructions;
168 raw pins,38 dependencies,13 fresh REA bodies,13 notes. All seven stdout replays
passed: native capture, A/B/C support captures and A/B/C fixtures. Replay processes
used PYTHONDONTWRITEBYTECODE=1. The original DLL was never loaded/executed.

An outer snapshot verified unchanged SHA256, size and nanosecond mtime for
109 distinct paths: all56 packet files, integration script, three original binaries,
three central files, canonical primary sources, deduplicated support dependencies,
deferred source and fixed baseline/prior files. Separately checked all890 historical
baseline hashes both before and after replay. Current catalogue REVIEW dictionary
exactly equals all4438 prior records; author prior snapshots remain exact subsets.
Git stays on main at baseline HEAD. No author, central, historical, source, resource
or original-binary changes were made by this review.

## Verification strength and evidence scope

The verifier is not merely comparing generated JSON to itself. It independently
maps original PE32 bytes, checks canonical source hashes/ranges, consumes fresh
objdump instructions contiguously, compares raw support/dependency data, re-reads
all145 target/parent slots and verifies11 overrides plus factory/export close13
saved bodies. It checks the original health PUSH/CALL/FSTP sequence, all49 inherited
descriptors and all12 exact adjacent intervals (11 padding, one empty). Deterministic
captures and peer reviews provide the deeper RTTI/export data verification.

Thirteen unique procedure_info requests match the scope, original digest and exact
provider body extents. There are no missing-procedure claims in this packet;
queries_succeeded/input_unchanged are true, target_executed=false and REA exit0 is
retained. A/B/C peer reports explicitly PASS and bind all seven artifacts per group.
Merged notes are exactly A6+B4+C3; all are subsystem monsters, canonical sources
are included and every evidence path exists. No extra helper receives primary credit.

The independent B peer validates its four bodies and explicit static-only exclusions;
the independent C peer validates three primary bodies, identity and lifecycle. A
has a separate independent peer by this reviewer. Root's summary matches these
bounded contracts, including fresh callbacks, staged sound arguments, integer/FP
quirks, inherited empty PainSound and the double handle resolution.

Fixture totals are truthful:2847 cases,141762 decoded steps,500/506 instructions.
Four A cases are symbolic original NULL-access faults;2843 finish normally.
Five constant-false ShouldGib branch instructions and one negative-square-sum CRT
call remain explicit static-only B instructions. They are not falsely reported as
executed coverage, nor is instruction coverage equated with restored game source.

Deferred100e2560 is a saved pseudocode search lead only. The pinned source contains
the observed1f04 index, monster_stranger and stranger/st_hearbeat.wav tokens and
the described clear. Its native behavior was not promoted to reviewed status.
It is absent from thirteen primary notes and remains in the exact pending set after
the proposed update. Naming and wider behavior remain deferred.

## Integration guards and independent accounting

Inspected all three modes without executing any of them. Prepare checks main/HEAD,
historical/original/central hashes, exact prior reviews, author snapshots, thirteen
new records with one saved C file each, final proof/state and peer binding of both
manifest and this integration-script hash. Integrate rechecks preserved baselines
and packet hashes before applying thirteen notes. Verify checks exact new REVIEW
set and all previous text, canonical notes, evidence paths, subsystem assignment,
file accounting, exact pending set, idempotent regeneration, catalogue tests and
post-integration packet replay, plus scope and original preservation.

Independent read-only catalogue arithmetic agrees with the expected post-state:

| Measure | Before | Proposed after |
|---|---:|---:|
| Reviewed address records /8784 | 4438 | 4451 |
| Reviewed saved C files /8896 | 4550 | 4563 |
| Pending address records | 4346 | 4333 |

The current pending set equals all FUNCTION records minus prior REVIEW records.
All13 proposed keys are distinct members of pending. Removing exactly them yields
4333; their source-file contribution is exactly13. Predicted percentages are
50.67% address records and51.29% saved C files. The compiling-source reconstruction
percentage is null/unassessed and must remain so. Integration itself remains a
future root action; this report does not claim that these post-values are installed.

## Findings and limits

No acceptance-blocking discrepancy found. The packet and guarded script are accepted
at the hashes above. Static analysis and finite decoded instruction fixtures use
explicit engine/resource/allocator/RNG/AI mocks; they do not prove exhaustive
equivalence, transitive engine behavior, full save/load, rendering/audio, arbitrary
pointer lifetime/reentrancy, FP environment parity or reconstructed compilable
source. Nothing in this PASS authorizes broader reverse batches or game changes.
