# PASS277 — bounded lifecycle instruction fixtures

`fixtures_lifecycle.py`: PASS **6132 cases / 132062 interpreted steps / all206 instructions**, six complete bodies,777 bytes in7 ranges. PrimaryAttack's58-byte entry and208-byte continuation are decoded separately; intervening functions are excluded. Both pieces belong to the same entry1003fce0. No DLL loading, native target execution, engine process or game test occurs.

The immutable interpreter `analysis/server-customdecal-senders/native_vm.py` is imported with SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`. The local subclass adds SETE, scalar-low-lane ADD/SSE double conversion needed here. Native bytes are independently mapped from the pinned original PE and checked against evidence before objdump instructions are interpreted. No historical interpreter is edited. RET is checked and its sentinel return address is read, followed by ESP pop/immediate cleanup; caller canary and saved EBX/ESI/EDI/EBP are checked.

Independent expected assertions cover:

- Deploy writes before scheduling, scheduler mutation retained, exact six Deploy arguments and full helper EAX0/nonzero/high-bit propagation.
- Fidget three timer gates with before/equal/after/Inf/NaN, both DWORD blockers, RNG gate50, all three selectors and invalid selectors. An RNG mock mutates state/deadline after the initial gates and confirms no repeated gate.
- All eleven ItemInfo DWORDs, zero/negative/wrapping handles and pools, two aliased output layouts that expose store order and W168 overwrite, RET4/EAX1.
- Holster animation before fresh owner/time read, float32 now+1, Think write before scheduler, owner replacement and scheduler mutation, no immediate TurnOff.
- Exact model order; all combinations of custom handles; third model callback updates handles; first custom callback changes second handle. Adapter mock models the already-reviewed rewrite of its caller argument to S+offset before returning, including final POP ECX.
- Primary timer/state gates, NaN and Inf, arbitrary nonzero toggle states normalized to0, bit8 preservation, both already-matching flag branches, sound changing owner, animation changing owner/time, fresh flags state, double0.5 deadline, unchanged secondary timer.

Limits: scheduler, generic Deploy, animation, model loading, sound and RNG are explicit mocks. Actual helpers, rendering, audio output, allocation/lifetime and original RNG distribution are not executed. The instruction subset models selected scalar arithmetic with masked FP exceptions; it does not prove MXCSR exception flags, unmasked exceptions, arbitrary malformed pointers or concurrent memory mutation. Both duplicate PrimaryAttack timer gates execute, but asynchronous changes between its entry and continuation are not injected: continuation rejection after successful identical initial tests is statically documented rather than dynamically forced. All-instruction coverage is not all-path coverage and does not imply runtime equivalence or completed source reconstruction.

Portable copy: script may live in a sibling `analysis/<packet>/` directory. Put JSON alongside it as `audit-lifecycle.json` or `audit-lifecycle.json`; root path resolves identically through `parents[2]`. `run()` returns bounded counts and uncovered instruction addresses, without writing files. CLI prints the result. Original binary remains the explicit source; the runner never substitutes a rebuilt DLL.
