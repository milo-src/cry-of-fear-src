# CSpitter — original server binary, PASS292

This reconstruction guide covers 19 saved function bodies: 3,199 native bytes
and 873 decoded instructions. An additional 82-byte sound helper absent from
the saved C inventory is documented separately, with zero new saved-function
credit. This is static reverse analysis, not compiling recovered source or
proof of gameplay equivalence. No original DLL is executed or modified.

## Navigation

| Area | Entry points | Detailed contract |
|---|---|---|
| Factory and entity export | `100730c0`, `10073e40` | `a_contract.md` |
| Alert, death and pain sounds | `10073140`, `10073240`, `100738d0` | `a_contract.md` |
| Range predicates and classification | `10073200`, `10073210`, `10073220` | `a_contract.md` |
| Flinch deadline and death processing | `10073290`, `10073430` | `a_contract.md` |
| Activation and waiting for a player | `10073120`, `10073300` | `b_contract.md` |
| Active Think and projectile launch | `100735a0` | `b_contract.md` |
| Bullet force and damage forwarding | `10073c50` | `b_contract.md` |
| Precache, yaw speed and Spawn | `10073940`, `10073ab0`, `10073ac0` | `c_contract.md` |
| Restore and Save | `10073a10`, `10073a50` | `c_contract.md` |
| RTTI, virtual slots, exports, skill producer, save descriptors and gaps | supporting evidence | `c_contract.md`, `c_support.json` |
| Unindexed attack sound helper | `100731a0..100731f1` inclusive | `c_contract.md`, `c_helper_fixtures.json` |

`scope.json` binds each canonical C source and hash; `native.json` retains all
primary bytes and instructions. `rea/` contains 19 fresh successful Ghidra body
observations and two explicit missing-procedure responses from repeated
`procedure_info` requests for the extra helper. The repeated request is not an
independent provider check. Those errors describe an inventory limitation, not successful
decompilation. Individual contracts retain ABI, branch ordering, callbacks,
numeric edge cases and the boundaries that remain unproven.

## Identity and connections

Original server DLL SHA256:
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
RTTI identifies `CSpitter`, directly derived from `CBaseMonster`. Allocation is
`0x378` bytes, vptr `101ba038`. Fifteen of 145 slots differ from the parent
table `101a4a3c`; all fifteen overriding entries are in the primary scope.
The remaining four entries are the factory, two named callback bodies and the
entity export. `monster_spitter` (ordinal 705) jumps to the factory;
`ActivateSpitter` and `InactiveThink` also have named exports, ordinals 3 and 147.

TakeDamage overrides slot `64`; TraceAttack at `60` remains inherited from
`1008c4d0`. The active Think override at `134` is `100735a0`. The named inactive
and activation callbacks are separate bodies installed through the entity's
Think callback field. Neither callback is an alias of the active Think body.

The original skill producer binds `10226738` to `sk_spitter_health`.
Two own save descriptors at `10212d48` serialize integer fields `m_iActivated`
at `370` and `m_iActivating` at `374`. The deadline fields `368` and `36c` are
not in this own descriptor pair or the inherited 49-field monster table.
This is bounded layout evidence, not proof about every alias, bulk serializer,
or runtime save/load behavior.

## Behavior to preserve when implementing later

- The factory can reuse private data. New allocation writes vptr and entvars
  pointer, with no observed base constructor. Its original null creation and
  allocation hazards are kept explicit; symbolic fixtures do not execute a
  crashing DLL.
- Alert, death and pain sounds have different RNG bounds and sample counts.
  Death and pain still request `RandomLong(0,0)` for their single sample.
  Pain consumes pitch and gate randomness even when suppressed. Killed does
  not directly call this DeathSound method; do not invent that local link.
- IgnoreConditions uses deadline `36c`, whereas activation/firing uses `368`.
  The inherited mask is obtained before the current activity/time reads.
  The native ordered comparisons, equality boundaries and NaN behavior matter.
- Killed retains first-versus-repeated death handling, player credit counters,
  owner notification and conditional corpse conversion. The original
  ShouldGib stub always returns zero; five instructions behind its nonzero
  branch remain static-only. This wrapper does not call inherited Killed.
- Spawn starts in an inactive state. After model and fixed bounds setup it
  writes solid 3, movetype 5, flag bit 1, blood color 247, view offset `(0,0,4)`,
  FOV float32 `-0.7`, state zero and capabilities `0x340`. Ordered zero health
  is filled from the spitter skill. It selects `appearidle`, clears the two
  activation fields, schedules `0.1`, installs InactiveThink, precaches the
  `acidspit` entity type and sets controller 1 to zero. It does not locally
  invoke MonsterInit. The returned controller x87 value is discarded.
- InactiveThink searches within radius 128 only while both activation fields
  are zero. It compares the candidate's classname exactly with `player`;
  this is not an IsPlayer, visibility or health test. On a match it selects
  `appear`, schedules approximately `0.66`, installs ActivateSpitter, sets
  `m_iActivating=1`, records current time plus one in `368`, and optionally
  fires its target with that candidate as both activator and caller. Otherwise
  it schedules another `0.1` check. Reads after callbacks are not cached away.
- ActivateSpitter invokes virtual MonsterInit first and only then writes
  `m_iActivated=1`. It does not itself clear `m_iActivating` or set the firing
  deadline. Callback effects remain visible according to this order.
- Active Think updates controller 1 before its firing-time checks. It can
  resolve the enemy handle repeatedly; the first failed handle check leaves
  the controller alone, while a later failed check can reset it to zero.
  Relative yaw receives at most one subtraction and one addition of 360.
  The x87 returns from yaw/controller helpers are balanced explicitly.
- Firing requires an ordered expired deadline, a nonzero Alive result, a
  valid enemy handle and condition bit `0x10`. It obtains attachment 0 and
  computes a target-eye direction through separate handle resolutions, adds
  three random perturbations, emits the temporary-entity payload, selects the
  attack sequence and calls the projectile helper with velocity scaled by 900.
  The two sprite globals are read as signed 16-bit values before forwarding.
  The detailed contract preserves every wire write and callback boundary.
- When the deadline is expired and Alive succeeds, the next deadline is
  rescheduled even if the enemy/sight checks prevent firing. It uses a fresh
  current-time read after RNG, float32 time-plus-one and the x87 random sum.
  Inherited MonsterThink is called afterward; it is not replaced by this code.
- Exact bullet bits 2 enable the damage-force branch. Direction comes from
  the inflictor bounding-box center toward the monster origin; ordered zero
  length selects `(0,0,1)`. Force receives the damage before its callback;
  reduction reloads caller damage afterward and uses double `0.3` followed by
  float32 conversion. The reduced value is then cached locally across Alive
  and Pain, while the other caller arguments are reloaded before base damage.
  This differs from both previously reviewed slower wrappers.
- Save and Restore call their inherited routines first and stop on zero.
  Save chooses targetname (`pev+1d0`) when nonzero, otherwise classname, for its own
  serializer call. Restore rereads its caller argument after the inherited
  callback; Save retains its original serializer pointer. Their own pair of
  integer descriptors must not be expanded into invented timer fields.

## Native helper absent from the saved inventory

The interval `10073192..100731ff` is not all padding. It has 14 `CC` bytes,
the 82-byte /25-instruction helper at `100731a0`, then another 14 `CC` bytes.
The helper chooses pitch `RandomLong(-5,5)+100`, selects one of two attack
samples through `10212d68`, and emits channel 2 with the original sound helper.
It reloads the current entvars/edict pointer after RNG callbacks.

No canonical C file or Ghidra procedure entry exists at that address in the
observed inventory. The body is retained as manual native evidence, with
separate fixtures and zero saved-C/REVIEW credit. A scan of all file-backed
section bytes finds no stored DWORD pointer or E8/E9 relative-byte candidate
into its full interval. This bounded scan does not establish that the code
is unreachable through computed pointers, external modules or runtime changes.
Its normal gameplay call path remains unproven. The other 17 interfunction
intervals in this group contain padding only.

## Verification and coverage limits

| Fixture group | Cases | Decoded steps | Covered primary instructions |
|---|---:|---:|---:|
| A: factory, sounds, predicates, death | 1,007 (four symbolic faults) | 39,037 | 246 / 251 |
| B: activation, Think, damage | 556 | 30,297 | 418 / 419 |
| C: resources, persistence, Spawn | 350 | 12,139 | 203 / 203 |

The omitted sound helper has its own 16 cases, 400 steps and 25 / 25
instructions; these do not increase the saved-function count.

After the packet is frozen, run:

```text
python -B -X utf8 analysis/server-spitter/verify.py --replay
```

This verifies source/native hashes, complete independent disassembly, PE data,
class slots, exports, descriptors, fresh REA observations, explicit inventory
failures, peer bindings, merged notes and deterministic capture/fixture output.
Packet contents, sizes and modification times must remain unchanged on replay.
The repository dependencies, Python, objdump and the original DLL at the
recorded path are required.

Fixtures interpret decoded instructions using explicit external mocks. They
do not load the DLL, reproduce engine scheduling/network delivery, play audio,
or prove exhaustive state/path equivalence. The five ShouldGib-dependent
instructions and the negative-sum-of-squares square-root fallback remain
explicit static-only paths. Per-group reports retain exact cases and steps;
the omitted helper is counted separately.

Catalog percentages measure reviewed saved C records and address records.
The percentage of compiling, behaviorally equivalent reconstructed source
remains unassessed. An empty saved-function queue would not prove completeness
of the binary, as this extra helper demonstrates again.

Continue original-game reverse analysis only; game integration remains
deferred. Preserve at least **40% weekly allowance remaining**, stop with margin
at 45%, and never reset usage or buy credits without explicit user instruction.
