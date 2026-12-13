# PASS276 — independent Faster review

Reviewer: /root/decal250_review. Read-only review of `audit-faster.md`, its JSON/native evidence and bounded fixtures. All16 complete canonical C bodies and all16 complete native bodies were read, plus the3 bounded support bodies. Independent manual PE mapping compared all19 ranges, native hashes, every wrapped objdump byte, canonical source SHA,7 raw pins and all saved literals with original hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. No DLL execution or game/resource changes.

**No factual discrepancies found.** Specifically:

- TraceAttack1003d600 reads hitgroup once. Exact1 has two Sparks+HeadHitSound pairs; exact8 has one. The second/shared path writes damage+0 BEFORE its sparks call, then reloads caller damage/direction for base7DWORD ABI. Cached trace remainsESI despite caller slot mutation. Zero damage does not bypass base TraceAttack.
- TakeDamage1003d410 tests exactbits2, not bitwise inclusion. Direction sum-order is dy²+dx² then dz²; orderedzero normalization only; NaN goes reciprocal. Force receives original stack damage; post-force damage is reread for double0.3. EffectiveDamage local persists through IsAlive/PainSound callbacks; baseEAX preserved.
- HandleAnimEvent performs two Classify calls only when first result nonzero. First0 or second1 selects wall; second0 after firstnonzero selects flesh. Gateflags28 affects only punch/velocity. RNG(0,0) calls remain present; staged soundargs are not additional RNG arguments.
- Precache performs21 sound calls in native order including duplicated death. Loops load table pointer each iteration; no synthesized loop deletion or resource-success claim.
- Killed firstdeath callbacks precede memory80 latch. Late health reset only orderedhealth<-99; equality/NaN excluded. Both directShouldGib calls use originalconstantfalse, so conditional no-opGibMonster branches are not reachable under unchanged original helper. No invented call to KillMonster or DeathSound.
- Spawn handles orderedzerohealth and NEG32(INT_MIN) exactly; scaling is hull half-width, not model uniform scaling. Save/Restore remain inherited according to separately pinned identity.

Independently read fixture implementation and ran it once: **PASS134 cases /3734steps /313of313instructions across12fullbodies1069B**. Actual nested HeadHitSound is interpreted; mocks verify sevenDWORD sound/base-trace calls and caller-data mutation. Four larger methods1837B/478instructions remain static-only as documentation states. Fixture limits on masked FP, external callbacks and runtime fidelity are appropriate. No edits to author files were needed.
