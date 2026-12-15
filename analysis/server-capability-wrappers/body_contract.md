# Child capability wrappers: complete native body contract

Static audit of the original server DLL, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
The immutable PE reader and objdump capture helper at `analysis/server-stranger-player-effect/capture.py` verified bytes against this digest. All four canonical saved C bodies agree with the complete native ranges. No DLL was loaded or executed; no runtime or decoded-instruction fixture coverage is claimed here.

## Scope and pins

Addresses below are hexadecimal; ends are exclusive. INT3 alignment bytes and neighboring bodies are excluded.

| Entry | End | Bytes / instructions | Native SHA256 | Saved C SHA256 |
|---|---|---:|---|---|
|1001e610|1001e62c|28 / 11|357a9d5b826f37eb0551b8cc0e78d6ddbdc9222f3aa204af6978d9e99c5f33a5|8ffec4a716473428760933e2eab81697cca526304b605af27fb091440d305e73|
|1001e640|1001e64f|15 / 7|50de216315904afe007be250f8c2bffa6ec509c5eb7bf66621136a50c0e8e0d6|7ebee11bf9f172d69b269a933ac34b531ac1f919913bbc8ec86404f0eb21956a|
|1001e660|1001e672|18 / 7|f6bdb081c19d371369c94f5daf683e3877af01e9f782a29585a5f8c4f99d0c2e|a52394d428d8422c1de0d805532f7795b92e7d4e1ce2068aeca3dbadd2f3fcd3|
|1001e680|1001e69c|28 / 11|357a9d5b826f37eb0551b8cc0e78d6ddbdc9222f3aa204af6978d9e99c5f33a5|e9b7fd3b672c050319f5d1a2ad23ba34f932f454125e4783f5c68b7b0cede867|

Total: 4 bodies, 89 bytes, 36 instructions. Saved sources are `decompiled/server/partial-pass/functions/0x<entry>.c`; retained native evidence is `native.json` in this packet.

## Common ABI, reads and callback semantics

All four are x86 thiscall-shaped entries: ECX supplies the receiver, no explicit stack arguments are consumed, and every normal exit uses plain RET. They have no local stack frame and do not write EBX, ESI, EDI or EBP themselves. The only internal stack write is the indirect CALL return address. Their own instructions write no object or global memory.

The first instruction is `mov ecx,DWORD PTR [ecx+0x14]`: one read of the receiver's child pointer. NULL child takes the constant-return path. Otherwise load the child's vtable at `[ecx]` and call `[vtable+0x40]` with ECX still equal to that child. No receiver pointer, explicit argument, or child reference is saved for use after this call. The pointer is not reloaded after the callback. A malformed receiver, child or vtable is not checked and may fault; NULL receiver is not a supported safe case.

The call is real and may have observable side effects, faults, nonreturning behavior, or mutate the original receiver/child/global state. A constant final result does not justify deleting it. No purity or lifetime guarantee follows from these wrappers. The result contracts below assume the callback returns normally under its ABI. Other caller-saved registers and flags are not public return values.

## 1001e610 and 1001e680: retain child bit 1, force bit 3

The bodies are byte-identical despite distinct addresses and saved C records. For non-NULL child, 1001e619 / 1001e689 calls virtual offset 0x40, then `and eax,2; or eax,8`. The full 32-bit EAX result is therefore `(childResult & 0x2) | 0x8`: exactly 8 or 10, all other child bits discarded. A zero child return produces 8, not 10. Values such as 0xffffffff produce 10; this is a bit mask, not a truth-value conversion.

For NULL child the branch reaches 1001e623 / 1001e693, loads EAX=2, ORs 8 and returns 10. This differs from treating NULL as a child returning zero. Normal exits are 1001e622 and 1001e62b, or 1001e692 and 1001e69b. There is exactly one callback for non-NULL child, zero for NULL. Do not merge the two address records merely because machine bytes match.

## 1001e640: invoke child, return zero

The non-NULL path calls child virtual 0x40 at 1001e649; the NULL path branches directly to 1001e64c. Both execute `xor eax,eax; ret` at 1001e64c..1001e64e. Full EAX is zero independently of the child result, but the optional child call is retained. It is not a pure zero-return stub.

## 1001e660: invoke child, return bit 4

The non-NULL path calls child virtual 0x40 at 1001e669; the NULL path branches directly to 1001e66c. Both execute `mov eax,0x10; ret` at 1001e66c..1001e671. Full EAX is 16 independently of the child result; again the optional callback is observable and cannot be removed.

## Reconstruction boundary

Behavioral proposed names use Child14 and numeric bit meanings. The four bodies alone do not prove their concrete owning classes, the original name/type of field +0x14, the original virtual method declaration, or symbolic names for bits 0x2/0x8/0x10. Capability terminology is a navigational hypothesis pending separately pinned vtable/caller evidence. Neither child dispatch targets nor their side effects are exhaustively reconstructed here. This packet establishes complete wrapper behavior on valid objects, not a restored game subsystem, compatible C++ layout, or runtime equivalence.
