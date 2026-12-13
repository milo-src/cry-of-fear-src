# PASS288 — independent peer of identity support

**PASS within the stated static scope; no blocking discrepancies found.** Reviewer `/root/rifle_b_peer285` is the C author, independent of the root-authored identity capture. This review adds no primary REVIEW credit. Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` was read as bytes only and rehashed unchanged afterward. No DLL load/execution, game interaction or original-resource edits.

## Frozen inputs

| File | SHA256 |
|---|---|
| p288_identity.json | `2ff0497973987179e65680b45f5cad17fe1b8f1080b5560a09f0781e4be09eec` |
| p288_identity_capture.py | `0f3066d6a09aeafda649daf97ea631ffd03cd3096318e98264ac6fee313bf8dd` |
| p288_identity.md | `9d63b977dd5c4ee92e72b61b450d6fc8f9d19d094a04423465d3016c441d8c9f` |

Reviewed the complete capture program and identity report. Independently mapped original PE32 sections using headers and file-backed bounds, checked every one of 183 raw byte pins and SHA, all 435 derived/parent slot comparisons, 18 base descriptors, 49 serializer descriptors/names, four matching named exports, six skill binding windows and eight source/prior REVIEW prerequisites. The prerequisite snapshots match the catalog; source hashes match canonical C. Full skill-producer bytes/source hash were checked, but this peer does not claim a new full semantic review of that already-reviewed routine.

Read-only replay of the unmodified capture was performed in memory with `Path.write_text` intercepted: its sole JSON output exactly equals the frozen JSON text. The interception prevents a frozen artifact write; it does not change parsing, PE lookup, native decoding or search logic. A second independent implementation checked actual original bytes, so replay alone is not the basis for acceptance.

## Confirmed connections

CRCrazy, CSawCrazy and CSawrunner factories contain allocation36c and concrete vptr101b831c/101b857c/101b895c. COL/type descriptors and all six RTTI base entries establish each own class followed by CBaseMonster, CBaseToggle, CBaseAnimating, CBaseDelay, CBaseEntity. Zero object/construction displacement, attributes and PMDs match the report. Each 145-slot sequence ends before the stated literal, not an additional code slot. Own override counts11/13/12 and parent matches are exact; all36 overrides lie in the44-body scope.

Save38→100c1ec0 and Restore3c→100c19a0 are inherited in all three. Every16-byte CBaseMonster descriptor was independently unpacked as type/name/offset/count/flags. None covers own368; the claim remains limited to this monster table and absence of an own override, not arbitrary external persistence. Slot230 AlertSound and238 PainSound distinctions match parent dispatch, including Sawrunner b6b0 being a direct helper rather than an own override.

Independently decoded the PE export name/ordinal/address arrays: SawTouch1006b1c0 ordinal265, monster_rcrazy1006ac00 ordinal695, monster_sawcrazy1006b5b0 ordinal698, monster_sawrunner1006c050 ordinal699. Repeated raw section scans found zero absolute DWORD candidates and zero .text E8/E9 relative byte candidates for SawTouch. This is correctly described as a bounded search, not proof of unreachability; name-based export dispatch and callback restoration remain open. No justification for automatically wiring contact damage follows from the export alone.

For all six skill bindings, the actual PUSH string address, CALL100fc6c0 and FSTP destination were independently checked against PE bytes and raw strings. Sawrunner globals800/804/808 and CRCrazy7dc/7e0/7e4 relative to10226000 match the report. The existing skill helper contract, not naming analogy, supports difficulty suffixing; no defaults/runtime skill values were inferred. Interfunction gaps from1006a2c0 through1006c055 contain only90/cc padding.

## Limits and result

No blocker or required correction. The frozen report separates primary body analysis, identity support, existing helper evidence and unresolved runtime reachability accurately. REA44 procedure-boundary provenance is root evidence, not independently re-run by this peer; complete A bodies were separately checked in p288_peer_a.md and C by its author/other peer. These checks do not prove all computed references, allocator behavior, external save/load behavior, audio/resource validity or gameplay equivalence. Future portable capture rebasing requires a new script hash; the original frozen input hashes above identify the reviewed version.
