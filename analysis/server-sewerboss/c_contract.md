# PASS289 C — CSewerboss Save/Restore and electrocution timer

Static full-body audit of Restore1006c710 (49 bytes/20 instructions) and Save1006c750 (95 bytes/40 instructions): **144 bytes/60 instructions**. Canonical C, original PE bytes, complete native disassembly and ABI agree after correcting Ghidra's void return types. Original DLL was read only. No game implementation or new central REVIEW credit is assigned by these files.

`c_support.json` pins both primary bodies plus eight support bodies, their canonical source hashes, PE file offsets, seven raw records and five historical support dependencies. The two neighboring timer bodies are support here and belong to author B's primary scope. Existing serializer functions are prior-reviewed dependencies, not additional recovered functions. `c_capture.py` emits JSON to stdout without writing files; replay matches the frozen support JSON. The shared `native.json` independently captures the eighteen-function parent scope.

## Native ABI and chaining

Both methods receive ECX=private object and one stack DWORD=context pointer, preserve nonvolatile registers and return with RET4. Their complete EAX result is preserved; neither normalizes it to bool. No wrapper checks context/this pointers or implements rollback.

**Restore1006c710:** stores this in ESI; calls CBaseMonsterRestore100c19a0(this,original context), callee RET4. Exact EAX0 returns immediately, without reading the derived block. Any nonzero value reaches the second call. It reloads context from the caller argument slot *after* base return into ECX, and invokes ReadFields10117010(context,"CSewerboss",this,10212c28,1), callee RET16. It returns that call's full EAX, not the earlier base result. The wrapper does not clear or independently relocate fields and does not retry failed derived restoration.

The actual parent Restore is not transactional: after successful parent-of-parent restoration it reads CBaseMonster's49-field block, saves that result, calls100c1a70, clears230/22c/214 and conditionally180, then returns the saved read result. Thus a zero result can follow changes to inherited state; the derived wrapper's early return must not be interpreted as restoring the original object. Base internals are a mock boundary in wrapper fixtures, but the complete native parent body is pinned and its order was inspected.

**Save1006c750:** caches context in EDI before calling CBaseMonsterSave100c1ec0(this,context), callee RET4. Exact0 returns; any nonzero proceeds. It re-reads this.pev and global pointer10223188 after base return, then reads string base G+98 and targetname string_t at V+1d0. Nonzero targetname selects ownerLabel=stringBase+targetname; zero selects stringBase+classname at V+0. ADD is32-bit and is not a string copy or bounds-checked lookup. OwnerLabel is a diagnostic argument, distinct from fixed block name "CSewerboss" at101b8e6c.

WriteFields1011adc0 receives ECX=the original cached context, five stack DWORDs `(ownerLabel,blockName,this,10212c28,1)`, RET20. Save returns its full EAX, including arbitrary mock values used to expose ABI. Unlike Restore, changing the caller context slot during the base callback does not change Save's chosen context. Fresh pev/global reads nevertheless observe base callback changes. The wrapper itself does not mutate object368/36c/370; parent/writer may have effects.

## One own descriptor and serialization meaning

Descriptor10212c28 is exactly `0f000000 b88b1b10 6c030000 01000000`:

| Component | Native value |
|---|---|
| type DWORD |15, time-relative field |
| name pointer |101b8bb8, `m_flElectrocuteTime` |
| private-object offset |36c |
| element count signed WORD |1 |
| flags WORD |0 |

It is a float timer, not the int cast suggested by some producer pseudocode. Only this one derived field belongs to the CSewerboss block; no claim is made that surrounding368 is serialized here. Parent Save/Restore use table10216e08,count49 separately. Root identity verifies that parent table does not include36c. No duplicate derived timer is inferred from the wrapper.

The existing [serializer contract](../server-serializer/contract.md) supplies framing and type semantics. Independently pinned type15 switch slots are writer1011b0e8→1011aede and reader10116ffc→10116d5e; genericSize[15] at1021b17c is4. Writer selects full helper1011b3c0, which writes the field header and for each element computes `f32(value - saveData.time550)` with SUBSS if writer.data is nonNULL; NULL data skips subtraction. Original object memory is not changed. Its native count is integer, despite Ghidra's float signature. The helper is actually executed through decoded instructions in support fixtures, with buffer calls mocked.

Reader decoder first snapshots restoreData.time550 (or float0 for NULL data); type15 executes ADDSS at10116d62 and writes `f32(payload + restoreBaseTime)` to object36c. This addition and its dispatch are checked statically, not executed by the fixtures. When a present timer102.5 was saved with base100 and restored with base400, ordinary exact arithmetic yields402.5. In general retain both float32 roundings; do not replace them with a mathematically reassociated expression or claim bitwise preservation for extreme floats.

The common writer first omits fields whose raw bytes are all zero. Positive-zero timer can therefore be absent entirely; negative-zero is nonzero raw bytes and follows the ordinary time conversion. Matching ReadFields clears this four-byte field before reading records because descriptor flags=0, including overlay mode. An absent field remains zero rather than becoming the new base time. A block-name mismatch returns0 after rewinding4 and does not perform that block's clear. Unknown fields, malformed buffers and lower-level IO errors have the limitations recorded in the existing serializer contract.

WriteFields always sets EAX1 on its ordinary return; buffer overflow and other internal warnings do not reliably produce0. Therefore the wrapper's return1 is not proof of an intact save. ReadFields returns0 on block token mismatch, otherwise1 after its loop; that is also not a comprehensive integrity guarantee. These facts distinguish concrete implementation behavior from arbitrary boundary returns used in ABI fixtures.

## Timer producer and consumer links

The complete neighboring native bodies1006c940 and1006c560 are pinned as support; detailed behavior belongs to author B. At1006c940 exact full damageBits==100h, after the optional pain callback, fresh G.time is widened to double, double2.5 at101b8e90 is added, then narrowed and stored to M36c at1006c98f. This is `f32(f64(now)+2.5)`, not integer truncation. Skin V+110 becomes1, followed by virtual/direct state work and inherited damage handling.

At1006c560 only ordered `now > M36c` clears a nonzero skin. Equality and unordered comparisons do not expire the timer. Skin1 forces yaw0, skin0 forces yaw120; other skins are not rewritten by those two exact gates. Base Think runs afterward. Save does not convert the timer in place, and Restore does not directly set skin/yaw in its own wrapper. The parent ENTVARS block and subsequent Think affect their relationship; no extra synchronization is invented here.

## Fixtures, replay and boundaries

`python -B -X utf8 analysis/server-sewerboss/c_fixtures.py` re-captures PE/source/dependency evidence in memory and requires exact equality with frozen c_support.json before any modeled execution. It imports the immutable shared native VM SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`, subclassing only external call handling. No shared VM changes.

Result: **256 wrapper cases /5,120 decoded steps /60 of60 primary instructions**. Base results0/1/high-bit/FFFFFFFF, derived full DWORD returns, targetname zero/nonzero/high-bit/wrap, both classname and targetname branches and callbacks that mutate context/pev/globals are covered. Parent calls, reader and writer are explicit mocks; volatile registers are clobbered, RET4/16/20 effects and preserved register/stack sentinels are checked. Synthetic callback mutation is a boundary probe, not a claim about actual base behavior.

Separate prior-reviewed time-writer support: **144 cases /4,032 steps /34 of34 instructions**, testing signed count−1/0/1/2, NULL/present data, zero/negative-zero/finite/nonfinite values and different base times. Header/data callbacks record exact arguments and payload DWORDs; the independent float32 subtraction oracle checks output and source memory remains unchanged. This support coverage earns no new function credit. Decoder addition and field omission/clear behavior are static cross-links, not misreported as executed tests or a complete save round trip.

Limitations: no actual DLL execution, file IO, token dictionary/framing test, live engine, inherited state-machine simulation, allocator/lifetime validation or arbitrary MXCSR/x87 mode equivalence. The native wrappers are fully read; recovery of original source files and complete gameplay fidelity are separate work. Captures/fixtures write only stdout during replay. No central/historical/game file or original resource was changed.
