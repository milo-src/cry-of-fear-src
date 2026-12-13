# PASS289 A independent peer — lifecycle and sounds

Result: **PASS**

No blocking findings in the frozen seven-artifact A packet. Reviewer rifle_c_peer285 read the complete canonical C and all native instructions of1006c060,1006c0c0,1006c120,1006c5f0,1006c660,1006c7b0,1006c7f0,1006c9f0: **8 bodies,913 bytes,265 instructions**. Reviewed the full author contract, all eight notes, support capture, fixture implementation/oracles, recorded fixture result and fixed prerequisite REVIEW snapshot.

## Independent PE and evidence checks

Separate PE mapping and fresh objdump checked every complete primary native range, SHA256, contiguous instruction sequence, canonical source SHA256 and inclusive body end. Independently checked23 raw pins and9 dependency hashes. Fixed prior REVIEW paragraphs match the snapshot; replay does not consult the mutable catalogue. The common original DLL SHA256 is751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. A notes contain exactly the eight unique primary entries, subsystem monsters and their canonical/evidence links. Parent identity separately establishes CSewerboss vptr101b8c28 and allocation370.

Fresh stdout-only a_support_capture.py output equals a_support.json. Fresh stdout-only a_fixtures.py output equals a_fixtures.json. Before/after SHA256, byte size and nanosecond mtime of all seven author artifacts are identical; no author edit or game execution occurred. Child runs used Python -B and PYTHONDONTWRITEBYTECODE=1.

## Concrete contracts checked

Factory/export preserve exact cdecl ABI, existing private reuse, allocation size370 and only vptr/pev initialization. The export is a real single tail JMP. Failed creation reaches read20c at1006c081 and failed allocation reaches write4 at1006c0b6; these were modeled as faults, not silently turned into valid returns. Sound functions preserve pitch wrap, signed PainSound CMP/JGE gate, staged sound arguments distinct from the two RNG arguments, fresh pev/edict reads and cleanup. Precache executes one model plus ten sounds in the documented order, including helper return0 without an early exit. AttackSound has a pinned direct call window and is not an invented virtual override.

Yaw: ST0 narrows to float32 before CVTTSS2SI, then signed integer converts back to float32. Exceptional conversion yields80000000 under the declared masked FP model. Fresh pev follows the callback. These are native operations, not a direct float assignment.

Spawn: read all84 instructions including stack alignment/EBX anchor, saved128-bit zero scratch, cleanup16, fresh callbacks and final MonsterInit. The scale sequence is CVTTSS2SI→ADD EAX,EAX→MOVD positive doubled value→NEG EAX→signed float conversions. Thus80000000 conversion doubles to0;40000000 doubles to80000000 and negation stays80000000. Both extremes and ordinary signed truncation are represented in the independent fixture oracle. No clamp or floating multiply substitutes for the integer sequence. Default health only takes ordered±0, as confirmed by UCOMISS/LAHF/TEST AH,44/JP; NaN/negative values remain. Raw skill nonfinite values are copied unchanged. View offsets and class fields are pre-MonsterInit observations; callback mutation confirms the caller does not enforce final health after Init. Neither factory nor Spawn initializes368/36c.

## Fixture replay and interpretation

Independent replay: **324 cases,320 completed returns,4 symbolic NULL faults,20,288 decoded steps,265/265 primary instructions reached; missing=[]**. Group counts agree with the report:16 factory normal,4 factory fault,20 alert/attack,42 pain,3 sound fresh-pev,4 precache,10 yaw plus1 fresh-pev,220 Spawn matrix plus1 callback-boundary and3 nonfinite-skill cases.

Read the local immutable-VM subclass and its external call handling. Shared VM hash7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6 is unchanged. The added instructions correctly serve the lanes actually consumed by these bodies; upper-lane behavior is not promoted to a general SIMD emulator claim. All external helpers, engine calls and virtual Precache/MonsterInit are explicit mocks. The standalone Precache body is decoded independently; Spawn's virtual Precache is mocked, so this is not full class execution. Volatile registers/XMM are clobbered, ordinary returns check nonvolatile registers/stack/return marker and x87 accounting. Faulting instructions count as reached without successful completion.

No assertion of exhaustive branch combinations follows from instruction-address coverage. Arbitrary invalid RNG indices, lifetimes/pointers, altered MXCSR/x87 modes or signaling-NaN traps remain outside scope. No audio, collision, original allocator, resource loading, inherited AI scheduler or live MonsterInit was validated. These limitations are accurately disclosed by the author. Full source-file reconstruction and gameplay parity are not claimed.

## Frozen author SHA256

- `a_contract.md`: `bcd7b7dbdc62bb046e359c9808b0237bf2b64da1b4ed9ed7f93e508bb9663edd`
- `a_notes.json`: `8d59260dee856437bde2c9fdcc08441039c58c29c17841ccad849787e43c3c6a`
- `a_support_capture.py`: `0566749725fcc9ba17055937254083c9e3d247172841d61cca1749fe9a3a239e`
- `a_support.json`: `e91d6457cb91a7b206afa0c39553c1ca9094400128bbba966763eb3c6e27bf59`
- `a_fixtures.py`: `c5ff8ec81573e13d904db69026b308cc58eff2854fb33c2365c34c5727db3362`
- `a_fixtures.json`: `24b5ec61a66632e925a7d3b8b3ad3e4f8916f2d41308e8233bad98dfac419156`
- `a_prior_reviews.txt`: `e546cfdd2b674ed1ef25fd83db35497aa83015ac72d41c014ec40c4f498b2234`
