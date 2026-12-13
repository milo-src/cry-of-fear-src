# PASS263 native Use fixtures

`p263_use_fixtures.py`: standalone host-side bounded interpreter fixture. No DLL loads, no game/engine execution, no original resource writes. Reads frozen `analysis/server-resource-selectors/{evidence.json,10115680.asm,101168b0.asm}` and pinned SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6` historical `server-customdecal-senders/native_vm.py`.

Only local in-memory VM extension is accepting MOVSD in the existing raw-move instruction case. Existing double/float operand representation and conversions retained. Every experiment runs actual parsed instruction text/control flow; expected outputs are independent call tuples/state assertions, not a rewritten relay algorithm. Instruction bytes/PE equivalence belong to frozen packet verifier and parent PASS263 verifier, not target execution.

Final run: **1472 cases / 115421 decoded steps**, all **252 distinct Use instructions** reached (including each epilogue RET16). Additional native decoder instructions execute for actual calls, with seven-entry table hardcoded independently and matched to frozen raw evidence. Decoder returns same immutable literal addresses; external string formatting not executed. Script is import-safe (fixtures only in run/main), exports VM, n, run. All imports use a separate in-memory module and cannot mutate historical VM.

Coverage:

- Configured0/1/2/3/4/5/6/ffffffff against incoming0/2/6/80000000; debug/once flags0/1/2/3; delay+0/-0/positive/negative/NaN; values including signedzero. Same5 chooses incoming, ratio2 preserves value, other configured types use+0.
- Locked alternate across signed flags boundaries7fffffff/80000000/ffffffff, configured5 vs original input; alwaysvalue0, no expression or native decoder.
- Early locked/no-alternate and accepted/no-target+no-killtarget bypass removal even with once flag. Killtarget-only admitted.
- ActivatorNULL, targetname label, classname fallback.
- Expression mock ST0 narrowed by actual FSTP to caller value slot: float halfway/ties, negativezero, overflow, infinity, NaN. Evaluator arguments explicit twoDWORD.
- Native decoder calls; diagnostic double vararg layouts and all immediate/delayed sites. Ordered +/-0 chooses now; NaN/Inf/negative chooses in-seconds.
- M+ec mutation in diagnostic changes dispatched type on non-same paths; same5 keeps incoming snapshot. Value slot reread after diagnostics for same/ratio, generic remains0.
- Diagnostic callback replacement of pev changes later target/no-target gate; expression callback can change configured mode; outgoing dispatch callback changes final once flags.
- Removal diagnostic captures exactly two pushed arguments and expected stack depth, proving missing `%s` parameter without dereferencing any stale pointer. A callback clearing once flag there cannot cancel already chosen removal.
- Explicit full stack/register preservation at wrapper return and UseTargets RET12 cleanup; first master receives activator. Volatile ECX/EDX and XMM registers deliberately clobbered across external calls to expose stale-register assumptions. Decoder native preserves what its instructions preserve.

Limits: engine Master/FireTargets/UseTargets/evaluator/AlertMessage/remove calls mocked; no implementation equivalence for those helpers, map callbacks, target lifetime or expression parsing. Decoder uses saved literal pointers, not renderer/strings ownership tests. Missing vararg external fault is observed, not induced. Host double represents evaluator result; arbitrary 80-bit x87 extended values/rounding/control-word behavior are not emulated. FSTP actual instruction uses nearest float32, masked invalid exceptions only; arbitrary MXCSR modes/signaling-NaN traps excluded. Base VM's FPU-depth bookkeeping is not decremented for memory FSTP, so fixture checks cleared ST0 and exactly one narrowing instruction rather than claiming hardware stack instrumentation. Whole-game equivalence remains unproved.

Porting: copy script to final packet as desired; P=script parent, R=P.parents[1] works in either `analysis/local` or `analysis/<packet>`. Current evidence source E intentionally references the frozen supporting packet for these exact native bytes. Parent can switch E to a final packet only if evidence includes both ranges and raw decoder table. Do not copy/modify historical VM.
