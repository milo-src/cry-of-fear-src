# Stranger shared heartbeat latch: follow-up, 2026-12-15

## Result

The shared byte at `hl.dll:10226474` has an additional **instruction-validated
reset at `100f44e0` inside `100f4090`**, cataloged as `CBasePlayer_Spawn`.
The reset is `C6 05 74 64 22 10 00` (`MOV BYTE PTR [10226474],0`).
It is a global write, not a write relative to the spawning player's `this`.
At that instruction there is no test of which player armed the latch.
Consequently, a Spawn invocation that reaches this instruction clears the same
storage used by every player's Stranger pulse consumer. This consequence follows
from address identity; actual multiplayer timing has not been observed.

The player vtable already identified in the frozen PASS294 packet,
`101a4da8`, has DWORD `100f4090` at slot `+2c` (raw address `101a4dd4`).
The semantic Spawn name comes from the existing catalog review, not recovered
original symbol metadata. This follow-up validates the slot and the reset bytes;
it does not complete all of Spawn's semantics or its callers.

## Direct address inventory

`latch_capture.json` retains all overlapping occurrences of little-endian DWORD
`74 64 22 10` in all file-backed PE sections of the pinned original server DLL.
There are **11 candidates**. All 11 map inside decoded instructions in two
saved function bodies; none remains an unclassified byte candidate in this
specific exact-address scan.

| Function | Instruction address | Access |
|---|---|---|
| `100e2560` | `100e26fb` | Compare byte with zero, far band |
| `100e2560` | `100e2708` | Write one, far band |
| `100e2560` | `100e279b` | Compare byte with zero, second band |
| `100e2560` | `100e27a8` | Write one, second band |
| `100e2560` | `100e2842` | Compare byte with zero, third band |
| `100e2560` | `100e2868` | Write one, third band |
| `100e2560` | `100e28df` | Compare byte with zero, near band |
| `100e2560` | `100e2905` | Write one, near band |
| `100e2560` | `100e2992` | Compare byte with zero, heartbeat gate |
| `100e2560` | `100e29c9` | Write zero after sound-wrapper callback |
| `100f4090` | `100f44e0` | Write zero in player Spawn |

Thus this inventory contains five byte comparisons and six byte writes (four
sets and two resets). The first ten accesses and their control-flow semantics
are already reviewed in `analysis/server-stranger-player-effect/body_contract.md`.
No duplicate review credit is claimed.

The new reset's immediate context is:

```text
100f44c9 MOV EAX,[10223188]      ; globalvars pointer
100f44ce MOV EAX,[EAX]          ; raw time bits
100f44d0 MOV [EDI+21dc],EAX
100f44d6 MOV DWORD [10226718],0  ; separate global, meaning not inferred here
100f44e0 MOV BYTE [10226474],0   ; shared Stranger heartbeat latch reset
100f44e7 MOV ESI,[EDI+4]
100f44ea MOV DWORD [EDI+5f0],2
100f44f4 MOV BYTE [EDI+5f4],0
100f44fb MOVQ XMM0,[ESI+8]
```

This reset does not itself write the player's `+1f00` timer or `+1f04` activation
byte. Whether other Spawn instructions, callees, restore paths or initialization
write those fields is outside this latch-only investigation.

## Reproducible evidence and search boundary

Run from the repository root:

```powershell
python -B -X utf8 analysis/server-stranger-state-followup/latch_capture.py
python -B -X utf8 analysis/server-stranger-state-followup/latch_verify.py
```

The capture reads the original DLL, checks its SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`,
uses the immutable PASS294 PE/objdump helper, captures both complete byte ranges
(`100e2560..100e2a25`, 1222 bytes / 304 instructions;
`100f4090..100f49fd`, 2414 bytes / 458 instructions), checks decoded bytes against
the file, and hashes both saved decompiler sources. The larger Spawn range is
retained to establish anchored instruction boundaries, **not** to claim a full
semantic review. It also scans saved server `.c` files for the exact text
`10226474`; two saved files match. Exact matching lines and source hashes are in
the JSON. The verifier regenerates this capture and compares parsed data.

The current REA MCP session reported no open target and an unconfigured Ghidra
provider. No fresh REA xref graph is claimed. Existing Ghidra saved bodies and
the installed objdump byte decoder supply this bounded fallback; no provider
installation or configuration was changed.

Unknowns remain explicit:

- An exact DWORD scan does not detect computed pointers, indirect aliases,
  wider overlapping writes to nearby addresses, runtime patches or external
  engine writes. It is not a proof of all possible latch writers.
- File-backed sections exclude PE headers and virtual-only storage. No initial
  runtime latch value or save/restore lifetime is inferred from this scan.
- Saved-source matching is not a complete decompiler/xref inventory.
- No native DLL execution, emulated behavioral cases, game integration or
  multiplayer playback was performed. No full new function REVIEW is warranted.
- Frozen PASS294 evidence and game resources are unchanged by these scripts.
