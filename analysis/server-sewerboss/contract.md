# CSewerboss — original server binary, PASS289

Static reconstruction guide for the original canal/sewer boss. This packet describes
18 saved function bodies (2,273 native bytes), their class identity, and selected
inherited dependencies. It is not compiling restored source or proof of runtime parity.
No original DLL is executed. Decoded-instruction fixtures use explicit external mocks.

## Reading and navigation

| Area | Entry points | Detailed contract |
|---|---|---|
| Factory / entity export | `1006c060`, `1006c9f0` | `a_contract.md` |
| Alert / attack / pain sounds | `1006c0c0`, `1006c120`, `1006c5f0` | `a_contract.md` |
| Precache / yaw / Spawn | `1006c660`, `1006c7b0`, `1006c7f0` | `a_contract.md` |
| Range gates / classification | `1006c180`, `1006c190`, `1006c1a0` | `b_contract.md` |
| Animation melee event / flinch policy | `1006c1c0`, `1006c380` | `b_contract.md` |
| Death / think / shock damage | `1006c3f0`, `1006c560`, `1006c940` | `b_contract.md` |
| Restore / Save | `1006c710`, `1006c750` | `c_contract.md` |

`scope.json` binds each entry to its saved C file and digest. `native.json` retains
all native bytes and complete decoded instructions. `rea/` and `rea-summary.json`
retain 18 fresh successful Ghidra body-boundary observations against the pinned DLL.
`identity.json` supplies PE exports, RTTI, virtual slots, skill bindings, inherited
serializer descriptors and padding between indexed functions. Each author contract
has a support capture, decoded fixture runner, report, notes and independent peer.

## Identity and dispatch

Original `hl.dll` SHA256:
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
RTTI identifies `CSewerboss`, directly deriving from `CBaseMonster`, followed by
`CBaseToggle`, `CBaseAnimating`, `CBaseDelay`, `CBaseEntity`. Factory allocation is
`0x370` bytes with vptr `101b8c28`. The table has 145 slots; 15 differ from the
`CBaseMonster` table `101a4a3c`, and all 15 targets are covered here. The following
literal is `CSewerboss`. Export `monster_sewerboss`, ordinal 700, points to
`1006c9f0`, a native jump to the factory rather than an expanded constructor body.

`AttackSound` is not a virtual override. The melee event handler directly calls
`1006c120` after its main hit/wall/swing sound when `RandomLong(0,1)` returns nonzero.
The 18-body scope consists of 15 overrides, that direct sound helper, factory and
export. Interfunction bytes in this bounded span are only `90`/`CC` padding; this
does not establish that the saved corpus contains every function in the game.

## Behavior that must survive source reconstruction

- The accepted damage type is **exactly `0x100`**, not a bitmask test accepting
  any combination containing that bit. Other types immediately return full EAX 0.
  The alive/byte-state conditions gate pain sound only. Accepted damage sets the
  own deadline, skin 1, invokes inherited ideal-activity selection, clears route state, requests
  activity `0x18`, then forwards to base damage. Earlier side effects are not
  rolled back when base damage returns zero. Callback ordering and fresh reads
  matter; see the native contract.
- Own field `M+36c`, descriptor name `m_flElectrocuteTime`, is written using
  float-to-double promotion, addition of double 2.5, then conversion to float.
  Think clears a nonzero skin only for ordered `now > deadline`; equality and
  unordered comparisons do not expire it. Skin 1 forces yaw speed zero; skin 0
  forces 120; other skins preserve yaw. The function then tail-calls inherited
  monster think. This wrapper alone does not prove complete physical immobility.
- Own Save/Restore serialize exactly that one field with native descriptor type
  15 (time), after successful base serialization. Timer relocation belongs to
  the previously analyzed generic serializer. The packet does not execute a
  complete game save/load round trip. Own offset `368` is not included in this
  one-field descriptor or the 49-entry inherited monster descriptor table.
- Spawn uses skill `sk_sewerboss_health` (`1022678c`) only for ordered zero health.
  Melee uses `sk_sewerboss_melee` (`10226790`) converted with `CVTTSS2SI` and a
  trace distance of 70. Melee event 1 supplies damage bits `0x1080`; other events
  delegate to the base animation handler. These globals are bound through the
  full native skill producer `100af810`, not inferred from nearby names.
- Spawn's horizontal hull calculation converts scale to signed integer, doubles
  with 32-bit wrapping arithmetic, and negates. Maximum Z is 100. Nonfinite or
  out-of-range conversion produces the native indefinite integer, whose doubling
  wraps to zero. Do not silently substitute clamping or a floating-point hull.
- Preserve the original factory NULL hazards, repeated classification calls,
  exact sound selection, death counter ordering and callback-sensitive fields.
  Names and more convenient-looking behavior are not grounds for changing them.

## Verification and remaining uncertainty

The three primary fixture groups cover 1,558 cases, 58,378 decoded steps and
662 of 667 instruction addresses. Four factory cases end in the original
symbolic NULL faults. The five unreached death-path instructions are excluded
by the pinned original always-zero gib predicate; no altered helper result
is used to manufacture coverage. A separate previously reviewed time-writer
helper has 144 support cases and earns no new function credit.

Run `python -B -X utf8 analysis/server-sewerboss/verify.py --replay` from the
repository. It verifies the complete manifest, primary bytes/disassembly, support
pins, prerequisite source hashes, fresh REA boundaries, peer hash bindings and
note coverage. It reruns stdout-only captures and fixtures and checks that every
packet file keeps its content, size and nanosecond mtime. The installed Python,
objdump, repository support files and pinned DLL path are prerequisites.

Fixtures establish only the selected local instruction behavior under their
declared mocks and FP assumptions. Engine randomness, audio, hit detection, the
AI scheduler, base class side effects and complete serialization require their
own evidence. Unreached instructions and unsupported paths must remain explicit
in the group reports. Neither catalog REVIEW credit nor a passing fixture is a
claim that the original game's source code has been fully restored.

Task constraint: preserve at least **40% weekly allowance remaining**, stop with
margin at 45%, and check before new batches. No game implementation/deployment,
resource changes, commits, limit resets or credit purchases in this task.
