# Independent body audit: capability wrappers

## Scope and evidence

Reviewed all four saved C bodies against all 36 decoded instructions (89 original
bytes). `check.py` independently maps PE32 sections without importing the capture
helper, checks original server SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`,
compares hardcoded instruction-byte templates, and verifies capture/source hashes
and inclusive C ranges. `python -B -X utf8 analysis/server-capability-wrappers/check.py`
returned PASS. This is static verification, with zero native execution cases,
zero interpreted cases, and no game test. The complete-body boundary follows the
saved Ghidra ranges and visible terminating RETs; inter-function padding is excluded.

| Entry | Inclusive range | Bytes / instructions | Normal-return EAX |
|---|---|---:|---|
| `1001e610` | `1001e610..1001e62b` | 28 / 11 | delegate null: 10; otherwise `(delegateResult & 2) | 8` |
| `1001e640` | `1001e640..1001e64e` | 15 / 7 | 0 |
| `1001e660` | `1001e660..1001e671` | 18 / 7 | 16 |
| `1001e680` | `1001e680..1001e69b` | 28 / 11 | delegate null: 10; otherwise `(delegateResult & 2) | 8` |

`1001e610` and `1001e680` have identical original instruction bytes, not merely
similar pseudocode. This proves identical local wrapper behavior, not identical
owning classes or call sites. Identity and symbolic capability meanings require
separate provenance in the links analysis.

## ABI, paths and callback effects

Each body begins `mov ecx,[ecx+14h]`. Incoming ECX is the receiver; its member at
offset 0x14 becomes the delegated receiver. No incoming receiver-null check exists.
The delegated pointer is read once, tested, and, if nonnull, used to read its vptr
and call slot +0x40 with ECX still equal to that pointer. There are no explicit
stack arguments, prologue/local stack allocation or callee-pop RET operands.
Normal return uses EAX; the form is compatible with a no-explicit-argument x86
thiscall member. The instruction sequence alone does not recover an original C++
declaration, member name, or full class layout.

All four preserve this delegated call when the pointer is nonnull. In particular,
the 0 and 16 return variants discard EAX only *after* the call. Replacing them with
unconditional constants removes possible callback side effects, faults, recursion,
or non-returning behavior. On the null branch there is no delegated call.

For the masked variants, the only surviving callback result bit is numeric bit
0x2 and bit 0x8 is forced on. Thus normal nonnull results form exactly {8, 10},
including negative/high-bit-set 32-bit callback returns. The null result is 10,
not 8. This conclusion follows directly from AND/OR algebra; it is not a claim
of exhaustive runtime testing. Constant variants yield their documented constants
only if any delegated call returns normally.

No wrapper rereads its own member, delegated vptr or object memory after callback
return. No direct stores to either object's fields appear in these bodies.
That does not establish purity: callback effects remain observable. Changes to
the member during the callback do not cause a second delegation in this invocation.
No lifetime pin, reference-count action, vptr/slot validation, exception recovery,
or use-after-free guard is visible. Null delegated pointer is the sole local guard.
No object lifetime guarantees should be invented for a future reconstruction.

## Result and remaining boundaries

PASS for the saved-body control flow, masks, constants, call cardinality, ECX
receiver substitution and normal-return ABI above. Saved C agrees with these
local semantics but omits the explicit machine-level ECX transfer. No names or
capability constants are inferred merely from resemblance to SDK code. Delegate
implementation, caller behavior, class identity and full gameplay effects are
outside this independent body audit. No source reconstruction or deployment is
claimed.
