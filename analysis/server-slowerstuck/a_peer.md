# PASS291 independent peer A

Result: **PASS**

Read all eight complete canonical C and original native bodies:100727c0,10072820,10072880,100728e0,100728f0,10072900,10072da0,100730b0; **387 bytes /127 decoded instructions**. Reviewed all seven frozen A artifacts, eight notes and their dependency/binding claims. Original DLL SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. No author, central catalogue, shared VM, historical or game file was edited; this report is the only peer output.

## Independent checks

Parsed original PE headers/section mapping independently and checked exact primary byte extents/hashes, canonical header bounds and source hashes. All15 support pins and five dependency hashes match the actual original PE/files. Two fixed prior REVIEW blocks match the supplied PASS291 pre-pass snapshot exactly. The sound tables, seven NUL sample strings, five relevant own vslots, engine-binding window and direct Attack caller window are consistent with the class identity. The export is the original five-byte JMP factory alias.

Factory ABI and error handling are correctly preserved: cdecl(pev*), full EAX pointer, incoming argument-slot writes, existing-private reuse, allocation36c, two initial DWORD writes only, and the original NULL create/read20c and NULL allocation/write4 hazards. No safe-NULL return, constructor or implicit Spawn is fabricated. Fixtures explicitly check callback order/arguments, argument-slot rewriting, untouched allocation tail and separate export behavior.

Alert, Attack and Pain enter engine RNG directly; there is no inherited/copy-pasted10071dc0 pre-gate. Native staged sound parameters are separated from the top two random arguments. Exact signed RNG bounds, sample-table indices, wrapping pitch addition, float volume/attenuation bit patterns and final cdecl cleanup1c match the native instructions. Pain's signed CMP/JGE gate<2 is preserved, including negative synthetic gate values; both early RNG calls happen on a suppressed path. Fresh pev/edict reads after callbacks are correctly documented and asserted. No unsupported health, cooldown or probability contract is added.

The caller window10072b95..10072bac confirms the nonzero random direct AttackSound call at10072ba8 and its combined cleanup24h. This supports a local link, not a universal attack/AI claim. Range predicates each return full EAX0 and RET8 without interpreting either argument or reading this. Classify makes one DWORD load and CMOVNE, preserving all nonzero classification bits with default7. Notes retain numeric facts rather than inventing enum names or global attack restrictions.

Read the complete fixture/mocks/oracles. Actual decoded instructions drive the branches; the only mock extensions are explicit external call handling and a symbolic low-address write fault. Unknown calls fail. Mocks clobber volatile registers; exit checks preserve nonvolatiles, return marker, argument sentinel, stack cleanup and FPU balance. Sound/range/Classify object-byte checks are consistent with the absence of local writes and their explicitly mutating callback cases.

No blocking mismatch or corrective finding was identified.

## Actual replay and immutability

Independently ran `a_support_capture.py` and `a_fixtures.py` using `python -B -X utf8` and PYTHONDONTWRITEBYTECODE=1. Both exit0 and parsed stdout JSON exactly equals the corresponding frozen report. The fixture freshly re-disassembles all eight original ranges before interpretation.

Observed **PASS96 cases /2,121 decoded steps /127 of127 instruction addresses**,92 complete exits and four explicitly reported symbolic factory/export faults. There are no omitted primary instructions; this is address coverage, not exhaustive state/path equivalence.

Outer SHA256, size and nanosecond mtime snapshots of23 distinct files were identical before/after: seven A artifacts, shared native/scope, original DLL, eight primary C sources and five dependency files (including immutable VM). No original DLL/game execution, audio, desktop interaction or source deployment occurred.

## Frozen SHA256 bindings

| File | SHA256 |
|---|---|
| a_contract.md | e5cd5f8340c9a2dceef69792d31a4846b7342321fbce356966e192b7a0d51dc4 |
| a_support_capture.py | 17c279afd575469ea910dd5c56ad71c3965995186ee7f51da0552b53e42210fa |
| a_support.json | e467c1ba1bed3c06ee071efcd9b14f9e5049289a33ce12e0e7a4faa364e81ac4 |
| a_prior_reviews.txt | 9744899c3307e149e2746ea26fd018e9cdd06147159f09bc23f128315011b22f |
| a_fixtures.py | 6d731903c15a4919441b978dd765ddb4d97d53a0011843d089e2263d745d158f |
| a_fixtures.json | 2e29e67aa1a93d3e6e98997a475041947682a91775e9c8ae9a3dc07ebec841cd |
| a_notes.json | 004d00daf377885d435917d530d395bfb85ea2ff374ca9feb3f4d4548e9aaa65 |
| native.json | 156944b9164b4f18c13c73b71049073170b0122ac6fc9525188eadd99cd11169 |
| scope.json | 08a7e487cac612495e8b1e83749bea536621ba205a1560996e1d686685b4b364 |

## Accepted limits

External allocation/entity creation, RNG and sound playback are mocks; actual engine distribution/resource/audio effects and lifetime/concurrency behavior are not proven. Arbitrary invalid indices/pointers or self-modifying tables beyond the stated cases are outside this finite proof. Group identity and B's complete event body are separately authored in-packet evidence. This review accepts eight bounded original-instruction contracts, not complete class behavior, recovered original text, compilable source parity or a playable game reconstruction. No catalogue credit is assigned by this peer itself.
