# PASS290 C independent peer review

Result: **PASS**

Reviewer: `/root/rifle_b_peer285`. Scope: CZombie native identity and the omitted helper100722b0. All six author artifacts remain frozen; only this peer report was written. No new canonical C file, central REVIEW credit, game implementation or runtime-equivalence claim is granted.

## Frozen artifact binding

| Artifact | SHA256 |
|---|---|
| c_capture.py | `c915ac7e3cecc73fbe59a6c81e54ab5215708a45de56f51858ebc06daf091dbd` |
| c_support.json | `546d7beebf2f1a90873c0063a0bd01ca303ae8a10a44459acfa8aba9307d550d` |
| c_contract.md | `6daae650cde738c07136121877a70aa075a8dcfc8410a8bbaf8b3638ff33c04a` |
| c_prior_reviews.txt | `b1c8956ba1ae9ab5a24f698527c895e306dcafbb76cea607fe6be581ac44cb3e` |
| c_fixtures.py | `b1e882a9f54f1727a9eb6f24674139f799b5e530a63eb168a1a4a8575663c325` |
| c_fixtures.json | `0442d7c88f173ec54b969cbdf3b48431d99a3d92c9ac59fd9ff80264a7425739` |

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

## Independent verification and reading

Read the full capture and fixture implementations, fixture oracle/assertions and report, contract, and semantic contents of all twelve frozen prior-review records. Each record was also compared against the pre-PASS290 catalog snapshot. Read every one of the150 native instructions in the637-byte helper. No canonical C exists at this entry; no fabricated pseudocode was used. Read the seven complete supporting C/native bodies1009f400,10092200,1002a8e0,1008ac80,10092660,1000e1f0,100c1ec0, plus the identity factory10071950 and both export trampolines. Skill semantics were checked at the three bounded native producer sequences; this is not a new whole-producer review.

An independent in-memory verifier parsed DOS/PE32 headers and sections without importing c_capture.py. It verified all150 raw pins including actual file offsets, hashes and strings, all12 dependency source hashes, all49 inherited descriptors, and all145 CZombie slots against their CBaseMonster counterparts. Fresh objdump decoding checked every contiguous byte/instruction in helper plus seven support ranges: **1,345 bytes /370 instructions**. The complete pinned skill producer bytes/source hash also matched, and its three PUSH/CALL/FSTP bindings were decoded directly from original bytes.

Verified COL/type/hierarchy links: CZombie→CBaseMonster→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity; all recorded PMDs/attributes and contained-base values matched raw descriptors. Factory allocation36c and stored vptr101b9b74 agree. Exactly14 own overrides occur among145 slots. Save38/Restore3c remain inherited;49 native descriptors back the published field names. Neither10071a10 nor10071dc0 is falsely counted as a vtable override.

Independently enumerated all846 named exports and846 function slots. Exact owned exports are monster_slower/ordinal702→100727a0 and monster_zombie/ordinal715→100727b0, both native tail jumps to10071950. Other matching names are monster_slower3→1005a2b0 and monster_slowerstuck→100730b0; they are correctly excluded. No named export targets any byte of the omitted helper.

## Native semantic findings

The full helper matches the contract. Its incoming ECX is unused locally; three stack DWORDs form XYZ and finalRET12 cleans them, with the original aligned stack restored. The sprite creation call's outgoing animate slot is rewritten to zero and reused as the subsequent virtual8 argument; this is intentional stack layout, not an imbalance.

Sprite scale/framerate/deadline/Think writes precede virtual8; render writes use freshly read pev afterward. Actual sprite/gib slot8 pins resolve1000e1f0, forwarding(delay,0) to virtual4 with RET4. This boundary schedules; it does not prove immediate execution. Supporting CGib SpawnModel sets its defaults and Think/Touch after its own scheduler call, and does not locally overwrite velocity.

The initial scratch reads are not initialized in this body, but their values are overwritten by case0 before contributing to output. All four switch destinations are valid instruction boundaries. Index4 follows the unsigned-default path and reuses index3 velocity(0,-50,50); there are five gibs, not four or five distinct directions. The original16-byte switch table is correctly classified as data after the3-byte NOP tail.

The remaining deadline is sampled before RandomFloat can mutate time. The x87 return is multiplied by float2 and narrowed, stored in lifetimeE8, then ordered remaining>maximum alone invokes virtual8. The caller clearsE8 after that callback; equality/unordered skip it. The two later random results write fresh-pev angular X/Y only; angular Z is untouched locally. Null-result reads at722e8 and723a4 are correctly described as caller-boundary probes; actual factory failure behavior is not misrepresented as gracefulNULL.

## Omission and reachability

Reproduced the overlapping DWORD and E8/E9 scan over all file-backed sections. Its only absolute interior references are the four switch-table words. The sole relative-byte candidate724d4→724d9 lies inside the displacement of `c7 86 e8 00 00 00 00 00 00 00` beginning724d2, not a decodedCALL. This establishes only the stated bounded scan result, not unreachable code or a normal death link. The other17 saved-scope gaps are padding; the Spawn/TakeDamage gap contains the genuine637-byte body plus padding/table.

Read both fresh REA error artifacts019/020: each reports no procedure at100722b0 for the original target hash. They are correctly retained as provider-inventory failures. A manual native helper is useful evidence but adds **zero** canonical-C recovery/review credit.

## Replay and limits

Ran c_capture.py and c_fixtures.py with Python `-B -X utf8`, collecting stdout only. Both parsed results exactly matched their frozen JSON. Fixture replay: **124 cases /44,492 steps /150 of150 helper instructions**;112 delay/callback cases,10 frame/origin/scratch cases,2 expected unchecked-null reads. All5 velocity results, fifth reuse, random bounds, render order, captured-time gate, body/blood values and untouched angularZ were asserted. Ordinary cases preserve nonvolatile registers and return marker, balance15 x87 results/pops, and finish RET12 cleanup. External calls are explicit mocks, not executions of the original engine.

Outer before/after SHA256, size and nanosecond-mtime snapshots matched for24 distinct paths: six author artifacts, original DLL, immutable shared VM, twelve canonical dependencies, native/scope captures and the two REA error artifacts. No source, frozen report or original binary was changed.

No substantive findings require correction. Remaining limits are explicit: finite modeled inputs, host binary64 for selected x87 cases, no arbitrary FP exception/precision equivalence, no live engine/resource/rendering proof, no full transitive simulation of external callees, and unresolved real incoming reachability. This finite review does not broaden those claims.
