# Independent static audit — PASS

Reviewed all ten complete local bodies against the SHA-pinned original server DLL and canonical saved-C ranges: **1,152 bytes / 311 native instructions**. Reviewed both final author contracts and all ten catalog notes. Both author capture replays and independent `check.py` pass.

The independent checker uses the previously established PE reader, not either current author capture. It pins each complete body hash/range, 41 selected semantic-critical instructions, every RET cleanup, three native RTTI-backed table identities and their relevant slots, the m_animate descriptor, exact diagnostic/model strings and numeric constants. Whole-DLL SHA verification precedes reads. No original DLL was executed.

## Findings resolved in the final contracts

- Damage and Use consume four ignored stack arguments (RET 10h). Damage explicitly returns full EAX zero on both paths. Common model initialization consumes a model pointer and two by-value 12-byte vectors (RET 1ch), correcting the incomplete saved-C signature.
- Active damage increments sequence, calls ResetSequenceInfo, then tests the returned private frame rate. UCOMISS / LAHF / TEST AH,44h / JP permits fallback only for ordered signed zero; masked unordered does not enter fallback. Its second reset callback is distinct. Inactive damage uses explicit float 0.1, discards ST0 and reports the later frame as a promoted variadic double.
- Think schedules before rereading m_animate, advances using zero-interval fallback only when enabled, and can restart a finished non-looping sequence even when disabled. Its two global-time reads and fresh pev loads are retained. Use normalizes any nonzero DWORD to zero, rather than XORing one bit.
- Init uses integer 360 for native virtual slot 130 and discards ST0. It reads this+58 as float, widens to double, adds 1 and narrows before virtual slot 10. Slots resolve to the documented helpers in all three pinned tables; runtime vptr changes remain possible. The final sequence/frame test rejects unordered frames.
- Common initialization directly calls CCycler Spawn, then supplies addresses of the original by-value bounds to SetSize. Missing-model diagnostics retain the actual third `%0.f` conversion and reload pev before removal. Probe retains real x/y additions of positive zero, including floating-point edge behavior.
- Save/Restore preserve base failure and final serializer EAX, pass the context in ECX, and use the native single m_animate descriptor. Save selects targetname by its integer offset, not by inspecting string content.

CCycler, CGenericCycler and CCyclerProbe ownership follows native RTTI and slot contents. Role names such as TakeDamage and IsAlive follow the established slot map; they are not claimed as recovered private symbols. Shared callbacks do not earn duplicate credit. No newly inferred constructor identity or unreviewed dynamic callee behavior is credited.

## Scope and limitations

PASS means complete local static behavior and evidence consistency for these ten bodies. Called engine/model/scheduling/serializer dependencies are linked, not freshly exhaustively re-reviewed. The checker includes a flag truth-table calculation, not interpreted execution. No gameplay, visuals, reconstruction build, deployment or original-resource modifications were performed. Catalog selection and integration remain the root agent's responsibility.
