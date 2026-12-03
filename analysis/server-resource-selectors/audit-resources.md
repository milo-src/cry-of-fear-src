# PASS262 — resource string_t adapters and default-path selectors

Static independent audit of four complete original server DLL bodies and their two already-reviewed callees. Binary `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full original ranges decoded with objdump and every instruction/continuation byte checked for contiguity and equality with the PE. No DLL execution, resources, game files, frozen packets or catalog changes. Only this report was written.

Read canonical saved C `decompiled/server/partial-pass/functions/0xADDRESS.c`, corresponding records in `decompiled/FUNCTION_CATALOG.txt`, and linked helper/caller context in `analysis/server-boat-lifecycle/contract.md`, `analysis/server-wheelchair-browning/contract.md`, `analysis/server-world-bootstrap/contract.md`. Engine slot types cross-checked against `external/hlsdk-portable/engine/eiface.h`: PrecacheModel/PrecacheSound return int, LoadFileForMe accepts `(filename,int *length)`, FreeFile accepts buffer, AlertMessage is variadic.

## Correct function boundaries: no missing fallthrough

The Ghidra headers describe the transfers at10116955 and101169f5 as terminal calls, but actual bytes at BOTH sites are **E9 36 00 00 00**, unconditional relative JMP. They are tail adapters, not CALLs with lost fallthrough. The next bytes are INT3 alignment padding. There is no missing RET body to append. The two selectors have both real RETs in their existing saved ranges. Thus all four published C ranges are complete in extent; their prototypes, argument recovery and return values are incomplete.

| Entry | End exclusive | Bytes | SHA256 of original range | Analytical name |
|---|---|---:|---|---|
|10116940|1011695a|26|00dd8b5b88376c348b0de4df27b29e56d37d8bd8be92c5ab73f999c26fb9c4ee|PrecacheModel_StringId|
|10116960|10116982|34|3f25e0ece77cc75decfa1f8d8807dab58f4caac6e6bcb961f11056e004919388|PrecacheModel_StringIdOrDefault|
|101169e0|101169fa|26|00dd8b5b88376c348b0de4df27b29e56d37d8bd8be92c5ab73f999c26fb9c4ee|PrecacheSound_StringId|
|10116a00|10116a22|34|3f25e0ece77cc75decfa1f8d8807dab58f4caac6e6bcb961f11056e004919388|PrecacheSound_StringIdOrDefault|

Four primary bodies total120 bytes. Matching hashes for the pairs are genuine: same machine bytes, but location-relative branch targets differ. Hash alone does not mean model and sound behavior are interchangeable.

Previously reviewed support bodies independently reread here, not new primary work:

| Entry | End exclusive | Bytes | SHA256 |
|---|---|---:|---|
|10116990|101169de|78|dac99848eed6f3da0a6bf1605522a7af930062363f4d55fa24f6713a4cfe71c8|
|10116a30|10116a3a|10|fda9d3dbe8209fbbc22a939c0a61938111ec884ff677e06672dd5d1ffaab4009|

Addresses/offsets below are hex. G=DWORD[10223188], S=DWORD[G+98]. S is current engine string-pool base. Input string_t is an unvalidated 32-bit offset, not a pointer or a separately looked-up engine string index.

## 10116940 — PrecacheModel_StringId

One stack argument, caller cleanup: `int __cdecl analytical_name(uint32_t stringId)`. ECX is not consumed as this. PUSH EBP/MOV EBP,ESP establishes frame; original first argument lies at[EBP+8]. Load G, load S, ADD EAX,[EBP+8], **overwrite that original argument slot with computed pointer**, POP EBP, tail JMP10116990. No CALL return address added by this adapter and no local RET. Original caller return address and stack depth reach helper unchanged. The helper's RET returns to the adapter's caller, whose ordinary cdecl cleanup still removes one DWORD. The helper's full EAX return survives unchanged.

The addition is 32-bit modular `(S + stringId) & 0xffffffff`. No signed range check, offset bounds, pool size, allocation, copy, length check, pointer validity or zero-id special case. Direct input0 therefore becomes S, not automatically NULL or a skipped call. If S points to its conventional empty entry, the downstream model helper rejects the empty string, but emptiness is an external pool property, not asserted by this adapter. A nonzero offset may address an empty entry, begin with '*', or wrap the computed pointer to0; downstream behavior follows that computed pointer. Negative-looking bit patterns are added just like any other DWORD.

The rewrite is to the caller's stack argument value, not to an external source variable holding the ID. A binary compatibility interpreter should preserve it if caller memory is observable after return; a source reconstruction using a temporary pointer is functionally sufficient only for callers that do not inspect their argument slots. G and S have no null guards. S is read once before helper transfer and is not reloaded inside the wrapper after callbacks.

## 10116960 — PrecacheModel_StringIdOrDefault

Two stack arguments, caller cleanup/plain RET on both branches: `int __cdecl analytical_name(uint32_t customId,const char *defaultPath)`.

- MOV EAX,[EBP+8]; TEST EAX,EAX. Exactly zero chooses default. Push second argument[EBP+c] unchanged and CALL10116990 at1011696d. ADD ESP4, POP EBP, RET at10116976. This branch does not load G or S and never interprets defaultPath as string_t.
- Any nonzero ID, including values with sign bit set, selects custom. PUSH EAX, CALL10116940 at10116978; it converts this pushed copy to S+ID and tails to model helper. ADD ESP4, POP EBP, RET at10116981. The default argument is not read on this branch. Original selector argument slots are not overwritten by its custom callee, because conversion applies to the newly pushed argument copy.

No result test or second attempt. Custom failure/empty path/'*'/computed NULL returns the chosen helper result (normally0 on validation failure); it does NOT retry default. Default NULL/empty also goes to helper; it is not blocked by selector. Both paths forward full EAX without Boolean normalization, truncation or forcing success. No global pool access occurs in zero-ID/default branch, so it remains independent of pool availability until the selected helper/engine itself needs unrelated global callbacks.

## 101169e0 — PrecacheSound_StringId

Identical 26-byte conversion sequence and caller-stack rewrite to10116940, but tail target is10116a30. One cdecl stack argument, ECX unused, current S+ID with unsigned modular32 arithmetic, no zero/negative/bounds/null guards. Full engine PrecacheSound result propagates unchanged. No own RET: JMP10116a30, whose final indirect JMP goes to engine slot10222f4c.

This path has no local filesystem probe or name validation. A zero ID still converts to S; a wrapped NULL or empty result is forwarded to engine. Whether the engine accepts, warns, errors or returns0 is outside these wrappers. Calling this adapter 'safe precache sound' would imply protections absent from its native code.

## 10116a00 — PrecacheSound_StringIdOrDefault

Exact selector shape and two-argument cdecl ABI as10116960. Zero ID pushes raw defaultPath and CALL10116a30 at10116a0d; cleanup4, RET10116a16. Nonzero ID pushes custom ID and CALL101169e0 at10116a18; cleanup4, RET10116a21. Default selection uses only input ID zero, not string contents, loading success or returned sound index. No retry/default fallback on custom failure; no default path dereference on custom branch. Full EAX comes from the chosen helper/engine. No G/S read in default branch, no local invalid-name handling in either branch.

## Linked helper behavior and return semantics

Model helper10116990 is cdecl(path), plain RET; ESI preserves the selected path across engine calls. NULL or first byte0 calls engine AlertMessage slot1022303c with exactly `(1,"Warning: modelname not specified\n")`, then returns EAX0. Literal is at101e573c, confirmed original PE bytes including newline/NUL. First byte'*' returns0 without AlertMessage, LoadFileForMe or PrecacheModel. Otherwise LoadFileForMe slot102230c4 gets `(path,NULL)`; null buffer returns0 without warning or fallback. Nonnull buffer is passed to FreeFile slot102230c8, followed by PrecacheModel slot10222f48 with the original saved path, and its complete EAX is returned. FreeFile and PrecacheModel each have ONE argument, despite delayed combined ADD ESP8 after both calls. No resource index clamp exists. A nonzero LoadFile buffer does not itself guarantee a positive PrecacheModel result.

Pointer identity is preserved across these callbacks; the helper does not recalculate S+ID, recopy/revalidate string contents after loading/freeing, or retry if callbacks change globals. A callback could alter memory behind that pointer; this audit establishes the pointer/order, not external memory ownership. Null engine function pointers/global pointer are not guarded.

Sound helper10116a30 bytes `55 8b ec 5d ff 25 4c 2f 22 10`: PUSH EBP;MOV EBP,ESP;POP EBP;JMP DWORD[10222f4c]. A direct engine callback forward, not switch/jumptable and not void(void). It preserves the caller's original one-argument stack layout and engine int return. No sound load/free validation, warning, allocation, string lookup, playback, attenuation or channel selection happens here.

## Reconstruction sketch and limits

The following expresses argument/result semantics, not original symbols, debug types or binary-identical stack rewrites:

```c
// add32 models the original x86 integer ADD, including wrap; no C pointer-arithmetic UB claim.
int PrecacheModel_StringId(uint32_t id) {
    uint32_t path = add32(read32(read32(0x10223188) + 0x98), id);
    return PrecacheModel_IfExternalFileExists(pointer32(path));
}
int PrecacheModel_StringIdOrDefault(uint32_t id, const char *fallback) {
    return id != 0 ? PrecacheModel_StringId(id)
                   : PrecacheModel_IfExternalFileExists(fallback);
}
int PrecacheSound_StringId(uint32_t id) {
    uint32_t path = add32(read32(read32(0x10223188) + 0x98), id);
    return EnginePrecacheSound(pointer32(path));
}
int PrecacheSound_StringIdOrDefault(uint32_t id, const char *fallback) {
    return id != 0 ? PrecacheSound_StringId(id) : EnginePrecacheSound(fallback);
}
```

Saved Ghidra C for single-argument adapters wrongly shows no arguments/void return and hides conversion. Selector C retains two inputs and branch structure, but loses typed distinction string_t/raw pointer and the propagated integer return. Tail-transfer metadata is not evidence that these functions are noreturn or that bytes after the published range must be appended. On original x86 calling convention, int and pointer/string_t width are32; portable restoration should define handle arithmetic/engine ABI deliberately rather than rely on host pointer size.

These four wrappers establish resource-name selection and forwarding only. No claim of actual resource presence, engine precache success, rendered model fidelity, played sound, or complete source restoration follows. Engine callback implementations, engine intern table layout and invalid-pointer behavior remain external. Original author names/prototypes cannot be recovered exactly from this byte sequence alone.
