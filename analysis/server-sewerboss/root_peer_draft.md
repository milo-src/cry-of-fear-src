# PASS289 root evidence / verifier draft peer

Status: identity evidence **PASS**; overall packet not yet frozen or finally replayed. This report reviews the in-progress root artifacts, not author C (which remains frozen). Original DLL was read only. No central or game edits.

## Independent evidence findings

Fresh `identity_capture.py` stdout JSON exactly matched identity.json. A separate PE parser checked all131 raw pins against original DLL SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Independently compared145 CSewerboss vtable entries to145 parent CBaseMonster entries; exactly15 differ. RTTI class/direct parent, allocation370 from actual factory bytes, vptr101b8c28 and following CSewerboss literal agree. The fifteen overrides are:

2c→1006c7f0;30→1006c660;38→1006c750;3c→1006c710;50→1006c1a0;64→1006c940;6c→1006c3f0;11c→1006c1c0;134→1006c560;170→1006c180;174→1006c190;1c0→1006c7b0;1dc→1006c380;230→1006c0c0;238→1006c5f0.

Adding factory1006c060,direct AttackSound1006c120 and export1006c9f0 produces exactly the18 distinct scope/native entries,2,273 bytes/667 instructions. All recorded interfunction gaps actually contain only90/CC. PE export monster_sewerboss has ordinal700 and points1006c9f0. The native producer binds sk_sewerboss_health→1022678c and sk_sewerboss_melee→10226790; both names are pinned strings and both stores/calls appear in captured native producer. The49 inherited Monster descriptors exclude368/36c; the single derived descriptor is type15 m_flElectrocuteTime at36c. No unsupported second derived timer was found.

The high-level contract matches these identity/scope facts. Root has already identified and is correcting the inherited Stop phrasing to ideal-activity selection; physical immobility must remain unproved. The contract's final verifier/peer claims are future completion requirements while this review runs, not results already obtained.

## Concrete verifier findings before final freeze

1. Known integration mismatch: required-file names, peer hash checks and replay pairs assume c_support_capture.py, but the frozen C file is c_capture.py. Root has acknowledged adaptation; renaming C evidence is unnecessary. The file actually reviewed is verify.py (no verifier.py exists).
2. Fixture replay equality currently compares fresh JSON to the saved report without independently requiring `result==PASS`, `target_executed is False`, or the final expected case/step/coverage totals. A matching saved failure/incomplete report would therefore satisfy this comparison. Add explicit schema/result/expected-metric guards once all three reports are frozen; do not aggregate support instructions into new primary coverage.
3. Scope and native range lists are converted to dicts before checking cardinality. Require each raw list length18 and unique entry count18 explicitly. The current artifacts are correct; this closes silent duplicate collapse in future malformed evidence.
4. Identity replay proves reproducibility of the capture, but many semantic claims are output rather than assertions: exact one class, class/vptr/allocation,145slots/15overrides, exact18 target union, two expected skill-name/global pairs, only-padding gaps and sole export ordinal/entry. Pin these expected values in the final verifier. Current values were independently checked above and pass.
5. Keep the primary instruction total667 explicit and validate each group fixture total against the corresponding author scope. Matching a self-consistent captured instruction sum by itself does not establish that a group fixture claims the intended subset. Existing full primary byte/source/objdump checks are otherwise sound.

Exact inventory/hash manifest, REA provenance/extent checks, prior-source hashes, note union, peer author-hash bindings, child `-B`/PYTHONDONTWRITEBYTECODE, and before/after content+size+mtime snapshots are useful existing guards. No DLL execution is introduced by the inspected scripts. Full verifier execution must await the manifest, peers, merged notes and the C naming adaptation; it was deliberately not described as passing here.

## Inspected root draft hashes

- `identity_capture.py`: `f14089efdd02546eaa4a6afeb34f77834bfc16fe7b08abf735f1a2b8b22bbb34`
- `identity.json`: `7bc16c4d851deaafb07e6d821eaa020f64bf7259344b8d75add30985a5f1062f`
- `contract.md`: `fb5a3b828a1324578a96ebf903a891fabee935d7a0d9e67760e2c302d1b15bf3`
- `verify.py`: `563c9503995c9967777c13273fd35cf969bd74bd93421c42c838ef0e32f144a1`
- `scope.json`: `9353c9f57c58118f8ed30d747624bbbf11db66d23a08b72509338bdf9257e581`
- `native.json`: `b0d3819f25d73b01003f331d1502d9c7ac622ebeeffdced6e9667769cc43bd99`
