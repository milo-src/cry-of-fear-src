# PASS265 — TextWindow message bridge and ReadyTarget dependency

Static supporting audit only. No original DLL execution or game/resource changes. The primary server Use bodies are assigned to another auditor. Client support described here is not a new fully recovered UI subsystem and is not new corpus coverage.

## Binary provenance and bounded native evidence

Original directory: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/`.

- `hl.dll` SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
- `client.dll` SHA256: `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`.

All four ranges below were independently mapped using the original PE headers and section raw offsets, then matched byte-for-byte to contiguous objdump output. Ends are exclusive.

| Binary / role | Range | Bytes | SHA256 |
|---|---|---:|---|
| Server registration slice | 100e62ef..100e630d | 30 | e003182c20e4dde152d134205823ed989b4214bad81a30d4beda98486f4a39c5 |
| Client hook slice | 1006d173..1006d183 | 16 | 59e4ad02b325e64b9b98fcb24256e16de73b1c62af3ec1feb02c805b8ef768b7 |
| Client callback wrapper | 1006ebc0..1006ebe1 | 33 | 0331941cd642f69114d6417d00b9714d8cafa6b3fbd5d1d4c5ce45cb48690531 |
| Client ordinary decoder body | 100a9e80..100a9f8e | 270 | 17ca48fbb407602874d5d5da610a8cd9fb9ec7516232c1c474e926730d90b868 |

The two slices are not full registration/HUD initialization bodies. The decoder contains an SEH registration pointer at 10136389; its out-of-line exception cleanup and called UI methods are not included in this bridge audit.

## Exact message identity

Existing `analysis/network/usermessage-registry.json` is a saved-C navigation index, not sufficient alone for a native binding. It correctly points to registration `decompiled/server/partial-pass/functions/0x100e5fc0.c` and the TextWindow sender `0x10115a60.c`; both relevant C portions were read.

Native registration at 100e62ef pushes -1, 100e62f1 pushes **101dac98 = "TextWindow"**, then 100e62fb calls **[10223074] RegUserMsg**. At 100e6308 its returned EAX is stored into **10226540**. Interleaved pushes at 100e6301/100e6303 belong to the next registration; the EAX store still belongs to the preceding TextWindow call. The native literal was independently read from the PE. The message's numeric ID is the engine's runtime return, not the global slot address, and registered size -1 means variable length.

Client HUD initialization native 1006d173 pushes callback **1006ebc0**, 1006d178 pushes **1014e91c = "TextWindow"**, and 1006d17d calls **[101b2650] HookUserMsg**. The identical literal was independently read from client.dll. This agrees with `decompiled/client/captures/graphics-client-first/005-pseudocode.c` (function 1006cf00); duplicate inventory/menu captures are duplicate evidence, not three registrations.

## Engine APIs and sender boundary

Server engine table base is 10222f48. Existing native bindings in `analysis/server-ambient-routing/evidence.json` and the `enginefuncs_t` ordering in `external/hlsdk-portable/engine/eiface.h` identify:

| Slot VA | Decimal slot | Exact API |
|---|---:|---|
| 10223000 | 46 | MessageBegin |
| 10223004 | 47 | MessageEnd |
| 10223020 | 54 | WriteString |
| 1022305c | 69 | PEntityOfEntOffset |
| 10223068 | 72 | PEntityOfEntIndex |
| 10223074 | 75 | RegUserMsg |

Thus `10223068(1)` means **PEntityOfEntIndex(1)** and fallback `1022305c(0)` means **PEntityOfEntOffset(0)**. The latter must not be renamed index lookup. These return edicts; the sender then accesses private data, not a validated player conversion. A successful index lookup does not by itself prove a live player.

Use10115a60 sends `MessageBegin(1, runtime_TextWindow_ID, NULL, selected_private.pev.containingedict)`, followed by one `WriteString(current_string_pool + current_own_pev.message1d8)` and MessageEnd. This is the TextWindow payload, not a subtitle/console/PlaySFX message. Recipient and callback-mutation/failure details remain the primary Use audit's scope. Payload string is used by the client as an identifier compared against an existing panel's +c0 string; this bridge alone does not establish whether it names a file, localization key, or literal display text.

## Client dispatch and bounded decoder

Wrapper1006ebc0 is cdecl `(name,size,buffer)`, plain RET. It loads receiver **[101b2600]** into ECX. NULL receiver returns full EAX0; otherwise it pushes buffer, size, name and calls **100a9e80**, forwarding that result. The decoder is thiscall with those three stack arguments and RET0c; it consumes them. This wrapper differs from the HUD-global four-stack-argument adapters seen in other user messages.

The decoder initializes the existing reader via **10080850(buffer,size)** and performs exactly one **ReadString10080a60** call. Prior contracts (`analysis/network/playsfx-client-contract.md` and `analysis/graphics/studio-custom-protocol.md`) identify these shared readers. The native reader calls were also inspected: the string result is shared scratch at105440c8, capped at2047 stored characters, with NUL/FF/end handling from that existing reader contract. The decoder adds no final bad-read or consumed-length check.

Ordinary body behavior: cache current receiver+1408 in EBX and read string pointer in EDI. If an existing object exists, compare its inline +c0 string to the message string using case-sensitive NUL comparison. Equal strings reuse that object. Mismatch invokes receiver.virtual4c(old_object), then allocates164h bytes through100b44cb; absence goes directly to allocation. A nonNULL allocation is passed to constructor-like10099420(string); resulting pointer is stored to receiver+1408, then its virtual40(receiver) is called. Allocation returning NULL is not safely handled: NULL is stored and then dereferenced. Constructor and panel semantic class names are not proven by this bridge.

Both reuse and creation proceed through fresh receiver+1408 reads: object.virtual24(1), then1009bfc0(object), then100aaad0(receiver). Normal completion returns1. The underlying callback effects, exact render content, resource loading, ownership/destruction, exception cleanup, and lifetime are not closed by this report. In particular, do not claim a complete UI implementation or a safe parser from this one network route.

## Already-reviewed ReadyTarget dependency

`analysis/server-monster-attack-policy/contract.md`, section **100c2650 Monster_ReadyTargetRouteAndIdleSchedule**, is the full existing contract; its preceding historical support in `analysis/server-monster-attack-dispatch/contract.md` is explicitly superseded for detailed helper scope. Current callers must link that contract and must not recount the helper as a newly reviewed function.

Its proven ABI is ECX=monster, one target-private stack argument, RET4. It first writes raw m_pGoalEnt+0c. NULL target logs severity4 and returns without clearing the other old route/state/schedule fields. NonNULL sets goal2b8=10h, movement activity2d0=5 for cached movetype5, otherwise3; invokes RefreshRoute100bddb0; route failure logs but continues. Then SetState100c2a70(1), fresh virtual18c(2), and ChangeSchedule1000aa50(returned_schedule), without a NULL schedule guard. EAX is not a normalized success result. This dependency explains the shared downstream behavior only; the PASS265 Use auditor owns exact target selection and dispatch into it.
