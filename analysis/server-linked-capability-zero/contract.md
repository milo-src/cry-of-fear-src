# Linked virtual callback followed by zero return

**23 complete local wrappers, 345 bytes / 161 instructions.** Each declared saved body is exactly15 bytes and seven x86 instructions, byte-identical to anchor `10077140`:

```text
mov ecx,[ecx+14h]
test ecx,ecx
je return_zero
mov eax,[ecx]
call [eax+40h]
return_zero:
xor eax,eax
ret
```

Exact bytes `8b491485c974058b01ff504033c0c3`; SHA256 `50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6`. SHA-pinned original server DLL read as data only. There are **zero newly reviewed indirect target bodies** and no native/interpretive execution tests.

## Selection and identity boundaries

`scope.json` freezes the pre-integration catalog SHA and review count4493, plus every selected source SHA. Scanning8000 canonical partial-pass saved C files found72 complete15-byte bodies with these exact bytes;49 were already reviewed and are excluded. The remaining23 are separately addressable entries. Replay uses frozen scope so later catalog integration cannot change the selected set. This is coverage of that saved corpus, not an exhaustive claim about every code address in the DLL.

Anchor `10077140` is CSubtitleChange slot40: native vtable101bb148, locator101fbfc4, type descriptor1021db34 with `.?AVCSubtitleChange@@`, and vtable+40 value10077140 are pinned again. The earlier factory/KeyValue/Spawn/Use and Save/Restore packets establish its context. `CSubtitleChange_ObjectCaps` is an analytical method role name, not a recovered private symbol.

For all other entries, identical code proves only identical local behavior, **not the owning class, field's original name, callback target implementation or symbolic meaning of capability flags**. Their proposed names are deliberately generic `LinkedObject_CallSlot40_ReturnZero`. The existing reviewed1001e640 has this body too, but is not credited again. Shared code shape is not proof of shared object lifetime or runtime dispatch.

## Complete local behavior

ECX contains receiver T. Read DWORD[T+14] once, replacing ECX with linked pointer L. No check protects T itself. If L==NULL, skip virtual dispatch and go directly to XOR EAX,EAX/RET.

If L!=NULL, load L's vptr once and perform indirect call through vptr+40 with ECX=L. No explicit arguments are pushed; the call pushes its return address normally. There is no local validation of L, its vptr or function pointer. Invalid pointers can fault, and callback can fail or not return. Do not assign a pure constant implementation just because the ordinary return value is always zero.

If callback returns normally, discard its full EAX result and force EAX=0, then plain RET. No receiver/linked pointer or vptr reread occurs after callback. The result is zero for both NULL-link and normal callback paths, even when callback returns nonzero. Its side effects remain: mutations, nested calls, engine work, faults and nonreturn are not undone. This wrapper cannot be replaced by `return 0` while preserving those effects.

No own object/global store, allocation, free, diagnostic or second callback exists. CALL/RET use the stack normally; this is not a no-memory-access stub. There is no local frame, nonvolatile-register modification, explicit argument read or RET-immediate cleanup. Incoming stack arguments, if a caller has any, are not consumed by an immediate RET here; the actual higher-level signature must come from dispatch context. The callback follows its actual ABI, which is not established by code equality alone. EAX/ECX are clobbered locally; callback may alter other volatile state. Do not promise flag preservation: XOR defines flags (AF undefined), unlike a simple MOV return constant.

For the proven anchor, this fits the linked-object capability query slot and intentionally suppresses the linked object's returned flags. Neither anchor nor generic wrappers require that linked target be CSubtitleChange or that the slot has one fixed implementation. Game implementation, save ownership and live link maintenance are outside this packet.

## Verification

`python -B -X utf8 analysis/server-linked-capability-zero/capture.py --verify` checks original DLL SHA, frozen source hashes and exact saved range boundaries, byte equality, contiguous seven-instruction disassembly, native anchor identity pins, and dependency document hashes. `native.json` retains per-entry original disassembly/bytes/source SHA rather than storing only a deduplicated template. All23 addresses remain distinct in proposed notes.

These are complete local static reviews, not new full class reconstructions, callback implementations, runtime parity, game tests or compiled source recovery. No catalog, game source, resources or deployment files are modified by this authoring step.
