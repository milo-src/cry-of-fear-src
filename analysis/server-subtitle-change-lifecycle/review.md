# Independent audit — CSubtitleChange lifecycle

2026-12-15. **PASS for the four complete local native bodies.**

Independently read the original SHA-pinned hl.dll ranges and canonical C records,
then checked the authored contract against all 96 instructions (241 bytes).
`check.py` retains independently obtained complete-body hashes and 47 selected
instruction pins, all RET cleanup forms, RTTI/save-slot bindings, exact field
descriptor, and a separate PE export-table traversal. The established read-only
PE/objdump helper is shared infrastructure; the new capture function is not
imported by the checker. No DLL was loaded or executed.

Confirmed:

- Factory 10076f80 is cdecl(entvars*) with pointer result in EAX, not void.
  Existing nonNULL private data bypasses all object stores. The native reuse
  branch does not write address4; the decompiler's merged pseudocode is misleading.
  CreateEntity NULL leaves a later NULL+20c dereference. Allocation NULL explicitly
  clears EAX and attempts [EAX+4]=V. These are static unsafe paths, not safe failures.
  Successful allocation stores only vptr101bb148 and pev; LineToChange is not reset.
- Actual export subtitle_linechange has ordinal751 and address100772d0. Its exact
  five bytes are E9abfcffff, reaching10076f80. The thunk creates no extra frame or
  return address and does not add its own allocation/Spawn/validation semantics.
- Restore saves receiver, calls the parent first, tests full EAX, and returns zero
  immediately on parent zero. Otherwise it reloads its context argument, calls the
  reader with class label/entity/descriptor/count1, and returns full reader EAX.
  Both local exits RET4; no clamp, reset, conversion or post-restore Use exists.
- Save caches receiver/context before parent, but reloads pev/globalvars after
  parent success. Numeric targetname offset controls diagnostic-name selection;
  zero falls back to classname. Nonzero offset pointing at an empty string does
  not take the fallback. Both writer branches forward full EAX; three exits RET4.
- Exact descriptor10212e18 names LineToChange, type10, offsetdc, count1, flags0.
  RTTI confirms CSubtitleChange; vtable+38/+3c bind Save/Restore respectively.
  The integer/raw-DWORD own block is distinct from CSubtitle's float CurrentLine.

The contract accurately defers parent side effects and serializer diagnostics,
zero-field elision, field clearing and cleanup conventions to the already
reviewed dependency contracts. This wrapper audit does not independently execute
or re-credit the entire parent/serializer implementations. EAX forwarding is
proven locally; complete successful saving is not inferred from nonzero return.

Read-only replay: `python -B -X utf8 analysis/server-subtitle-change-lifecycle/check.py`.
The checker proves fixed byte identity and selected structural properties; this
semantic review covers local control flow. Neither constitutes native execution,
interpreted runtime fixtures, map reachability evidence, game parity or complete
source recovery. Original resources/game code/catalog were not modified by this
audit, and no commits were made.
