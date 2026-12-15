# Independent review — server tail entrypoints

2026-12-15. **PASS for the declared local five-byte entry bodies.**

Independently scanned all 8,000 canonical saved server C files, used their recorded
inclusive boundaries only as candidate limits, and decoded the corresponding
original PE bytes with a separate mapper and a signed little-endian rel32 decoder.
Original hl.dll SHA-256 was asserted before decoding:
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
The independent checker imports neither the author's capture code nor its PE helper.

Before catalog integration, exactly 28 pending five-byte E9 candidates led to
already reviewed targets. All 28 entry/target pairs agree with `native.json` and
the fixed independent table in `check.py`: 140 bytes, 28 instructions, 23 distinct
previously reviewed targets. PE named-export parsing independently confirms all
26 export spellings. The two remaining entries have no named export at their
addresses; author's full EAT capture also excludes ordinal-only entries there.
The 26 names point to code, not export-directory forwarder strings.

Reviewed `body_contract.md`, the 28 `notes.json` cards, and the frozen destination
REVIEW snapshots. The local scope is accurately separated from target semantics:

- E9 is a transfer, not CALL/RET. No new return address, stack adjustment, local
  writes, argument checks, or register/flags changes occur before the destination.
- `0x100b9980 -> 0x101028e0` inherits the documented SUB_Remove thiscall receiver
  in ECX; `0x100baf30 -> 0x100bafb0` inherits the documented point-rule Spawn
  receiver in ECX. Neither entry converts the interface to cdecl or removes ECX.
- Factory-style destinations can return EAX pointers even when imported Ghidra C
  declares void. The packet appropriately avoids inferring new prototypes from
  the expanded entry pseudocode, and does not normalize return values.
- Beretta/Glock, door/water, the three scripted-sequence names, and the two point
  entity names preserve their distinct export addresses while sharing targets.
  This is not new proof of identical gameplay behavior or multiple implementations.
- Old destination qualifications remain in `target_reviews.txt`; no full target
  re-review, original source recovery, or complete gameplay parity is credited.

`check.py` cross-checks author's native bytes, bounds/count, exact destinations,
source hashes, export names, destination source hashes and frozen REVIEW hashes.
Its replay reports the current remaining selected entries separately from any
new eligible frontier. Catalog growth must not invalidate the historical batch
or silently extend its fixed scope. The historical preselection observation above
was made before integration, with all 28 entries still pending and no extra
eligible entries; later replay is not a new assertion that they remain pending.

No DLL execution, emulated test cases, runtime reachability proof, game changes,
resource changes or commits. The checker validates complete local E9 bodies and
provenance; the architectural transfer contract is static analysis, not a native
runtime test. Full reverse engineering remains unfinished.
