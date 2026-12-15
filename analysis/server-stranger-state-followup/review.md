# Independent bounded review — 2026-12-15

Reviewer: separate `state_review` agent. Read-only inspection of the original
server evidence; only this review document was written by the reviewer.

## Result

No substantive discrepancy found in the timer, latch and gate follow-up claims
within their stated static scope. These findings do **not** close whole Spawn,
PostThink, transition, save/restore or initialization behavior. **Zero new REVIEW**
credit is appropriate; no recovered compilable-source percentage changes.

## Reproduced evidence

- Imported and ran `timer_capture.capture()` against the original SHA-pinned DLL.
  JSON-normalized result exactly equaled `timer.json`: 13 direct-displacement
  instructions, 8000 saved C files searched, three matching C files. The third
  match (`100280b0`) is an immediate value, not a timer access. Python tuples in
  the in-memory source-line pairs require JSON normalization before comparing
  with parsed JSON lists; an initial direct Python equality assertion failed
  solely on that representation difference. The normalized replay passed.
- Imported and ran both `latch_capture.capture()` and `gate_capture.capture()`;
  each exactly matched its parsed saved JSON. Also executed their supplied
  `latch_verify.py` and `gate_verify.py`; both returned PASS and exit code 0.
- Inspected capture helper and scripts: original PE SHA is required, bytes are
  checked against mapped file contents, and saved body captures are anchored at
  saved entry/range boundaries. The scripts read/disassemble, never load the DLL.
- Inspected the 11 latch instruction records, including six BYTE writes and the
  additional reset at `100f44e0`. The player vtable `+2c` pin independently links
  `100f4090`; the semantic Spawn label is explicitly inherited from the catalog.
- Inspected all 12 gate instruction windows and supporting factory/client-index
  helper native instructions. Checked TakeDamage zero-result exit `100f64da`,
  TraceAttack epilogue `100f6a09`, and the PostThink bit update through `100ebdb5`.
  The existing-private factory path lacks a dynamic type check; the client-index
  helper checks range/edict/free state and returns private data without IsPlayer.

## Precision note

At `100ebdac..100ebdb5`, PostThink tests whether bit `0x80` in `pev+118` is
already set and skips the store if so. The gate document author was asked to
describe this as ensuring the bit is set, with a write only when previously
clear. This is a wording precision, not a change to the behavioral conclusion.

## Review boundary

Replays establish reproducibility of retained static searches, not independent
runtime correctness or complete code discovery. The reviewer did not execute
the game, emulate these functions, claim an exhaustive alias analysis, or
re-review every instruction of the larger enclosing bodies. Direct displacement
and exact-address searches miss the computed/bulk/indirect cases enumerated by
the authors. No initial values or save/load policy follow from negative hits.
Shared latch behavior across actual multiplayer frames remains unobserved.
Frozen packets, catalog entries and original resources were not modified by
this review.
