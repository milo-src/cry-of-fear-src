# PASS266 control fixtures

Run `python analysis/local/p266_control_fixtures.py`: **PASS 210 cases, 4,530 native-subset steps, all79 captured instructions covered**.

The harness independently PE-maps the original pinned hl.dll and checks all280 bytes for state-query1010b600 and Think101129a0 against objdump. Expected contracts are checked against instruction execution with explicit scheduler/selector/FireTargets mocks. Full matrix, ABI/fresh-read expectations, and limitations are in `p266_control.md`.

Important interpreter detail: the old shared VM does not set NEG flags. This file's local step override supplies x86 NEG EAX flags, especially CF used by SBB, without modifying the historical VM. The actual captured instruction remains NEG EAX; the caller checks arbitrary high-bit/full-width results. Each RET boundary is validated and its stack effect explicitly applied and counted.

Portable to a new `analysis/<packet>/fixtures_control.py` path: repository root remains `parents[2]`. Dependency `analysis/server-customdecal-senders/native_vm.py` is imported with isolated name `onsight_control_vm`. Requirements are Python standard library, objdump, and original binary path pinned in the script. `run()` returns a JSON-serializable dictionary, writes nothing, and never loads native DLL code.

No real callback-recursion, scheduling clock, selector/predicate, FireTargets enumeration, actual game or resource changes. The test mutation matrix proves wrapper read/write timing under mocks only.
