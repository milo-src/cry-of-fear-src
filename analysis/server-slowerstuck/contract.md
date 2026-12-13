# CSlowerstuck — original server binary, PASS291

This guide covers 15 saved function bodies: 2,150 native bytes and 603 decoded
instructions. It records static behavior for later reconstruction. It does not
claim compiling recovered source or gameplay equivalence. The original DLL is
read, never executed or modified.

## Navigation

| Area | Entry points | Detailed evidence |
|---|---|---|
| Factory and entity export | `100727c0`, `100730b0` | `a_contract.md` |
| Alert, attack and pain sounds | `10072820`, `10072880`, `10072da0` | `a_contract.md` |
| Range predicates and classification | `100728e0`, `100728f0`, `10072900` | `a_contract.md` |
| Melee animation events and flinch deadline | `10072920`, `10072bc0` | `b_contract.md` |
| Death, kill credit and owner notification | `10072c30` | `b_contract.md` |
| TakeDamage | `10073040` | `b_contract.md` |
| Precache, zero yaw speed and Spawn | `10072e10`, `10072f00`, `10072f10` | `c_contract.md` |
| RTTI, virtual slots, export, skill producers, save descriptors and gaps | supporting evidence | `c_contract.md`, `c_support.json` |

`scope.json` binds each saved C file and hash; `native.json` retains complete
native bytes and instruction arrays. `rea/` contains 15 fresh Ghidra body-boundary
observations. The per-group contracts preserve ABI, branch ordering, callback
effects, floating-point edge cases and explicit limits. Captures and fixtures
write JSON to stdout without changing the packet.

## Identity and inherited behavior

Original server DLL SHA256:
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
RTTI identifies `CSlowerstuck`, directly derived from `CBaseMonster`. Allocation
is `0x36c` bytes; vptr is `101b9dd8`. Twelve of 145 virtual slots differ from the
base table `101a4a3c`. All twelve overrides are in scope. The other three bodies
are the factory, nonvirtual AttackSound and `monster_slowerstuck` export
(ordinal 704), which jumps to the factory.

**`10073040` is TakeDamage at virtual offset `64`, with four argument DWORDs and
`RET 16`. It is not TraceAttack.** TraceAttack at offset `60` remains inherited
from `1008c4d0`; Think at `134` remains inherited from `100c0430`. The adjacent
CZombie controller Think must not be copied into this class.

The skill producer `100af810` binds `102267b0` to `sk_zombie_health`,
`102267b4` to `sk_zombie_dmg_one_slash`, and `102267b8` to
`sk_zombie_dmg_both_slash`. These relationships are supported by producer
instructions and original strings. The inherited 49-field monster save table
is retained as layout evidence; that alone does not establish a save roundtrip.

## Behavior to preserve during later implementation

- The factory can reuse an existing private object. New allocation writes the
  vptr and entvars pointer without an observed base constructor. Null creation
  and allocation retain their original invalid dereferences in the analysis;
  fixtures represent these as symbolic faults, not successful construction.
- Alert, attack and pain sound bodies call RNG directly. They do not call the
  fixed-zero sound gate seen in the preceding CZombie packet. Pain consumes
  pitch randomness before its signed probability gate. Sound selection and
  emission read the current entity pointer after callbacks.
- Melee events 1 and 2 use the one-slash skill, and event 3 the both-slash skill.
  Float skill values undergo native truncating integer conversion. Hull melee
  uses distance 55 and damage bits 4. Target flag-byte `0x28` gates view kick
  and velocity changes; target classification can be called twice before sound
  selection. Unknown events delegate to the inherited event handler.
- IgnoreConditions first obtains the inherited mask. Activity 30 adds `0x300`
  only when its deadline is ordered greater than or equal to current time.
  Activities 26 and 27 update an expired deadline to current time plus two.
  Unordered comparisons preserve the observed native branch behavior.
- First Killed processing can credit a player through the attacker edict,
  incrementing `+670` or `+674` according to damage bit `0x4000000`, then call
  the shared credit helper. It sets the death latch, emits `common/null.wav`,
  updates condition/state and notifies the owner. Both edict resolution chains
  have original fallback behavior. Repeated Killed takes the early latch path.
  This wrapper does not delegate to inherited Killed.
- The original ShouldGib helper returns zero. Its five dependent instructions
  in Killed remain statically documented and are not forced reachable in the
  fixtures. BecomeDead is conditional on the entity flag byte; health less
  than -99 is clamped afterward. Current pointers and policy arguments are
  reloaded across callbacks as shown in the detailed contract.
- TakeDamage reduces damage only for **exact damage bits 2**, using double
  `0.3` followed by float32 conversion. Unlike CZombie, this body adds no force
  impulse. It calls Alive, conditionally Pain, and always inherited damage.
  The reduced damage is written into the caller argument slot before callbacks
  and reloaded afterward; callback changes to that slot affect forwarding.
- Precache uses a custom model when supplied, otherwise `models/tenslower2.mdl`.
  It requests the original 15 sound samples in six ordered loops. It does not
  request the CZombie head-burst sprite/gib models. SetYawSpeed writes zero.
- Spawn invokes virtual Precache, selects the current model, then sets fixed
  hull bounds `(-12,-12,0)` and `(12,12,72)`. There is no scale cvar here. It
  sets solid 3, movetype 4, blood color 247, fills health from the skill only
  for ordered zero, and sets view offset `(0,0,28)`, FOV `.5`, state zero and
  capabilities `0x340` before inherited initialization. Final runtime state
  can differ after the inherited initialization callback.

## Verification and remaining boundaries

| Fixture group | Cases | Decoded steps | Instruction addresses reached |
|---|---:|---:|---:|
| A: factory, sounds and predicates | 96 (including four symbolic faults) | 2,121 | 127 / 127 |
| B: attacks, death and damage | 1,824 | 81,772 | 331 / 336 |
| C: resources, yaw and Spawn | 91 | 6,684 | 140 / 140 |

Run `python -B -X utf8 analysis/server-slowerstuck/verify.py --replay` from the
repository after the packet is frozen. It checks canonical source hashes,
original bytes, independent disassembly, PE data, virtual-slot closure, fresh
REA bounds, peer bindings, merged catalog notes and deterministic capture and
fixture output. Replays must preserve packet hashes, sizes and modification
times. Python, objdump, repository dependencies and the recorded original DLL
are required.

Of 14 intervals between these saved bodies, 13 contain only padding and one
is zero-length. That result
is local to this interval: it does not resolve the missing-C helper found in
PASS290 or prove that the entire saved corpus covers the binary. Class-specific
resources are referenced by original names; no resources are edited.

Fixtures interpret decoded instructions with explicit external mocks. They do
not execute the original DLL, play audio, validate real physics, or establish
arbitrary state/path equivalence. Exact case/step counts and static-only paths
are retained in `a_fixtures.json`, `b_fixtures.json`, `c_fixtures.json` and the
frozen manifest. Instruction-address coverage is not restored-source coverage.

Catalog percentages describe reviewed saved C records and address records.
The percentage of compiling, behaviorally equivalent reconstructed source
remains unassessed. Continue original-game reverse analysis only; integration
into the game is deferred at the user's request.

Preserve at least **40% weekly allowance remaining**, with an operational stop
at 45%. No credit resets or purchases without the user's explicit instruction.
