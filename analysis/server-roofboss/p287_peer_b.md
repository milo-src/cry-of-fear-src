# PASS287 independent peer B (root)

Result: PASS within declared static scope. All six canonical C bodies and all464 native instructions read in full independently of the author narrative. Native ordering/branches compared to audit. Original PE was reread by fixture;977 cases/138150 steps/457 of464 reproduced. No target execution.

Checked: DartTouch actual tail jump vs TrackTouch nested call; DieTouch RET4/nonvolatile/stack cleanup; fresh pev reloads for effect coordinates and damage cleanup; signed WORD model indices; cvar/takedamage NaN selection; full EAX target gate; attacker edict+80 modulo32; no Touch clear on DieTouch; double .1 versus float4 scheduling; ordered expiry; handle probe/resolve boundaries; cached virtual table before resolve; returned pointer distinct from output buffer; exact float32 squared-length ordering; desired/current blend and zero fallback; current velocity repeated speed multiplication in LKP fallback; owner FL_MONSTER-controlled jitter and lack of renormalization; fresh pev per RNG component; final solid2 and incidental handle return.

Fixture implementation inspected including decoder byte checks, PE mapping, strict unknown memory accesses, explicit mock calls, stack/ST0/caller-saved clobber and separate vector oracle. No semantic-only model was counted as decoded coverage. Seven static-only instructions match native: three negative-sum CRTsqrt call branches and four zero-current-speed instructions dominated by ordered speed<.1. No forced PC coverage.

A preliminary documentation question about stored PE mapping was resolved against the actual frozen JSON: image_base, five sections and per-range/raw file_offset/rva are present. No author change requested for that issue. Parent descriptor chain remains explicitly assigned to root/scout integration; generic helpers not recounted.

Limitations remain valid: mocked engine/serializer-like external boundaries, no original DLL or game execution, no hardware FP exception/mode proof, no whole-system/source parity. Partial geometry/target class identity beyond these bodies remains external.

Frozen inputs:

```json
{
  "p287_b.md": "05fe7a7f037be1a212eb85cec421cfc92392028a77c97826c25262106d5a0f5a",
  "p287_b.json": "b8a45fe86ef72cc1afd5ec6f769e7fc6b394afb57263a61ea8f46ee5d3dda9de",
  "p287_b_capture.py": "ac7913a1016e7548be5b23ced303d764a91a301c0677eded1783f5627d0946d5",
  "p287_b_fixtures.py": "6bab8c9a272164b520ab14d7400bf40c033f5c531563daf155274fb690e58272",
  "p287_b_fixtures.md": "cf0a93862a32825ea3c3ba4b63597b6105a0b8a73bd96898efe2515bbffdfc8d"
}
```

Final documentation correction reviewed: engine import table starts at10222f48 (100b4aa0 copies144 DWORDs), not10222f30. Individual imported cells were already correct. No native bytes or fixture semantics changed.
