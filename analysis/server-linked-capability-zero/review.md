# Independent audit — linked virtual callback, zero result

2026-12-15. Complete-body independent findings for the declared batch.

Scanned all 8,000 canonical server partial-pass C files, required the recorded
inclusive body length to be exactly 15 bytes, and compared the original SHA-pinned
PE bytes with anchor10077140. There are exactly72 byte-identical complete saved
bodies. Before integration, exactly23 lack REVIEW and match the fixed independent
selection in `check.py`; the other49 already have REVIEW and receive no new credit.
The selected total is345 bytes/161 instructions. This is a bounded canonical-file
selection, not an inventory of every occurrence or all game capabilities.

All seven instructions were checked at every selected address:

1. Load ECX=[incoming ECX+14]. This overwrites the original receiver register.
2. Test linked pointer; jump directly to zero-result sequence if NULL.
3. For nonNULL, read the linked object's vptr and call its slot+40 with ECX still
   the linked object. There are no explicit stack arguments pushed by the wrapper.
4. After a normal callback return, XOR EAX,EAX and plain RET. The callback result
   is discarded. NULL and callback-returning paths both yield full32-bit zero.

The body does not validate the incoming receiver, nonNULL linked-object lifetime,
vptr or target slot. Faults/nonreturn from the indirect call need not reach the
zero return. No original receiver reload, linked-pointer reread, explicit object
store, enumeration loop or aggregation of returned capability bits occurs.
CALL does create a return address; callback effects and ordinary stack writes
must not be confused with absence of explicit object-field writes. This is not
a pure constant-zero helper that can safely be replaced by `return 0`.

Anchor class evidence is native: RTTI at vptr101bb148 resolves to
`.?AVCSubtitleChange@@`, and vtable+40 points to10077140. Other selected owners
are not established by identical bytes. Generic behavioral labels are appropriate
for them; names such as CSubtitleChange must not be copied across all23 entries.
The role of +14 and reachable dynamic receiver implementations requires separate
binding evidence. Identical instruction sequences alone do not prove equal
callback targets, side effects, actual map activation or whole-class behavior.

`check.py` uses established PE/objdump read-only infrastructure, independently
pins the literal15-byte sequence/hash and selected-address table, checks all seven
instructions at every address, and validates anchor RTTI/slot. It reports current
pending count without requiring the historical23 to remain pending after catalog
integration. No DLL execution or interpreted cases are claimed. No game code,
resources, deployment, catalog records or commits changed by this audit.

Final semantic review: **PASS.** Read the completed `contract.md` and the23 proposed
notes. They preserve the callback and fault/nonreturn conditions, distinguish the
anchor from generic owners, avoid claiming flag preservation, and separate local
review coverage from indirect-target implementation. No blocking discrepancy found.
