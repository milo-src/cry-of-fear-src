# PASS292 independent peer review — A factory, sounds, predicates and Killed

Result: **PASS**

Independent review of all ten complete canonical C bodies and every native instruction, the final contract and ten notes, support capture/JSON/prior snapshots, fixture implementation and report. No author file was edited. This report grants no catalogue credit and does not claim restored compilable source or game implementation.

## Findings

No blocking mismatch found. Scope is ten bodies, 836 original bytes, 251 decoded instructions: 100730c0,10073140,10073200,10073210,10073220,10073240,10073290,10073430,100738d0,10073e40. All byte boundaries, source headers and full instruction arrays were independently checked against the original PE and fresh objdump output.

Factory and export: verified full EAX pointer return, cdecl caller frame, existing private-pointer reuse, allocation size378, exactly vptr101ba038 and pev writes with no constructor/Spawn/memset. NULL-create with NULL input really reaches read20c at100730e1; NULL allocation reaches write4 at10073116. Thunk73e40 is only JMP730c0. The fixture checks untouched allocation bytes after the first8 and preserves the original two fault cases for both entry paths; these are symbolic faults, not real process exceptions.

Sounds: verified Alert pitch RNG(0,9)+95 and two samples; Death pitch RNG(95,105) with no addition and one sample; Pain signed CMP/JGE gate after two RNG calls, with pitch+95. Both Death and successful Pain retain the actual RNG(0,0) call despite their single-sample arrays. Sound argument staging is not mistaken for extra RNG arguments. Every successful sound path reloads pev/edict after RNG and passes the original channel2, volume1, attenuation.8, flags0 and DWORD pitch. No preceding zero helper, cooldown, inferred RNG distribution or local bounds clamp is invented. Killed does not directly call DeathSound; the dispatch slot is a separate identity fact.

Range predicates and classification: verified separate XOR EAX,EAX / RET8 bodies and two ignored DWORD arguments. Classify has one native DWORD read at350 and CMOVNE, default7, arbitrary nonzero values unchanged. C pseudocode's apparent repeated member read is not adopted as native behavior.

IgnoreConditions: verified BaseIgnoreConditions precedes fresh activity, global time and **M36c** deadline reads. Activity30 uses ordered timer>=now to add300h; activities26/27 use strict ordered now>timer to write float32(now+2). Equality and unordered cases are retained, and this class's36c is not copied from the preceding class's368. The base callback mutation case tests fresh reads. No serializer name is asserted for this deadline.

Killed: verified first low-byte memory-bit guard, repeated-entry short circuit, attacker edict/private fallbacks, full EAX attacker virtuald0 gate, fresh damage-mask-dependent DWORD counter increment, reward before memory guard, fresh classname/global pointer, sound/conditions/state ordering, independent owner fallback and virtual54, fresh policy after owner callback, conditional Touch clear and virtual144, health reload after that callback, ordered health<-99 clamp and final state8. NULL attacker on first entry is not silently made safe. There is no BaseKilled call or local universal death-sound/Think/solid reset. Historical helper effects remain separate dependencies.

The exact ShouldGib stub is33c0c20400 and CallGib is the fullc20000. The five absent instruction addresses1007344f,10073451,10073456,10073457,10073458 are genuinely on the impossible original nonzero branch, not merely omitted from convenient tests. Their full native instructions were still read. The fixture does not fabricate a true stub result to inflate coverage.

## Independent checks and replay

A separate reviewer PE mapper read the original binary, checked its fixed SHA, each of ten complete ranges, canonical source SHA/header boundaries and fresh complete normalized objdump instruction arrays. Independently checked all20 raw pins,10 dependencies and seven prior REVIEW bodies against the fixed prepass292 snapshot. The nine claimed vslot values and complete ShouldGib/CallGib stubs were read directly from the original PE. Current mutable catalogue content is not a replay input.

Read all ten notes, their detailed behavioral claims and evidence paths. They consistently use subsystem monsters and agree with the author contracts. The packet-level contract path is an integration crosslink; it is not treated as an already executed gameplay proof.

Read the complete fixture implementation, including its immutable shared-VM subclass, signed/unsigned and floating comparisons, explicit engine/base/owner/death mocks, callback mutations, stack sentinels, nonvolatile preservation and failure modeling. This review did not accept the report solely from its PASS string. Mock ShouldGib checks exact pinned bytes and preserves its relevant ABI; the real caller TEST EAX determines subsequent flags. Volatile clobbers and callback freshness checks are consistent with the native caller boundaries.

Both stdout-only commands completed independently with PYTHONDONTWRITEBYTECODE=1:

- `python -B -X utf8 analysis/server-spitter/a_support_capture.py`
- `python -B -X utf8 analysis/server-spitter/a_fixtures.py`

Both parsed JSON results exactly match their frozen reports. Fixture result: **1,007 cases /39,037 decoded steps /246 of251 primary instructions**, comprising1,003 normal completed cases and four expected symbolic factory/export NULL faults. The five static-only addresses above are the sole missing instructions. IgnoreConditions accounts for121 cases and Killed for819; the remaining cases check the factory, sound, predicate, classification and export behavior.

Outer snapshots covered30 distinct files: seven author artifacts, native/scope, ten primary canonical sources, ten dependency paths with deduplication, original DLL and immutable VM. SHA256, byte size and nanosecond mtime were identical before and after independent checks plus both replays. Only this report was created afterwards. Original DLL SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641; immutable VM SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6.

## Frozen bindings

| File | SHA256 |
|---|---|
| a_contract.md | 803fa061ef6cf5d336e5a651424888c55d4b1145e9aa9b9ed6109c0fd506c701 |
| a_notes.json | 3adbf406d5c7bb5a5ded329405c427bffd51f58f406550382c5624469c521b17 |
| a_support_capture.py | 085364b4bbb5ef933dcafa61856e4733da9289645989e9d7cb31fd8b3907558c |
| a_support.json | 52701c87baf3363f9bfac94174a4cd0ffd50162164ab71ab2bf2e896b2c29c25 |
| a_prior_reviews.txt | 15825ecdf19d5345f9aa372e891d4558c7bef74718db214ca1168ebf6b797d56 |
| a_fixtures.py | 63b9c25b4b25449d3d817484219245e6e1447983fb35b291ec5f9297a5197fa0 |
| a_fixtures.json | b644c7eb34e3493c58e5e07bb0ef7c9385c9fb153279cd6d7c24e1ade8bcb9a3 |
| native.json | 054d0c91a7a16afe6a1fdb82c075e2436e563a4c8066af31bd88fee166ee467e |
| scope.json | e2d29dc92de973fe5fde8a283d15777759cfacb9a5b14adb2a5be6e4fc393f8a |

## Limits

This remains bounded static/native interpretation. Real allocator, RNG, sound, engine collision/lifetime, inherited behavior and arbitrary recursive callbacks were not executed. FP trap/MXCSR modes, NaN payload identity and arbitrary invalid pointer/index behavior are not established. Finite instruction coverage is not exhaustive path/state equivalence; five instructions explicitly remain static-only. No original DLL/game/audio/UI execution, resource mutation, catalogue update or commit occurred.
