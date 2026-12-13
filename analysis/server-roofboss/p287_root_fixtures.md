# PASS287 root decoded fixtures

```json
{
  "result": "PASS",
  "cases": 244,
  "decoded_steps": 4622,
  "covered_instructions": 245,
  "total_instructions": 245,
  "groups": {
    "factory-null-write": 24,
    "factory": 48,
    "factory-null-read": 6,
    "restore": 72,
    "save": 72,
    "boss-classify": 7,
    "head-classify": 12,
    "yaw": 3
  },
  "target_executed": false,
  "limits": [
    "External allocator/create/base serializer/field serializer calls are mocked.",
    "Null accesses are symbolic faults, not real process faults.",
    "Instruction coverage is not original game runtime equivalence."
  ]
}
```
