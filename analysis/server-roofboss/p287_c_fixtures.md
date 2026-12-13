# PASS287 C decoded fixture report

Command: `python -X utf8 analysis/local/p287_c_fixtures.py`.

Result: **PASS —835 cases,81,243 decoded steps,302/302 instructions,0 missing**. No DLL loaded or executed. All1276 native bytes,51 raw pins and21 dependency records verified before tests; independent fresh objdump instruction stream matched capture. Parent catalog REVIEW snippets are checked as immutable support; no catalog edits or review credit are performed.

| Entry | Top-level cases | What is checked |
|---|---:|---|
| 10068750 | 2 | ordered death/null emissions; fresh edict after callback |
| 100694a0 | 8 | RNG0/1/2 samples, negative/large/out-of-range return silence |
| 10069530 | 8 | low-byte flag bit0, high-bit and256 counterexamples |
| 10069550 | 2 | all13 resources in order; success/failure return ignored |
| 100695e0 | 64 | independent8×8 cvar outcomes, rounding and unordered comparison |
| 100697b0 | 9 | conditional setup, exact writes, shared nonzero vector forwarding |
| 10069810 | 218 |8 cvars×9 origin.z classes×3 flag patterns, pointer/init mutations |
| 10069950 | 524 |8³ independent precache/spawn cvars, numerical clocks/skills, mutations |

835 counts top-level invocations; nested decoded Precache invocations contribute steps and coverage, not extra cases. Model choices cover+0,−0,1,−2,NaN,+Inf,−Inf and1e−50 returned as mocked ST0 before FSTP float32 rounding. Height conversion covers signed fractions, largest float32 belowINT_MAX,INT_MAX overflow,INT_MIN,belowINT_MIN,NaN andInf. Head clocks/skill raw values include nonfinite values, signed zero, ordinary fractions and2²⁴. No nonfinite filter invented.

The interpreter reads only these302 decoded instructions, rejects unknown external targets and requires all instruction addresses to be covered. Shared VM is imported under its pinned SHA and **not modified**. Local subclass adds only encountered ADDSD,CVTPD2PS,MOVQ,UNPCKLPS,CMOVP and balanced FSTP semantics. It models low lanes used by this code, not a general SSE/x87 emulator. SSE conversion assumes masked exceptions/normal rounding; payload-identical signaling NaN semantics and arbitrary floating environment are not promised.

### External mocks

- Virtual Precache calls the actual selected decoded10069530/550/5e0 body, with explicit return stack and ABI handling. Other virtual targets are rejected except concrete MonsterInit100c0200.
- CVarGetFloat accepts only `sv_joebiden`; supplies scripted ST0 values, tracks x87 depth and logs rounded rawfloat bits. RandomLong records bounds and supplies scripted integer results.
- Model and sound precache log literal strings and return scripted success/zero. PrecacheOther logs `roofboss_head` only; does not execute temporary-entity creation/destruction or recursively model its hidden resource effects.
- EmitSound100fc9f0 logs all seven arguments; engine SetModel logs edict/model. Bounds1011a030 logs V, copied vector contents and same-pointer fact. They do not modify engine/entity state unless an explicit fixture mutation hook does so.
- MonsterInit100c0200 and ResetSequenceInfo1000e9e0 assert ECX=M and record complete pre-call object/entvars snapshots. Their independently reviewed internals are **not executed in these tests**. Mutation hooks witness callback effects and freshness; they are synthetic boundary tests, not observed engine behavior.
- Every external mock clobbers EAX/ECX/EDX and XMM registers, preserving nonvolatile registers. cdecl arguments remain for native caller cleanup. Tests require original ESP/EBP/EBX/ESI/EDI, sentinel return address and caller slot, and balanced ST0 operations.

Whole object/entvars comparisons ensure no extra writes in nominal caller paths with inert mocks. Therefore expected memory excludes external helper side effects by design; Boss assertions before MonsterInit must not be advertised as final live object state. Separate mutation tests prove fresh V/origin/time reads, no rollback and ignored precache failure results. Memory/resource validity, engine ABI implementation, audio, rendering, collision, asynchronous callbacks and game integration remain untested.
