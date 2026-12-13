# PASS264 persistence fixture results

Run: `python analysis/server-trigger-change/fixtures_save.py`.

**PASS — 512 cases, 10,240 interpreted native-subset steps.** The harness independently maps and hashes the original PE, matches all 288 instruction bytes for four complete wrappers, and pins the exact 32 descriptor bytes for Target/Value. It never loads or executes the original DLL.

The 4 × 4 × 4 × 4 × 2 matrix covers entry, parent return (including zero and unsigned extremes), derived return, targetname string-pool handle (zero, positive, high bit, all bits), and parent-mutation mode. Explicit mocks clobber volatile registers and consume the documented argument bytes. Mutation replaces caller context, pev, global pointer, pool base, and names before the wrapper resumes.

Assertions cover full EAX propagation; base-failure short circuit; exact reader/writer argument order and count1; Target versus Value tables and blocks; Save retaining its original writer versus Restore rereading the stack context; fresh owner-label sources and 32-bit wrap; callee-saved registers; return sentinel; preserved next caller argument; and encoded RET4 plus its explicit final stack effect. An unchanged field sentinel is asserted only with the no-op reader mock.

Portable placement: the same file can be copied to `analysis/server-trigger-change/fixtures_save.py`; its `Path(__file__).resolve().parents[2]` still resolves the repository root. It depends on `analysis/server-customdecal-senders/native_vm.py` through an isolated importlib module named `trigger_change_save_vm`. It uses original DLL path `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, Python standard library, and objdump on PATH. `run()` returns a JSON-serializable result dictionary without writing files.

Limits: base and serializer calls are mocked, so these checks do not prove complete parent restoration, serializer internals, saved-file validity, or game behavior. The caller-context mutation is a deliberate adversarial fixture and not a claim about ordinary parent behavior. Full native contract: `analysis/server-trigger-change/audit-save.md`.
