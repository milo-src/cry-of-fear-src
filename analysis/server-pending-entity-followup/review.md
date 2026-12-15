# Independent audit — CSubtitleChange

2026-12-15. **PASS for the three declared complete local bodies.**

Read the original SHA-pinned PE and the three canonical saved C bodies, inspected
all 198 decoded instructions (539 bytes), and independently compared the authored
contract to the native control flow. `check.py` preserves three complete-body
SHA-256 pins, 49 selected instruction pins, all return cleanup forms, seven exact
strings, RTTI/class-slot bindings, the LineToChange descriptor and virtual-tail
provenance for the shared vector. It uses the established read-only PE/objdump
helper, not the new packet's capture function. It never loads or executes hl.dll.

Key observations checked:

- KeyValue has five RET4 exits. Exact key order is `linechange`, `movewith`,
  `skill`, `style`; it does not call parent KeyValue for unrecognized keys.
  Converter/AllocString results are stored before handled=1. The key pointer,
  receiver and K are saved; callbacks cannot change which saved pointer is used
  by subsequent writes. There is no positive-value or parse-success guard.
- Spawn passes receiver plus a pointer into entry pev.origin to 10119fe0, then
  reloads pev before solid, effects, and vector-copy stages. Effects is assigned
  0x80, not ORed. It copies shared runtime data into v_angle, not angles; no raw
  file bytes prove the vector remains zero at runtime. LineToChange is untouched.
- Use consumes four stack arguments (RET10h) without reading them. The subtitle
  lookup precedes player lookup; either NULL returns silently. The receiver's
  integer LineToChange is fetched only after both external searches.
- Zero alone triggers the diagnostic. Negative nonzero integers proceed. N is
  cached across the resolver; CVTDQ2PS converts signed integer to binary32 with
  MXCSR rounding and exception behavior. No unsigned reinterpretation, truncation
  rule or unconditional exactness for large values is warranted.
- The float store targets resolver result R+dc, whereas the virtual+e8 receiver
  remains original S. Its vptr is fetched after the store. Arguments are P,P,3,
  raw-zero, irrespective of the incoming Use arguments. There is no R NULL check
  and no local equality/type validation of R and S, no post-dispatch reset.
- The call's fourth argument reuses the resolver's one stack argument slot; the
  remaining three are pushed before dispatch. The virtual call consumes these
  four arguments. This is not an omitted caller cleanup bug in the local body.

Factory/vtable/RTTI pins establish CSubtitleChange, and the integer descriptor
`LineToChange` at +dc is not confused with CSubtitle's float CurrentLine at +dc.
The separately captured subtitle factory/search helper establish dependency
routing only; target methods are not awarded fresh full reviews by this audit.
Reviewed the existing subtitle-main lifecycle contract for the resolver failure
and reuse behavior. The classname helper's three trailing INT3 bytes are support
padding in its bounded capture, not part of a newly credited body.

The body hashes and pins can be rerun with:
`python -B -X utf8 analysis/server-pending-entity-followup/check.py`.
This is static evidence and selected structural assertions, not interpreted
execution, native DLL execution, gameplay parity, or a full verification of
callbacks, map reachability, save/restore, parser/locale or engine behavior.
No game source/resources, deployment files, commits, or catalog records modified
by this independent audit.
