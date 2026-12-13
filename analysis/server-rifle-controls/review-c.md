# PASS285 C — independent peer review

Reviewer: `/root/rifle_c_peer285`. Date: 2026-12-13.

**PASS for the stated static scope.** No blocking discrepancy found between the seven canonical C files, complete native bodies, author audit and bounded fixtures. This is not a claim that the whole CRifle class or compiling original source has been recovered.

## Frozen author identity

| File in `analysis/local` | SHA256 |
|---|---|
| p285_c.md | 14139f0a725b526914fa577d8348b47b5bbc35ce70fef113f7cd93b214e381e3 |
| p285_c.json | 4f6bbe70bf3efef6c4f8deca0369649d9e1e501c3158b336e25cce6491638dc1 |
| p285_c_capture.py | b0c430cc4d4dbb481202b774cdd230d8b38180257667e72c08bea17add0fa819 |
| p285_c_fixtures.py | 6c665ef121be5a1288e71785bfa1e0997352b3b9a2c2a40c1dd383b0a25866bc |
| p285_c_fixtures.md | bc6e0fe8d200ee858e89e5254990b2918e6287ca1efec7a597a6d3b0eefb2fd4 |

Original server DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

## Independent checks

Read all seven canonical C bodies and all seven saved native listings, without relying solely on decompiler summaries. Read the complete capture and fixture/oracle implementation, the pinned base VM and the author audit/limitations.

A separate inline Python PE reader decoded NT/optional/section headers directly, mapped each virtual address to section raw bytes, and checked all seven ranges (1,998 bytes), their SHA256 values, every objdump byte row and all 470 decoded instruction records. Objdump was invoked afresh, not merely compared with the author's saved disassembly string. All 54 raw pins match the original PE. All 27 dependency file hashes match, and all 17 captured dependency REVIEW texts remain present verbatim in the current catalog. Every one of the 470 semantic instruction pins matches its body record.

The export directory, name-pointer table, ordinal table and address table were decoded independently: DoReload ordinal 90 -> 10065fe0; InsertBullet 151 -> 100664b0; RifleEjectBrass 252 -> 10067b90; SuicideShot 310 -> 10068210. Checked exact vtable targets, field descriptor widths/offsets and literal bytes, including the intentional `weapons/rifle/rifle_insert.wav` versus `weapons_new/rifle/rifle_fire.wav` distinction.

Reran `python -X utf8 analysis/local/p285_c_fixtures.py`: exit 0, **967 cases / 33,062 interpreted steps / 470 of 470 instruction addresses**, no uncovered addresses, `target_executed=false`. Cases by entry: 254 / 216 / 38 / 361 / 40 / 50 / 8 in the table order below. The base interpreter is pinned to SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.

## Findings checked against native instructions

| Entry | Bytes | Confirmed behavior and important boundary |
|---|---:|---|
| 10065fe0 DoReload | 430 | Signed clip < 5, BYTE105 == 0 and reserve != 0; negative reserve passes. No local transfer. Continue sets four separately loaded double-add deadlines; scheduler precedes Think assignment. End clears WORD104/105, preserves BYTE106, then requests named end animation. |
| 100664b0 InsertBullet | 129 | Unconditional wrap32 INC clip / DEC indexed reserve using pre-transfer owner/index. Fresh owner after RNG for sound. Sound's 28-byte packet is cleaned by ADD ESP,24 plus the subsequent scheduler RET4; no stack leak. Think is assigned after scheduler. |
| 10067b90 RifleEjectBrass | 493 | MakeVectors and virtual228 precede suppression. Returned eye vector is discarded. NULL/nonzero rules result tests fresh P2814 exactly against 1; rules result 0 bypasses that field gate. Position uses weapon pev, velocity uses global basis with stated per-component float32 ordering. Five-argument shell sender is external. |
| 10067d80 SecondaryAttack | 198 | Three ordered JA deadline gates; BYTE106 gate; COMISS(0,stamina)/JAE permits masked unordered NaN. Delayed player MeleePushBack is assigned after player scheduler. Named animation follows weapon animation; one ADDSS result is broadcast to four deadlines by SHUFPS/MOVUPS. No local stamina debit. |
| 10067fa0 ScriptedStart | 377 | Schedule 4 seconds before setting Think; animation 17; reset pressed count, RNG needed count, shake/fade, fresh fuser3, pool-relative hint. W140 is not set here. Three vocal choices; out-of-range RNG produces no sound and retains the decremented EAX value. |
| 10068120 ScriptedStop | 233 | Think/pressed/state cleared before Fade. UCOMISS/LAHF/TEST/JP clears fuser3 only for ordered equality with 10. Animation 1; player deadline and three weapon deadlines. W1d4 and required count W144 are not cleared by the body. |
| 10068210 SuicideShot | 138 | Any nonzero clip, including negative values, selects loaded branch; no clip debit. Killed RET8, hidden vector output RET4, then eight staged DWORDs to PlaySFX. Empty branch updates double-add 0.25 empty deadline and performs actual indirect tail JMP to Stop, retaining the original return address. |

The audit correctly separates decompiler artifacts from machine behavior: missing aggregate arguments in PlaySFX, virtual104's single hidden output argument, and Ghidra's indirect-jump-as-call rendering are not copied as source truth. Native mixed-width reads are not confused with serializer type12's four-byte field extent.

## Limits retained

The fixture interprets verified instructions; it does not execute the DLL or test the game. External scheduling, animation, RNG, rules, ammo mirrors, vector production, sound, fade, shake, death and network helpers remain explicit mocks. The fixture checks selected postconditions and call packets, stack restoration, return sentinel, caller word and nonvolatile registers; reaching every instruction address does not prove every branch combination, alias arrangement, callback behavior or every untouched field. In particular, some unchanged-field assertions are established by complete static body review rather than separate exhaustive fixture assertions.

The SSE implementation and oracle are bounded scalar/packed semantics for the instructions used here. They do not model MXCSR traps, DAZ/FTZ, alternate rounding modes, signaling-NaN behavior or payload equivalence. Correct value classification and fresh-read order in these cases do not establish native CPU ABI or end-to-end equivalence.

**Existing Frame 10066540 remains partial OPEN**: the prior REVIEW covers hold-breath/stamina, not its complete 2,577-byte body. Existing Primary 10067260 and Reload 100678b0 are supporting prior analyses, not newly completed audits. No additional REVIEW credit or whole-class reconstruction percentage follows from this peer report.

Only this peer report was authored. Frozen author files, original DLL, central catalog, historical packets, game code and resources were not edited; no game execution, build, commit or credit reset was performed.
