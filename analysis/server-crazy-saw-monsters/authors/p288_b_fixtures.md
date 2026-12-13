# PASS288 B decoded instruction fixtures

```json
{
  "result": "PASS",
  "cases": 955,
  "decoded_steps": 38651,
  "covered_instructions": 615,
  "total_instructions": 621,
  "missing": [
    {
      "address": "0x1006ad8f",
      "instruction": "mov ecx,esi"
    },
    {
      "address": "0x1006ad91",
      "instruction": "call 0x10087940"
    },
    {
      "address": "0x1006ad96",
      "instruction": "pop esi"
    },
    {
      "address": "0x1006ad97",
      "instruction": "pop ebp"
    },
    {
      "address": "0x1006ad98",
      "instruction": "ret 0x8"
    },
    {
      "address": "0x1006b47c",
      "instruction": "call 0x1016be90"
    }
  ],
  "groups": {
    "factory": 24,
    "factory-null-create": 2,
    "0x1006ac70": 4,
    "0x1006ac80": 4,
    "0x1006ac90": 4,
    "0x1006aca0": 4,
    "0x1006acb0": 5,
    "0x1006acd0": 1,
    "0x1006ad00": 121,
    "0x1006b160": 2,
    "0x1006b1c0": 16,
    "0x1006b200": 11,
    "0x1006b240": 51,
    "0x1006af00": 205,
    "0x1006ad70": 222,
    "0x1006b3c0": 279
  },
  "expected_faults": [
    {
      "entry": "0x1006ac10",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006ac10",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006ac10",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006ac10",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006b5b0",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006b5b0",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006b5b0",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006b5b0",
      "pc": "0x1006ac66",
      "address": "0x4"
    },
    {
      "entry": "0x1006ac10",
      "pc": "0x1006ac31",
      "address": "0x20c"
    },
    {
      "entry": "0x1006b5b0",
      "pc": "0x1006ac31",
      "address": "0x20c"
    }
  ],
  "target_executed": false,
  "limits": [
    "External calls explicitly mocked; only selected Precache executes nested decoded instructions.",
    "Original direct gib predicate returns zero; dominated branch is static-only.",
    "CRT negative-sqrt fallback is static-only; no PC forcing.",
    "No original DLL/game execution or full runtime equivalence."
  ],
  "binary_sha256": "751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641",
  "evidence_sha256": "4665fc0bfb82adf3b883f63ef11c2a7034dcbfa7a0e9ce835b0d06537f0197e5",
  "vm_sha256": "7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6",
  "script_sha256": "5832b0086b95608fad72996e96888afdad59e744627a5702948118f780cadda8"
}
```
