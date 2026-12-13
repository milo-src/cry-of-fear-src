# PASS287 portable packet independent peer

Result: **PASS** for the declared portable evidence/coverage/replay scope. No blocking finding. Reviewed `analysis/server-roofboss` before catalog integration; no portable, historical, catalog or game files were changed by this peer. Original DLL was read, not executed.

## Frozen inputs

| Input | SHA256 |
|---|---|
| Original server DLL | 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 |
| contract.md | 58d2f6814abf691bcfde2b59e0a31c52f77afc8e40207334acc3f170c4a59db8 |
| notes.json | 867db6c04d22d54d21dc5aa55b367fcecbe8a65cd34162d05e74b8321f03bcf5 |
| portability.json | 16fb174dd7ab78c54482fbd07210dbb3a6ae150db4c2eaa0eec305834eafee7c |
| prior-reviews.txt | 1538ee532eab9cc6288c96e13d8b43d9cc02397546094ebc8b3a96a618be6a74 |
| Portable verify.py initially run | 31f4e20baaf0d2102fa21125ccc3f6b8a726749cf1f96b11b267422cde3388b7 |
| Stronger local verifier independently run | d0a6a6c26b88f9f66f92b6bd116c30dae0fd61f9e4d4de3ab89cba57dfae9f38 |
| Portable p287_c.json | 282bad465100633da66b7fd130d3ebc75789d567332754e0a4a9b39d92597fd2 |

All 28 `portability.json/files` records were independently checked: each author source exists and matches its author hash; every portable file matches its portable hash. Snapshot and notes hashes agree with the manifest metadata. The manifest preserves the distinction between original author files and adapted copies.

## Portability inspection

Compared all eight capture/fixture scripts with the author versions. A/B/root captures only redirect the mutable catalog lookup to same-directory `prior-reviews.txt`. C capture additionally rebases its scout and candidates dependencies to `analysis/server-roofboss`. C fixture redirects its catalog lookup to the same snapshot. A/B/root fixture source text is unchanged; root fixture's byte-hash difference is line endings only.

The C JSON has exactly five changed leaves: two scout/candidates dependency paths, fixture script path, fixture script SHA256, and fixture report path. All native bytes, source hashes, raw pins and fixture metrics are preserved. A/B/root JSON are byte-identical to their author versions. The snapshot contains 42 unique prior REVIEW blocks supplying 48 recorded references; it excludes all 34 newly reviewed primary addresses. This permits replay after catalog integration without a new REVIEW altering an old fixture assertion.

No requirement was added to rewrite historical command examples in frozen author Markdown. Those documents intentionally retain author-time `analysis/local` paths. The current portable command and dependencies are documented by contract, manifest and actual adapted scripts. Runtime replay dependencies, notes evidence and current capture paths are the relevant portability checks.

## Independent execution

Executed successfully, not merely inspected the parent's saved proof:

```text
python -B analysis/server-roofboss/verify.py --run-fixtures --replay-captures
python -B analysis/local/p287_verify_packet.py analysis/server-roofboss
```

The first command ran all four decoded-instruction fixture suites and all four capture replays. The second independently applied the final stronger snapshot and C fixture-metadata guards to the actual portable packet. Both returned PASS. Replays compared buffered final writes with frozen outputs; C's intermediate first JSON write was checked as the final JSON without its fixture metadata. Bytecode writes were disabled for children via environment, and packet output hashes were checked unchanged. This is a bounded replay harness, not a general operating-system sandbox.

| Group | Cases | Decoded steps | Reached / total instructions |
|---|---:|---:|---:|
| A | 588 | 96646 | 757 / 762 |
| B | 977 | 138150 | 457 / 464 |
| C | 835 | 81243 | 302 / 302 |
| root | 244 | 4622 | 245 / 245 |
| Total | 2644 | 320661 | 1761 / 1773 |

Actual fixture result fields were parsed and checked, including A's four expected fault cases and B's seven precise static-only instruction addresses. Counts are not inferred from exit code alone. Root also includes symbolic null-access fault cases; external callbacks remain explicit mocks. The 12 unreached instructions are preserved as static-only evidence, not silently counted as runtime coverage.

Fresh PE/source validation passed for 34 unique prior-OPEN primaries, 6625 bytes and 1773 instructions; 240 raw-pin checks, 141 source checks, 72 dependency checks and 48 prior REVIEW references. Identity checks cover three classes, 361 vtable slots, 14 own descriptors and nine actual exports. These are check counts, not counts of newly restored files.

## Notes, links and unresolved evidence

`notes.json` contains exactly 34 unique primary entries, with the exact native-primary address set and no extra credit for dependencies. Every entry has nonempty summary/details, confidence high and subsystem `monsters`. All 175 evidence references resolve; none depend on `analysis/local`. Each entry includes its own canonical C and the corresponding group JSON. This peer checked coverage, routing and reference integrity; it does not replace the separate semantic notes peer or the four full author/native peer audits.

Read the complete contract. All nine Markdown links resolve. Its primary totals, identity table, group routes, snapshot/replay explanation, serializer crosslink, fixture metrics and limitations agree with the packet. HeadKilled10068b50 remains prior support, not a new primary. The 35 successful REA bounds include that prior support; exactly two explicit no-procedure errors remain for1006a220. Read the separate unindexed report: its 103 bytes are a bounded native discovery with unresolved class/reachability, no canonical C, no REVIEW credit and no denominator change. Neither the contract nor verifier converts it into an indexed success.

## Nonblocking verifier version note

The initially copied portable verifier predates the final three defensive checks: exact deduplicated snapshot schema/absence of new primaries, fixed snapshot lookup in five affected scripts, and exact portable C fixture metadata. It already performs full PE/source/raw checks and parses replay metrics. The stronger local verifier independently passed against this packet, so this version difference revealed no packet defect. Parent accepted copying the stronger verifier before integration. The frozen stronger skeleton SHA is listed above. This peer does not claim to have executed a later copied file; parent should run its final proof after that copy.

## Limits

The packet remains repository-relative and requires the canonical C/SDK corpus, shared decoded VM, Python, objdump and the original DLL. Capture/fixture replay retains its pinned DLL location; verifier `--binary` does not relocate author replay inputs. Objdump formatting/version and file-path conventions remain reproducibility dependencies. Frozen author prose and author hashes intentionally preserve provenance.

This verifies static evidence, bounded decoded-instruction execution and portable reference integrity. It does not execute the game, prove all engine/map/resource side effects, establish runtime equivalence or provide buildable recovered source. The verifier reports no new review credit by itself and leaves recovered-source percentage unestimated. Catalog integration and its old-review preservation/recount are a subsequent parent task.
