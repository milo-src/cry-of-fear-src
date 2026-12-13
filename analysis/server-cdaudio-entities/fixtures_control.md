# PASS267 control fixture results

`python analysis/local/p267_control_fixtures.py` — **PASS323 cases / 9,765 steps / 68 of69 instructions**.

Four complete native bodies total212 bytes and are independently matched against the pinned original PE. Coverage excludes only exceptional libm CALL1011287c for ordered negative sum of squared distances; this site is statically audited and is not described as executed. Full cases/FP/ABI boundaries are in `p267_control.md`.

The fixture can be copied to `analysis/<packet>/fixtures_control.py` without path changes: `parents[2]` remains the repo root. It imports frozen `analysis/server-customdecal-senders/native_vm.py` in an isolated module `cdaudio_control_vm`. `run()` returns a dictionary and writes no files. Requirements: Python standard library, objdump on PATH, pinned original DLL path.

Local TargetVM implements captured JB, UCOMISD and SQRTSD semantics to support single-step execution; no historical VM modifications. Returns are checked at actual instruction boundaries, with RET/RET4/RET16 stack effects explicitly applied and counted. Externals are explicit mocks; no DLL is loaded, no audio played, no game state changed.
