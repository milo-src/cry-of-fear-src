# PASS284 C — independent peer review

Verdict: **PASS, factual discrepancies not found**. Reviewed all seven full canonical C bodies and their complete native instruction streams, the audit prose, capture program, complete fixture code/oracles and fixture limitations. Original hl.dll was read only. No author, historical, catalog or game files were changed.

Scope: ReloadInsert10065430..1006563e; ResetCylinder10065660..1006569b; SetCylinder10065760..10065794; SecondaryMelee100656a0..10065756; SuicideStart10065910..10065a89; SuicideStop10065a90..10065b79; SuicideShot10065b80..10065c0a. All ends exclusive: **7 bodies /1,567 bytes /373 instructions**.

Independent verification used a separately written PE section mapper and fresh bounded objdump for every body, not the author's capture implementation. Original SHA, exact machine bytes, byte continuations, source SHA and all373 decoded instruction records matched. Also checked **50 raw pins /21 dependencies /373 instruction checkpoints**. Source DLL SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Actual vtable slots, Player hidden vector-output support, engine table initializer, strings, jump table and descriptor names agree with the reported use.

Important independently confirmed details:

- ReloadInsert first tests signed reserve>0 and then cancel BYTE plus signed clip>0; it clears WORD1fc, preserving1fe/1ff. Arming uses signed clip<5, while the jump table is unsigned0..4, including the negative-clip default path. All five targets are outside the body only as raw table entries, with target code inside the full body. Initial body/animation uses saved clip, late completion uses a fresh clip. ADDSD/CVTPD2PS/SHUFPS/MOVUPS preserve the flags used by the delayed JL. Early and late completion paths have distinct Think/scheduler ordering, distinct timers and no ammo transfer. The prose does not incorrectly merge them.
- ResetCylinder caches owner, tests only low InfiniteAmmo BYTE, writes integer rotation/player vuser4.z before publishing ReloadInsert and scheduling1.3. SetCylinder uses wrap32 clip*72 followed by signed int32-to-float conversion, not a clamp or float multiplication. Its bypass preserves incoming EAX.
- Melee's future-only JA cooldowns admit masked unordered NaN; no local stamina gate exists. It schedules on the old player, writes WeaponMelee on the fresh player, requests named animation before weapon sequence20, then writes only three deadlines. Actual helper100f9790 is support, not another new primary.
- Start stages RNG slots directly into the five-DWORD Shake argument region; Fade, fuser3, hint and subsequent sound each use the documented fresh reads. RNG out-of-range returns retain arithmetic residual rather than an invented status. Stop stages Fade recipient before clearing state, clears fuser3 only on ordered equality10, and assigns player and weapon deadlines from separate fresh time reads.
- Loaded SuicideShot takes any nonzero clip, zeros health, calls Player Killed with two DWORD arguments, then the actual vector getter with one hidden-output pointer/RET4. The remaining five staged DWORD belong to later eight-DWORD SendPlaySFX; the source pointer remains cached across the position callback. Empty path is actual indirect tail JMP to Stop, with the original caller frame retained. Neither path decrements clip here.

Repeated the author's bounded instruction fixture after reading all assertions and local VM extensions: **623 cases /18,979 steps /373 of373 instructions**, no uncovered PCs. Return validation checks preserved callee state, original caller sentinel and adjacent caller DWORD, then applies the native final RET. Full empty-shot tail executes decoded Stop instructions. Mocks expose argument cleanup, call order and fresh memory reads; they do not prove external runtime behavior. The fixture's declared masked-FP/normal-memory limits and lack of arbitrary invalid-pointer/overlap proof match the actual tests. Complete address coverage is not exhaustive input coverage or runtime equivalence.

Frozen input SHA256:

| File | SHA256 |
|---|---|
| p284_c.md | c22a3f9dbf53aee30d84604253aa7ca74ba2ea3081823618298370e0cfd9d30f |
| p284_c.json | 1f1f7c92d7530336512611c6065471f933be6cfd7f9ffa923c3d6cd74069f0e7 |
| p284_c_capture.py | 0e207cd33595d37169cce32bd61f370b70dcf0d851b05ce984cea1051d7ff46c |
| p284_c_fixtures.py | 6967599852bb1f897d2fb06815246612a74ff9cd2049b82d3ec1a3bf30887910 |
| p284_c_fixtures.md | 59df47279246aea8dadace7907f883187d8e92f2a1ee920ea785ae1a31c3be57 |

Only this peer report was created by the reviewer for C. No source reconstruction percentage or gameplay parity is inferred.
