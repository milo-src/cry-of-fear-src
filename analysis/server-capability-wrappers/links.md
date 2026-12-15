# Capability wrapper identity and bounded caller links

Static read-only evidence from original server `hl.dll`, SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
`links_capture.py` maps PE bytes and invokes objdump; it never loads or executes
the target. The companion JSON records 22 raw pins and five support ranges
(413 bytes, 158 decoded instructions). These support ranges contribute **zero**
additional REVIEW entries. Primary body contracts are maintained separately.

## Concrete class identity

| Primary entry | RTTI class | vtable | slot | COL | factory | allocation |
|---|---|---|---|---|---|---|
| `1001e610` | `CBoat` | `101a7eb8` | `+40` | `101f90ac` | `100184a0` | `11c` |
| `1001e640` | `CCofTelephone` | `101a8224` | `+40` | `101f915c` | `10018620` | `e4` |
| `1001e660` | `CPuzzleBarButton` | `101a8344` | `+40` | `101f91a8` | `100187a0` | `188` |
| `1001e680` | `CWheelchair` | `101a7fdc` | `+40` | `101f9100` | `10018800` | `388` |

Numbers are hexadecimal. Each identity follows the actual vtable[-1] pointer,
20-byte MSVC complete object locator, TypeDescriptor prefix and zero-terminated
`.?AV<Class>@@` name. All three initial COL DWORDs are zero. The raw DWORD at
vtable+40 is exactly the listed primary address. Each factory's success path
writes that same vtable into the allocated object: vptr stores are `100184e8`,
`10018668`, `100187e8`, `10018848`. Allocation-size pushes are respectively
`100184d2`, `10018652`, `100187d2`, `10018832`, preceding indirect allocator calls.
The 92-byte factory captures establish these identity links, not complete class
lifecycle semantics or safe allocation-failure behavior.

A complete aligned-DWORD scan of the PE `.rdata` section finds exactly one
reference to each primary, at the corresponding table slot. This is a bounded
data-reference result; it is **not** proof that only these runtime objects can
call the body, that no unaligned references exist, or that the dynamic caller
graph has been reconstructed.

## Parent field identity

The existing shared BASE save descriptor at `10211780` is pinned afresh:
`(type=3, namePointer=101a5e3c, offset=14, count=1, flags=0)` with literal
`m_pMoveWith`. It supports describing receiver+14 as the movement-parent pointer,
rather than an arbitrary capability cache. Ownership/context of the BASE table
is also documented in `analysis/server-changelevel-lifecycle/contract.md`.
The wrappers invoke that object's own vtable+40 when the pointer is non-null.
This link does not establish parent lifetime, valid-pointer guarantees,
acyclicity, or all possible parent concrete types.

## Capability-dispatch caller fragment

The captured `10016ea1..10016ece` (exclusive) fragment of `DispatchRestore`
(`10016c80`) loads `[ESI]`, moves `ESI` to `ECX`, and calls vtable+40 at
`10016ea5`. It then reloads the receiver vtable, tests returned mask `0x04`, and
branches between virtual Restore+3c followed by Spawn+2c (bit set) and Restore+3c
followed by Precache+30 (bit clear). The vtable is reloaded again after Restore.
This independently ties +40 to the existing capability-dispatch convention.
The wrapper return masks under study do not set mask `0x04`; if this dispatcher reaches
one of these bodies and callbacks return normally, it selects the latter branch.
No claim is made that every one of these entities is actually saved/restored,
or that this fragment proves the full DispatchRestore contract.

The descriptive name `ObjectCaps` follows the established server slot map;
no original private method symbol is newly recovered by RTTI. Existing SDK
labels for bits 2/8/10 may aid navigation, but the original numeric masks and
parent callback behavior are authoritative. Full player-use, transition, parent
attachment, telephone UI, boat, wheelchair and puzzle-button behavior remain
outside this support note.

## Reproduction and limits

Import `links_capture.py` and compare `capture()` against parsed
`links_capture.json`, or run it to standard output. It pins the original DLL hash,
helper hash, exact data bytes and native code bytes before recording disassembly.
The helper and all older evidence packets remain unchanged. No engine execution,
game launch, runtime trace, game integration or source reconstruction is claimed.
