# PASS278 — bounded original lifecycle instruction fixtures

PASS **3755 cases /77329 interpreted steps /208 of208 instructions**, seven complete bodies /808 bytes. Original hl.dll is never loaded or executed. `fixtures_lifecycle.py` reads the pinned PE, independently maps each selected range, checks evidence native bytes and decodes original instructions with objdump. It imports the immutable subset VM with SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; local additions handle the scalar x87 FADD/FSTP needed by Idle. Historical code is unchanged.

Checks include:

- Deploy's exact six arguments/full helper EAX; only sprint state cleared, suicide and Think left intact.
- Fidget three timer gates, before/equal/after/Inf/NaN, DWORD blockers, RNG gate50, all selectors and invalid selector values, mutation after gates without unexpected recheck.
- ItemInfo eleven DWORDs, pool offset wrap and zero handles, two output aliases demonstrating the order of the weapon id write, RET4/EAX1.
- Holster fresh owner/time after animation, sequence4, float32 now+1, no Think scheduling, EAX owner pointer.
- Precache three models followed by sound, combined16-byte cleanup, custom handles and mutation between callbacks, pooled adapter caller-slot rewriting including final POP ECX.
- Spawn callbacks independently changing pev, custom worldmodel and string pool; exact id/flags/state/script writes; original/default descriptor vs override; default strwmodel independent of the selected custom engine model; tail JMP FallInit and caller return-address reuse.
- Spawn's zero-subtraction descriptor cycle: one iteration reaches JE back to100509e0 with W110 still0 despite nonzero custom174. This case is explicitly bounded and does **not** claim return/termination. No arbitrary iteration cap is interpreted as successful completion.
- Idle ignores secondary deadline/suicide state, uses its two JA gates, accepts NaN, reloads owner after animation, preserves the staged sequence across GetModelPtr callback mutation, passes one actual engine argument followed by two duration arguments, and adds fresh clock after duration. Duration mocks cover0/positive/negative/NaN/Inf; FPU push/pop balance is checked.

Every returning case checks saved registers, ESP, caller canary and sentinel return address. RET/RET4 cleanup is applied explicitly. Spawn's tail helper is mocked after the actual JMP; no extra target return address is invented. All-instruction coverage is not all-path coverage and not full-system equivalence.

External scheduler/Deploy/animation/model/audio/SetModel/FallInit/duration calls are explicit mocks. The Spawn Precache dispatch is a mock with controlled mutations, while the independent Precache body is tested separately; this is not a nested integration test. Idle's ST0 mock supplies float32 durations matching the already-reviewed helper's result storage; local Python arithmetic is a bounded approximation for selected test values, not a proof of arbitrary x87 extended precision, control-word modes or exception flags. Runtime model contents, output rendering/audio, null dereferences, lifetime and concurrency remain outside the tests.

Portable: copy the script to `analysis/<packet>/` with JSON named `audit-lifecycle.json` or `audit-lifecycle.json`. Its root resolution uses `parents[2]`; `run()` returns counts without writing files. CLI prints JSON. Capture source paths and original binary path remain explicit; no rebuilt DLL substitution is allowed.
