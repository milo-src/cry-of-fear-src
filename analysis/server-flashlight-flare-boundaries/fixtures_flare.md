# Flare sender bounded native fixtures

PASS240cases/6336steps/all106 instructions, one complete451-byte body. The frozen native_vm.py SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6 interprets original decoded instructions with explicit network API mocks. Portable verifier separately binds bytes and assembly to original PE.

Cartesian cases: state0/1/2/ffffffff/10001; message id0/211/ffff1234; entity index-1/0/32768/12345678; no mutation/Begin mutation/End mutation/final IAT replacement. Forty ordered engine events on exact state1, none otherwise. Callback mutations change pev, edict, message id and state; the single gate is not repeated. The final MessageEnd is a JMP with the original return frame, not a local RET. Both pathways check ESP, return sentinel, and saved EBX/ESI/EDI/EBP; EAX remains the initial pev for nonlit, or final mocked End result for lit. Full DWORD argument propagation into WriteShort is asserted before any engine-side narrowing.

Limits: network serialization, message availability, actual client effects, allocator/lifetime and caller reachability are not executed or inferred. All instruction coverage is bounded input evidence, not all-path or full-game equivalence. DLL is read only and never loaded.
