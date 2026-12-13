# PASS288 A bounded decoded-instruction fixture report

```json
{
  "cases": 718,
  "completed_cases": 714,
  "expected_fault_cases": 4,
  "decoded_instruction_steps": 31446,
  "covered_instructions": 604,
  "total_instructions": 610,
  "uncovered": [
    {
      "address": "0x1006a6cf",
      "instruction": "mov ecx,esi"
    },
    {
      "address": "0x1006a6d1",
      "instruction": "call 0x10087940"
    },
    {
      "address": "0x1006a6d6",
      "instruction": "pop esi"
    },
    {
      "address": "0x1006a6d7",
      "instruction": "pop ebp"
    },
    {
      "address": "0x1006a6d8",
      "instruction": "ret 0x8"
    },
    {
      "address": "0x1006aacc",
      "instruction": "call 0x1016be90"
    }
  ],
  "groups": {
    "factory": 16,
    "factory-create-null": 2,
    "factory-allocate-null": 2,
    "alert": 6,
    "zero-overrides": 2,
    "classify": 5,
    "animation-events": 400,
    "ignore-conditions": 40,
    "rcrazy-death": 36,
    "rcrazy-death-actors": 8,
    "precache": 2,
    "yaw-cvar": 8,
    "spawn": 40,
    "damage": 144,
    "event-callback-reloads": 3,
    "mask-callback-reloads": 1,
    "yaw-callback-reloads": 1,
    "spawn-callback-reloads": 1,
    "damage-callback-reloads": 1
  },
  "expected_native_hazards": [
    {
      "group": "factory-create-null",
      "pc": "0x1006a2e1",
      "fault": "524"
    },
    {
      "group": "factory-allocate-null",
      "pc": "0x1006a316",
      "fault": "('invalid-write', 4, 4)"
    },
    {
      "group": "factory-create-null",
      "pc": "0x1006a2e1",
      "fault": "524"
    },
    {
      "group": "factory-allocate-null",
      "pc": "0x1006a316",
      "fault": "('invalid-write', 4, 4)"
    }
  ],
  "vm_sha256": "7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6",
  "script_sha256": "4bc03a376f51d3317a66aea548989c3c7963a0c19565b48279b8d9e895922467",
  "target_executed": false
}
```

Original DLL not executed; external helpers/engine are explicit mocks. Coverage counts reached addresses, including four expected faulting accesses. Five gib-action instructions and one CRT sqrt fallback remain static-only.
