# Native ownership links for capability variants

Original server DLL is read as data only, SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Names below come from native MSVC RTTI type descriptors, not byte similarity or
adjacent functions. Each binding pins the table's preceding COL pointer, the
complete 20-byte COL, descriptor header/name, and table bytes through slot +40.
Each COL has signature/offset/cdOffset = 0/0/0.

| Method | Vtable | RTTI type | Factory support | Exact vptr store |
|---|---|---|---|---|
|10078510|101bb570|CSuicider|10077c30|10077c78|
|100b3ea0|101d03f4|CCycler|Not established|Not established|
|100b3ea0|101d0644|CGenericCycler|100b3b90|100b3bd8|
|100b3ea0|101d088c|CCyclerProbe|100b3ad0|100b3b18|
|100b2c90|101cebb8|CRecharge|100b2b00|100b2b48|

In each row, **vtable+0x40 contains exactly the listed method address**. Thus
100b3ea0 is shared by three concretely identified RTTI tables; it is not safe to
rename it as exclusively one derived class's method. These are native class
spellings; they do not prove original private method names or game map classnames.

## Factory corroboration

Four complete 92-byte / 35-instruction supporting bodies are retained. Their
non-null allocation paths execute `MOV DWORD PTR [EAX], vtable`, followed by
`MOV [EAX+4], ESI` linking the incoming entvars pointer. The allocation-size pushes
are 390h for CSuicider, 36ch for both cycler derivatives, and 194h for CRecharge;
the common allocator callback pointer is 10223044. Existing private-data return
paths can bypass these stores, so do not claim every call assigns the vtable.
The unusual allocation-failure path still accesses [EAX+4] after zeroing EAX;
this evidence is not a safely reconstructed constructor implementation.

For CCycler table101d03f4, the bounded raw scans do not establish a factory store.
Its RTTI/COL/slot binding is independently evidenced and needs no invented
constructor. Do not interpret absence of a scanned immediate as unreachable code.

## Reproducibility and boundaries

`python -B analysis/server-linked-capability-variants/links_capture.py --verify`
recreates the entire JSON from the original DLL and compares exact structure.
`links.json` retains all raw method/vtable pointer occurrences in PE file-backed
sections, plus support disassembly and saved-C source hashes. A byte occurrence
alone is a candidate; only the four decoded C7 00 stores above are promoted to
factory corroboration. Scans are not complete instruction-aware callgraphs and
exclude runtime-generated/computed references.

The four factories (368 bytes / 140 decoded instructions) are **support only**;
they do not increase primary reviewed-function counts in this packet. No new
method semantics, live dispatch, runtime object state, original-source percentage,
game testing, DLL execution or deployment are established by these ownership links.
