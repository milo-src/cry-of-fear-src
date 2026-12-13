# PASS288 — class identity and connections

Static supporting evidence; **no independent new REVIEW credit**. Original server PE SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` was read as bytes, never loaded as executable code. Replay: `python -B -X utf8 analysis/server-crazy-saw-monsters/p288_identity_capture.py` after packet preparation. The JSON pins exact data and native skill-producer instructions; prose labels do not replace them.

## Identity

| Class | Factory | Allocation | vptr | Own overrides | COL / type descriptor |
|---|---|---:|---|---:|---|
| CRCrazy |1006a2c0|36c hex|101b831c|11|101fb93c /1021d930|
| CSawCrazy |1006ac10|36c hex|101b857c|13|101fb998 /1021d948|
| CSawrunner |1006b5c0|36c hex|101b895c|12|101fb9f4 /1021d960|

Each has145 vtable slots. Every COL object/construction offset is0. RTTI hierarchy is own class→CBaseMonster→CBaseToggle→CBaseAnimating→CBaseDelay→CBaseEntity; all observed PMDs are[0,-1,0], base flags64 and hierarchy attributes0. Parent vptr101a4a3c independently resolves to CBaseMonster. Full own/parent slot arrays are pinned. Tables terminate at native literals `models/runningcrazy.mdl`, `sawcrazy/death.wav`, `models/sawrunner.mdl` respectively; these are not function slots.

All36 own differences from parent and all4 matching named PE exports land in the44-body scope. Interfunction gaps within1006a2c0..1006c055 contain only90/cc padding. This bounded closure does not rule out helpers or computed indirect references elsewhere.

Slots170/174 are the two range-attack predicates,178/17c the melee predicates (established parent contracts in server-monster-attack-dispatch). CRCrazy and Sawrunner override the range gates with false; SawCrazy overrides all four. Slot230 is AlertSound: CRCrazy→a320, Sawrunner→b620. Sawrunner's b6b0 attack-vocal routine is called directly by its event handler and is not an own vslot. Slot238→bbb0 is its pain handler. Exact labels remain inferred from confirmed parent semantics where original symbol names were lost.

## Save/restore boundary

All three inherit slot38 Save100c1ec0 and3c Restore100c19a0, with no own override. The pinned49-field CBaseMonster serializer table has no entry at object368. Their368 flinch-deadline field therefore is not serialized by that own monster table; no own serializer is evidenced here. This does not claim that save files contain no external representation or that unknown serializers cannot exist. Preserve this distinction when rebuilding the class.

## Skill producer

| Consumer global | Base cvar supplied to100fc6c0 | Producer store |
|---|---|---|
|102267dc|sk_rcrazy_health|100afb7b|
|102267e0|sk_rcrazy_dmg_one_slash|100afb8b|
|102267e4|sk_rcrazy_dmg_both_slash|100afb9b|
|10226800|sk_sawrunner_health|100afb18|
|10226804|sk_sawrunner_dmg_one_slash|100afb2b|
|10226808|sk_sawrunner_dmg_both_slash|100afb3b|

Refresh100af810 uses PUSH literal, CALL100fc6c0, FSTP destination. Existing server-skill-refresh establishes that100fc6c0 appends the current difficulty index to the base name and returns the engine cvar float. This packet does not invent defaults or claim these names themselves are complete registered cvar names. SawCrazy Spawn uses literal150 when incoming health compares equal to zero; it does not read these globals. Existing skill/serializer reviews are prerequisites, not new credit.

## SawTouch reachability remains open

The named export `?SawTouch@CSawCrazy@@QAEXPAVCBaseEntity@@@Z`, ordinal265, points to1006b1c0. Other matching exports are monster_rcrazy→1006ac00 (695), monster_sawcrazy→1006b5b0 (698), monster_sawrunner→1006c050 (699).

No own vslot points to SawTouch. Whole raw file-backed section search found zero absolute DWORD pointer candidates and .text byte search found zero E8/E9 rel32 candidates for1006b1c0. The export directory stores an RVA, so its existence does not contradict the absolute-pointer result. Native Spawn has no SawTouch assignment. Export name lookup, saved callback restoration or external calls remain possible and were not observed at runtime. **Do not implement unconditional contact instakill based solely on the existence of this function.** Its local behavior is separately reviewed by groupB.

## Scope and reproducibility

`p288_identity.json` contains183 raw pins,435 slots,18 base descriptors,49 serializer descriptors,8 frozen prerequisite review blocks,6 native skill binding windows and bounded search results. `p288-rea-summary.json` links44 fresh Ghidra12.1.4 procedure-info evidence IDs with exact saved-body boundaries; the REA session closed/reset successfully and original SHA stayed unchanged. Boundary verification alone gives no semantic credit. External engine callbacks, resources, sound playback, live scheduler and save-load reachability are not executed or verified here.
