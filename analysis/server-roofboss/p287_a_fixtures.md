# PASS287 A bounded native instruction fixture report

```json
{
  "cases": 588,
  "completed_cases": 584,
  "expected_fault_cases": 4,
  "coverage_metric": "instruction addresses reached; includes four expected faulting instructions",
  "decoded_instruction_steps": 96646,
  "covered_instructions": 757,
  "total_instructions": 762,
  "uncovered": [
    {
      "address": "0x100689ff",
      "instruction": "mov ecx,esi"
    },
    {
      "address": "0x10068a01",
      "instruction": "call 0x10087940"
    },
    {
      "address": "0x10068a06",
      "instruction": "pop esi"
    },
    {
      "address": "0x10068a07",
      "instruction": "pop ebp"
    },
    {
      "address": "0x10068a08",
      "instruction": "ret 0x8"
    }
  ],
  "groups": {
    "animation-event": 20,
    "head-relationship": 9,
    "boss-zero-slot": 1,
    "head-damage": 20,
    "boss-death": 36,
    "boss-death-actors": 8,
    "collector-gates": 240,
    "collector-empty": 6,
    "think-z": 24,
    "think-idle": 12,
    "think-tracking": 4,
    "think-open": 64,
    "think-collector-uninitialized": 2,
    "think-select-target": 2,
    "think-travel": 24,
    "think-fire": 96,
    "think-sphere-mismatch": 4,
    "think-second-alive": 1,
    "think-vector-bits": 3,
    "think-fresh-idle-time": 1,
    "death-fresh-entvars": 1,
    "death-offset-fallback": 1,
    "think-close-callback-rearm": 1,
    "think-head-enemy-gates": 2,
    "think-create-null": 1,
    "collector-33rd-write": 1,
    "think-collector-cookie-overwrite": 1,
    "collector-class-mismatch": 3
  },
  "expected_native_hazards": [
    {
      "group": "think-collector-uninitialized",
      "pc": "0x100691e2",
      "fault": "32636"
    },
    {
      "group": "think-collector-uninitialized",
      "pc": "0x100691e2",
      "fault": "32636"
    },
    {
      "group": "think-create-null",
      "pc": "0x10069403",
      "fault": "4"
    },
    {
      "group": "think-collector-cookie-overwrite",
      "pc": "0x10069492",
      "fault": "('stack cookie mismatch', '0x47ffc')"
    }
  ],
  "vm_sha256": "7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6",
  "script_sha256": "b6abe5e0568999198155f167df2ce35fdb4b67bcaff191a5b364f12a1f8e20f3",
  "target_executed": false
}
```

External engine/helper bodies are explicit mocks. This is static instruction interpretation, not native execution or gameplay verification. Uninitialized stack reads are exposed as expected faults; undefined VectorAngles input is recorded and opaque output supplied explicitly.
