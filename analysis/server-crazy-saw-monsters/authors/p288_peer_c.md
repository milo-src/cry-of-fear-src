# PASS288 C independent peer — CSawrunner

Verdict: **PASS**, no blocking findings in the frozen six-file author packet. Independent reviewer: rifle_c_peer285. This is a complete static primary-body audit with bounded instruction fixtures, not a restored game implementation or live equivalence claim. No new central REVIEW credit was assigned by this peer.

## Evidence and independent checks

Read the complete canonical C and decoded native instructions for all fifteen primaries: 1006b5c0,1006b620,1006b6b0,1006b710,1006b720,1006b730,1006b750,1006b9b0,1006ba20,1006bbb0,1006bc20,1006bcd0,1006bd10,1006be60,1006c050. The total is **2,580 bytes /701 instructions**. Reviewed the full capture script, fixture implementation and oracles, audit text, fixture report and all fifteen proposed notes.

A separate read-only Python check parsed the original PE section table (image base10000000), mapped every VA through file-backed sections, checked all complete native ranges and their SHA256, canonical inclusive-end headers/source SHA256, and regenerated contiguous disassembly with fresh objdump. All65 raw pins and32 dependency hashes matched; stored prior REVIEW paragraphs were present. The fifteen entries exactly match scope group C and were still OPEN in the central catalogue at peer time. No capture was run against the frozen author JSON, so the review did not rewrite evidence.

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Independently revalidated all183 root identity raw pins against that PE as support. CSawrunner vptr101b895c,145slots,12 own overrides, direct CBaseMonster parent, allocation36c and inherited Save/Restore38/3c agree. AttackSound1006b6b0 is a direct helper, not a thirteenth override. Export monster_sawrunner points to1006c050. Skill producer calls100fc6c0 with the three concrete names then stores10226800/04/08; no runtime numeric defaults are assumed.

The ten parent field descriptors agree with the PE: m_iClass350, m_flFieldOfView208, m_Activity214, m_MonsterState224, m_IdealMonsterState228, m_afConditions180, m_afMemory2ec, m_afCapability304, m_bloodColor31c and BYTE m_bWaitingToDie1fc. They are support fields, not new primary functions. Own368 remains numeric with unproved original name/persistence.

## Specific conclusions verified

- Factory plain-RET/cdecl and tail JMP preserve the original failure hazards: failed CreateEntity reaches read20c, failed private allocation reaches write4. Existing private objects bypass vptr/pev initialization. These are symbolic faults only.
- Alert starts the loop at fixed pitch100 before selecting the voice; its random pitch survives nested RNG/sound calls. AttackSound and PainSound stage sound arguments without turning those into extra RNG arguments. Pain gate uses signed JGE2. Integer additions wrap.
- All three event branches preserve five-DWORD/RET20 melee ABI, signed float-to-int damage conversion, low-BYTE flags28 gating and exact punch/basis impulse directions. The original reversed hit/miss filenames are real: nonNULL result selects miss, NULL selects hit. Secondary AttackSound uses any nonzero RNG result; unknown event IDs forward to the base handler with RET4.
- IgnoreConditions uses ordered comparisons, equality and NaN handling as documented, with base mask snapshot and fresh activity. Killed preserves loop-stop before latch, the two distinct recipient counters, owner callback and Touch clearing, exact-zero ShouldGib, strict ordered health<-99 and final ideal-state write.
- Precache order is one model and ten sounds. Yaw truncates through signed integer conversion; Spawn NEG32 and zero-only skill health initialization retain original exceptional arithmetic. MonsterInit is an external boundary, so caller writes are not claimed as final runtime state.
- Exact damageBits==2 alone triggers normalization, force and double0.3 scaling. The normalized direction survives force callback; velocity target is re-read. Sum ordering y²+x² then z² and float/double narrowing match native. Alive uses full EAX; waiting gate reads BYTE1fc; inherited base damage returns full EAX/RET16. Actual bc target checks raw deadflag!=2, not health>0.

## Independent fixture replay

Executed `python -B -X utf8 analysis/local/p288_c_fixtures.py` after reading its implementation. Result: **PASS,828 cases /49,516 decoded steps /695 of701 primary instructions reached**. All reported per-entry counts and four symbolic faults match the frozen report/JSON. The three newly added callback cases are included in this replay. The cvar hook really mutates pev and checks the fresh yaw target; alert sound refresh, owner fallback, force target refresh, activity/waiting mutations and asymmetric inflictor bounds are present rather than merely claimed.

Immutable shared VM SHA256 remains `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`. The local subclass handles only declared extra instructions. External helpers/engine callbacks are explicit mocks; selected own Precache and AttackSound execute through decoded native instructions. Return cleanup, preserved registers, stack/FPU balance and independent arithmetic oracles were inspected. The result is instruction-reach coverage, not exhaustive coverage of every possible edge combination or callback behavior.

Exactly six instructions remain static-only:1006ba3f,1006ba41,1006ba46,1006ba47,1006ba48 on the path excluded by original always-zero ShouldGib, and1006bf1c CRT sqrt fallback for a negative squared norm. The fixture does not falsify ShouldGib or fabricate that norm to inflate coverage. All six were included in the static review.

All15 notes have subsystem monsters, unique exact primary addresses, canonical source evidence and the planned portable audit/JSON/contract links. Those portable destinations are future integration links, not a claim that the packet has already been published. Central integration and portability remain the root task.

## Limits

No DLL loading/execution, engine audio, live physics, allocation behavior, owner lifetime, inherited init/death/damage internals or game resources were tested. Mocks test caller contracts; they are not substitutes for the corresponding original implementations. Arbitrary malformed pointers, RNG distributions, signaling-NaN traps, nondefault MXCSR/x87 modes and unrestricted callback mutation are outside scope. Neither instruction reach nor fifteen reviewed function files is a percentage of recovered original source code. No central/historical/game files or frozen author files were changed.

## Frozen SHA256

- `p288_c.md`: `383c24b5a6310a59c8e4931450555837137e0cf2e1c42052d2641797547b8572`
- `p288_c.json`: `1d48cf35e7e0b47e24a2e06b8893fb7483b192a7771a3d97fb0abe49c380eee7`
- `p288_c_capture.py`: `907593e2629d19b62f9a37e64c775984467995d803d5e274963a80388a2fd3b2`
- `p288_c_fixtures.py`: `a249fd1dac6b9947007c978e46798d646c2c6d8593f4eeddbe9da562cad4d0f5`
- `p288_c_fixtures.md`: `95cfc90d75d3a8917e28947d275e018da686f2a96d83672a4b5be39e43a8ec21`
- `p288_notes_c.json`: `710035b48488a20ee9360e1086896099c93683d61ee86f25aa09ce0ce08ca4d2`
