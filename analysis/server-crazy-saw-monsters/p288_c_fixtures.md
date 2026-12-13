# PASS288 C — bounded decoded-instruction fixtures

**PASS: 828 cases, 49,516 decoded steps; 695 of 701 primary instructions reached.** Fifteen complete primary bodies total 2,580 bytes. Original DLL was read only, never loaded/executed. This report is an instruction-model check, not runtime/gameplay or audio validation.

Every run checks original DLL SHA256, PE-mapped complete native bytes, all 15 canonical C hashes, all 65 raw pins, 32 support dependencies and stored prior REVIEW paragraphs. Fresh independent objdump decoding must match every captured instruction and contiguous range. The immutable shared VM `analysis/server-customdecal-senders/native_vm.py` has SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; only a local subclass implements necessary SSE/x87/branch operations. No shared VM edits.

| Entry | Top-level cases | Main witnesses |
|---|---:|---|
| 1006b5c0 | 7 | Existing/new allocation, absent edict, symbolic allocation/create failures |
| 1006b620 | 13 | All alert indices, pitch wrap, stop/start order, callback fresh pev |
| 1006b6b0 | 6 | Both attack samples, pitch endpoints |
| 1006b710 | 3 | Exact zero result and RET8 independent of argument bits |
| 1006b720 | 3 | Exact zero result and RET8 independent of argument bits |
| 1006b730 | 5 | Default, custom/high-bit classification |
| 1006b750 | 68 | Three events, hit/NULL, low-byte flags, basis impulses, reversed sound files, base fallback, signed conversion |
| 1006b9b0 | 65 | Activities, ordered/equal/unordered deadlines, base mask and fresh activity |
| 1006ba20 | 149 | Latch, attacker/private gates, counters, owner fallback, flags, health threshold/NaN, sound-before-latch order |
| 1006bbb0 | 24 | Signed RNG gate, pitch endpoints, both samples |
| 1006bc20 | 2 | Default/custom model, exact 1 model + 10 sound order |
| 1006bcd0 | 11 | Signed/truncated cvar, infinities/NaN, callback fresh pev |
| 1006bd10 | 100 | Scale/NEG32 wrap, health ±0/nonzero/NaN, custom model, inherited-init boundary |
| 1006be60 | 365 | Exact bits2 versus combinations, normalize/underflow/nonfinite arithmetic, asymmetric inflictor bounds, fresh velocity target, BYTE waiting and full bool/EAX |
| 1006c050 | 7 | Same factory paths through actual tail JMP |

Top-level counts sum to 828. Selected nested own Precache and AttackSound are decoded recursively; they contribute instructions/steps, not additional top-level cases. Returns/stack cleanup and saved ESP/EBP/EBX/ESI/EDI are checked on all normal exits. Calls clobber volatile registers and XMM registers; ST0 mocks require balanced x87 pushes/pops. No live engine state is assumed.

## Explicit call boundaries

CreateEntity/AllocPrivateData/edict fallback return configured addresses; RNG supplies an explicit queue and records exact two-DWORD calls. EmitSound and resource/model/bounds calls record arguments and order. Cvar and force callbacks return configured ST0 values; force is RET4. Melee is five DWORD/RET20 and returns configured private/NULL. Base event is RET4, award is RET8, base damage is RET16 and returns configured full EAX. Base mask/init, alive/player/owner/death/pain virtual methods are explicit stubs; owner is RET4. ShouldGib is pinned original exact-zero RET4 and is never changed to manufacture coverage. All unmodeled call targets fail. Callback probes deliberately mutate selected fields to test caller re-reads; these mutations are test inputs, not claims about actual callbacks.

Independent oracles check signed conversion/NEG32 wrap, float32 component operations, y²+x² then z² norm order, double sqrt/float narrowing, float32 force impulse and double 0.3 damage scaling. NaNs are compared by NaN classification rather than assuming a payload. Masked/default arithmetic is modeled; arbitrary MXCSR/x87 modes and signaling-NaN traps remain outside scope. Nonzero asymmetric absmin/absmax cases distinguish all three center components.

## Explicit static-only instructions and faults

Exactly six instructions are not fixture-covered: `1006ba3f`, `1006ba41`, `1006ba46`, `1006ba47`, `1006ba48` are the gib-action path excluded by the original exact-zero ShouldGib; `1006bf1c` is the CRT sqrt call selected for negative squared norm, unreachable under the modeled ordinary sum-of-squares arithmetic. They were read statically and remain explicitly uncovered. No changed dependency return or fabricated negative norm is used.

Four symbolic fault witnesses (factory and export each) stop at native `1006b5e1` read address `0x20c` when CreateEntity returns NULL, and `1006b616` write address `0x4` when allocation returns NULL. They are model exceptions only: no DLL execution, low-memory access, crash injection or user-desktop interaction. The faulting instruction counts as reached, not successfully completed.

Limits: engine resources/allocator/lifetime, actual sound/physics/damage callbacks, inherited init/death/damage internals, malformed arbitrary pointers, RNG distribution and unrestricted FP environments are not validated. Complete primary-body audit and bounded fixtures do not establish original source-file reconstruction or full game equivalence. No game, central, historical or original resources changed.
