# CZombie / slower — original server binary, PASS290

This reconstruction guide covers 19 saved function bodies: 2,847 native bytes and
786 decoded instructions. A separate 637-byte helper absent from the saved C
corpus is documented too. This is static analysis, not compiling recovered source
or proof of gameplay equivalence. No original DLL is executed or modified.

## Navigation

| Area | Entry points | Contract |
|---|---|---|
| Factory and both entity exports | `10071950`, `100727a0`, `100727b0` | `a_contract.md` |
| Alert, attack and pain sounds | `100719b0`, `10071a10`, `10071f80` | `a_contract.md` |
| Range predicates and classification | `10071a70`, `10071a80`, `10071a90` | `a_contract.md` |
| Death and controller updates before Think | `10071dd0`, `10071f40` | `a_contract.md` |
| Melee animation events and flinch deadline | `10071ab0`, `10071d50` | `b_contract.md` |
| Fixed-zero sound gate | `10071dc0` | `b_contract.md`, callers in A |
| Precache, yaw speed, Spawn | `10072000`, `10072110`, `10072150` | `b_contract.md` |
| Damage and trace-hit forwarding | `10072540`, `10072730` | `b_contract.md` |
| RTTI, virtual slots, exports, skill producers | supporting evidence | `c_contract.md`, `c_support.json` |
| Unindexed head-burst sprite/gib helper | `100722b0..1007252c` inclusive | `c_contract.md` |

`scope.json` binds saved C sources and hashes. `native.json` retains their full
native bytes and instructions. `rea/` contains 19 fresh successful Ghidra body
observations and two explicit failed lookups for the unindexed helper; the latter
are provider-inventory limitations, not successful decompilation. Individual
contracts retain ABI, branch ordering, callbacks, numeric edge cases and unknowns.
Each group's capture and fixtures print JSON to stdout without changing the packet.

## Identity and connections

The original server DLL SHA256 is
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
RTTI identifies `CZombie`, directly derived from `CBaseMonster`. Allocation is
`0x36c` bytes; its virtual table is `101b9b74`. Of 145 slots, 14 differ from the
base table `101a4a3c`. All 14 overriding entries are in the saved-body scope.
The other five entries are the factory, nonvirtual attack sound, zero sound gate
and two exports. `monster_slower` (ordinal 702) and `monster_zombie` (ordinal 715)
both jump to the same factory. Similar export names for slower3 and slowerstuck
belong to other entries and do not establish additional aliases of this class.

The native skill producer `100af810` binds `102267b0` to `sk_zombie_health`,
`102267b4` to `sk_zombie_dmg_one_slash`, and `102267b8` to
`sk_zombie_dmg_both_slash`. These are observed producer relationships, not names
guessed from neighboring data. Model and sound resource strings remain original.

## Behavior to preserve when implementing later

- Melee events 1 and 2 use the one-slash skill, event 3 the both-slash skill.
  The hull-melee boundary receives distance 55 and damage bits 4. Flags on a hit
  object gate view kick and velocity changes; damage success is not tested here.
  Victim classification can be called twice. Sound and voice randomness occurs
  after the impulse and must retain that order.
- Only **exact damage bits 2** enter the custom impulse and damage reduction.
  Force uses the original damage. Reduction uses double `0.3` followed by a
  float32 conversion. Other masks bypass that branch. Alive/waiting checks gate
  pain sound, while inherited damage handling is still called. Callback-sensitive
  fresh reads and cached damage are distinguished in the detailed contract.
- `TraceAttack` can write the hitgroup before the inherited handler rejects the
  hit. Ordered zero takedamage skips the local write; NaN does not. All seven
  original argument DWORDs are then forwarded to the inherited handler.
- Spawn uses integer-truncated, negated scale for the horizontal minimum bounds;
  the maximum bounds are fixed `(8,8,72)`. Preserve this asymmetry and native
  conversion behavior. Health is filled from the skill only when ordered zero.
  Later inherited initialization can change the wrapper's initial field values.
- Think consumes three signed random values, updates bone controllers 0, 1 and 2,
  discards each returned x87 value, and tail-calls inherited monster Think.
  Replacing this with direct controller-byte writes would skip the existing
  quantization helper. Sound gates, death latches and the flinch timer likewise
  retain their original local behavior rather than inferred improvements.

## Code missing from the saved function inventory

The gap following Spawn is not all padding. It contains a complete native region
`100722b0..1007252c` (637 bytes / 150 instructions), three NOP bytes and a four-entry
switch table. Ghidra's current inventory has no procedure at its entry, and the
saved corpus has no canonical C file for it. No fabricated C or additional REVIEW
credit is assigned. `c_support.json` retains original bytes, disassembly, constants,
dependencies, reference candidates and PE coordinates.

The region creates `sprites/head_burst.spr` and five `models/slower_headgibs.mdl`
objects. Precache requests those same resources. Four switch cases set velocities;
the fifth iteration reuses the fourth case's velocity. This relationship does not
prove that the helper runs during the monster's death. A search of file-backed
section bytes finds only its own switch pointers and an E8 byte embedded in another
instruction, not an external direct call or stored pointer into the region.
Computed addresses, runtime-installed pointers and external modules remain outside
that search. Treat dormant code as a hypothesis, not a proven fact.

## Verification and coverage limits

| Fixture group | Cases | Decoded steps | Instruction addresses reached | New saved-function credit |
|---|---:|---:|---:|---:|
| A: factory, sounds, death, Think | 634 | 26,699 | 251 / 256 | 11 |
| B: attacks, lifecycle, damage | 1,179 | 65,619 | 529 / 530 | 8 |
| C: additional unindexed helper | 124 | 44,492 | 150 / 150 | 0 |

Run `python -B -X utf8 analysis/server-zombie-slower/verify.py --replay` from the
repository. It verifies source/native hashes, complete instruction arrays,
supporting PE reads, class slots, fresh REA observations, explicit lookup failures,
peer bindings, notes and deterministic capture/fixture output. It requires the
repository dependencies, Python, objdump and the original DLL at the recorded path.
It also checks that replays preserve packet contents, sizes and modification times.

Fixtures interpret decoded instructions using explicit external mocks. They do
not load the DLL, play audio, spawn a real entity or prove runtime parity. The
five death-path instructions behind the original always-zero gib predicate and
the ordered-negative sum-of-squares fallback call are analyzed statically and
must remain explicit coverage gaps. Detailed per-group fixture reports contain
the exact cases, steps and unsupported paths; supportive helper work earns no
additional saved-function credit.

Catalog percentages measure reviewed saved C records and address records only.
The percentage of compiling, behaviorally equivalent restored source remains
unassessed. The unindexed helper demonstrates why an empty saved-function queue
alone would not prove completeness of the whole original binary.

Task limit: preserve at least **40% weekly allowance remaining**, stop with margin
at 45%; no credit resets or purchases without the user's explicit instruction.
