# PASS265 Save/Restore instruction fixtures

`python analysis/server-trigger-patrol-textwindow/fixtures_save.py` — **PASS, 256 cases / 5,120 native-subset steps**.

Two complete original SetPatrol wrappers (144 bytes) and one 16-byte descriptor are checked against independently mapped original PE bytes before instruction interpretation. Test matrix: two entries × four parent results × four derived results × four targetname handles × two parent-mutation modes. The fixtures preserve the original zero/nonzero decisions and full EAX rather than mirrored pseudocode boolean assumptions.

Dependencies: Python standard library, objdump on PATH, pinned original hl.dll, and isolated importlib import of `analysis/server-customdecal-senders/native_vm.py` as `trigger_patrol_save_vm`. Moving the fixture to `analysis/server-trigger-patrol-textwindow/fixtures_save.py` needs no path changes; `parents[2]` remains the repository root. `run()` returns its result dictionary, without writing any files.

Checks and limitations are specified in `p265_save.md`. Parent and serializer callbacks are explicit mocks. The final RET4 is checked at its actual instruction boundary, then its 8-byte stack effect is applied explicitly and counted as one step. No original DLL execution, no full save-file validity or UI/route behavior claim.
