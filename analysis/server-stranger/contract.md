# CStranger — original server binary, PASS293

This guide covers 13 saved bodies, 1,855 original bytes and 506 decoded
instructions. It is static reverse analysis for later reconstruction, not
compiling recovered source or proof of gameplay equivalence. No game or
original DLL is executed or modified.

## Navigation

| Area | Entries | Detailed evidence |
|---|---|---|
| Factory and entity export | `10075f30`, `100766e0` | `a_contract.md` |
| Alert voice loop and death sound | `10075f90`, `10076000` | `a_contract.md` |
| Classification and flinch deadline | `10075fe0`, `100760d0` | `a_contract.md` |
| Animation events | `10076060` | `b_contract.md` |
| Death and voice-loop stop | `10076140` | `b_contract.md` |
| Enemy/player flag and inherited Think | `100762b0` | `b_contract.md` |
| Bullet force and damage forwarding | `100764f0` | `b_contract.md` |
| Precache, yaw speed and Spawn | `10076310`, `10076360`, `100763a0` | `c_contract.md` |
| RTTI, virtual slots, exports, skill producer, inherited descriptors and gaps | supporting evidence | `c_support.json`, `c_contract.md` |

`scope.json` binds each canonical C file and hash. `native.json` retains complete
bytes and decoded instructions. `rea/` contains 13 successful fresh Ghidra body
observations; every observation is bound to the original digest and exact body
extent. Decompiler types and reconstructed names are not original source text.

## Identity and boundaries

Original server DLL SHA256:
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
RTTI identifies `CStranger`, derived from `CBaseMonster`. Allocation is `0x36c`
bytes, vptr `101bac60`; 11 of 145 slots differ from the parent table `101a4a3c`.
Those 11 overrides plus the factory and entity export close the 13-body scope.
The named export `monster_stranger` has ordinal 706 and jumps to the factory.

TakeDamage overrides slot `64`; TraceAttack at `60` remains inherited from
`1008c4d0`. Own animation-event handler is at slot `11c`, Think at `134`.
The voice-loop method is the AlertSound override at `230`; DeathSound is at
`22c`. Resource filenames alone do not establish which virtual method uses them.

The original producer binds health global `1022682c` to `sk_stranger_health`.
The class inherits Save/Restore; no own serializer wrapper is in its override
set. The inherited 49-field table is retained for bounded persistence evidence.
The float deadline at object offset `368` must not be assigned an invented
saved-field name. Descriptor/table evidence alone is not full save/load parity.

All 12 intervals between the saved bodies are checked against original bytes:
11 contain padding, one is empty. This local gap audit is not proof that the
entire binary or a class's external/runtime behavior has been recovered.

## Behavior to preserve when implementing later

- The factory can return existing private data. New allocation writes only
  vptr and pev; no base constructor or Spawn call is observed. Failed creation
  and allocation have original NULL-access hazards, represented symbolically.
- AlertSound emits the voice-loop sample on channel 1, at fixed pitch 100,
  while retaining a real `RandomLong(0,0)` selection call. DeathSound consumes
  pitch randomness and its own degenerate single-sample selection call.
  Exact stack arguments and reads after callbacks are in the detailed contract.
- Classify returns the full nonzero override at `350`, otherwise numeric 7.
  IgnoreConditions obtains the base mask first, uses the deadline at `368`,
  and preserves ordered/equality/NaN behavior rather than substituting a generic
  cooldown. Its deadline differs from CSpitter's separate flinch field `36c`.
- Animation event 5 writes render mode 5 and render amount 0; event 6 writes
  mode 0 and amount 255. Event 7 calls the removal helper with this. Other
  events tail-jump to the inherited event handler with the original argument.
  The local writes are not proof that the original renderer was exercised.
- Killed retains first-versus-repeated entry, attacker credit, owner notification
  and conditional corpse handling. It stops `stranger/st_voiceloop.wav` using
  channel 1, zero volume/attenuation, flags `0x20` and pitch 100. This differs
  from emitting `common/null.wav`. No direct call to its DeathSound body or
  inherited Killed is invented. The original false ShouldGib stub leaves five
  instructions on its nonzero branch static-only.
- Think checks its enemy handle, resolves a target and calls that target's
  player predicate. On success it resolves the handle again, obtains private
  data from the resulting pev, and changes byte `1f04` only from zero to one.
  The two resolutions are not merged, and the final private-data NULL check
  does not add safety to earlier unguarded dereferences. It then tail-jumps to
  inherited MonsterThink. The exact flag's wider role requires its own evidence.
- Exact damage bits equal to 2 enable bullet impulse and damage reduction.
  Normalization preserves float32 square-sum order and the ordered zero-length
  upward fallback. Force receives current pre-reduction damage; reduction
  reloads the caller argument after Force, multiplies by original double 0.3,
  then caches the float32 result locally across Alive/Pain callbacks. Remaining
  caller arguments are reloaded before base damage. The negative-square-sum
  CRT square-root fallback remains explicit static-only code. This concrete
  class inherits the empty PainSound at `10014050` in slot `238`; callback
  mutation fixtures test the wrapper's reads and ABI, not side effects of
  that empty original method.
- Precache uses the selected body model, then death and voice-loop sounds.
  Spawn uses `models/stranger.mdl` only when model string ID is zero. Model,
  cvar and bounds callbacks may alter data observed by subsequent fresh reads.
- Yaw speed reads `cof_monsterhumanyawspeed`, stores its x87 return to float32,
  truncates via CVTTSS2SI, then converts the signed integer back to float32.
  Spawn's horizontal bounds similarly derive from `cof_monsterhumanscale`;
  its height remains 72. Native invalid conversions and integer negation wrap
  must not be replaced with a convenient positive clamp or absolute value.
- Spawn writes solid 3, movetype 4, blood color 247, view offset `(0,0,28)`,
  FOV 0.5, state zero and capabilities `0x340`. Only ordered zero health is
  replaced from the skill global. It then invokes virtual MonsterInit. Its
  aligned stack and XMM spill preserve values across external callbacks.

## Verification and limits

| Fixture group | Cases | Decoded steps | Covered instructions |
|---|---:|---:|---:|
| A: factory, sounds, classification, flinch, export | 559 | 8,809 | 114 / 114 |
| B: events, death, Think, damage | 1,304 | 57,429 | 268 / 274 |
| C: precache, yaw, spawn | 984 | 75,524 | 118 / 118 |
| Total | 2,847 | 141,762 | 500 / 506 |

Four A cases end at explicitly modelled original NULL-access faults; 2,843
cases complete normally. B's five constant-false ShouldGib branch instructions
and one negative-square-sum CRT fallback remain static-only. Coverage measures
these bounded decoded bodies, not the percentage of restored game source.

After the packet is frozen, run:

```text
python -B -X utf8 analysis/server-stranger/verify.py --replay
```

The verifier checks original bytes, full disassembly, source hashes, PE data,
class slots, exports, descriptors, REA provenance, peer bindings, merged notes
and deterministic capture/fixture output. Replays must preserve packet hashes,
sizes and modification times. Python, objdump, pinned repository dependencies
and the original DLL at the recorded path are required.

Fixtures interpret decoded instructions using explicit external mocks. They do
not load the DLL, run engine scheduling, reproduce save I/O, play sounds or
visually verify rendering. Finite instruction coverage does not prove exhaustive
path/state equivalence, arbitrary pointer lifetime, FP environment behavior or
compilable-source parity. Static-only instructions remain visible in reports.

Catalog percentages measure reviewed saved C records and address records.
The percentage of compiling, behaviorally equivalent reconstructed source is
unassessed. Continue original-game reverse analysis only; game integration stays
deferred. Preserve at least 40% weekly allowance remaining, with a stopping
margin at 45%; no resets or purchases without explicit user instruction.

## Deferred cross-reference

The saved, still-unreviewed body
`decompiled/server/partial-pass/functions/0x100e2560.c` is a follow-up candidate
for the player byte `1f04`: its pseudocode reads and clears that byte and names
`monster_stranger` and `stranger/st_hearbeat.wav`. This is a search lead only.
Its complete native control flow, callers, timer, damage and sound behavior
have not been established by this packet, and no REVIEW credit is awarded.
See `deferred-lead.json` for the source hash and deferred status. Do not assign
a final original field or method name from this pseudocode alone.
