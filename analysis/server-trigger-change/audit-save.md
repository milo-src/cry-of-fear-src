# PASS264 — CTriggerChangeTarget / CTriggerChangeValue persistence

Static audit of the four complete saved C bodies and original native instruction ranges. No game code, resources, DLL execution, or historical packet changes. The two classes use separate named blocks and separate single-record descriptors, even though their own fields have the same object offset.

## Source and complete bounds

Original binary: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

Each canonical C file is `decompiled/server/partial-pass/functions/0xADDRESS.c`. All bounds below are end-exclusive. Objdump instruction bytes were independently matched to original PE section raw offsets, with contiguous coverage of all 288 bytes.

| Class / entry | Start | End | Bytes | Body SHA256 |
|---|---|---|---:|---|
| Target Restore | 1010f770 | 1010f7a1 | 49 | 0fbaf02eece249923b4518872c0e9fa03f77934d213c719cdf6d3b8bb21d5fbf |
| Value Restore | 1010f7b0 | 1010f7e1 | 49 | d46ca324da0241f13bd8d8cad9e8f83225fc832f22fdcb5fe0532bc076592069 |
| Target Save | 1010ff70 | 1010ffcf | 95 | bd3e8925ac88093f5d271e5e4697c4e91034b13f73474f484aeb664d7e8b6a33 |
| Value Save | 1010ffd0 | 1011002f | 95 | 2ca3a97991bb1b2f8c6f1c889597130d7af00dc1a2ac3e88211326389fff917c |

Raw pointer hits place Target Save/Restore at `101e3ca0/101e3ca4` and Value Save/Restore at `101e3e08/101e3e0c`. These correspond to slots +38/+3c of candidate vptrs `101e3c68/101e3dd0`; class RTTI and the complete vtable boundary are outside this persistence audit.

## Exact descriptors

The descriptor layout is `u32 type, u32 name_pointer, u32 object_offset, u16 count, u16 flags`.

| Class | Table | Raw 16 bytes | Type | Field literal | Offset | Count / flags |
|---|---|---|---|---|---|---|
| Target | 1021a3a0 | 01000000a4fe1d10ec00000001000000 | 1 STRING | 101dfea4: m_iszNewTarget | ec | 1 / 0 |
| Value | 1021a3b0 | 01000000b4fe1d10ec00000001000000 | 1 STRING | 101dfeb4: m_iszNewValue | ec | 1 / 0 |

Target block name is `101e3d84: CTriggerChangeTarget`; Value block name is `101e3eec: CTriggerChangeValue`. Value's own field is a `string_t` handle, **not an integer or float scalar**. Under the already-reviewed type-1 serializer, Save writes the string content and Restore allocates/reconstructs a handle; empty content maps to zero. The wrapper does not convert the string to a gameplay value.

## Restore ABI and ordering

Both entries take the object in ECX and one reader-context argument on the stack, then return with `RET 4`.

1. Retain the original object in ESI. Pass the original reader context to `CBaseDelay::Restore` at `10102850`.
2. If the parent's full EAX is zero, return zero immediately. Any nonzero value, including high-bit values, continues.
3. Reread the reader context from `[EBP+8]` **after** the parent returns. Set ECX to that reread context.
4. Call `ReadFields` at `10117010`, with stack arguments in callee order `(block_name, original_object, own_table, 1)`; the helper consumes 16 argument bytes.
5. Forward the complete helper EAX. No boolean normalization, extra field assignment, Spawn/Use call, target dispatch, or rollback appears in either body.

Return instruction addresses: Target `1010f784/1010f79e`; Value `1010f7c4/1010f7de`. ESI and EBP are restored. An adversarial parent that rewrites the caller's context slot changes the context used by the derived read; this is a demonstrated wrapper property, not evidence that the actual parent normally rewrites it.

## Save ABI, fresh reads, and ordering

Both entries take the object in ECX and one writer-context stack argument, then return with `RET 4`.

1. Retain original object in ESI and **cache original writer in EDI before the parent call**. Pass that writer to `CBaseDelay::Save` at `10102ac0`.
2. Parent EAX zero returns zero immediately. Every nonzero parent EAX continues.
3. After the parent, read fresh `V = [object+4]` and `G = [10223188]`. Read `V.targetname` at +1d0 and string-pool base `S = [G+98]`.
4. If the targetname handle is nonzero, owner label is `S + targetname`; otherwise use `S + V.classname` at +0. The predicate tests the handle, not the contents of the resulting string. Adds are native 32-bit arithmetic; no validation or negative-handle rejection occurs locally.
5. Set ECX to the original cached EDI writer. Call `WriteFields` at `1011adc0`, passing `(owner_label, block_name, original_object, own_table, 1)`; the helper consumes 20 argument bytes.
6. Forward the full helper EAX, restore callee-saved registers, and `RET 4`.

Return instruction addresses: Target `1010ff87/1010ffbc/1010ffcc`; Value `1010ffe7/1011001c/1011002c`. There is no callback between the post-parent V/G/S/name reads and WriteFields; the freshness claim is relative to the parent. Unlike Restore, parent mutation of `[EBP+8]` does not replace the derived Save writer. ESI, EDI, and EBP are preserved.

## Parent and serializer coverage boundaries

Existing `analysis/server-toggle-persistence/contract.md` identifies `10102850/10102ac0` as CBaseDelay Restore/Save. Its table `10219a68` has delay at dc (type 0), kill target at e0 (type 1), and activator at e4 (type 4, native handle width 8). Existing `analysis/server-parent-tree/contract.md` documents the preceding CBaseEntity layer. The wrappers add their own ec string field after that chain; they do not prove complete class restoration beyond those explicit tables.

Existing `analysis/server-serializer/contract.md` identifies `10117010` as ReadFields and `1011adc0` as WriteFields. These helpers, their I/O, and the complete parent bodies are not newly executed by these fixtures. Zero parent/derived return does not imply rollback: earlier parent work may already have changed state or output. A nonzero writer result is not a guarantee of valid output capacity. Own descriptor flags are zero, with no own global-overlay exemption.

## Original-instruction fixtures

`analysis/server-trigger-change/fixtures_save.py` independently maps the pinned original PE and byte-checks all four bodies and the exact adjacent 32 descriptor bytes before interpreting the captured instruction subset. It imports the existing `analysis/server-customdecal-senders/native_vm.py` under a unique module name; no shared VM module state is reused and no native DLL is executed.

Result: **512 cases passed / 10,240 native-subset steps**. Matrix: four entries; parent EAX 0/1/80000000/ffffffff; derived EAX 0/1/80000001/ffffffff; targetname handles 0/1/80000000/ffffffff; ordinary versus parent-mutation mode.

Explicit parent and serializer mocks record exact this pointers, context, argument order, block names, tables, and count. Parent mutation changes the caller's context slot, pev, global pointer, pool base, and names. Checks establish parent-zero short circuit, arbitrary nonzero continuation, full EAX propagation, Save cached-context versus Restore fresh-context behavior, fresh label sources, modulo-32 label arithmetic, callee-saved registers, stack restoration, and actual encoded RET4 boundary/effect. Return sentinel and next caller word are checked. The unchanged ec sentinel is only a check under a no-op serializer mock; actual ReadFields can write ec.

Limits: mocked parent/serializer internals, no save-file parsing/round trip, no runtime game verification, and no claim that stack-slot rewriting normally occurs in the original game. These are bounded wrapper instruction fixtures, not a reconstruction of the entire save system.
