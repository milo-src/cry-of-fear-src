# Stranger effect on the player — PASS294

One saved body, `100e2560..100e2a25` inclusive: 1,222 original bytes and
304 decoded instructions. This is a static reconstruction contract. No original
DLL/game execution or interpreted-instruction coverage is claimed in this packet.

## Navigation and evidence

- `body_contract.md`, `body_notes.json`: complete body, ABI and control flow.
- `links.md`, `support.json`: callers, existing helper contracts and pinned data.
- `audit.md`: independent complete native review; structural checks are identified
  separately from execution tests.
- `scope.json`, `native.json`: canonical source hash, complete bytes/disassembly.
- `rea/`, `rea-summary.json`: fresh original-digest-bound procedure observation.

The original server DLL SHA256 is
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Names in this packet describe observed roles, not recovered original source names.
The earlier CStranger packet remains unchanged; its deferred lead is historical.
This packet supplies the subsequent analysis of that lead.

Supporting evidence confirms a direct call at `100ee756` in the player's PostThink
(`100ead70`, slot `250` of CBasePlayer vptr `101a4da8`). Only its prologue and call
window are audited here; the wider PostThink contract remains partial. The skill
producer's original PUSH/CALL/FSTP sequence binds `10226830` to
`sk_stranger_damage`. These links add no review credit for the caller or producer.

## Reconstruction distinctions

The routine returns early if virtual `bc` returns zero, byte `1f04` is zero,
or byte `1ea4` is nonzero. These exits do not clear pending timer/latch state.
The Stranger Think producer sets player byte `1f04`; the consumer here can clear
it after searching without a qualifying target. Numeric fields must not acquire
unsupported original member names merely because this linkage is now understood.

The search passes radius 250 and a fresh player origin. Each result must pass an
alive predicate, exact classname comparison, non-NULL virtual `78` result, enemy
handle equality with this player, a clear bit `20` at monster offset `180`, and
zero byte at monster offset `9`. The qualifying-presence flag is set **before**
distance classification. A qualifying target at zero, NaN or outside the local
bands can therefore keep byte `1f04` set without selecting a fade band. Do not
replace qualification with a distance-only test or invent a visibility raycast.

| Distance band, with ordered comparisons | Next pulse interval | Fade alpha |
|---|---:|---:|
| 200 < d <= 300 | 1.0 | 64 |
| 100 < d <= 200 | 0.75 | 96 |
| 75 < d <= 100 | 0.5 | 128 |
| 0 < d <= 75 | 0.25 | 192 |

The 250 search radius and 300 upper local threshold are distinct original
constants. Search-helper/engine behavior must be consulted before asserting that
the whole outer band is reachable or impossible. Exact float32 distance arithmetic
and float/double timer additions are retained in the detailed native contract.

Every selected band issues the fade independently of whether it can schedule a
new pulse. Scheduling needs strictly `now > player[1f00]`, a clear global byte
`10226474`, and no earlier schedule in this invocation. That last local flag
limits scheduling to one pulse across all candidates. Do not replace the global
byte with a new per-player member without acknowledging a behavior change.

After the loop, heartbeat emission separately requires a fresh strict deadline
comparison and the global byte set. It uses `stranger/st_hearbeat.wav`, channel 0,
volume 1, attenuation 0.8, flags 0, pitch 100, then clears the global **after** the
sound call. A newly scheduled deadline normally has not expired in the same call;
sound and scheduling are not one indivisible event.

The local scheduled-pulse flag independently gates the final damage call. Two
separate entity-offset-zero lookups produce world entvars or NULL; the second is
the inflictor, the first the attacker. Fresh skill global `10226830` and bits zero
are passed to fresh virtual `64` on the player. It is not direct HP subtraction,
and the local routine does not prove the downstream damage policy or result.

## Verification scope and remaining limits

Static checks bind source and original bytes, all 304 freshly decoded instructions,
branch/call structure, constants, supporting evidence and one fresh REA body.
Independent review covers the complete native body and distinguishes unknown
external behavior. This packet has **no decoded-execution fixture** and must not
inherit the previous packet's case counts or coverage percentage.

Engine search enumeration, arbitrary callback mutation/lifetime, networking,
actual fades/audio, unmasked FP exceptions and gameplay equivalence are untested.
Finite static checks and pseudocode do not recover compilable original sources.
Catalog progress counts this one body only after review and guarded integration;
supporting helpers and callers receive no additional credit here.

Task rule: preserve at least 40% weekly allowance remaining; stop with margin at
45%, without resets or purchases. Reverse/document only; game integration deferred.
