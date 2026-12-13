# PASS291 independent peer review — B combat/state

Result: **PASS**

Independent review of all four complete canonical C bodies and every native instruction, the final B contract and four notes, support capture/JSON/prior snapshots, fixture implementation and report. No author file was edited. This report grants no catalog credit and claims no completed game implementation.

## Findings

No blocking mismatch found. Scope is four bodies, 1,213 original bytes, 336 decoded instructions:10072920,10072bc0,10072c30,10073040. The important distinction from the previous class is retained:10073040 is the four-argument TakeDamage override at slot64, not TraceAttack; slot60 inherits1008c4d0.

TakeDamage: verified full DWORD bits==2, float32→double multiplication by original literal0.3→float32, storage back into caller damage slot before callbacks. Alive uses full EAX and waiting uses BYTE+1fc; Pain reloads the vtable. After callbacks, all four arguments, including modified damage, are read again; base1008bc50 result survives in EAX. RET10h and nonvolatile ESI preservation are correct. No prior-class force/normalization/hitgroup behavior was copied in. The explicit Alive/Pain argument-mutation cases test the essential reload distinction.

Killed: verified first TEST of memory low byte, repeated-entry short circuit, attacker edict/private fallbacks, full EAX virtuald0 gate, damage-mask-dependent DWORD counter increment, reward before memory guard, fresh classname/global pointer, sound/conditions/state order, separate owner fallback and virtual54, fresh policy after owner callback, conditional Touch clear and virtual144, health reload after that callback, ordered health<-99 clamp and final state8. NULL attacker is not silently made safe. The claim that reward's first argument is unused is bounded to the preserved historical helper contract. Native ShouldGib is exactly33c0c20400 and CallGib exactlyc20000. Thus the five marked instructions10072c4f/51/56/57/58 are genuinely unreachable under the immutable stub; they were not covered by inventing a true helper result. The shared dead path for both entries and the repeated-entry lack of credit are preserved.

Animation event: verified IDs1/2/3, full CVTTSS2SI damage conversion and five-argument melee ABI; other IDs delegate then return. Punch components and right/forward velocity directions use the actual float32 SSE ordering. Fresh target/global values follow melee. Classify is called twice only after a nonzero first result, then wall/flesh/miss tables and all seven emit arguments are selected. Attack voice is the direct10072880 call after nonzero RNG, not a virtual method. No claim is made that a returned hit pointer means damage succeeded.

IgnoreConditions: verified BaseIgnoreConditions callback precedes fresh activity/timer/global reads. Decimal activity30 adds300h only on ordered timer>=now; activities26/27 update timer to float32(now+2) only on ordered now>timer. COMISS unordered behavior, equality and mask-width details match the contract. No unsupported serializer name for+368 is asserted.

## Independent evidence checks and replay

A separate inline reviewer PE mapper read the original DLL and checked the fixed SHA, each of the four ranges' bytes and hashes, all canonical source hashes, fresh complete objdump output and exact instruction strings. Independently checked29 raw pins,14 source dependencies,11 historical REVIEW bodies against the fixed prepass291 snapshot. Independently checked slot64/slot60 and both complete gib stubs. Current mutable catalog was not a replay input.

Both `python -B -X utf8 .../b_support_capture.py` and `.../b_fixtures.py` completed and their JSON stdout matched the frozen reports exactly. Result:1,824 cases /81,772 decoded steps /331 of336 instruction addresses. Breakdown:476 event,121 ignore-conditions,819 Killed,408 TakeDamage. All five absent addresses are the documented impossible gib branch. Fixture code was read, including explicit external mocks, synthetic pointers, callback mutations, floating conversions and return/stack/nonvolatile checks; this was not accepted solely from a PASS string.

Outer reviewer snapshots covered28 distinct files: all seven B author files, native/scope, four canonical sources,14 dependency sources (deduplicating VM), original DLL and immutable VM. SHA-256, byte size and nanosecond mtime were identical before and after independent checks plus both replays. Only this peer report was created afterwards. Original DLL SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641; immutable VM SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6.

The result remains bounded static/native interpretation. Engine/virtual/allocator behavior is mocked, FP exceptions and arbitrary callback lifetime/reentrancy are not established, NaN payload identity is not claimed, and no original DLL, game, sound or visual test ran. Full instruction-address coverage would not establish full source/game equivalence; the report explicitly retains five uncovered instructions here.

## Frozen inputs

| File | SHA-256 |
|---|---|
| b_contract.md | `770378a2a29970ac42118befd4e0af3cac1769d14fa5fb0dc497036ad49b1422` |
| b_notes.json | `a205f60d6bf2a51cf7dbda6aad28ce8a1b22f6a55695b7dda3007d83dbd785dd` |
| b_support_capture.py | `2c01d7db6c84cbfcd348e7be8a8518e5267d2d07764d462e180867d85152c32c` |
| b_support.json | `3d3ead4dac446bc19070f161e45fca1d2722ffb10d5482df9e14f609f26bc8ef` |
| b_prior_reviews.txt | `e67bfd9e4848ed61568d11cf9a537f5618390812bfcc605a5f66d9a69bfcd9be` |
| b_fixtures.py | `6c2b69628b01394dda8896ca25d7196805ac67bf97e998cf35e35ae2177f0e65` |
| b_fixtures.json | `233b464f64eff934069daf47bb4e05815df4ee6699c0460aacd9514cdc5c0846` |
| native.json | `156944b9164b4f18c13c73b71049073170b0122ac6fc9525188eadd99cd11169` |
| scope.json | `08a7e487cac612495e8b1e83749bea536621ba205a1560996e1d686685b4b364` |
