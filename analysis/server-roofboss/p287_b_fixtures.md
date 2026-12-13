# PASS287 B decoded-instruction fixture report

PASS: 977 cases; 138150 decoded instruction steps; 457/464 primary instructions visited. All 6 bodies have entry-to-return fixtures; all 1867 PE bytes and canonical source hashes independently revalidated.

- starters: 16 cases.
- death and dart gates: 600 cases.
- track touch: 4 cases.
- expiry: 16 cases.
- tracking math and acquisition: 336 cases.
- death callback reloads: 1 cases.
- tracking callback reloads: 1 cases.
- jitter cached vectors: 1 cases.
- null candidate: 1 cases.
- owner wrap: 1 cases.

Static-only instructions:
- `0x10069d28` `call 0x1016be90`.
- `0x10069dc7` `call 0x1016be90`.
- `0x10069e05` `mov DWORD PTR [esp+0x20],0x0`.
- `0x10069e0d` `mov DWORD PTR [esp+0x24],0x0`.
- `0x10069e15` `mov DWORD PTR [esp+0x28],0x3f800000`.
- `0x10069e1d` `jmp 0x10069e58`.
- `0x10069ed9` `call 0x1016be90`.

The three CRT sqrt fallbacks require a negative sum of squares; four zero-speed normalization instructions are dominated by the earlier speed < 0.1 branch. No forced-PC coverage. All seven read and pinned, not fixture-executed.

External mocks: engine message calls/CVar/RNG, EmitSound, target predicates/damage, animation advance, EHANDLE helpers, monster search/candidate/visibility/BodyTarget, VectorAngles. Calls enforce stack cleanup and clobber EAX/ECX/EDX/XMM0–5, preserve nonvolatiles, track ST0 push/pop. TrackTouch executes actual decoded DieTouch as a nested call; DartTouch executes the actual tail jump. Semantic reference vector math is only an oracle compared against decoded instructions, never counted alone.

Limits: no DLL/game execution, no scheduler/collision/network/audio/engine math validation, no live RNG, no MXCSR rounding/FTZ/DAZ or x87 80-bit exceptional payload/precision proof. NaN checks compare category, not payload. Synthetic callbacks test ordering only, not whether real engine callbacks mutate objects this way.
