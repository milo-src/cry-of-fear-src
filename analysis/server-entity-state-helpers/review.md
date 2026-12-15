# Independent static review — server entity helpers

Reviewed against the original SHA-pinned server DLL opened as data, and the two
saved Ghidra C bodies. No original DLL execution or game integration. The independent
checker re-disassembles both complete bodies, checks their exact SHA-256 identities
and 20 selected ABI/store-order instruction pins: **183 bytes, 53 instructions**.
Whole-body hashing and manual branch review are static evidence, not execution tests.

## 1001f0f0

**PASS.** The 112-byte / 34-instruction body agrees with `model_contract.md` and
`model_notes.json`. A single stack argument is used; EBP/ESI are preserved, plain
RET leaves argument cleanup to the caller, and there are no calls. The comparison
is exact, unsigned-byte, case-sensitive equality of a string-table lookup with
`models/player.mdl`. The loop tests for a terminator after each matching byte;
its two-byte unrolling does not require reading beyond a matched terminator.
Mismatch skips every store. Equality writes DWORDs at +10c, +108, +174, +104,
in that order, with values 0, 6, 2, bf800000. This sets no animation frame.
The scratch EAX comparison result is not proof of an intended API return value.

`model_capture.py --verify` reproduced the author's capture exactly. SDK names
are explicitly analogues. The negative byte-pattern and export scans are not
proof of unreachable code or evidence of actual kill/disconnect dispatch.

## 100278b0

Independent full-body observations: 71 bytes / 19 instructions, ECX receiver
saved in ESI, plain RET and no stack parameters. The saved C omits explicit
arguments to 10119fe0: the native call passes `(this, initial pev + 8)`.
After the call, pev is reloaded for solid=0, reloaded for effects=0x80 (assignment,
not OR), then reloaded once for the destination vector at +74. The last vector
group reads the first eight source bytes at 10222f34, stores them, then reads
the last four at 10222f3c and stores them at +7c. It is not an atomic 12-byte copy.
The source is in the PE .data virtual tail; no immutable file-backed zero vector
exists there. Runtime mutation is not excluded.

The author's original entvars descriptors identify +74 as **v_angle**, not size,
velocity, or angles (+50). The initially drafted aggregate contract mislabeled
this vector as size; that was reported and corrected before acceptance.
The full 67-byte support capture of 10119fe0 shows a virtual +d0 predicate,
conditional copy into this+618..620, then an indirect call at 10222fb8 using
fresh pev+20c and the retained original position pointer. Engine behavior and
predicate class identity remain outside these two primary bodies.

**PASS.** Final `reset_contract.md` and `reset_notes.json` agree with these native
observations and retain the unresolved owning-class/reachability boundary. A fresh
independent invocation of `reset_capture.capture()` structurally matched the entire
saved `reset_native.json`, including support range, field descriptors, source
hashes and reference-scan outputs. No remaining corrections requested.

## Reproduction and limitations

`python -B analysis/server-entity-state-helpers/check.py` prints PASS for static
identity, selected ABI/store-order pins, literal identity, and virtual-tail storage.
It does not interpret any instruction cases, test callbacks dynamically, or verify
the entire gameplay lifecycle. No runtime object validity guarantees, complete
callgraph, source reconstruction completion, or deployed behavior are established.
No original resources or frozen prior packet were edited.
