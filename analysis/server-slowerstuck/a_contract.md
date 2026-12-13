# PASS291 A — CSlowerstuck factory, sound and classification

Static original-binary contract, eight complete primary bodies, 387 bytes / 127 decoded instructions. Original hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full canonical C and every native instruction were read; `native.json` retains exact ranges, bytes, decoded instructions and source hashes. This is reverse-analysis evidence, not original source recovery or a complete monster implementation. No target code was executed. Proposed new primary count is eight; author capture grants zero catalog credit.

## Identity and lookup

`CSlowerstuck` vptr `101b9dd8`, allocation `36c` bytes. `c_support.json` retains RTTI, inherited/own slot mapping and export identity; A independently pins its five own method slots. Offsets and addresses below are hexadecimal unless stated otherwise. W is the this pointer; V = DWORD[W+4], and V+20c is the edict pointer. Numeric unknown fields remain numeric. Relevant primary entries:

| Entry | Bytes / instructions | Role / binding | ABI |
|---|---:|---|---|
|100727c0|92 / 35|factory|cdecl(pev*), plain RET, full EAX pointer|
|10072820|82 / 25|AlertSound, slot230|thiscall(), plain RET|
|10072880|82 / 25|AttackSound, direct caller, no own vslot|thiscall(), plain RET|
|100728e0|5 / 2|CheckRangeAttack1, slot170|RET8; two ignored DWORD arguments|
|100728f0|5 / 2|CheckRangeAttack2, slot174|RET8; two ignored DWORD arguments|
|10072900|17 / 5|Classify, slot50|thiscall(), plain RET, full EAX|
|10072da0|99 / 32|PainSound, slot238|thiscall(), plain RET|
|100730b0|5 / 1|monster_slowerstuck export|tail JMP to factory|

## Factory 100727c0 and export 100730b0

The factory preserves EBP/ESI, copies the incoming cdecl argument to ESI and rewrites its argument stack slot. NULL input calls engine CreateEntity through `10222f9c`. Nonzero returned edict yields pev=edict+80. It then reads DWORD[pev+20c]; nonzero edict with nonzero DWORD[edict+7c] returns that existing private pointer unchanged in EAX. No constructor, Spawn, or reset is invoked on reuse.

Otherwise call AllocEntPrivateData through `10223044` with (edict,36c), including NULL edict if that is what the input contains; caller cleans eight stack bytes. The allocation result replaces the incoming argument stack slot. Nonzero result receives exactly two DWORD stores: `[allocation]=101b9dd8` and `[allocation+4]=pev`; the remaining allocation bytes are untouched by this body. There is no memset or constructor. Full EAX remains the allocation pointer.

Two original hazards are retained, not sanitized: failed CreateEntity with NULL input reaches the read at `100727e1` from address20c; failed allocation takes `10072814 XOR EAX,EAX`, then attempts `[4]=pev` at `10072816`. The existing-object path does not execute this low-address store; Ghidra's `iRam00000004`/void-return rendering must not replace the native flow. The export is exactly one five-byte JMP to100727c0; its decompiler-expanded body is not a second implementation. Its caller frame, full return value and hazards are identical.

## Sound shared ABI and callback ordering

All three methods directly call RNG through `102230b0`; there is **no** `10071dc0` zero helper or pre-gate in these bodies. Each RNG takes two signed 32-bit arguments. Four already staged sound parameters below the top two RNG arguments are not extra RNG arguments, despite misleading C prototypes. Final helper100fc9f0 takes seven cdecl arguments `(fresh edict,2,sample,1.0f,0.8f,0,pitch)`, and its caller removes1c bytes. Constants are exact float bit patterns3f800000 and3f4ccccd; they are passed, not arithmetically recomputed. Pitch additions use DWORD wrapping arithmetic. Return EAX is incidental, not a success/bool contract.

Sound selection tables and seven NUL strings are independently pinned in `a_support.json`: attack10212d0c, alert10212d14, pain10212d20. No index clamp or table bounds check exists. Range-conforming random outputs select the documented variants; arbitrary invalid table-index memory behavior is outside the fixture. The three bodies do not themselves write monster state, cooldowns or health. Following callbacks, they reload W+4 and then V+20c before final emission; fixtures explicitly replace pev during RNG to verify this freshness.

### AlertSound 10072820

Preserves ESI=W. RNG(0,9), cleanup8, pitch=result+95 decimal. Stage pitch/flags/attenuation/volume; RNG(0,2), cleanup8; load sample from10212d14+index*4. It then fetches fresh V.edict and emits channel2. Sample strings are `slower/slower_alert10.wav`, `slower/slower_alert20.wav`, `slower/slower_alert30.wav`. No suppression branch or timing state exists in this body.

### AttackSound 10072880

Preserves ESI=W. RNG(-5,5), cleanup8, pitch=result+100 decimal. Stage sound tail; RNG(0,1), cleanup8; sample from10212d0c. Strings `slower/slower_attack1.wav` and `slower/slower_attack2.wav`. Fresh edict and common emission parameters follow.

The caller inside HandleAnimEvent10072920 is independently pinned at10072b95/24 bytes: PUSH1/PUSH0, RNG call10072b99, ADD ESP24h (also removes preceding emitted-sound arguments), TEST EAX, zero skip at10072ba4, MOV ECX,ESI, CALL10072880 at10072ba8. B's full event contract covers IDs1/2/3 and the earlier fallback return. This proves that local direct call, not universal use in every attack. There is no own AttackSound vslot.

### PainSound 10072da0

Preserves ESI/EDI, EDI=W. First RNG(0,9); ESI caches pitch+95. Second RNG(0,5); cleanup10h removes both pairs of arguments. Signed CMP EAX,2 / JGE at10072dc1 suppresses sound for signed results>=2. Thus two random calls occur even when suppressed. Valid results0/1 continue; negative out-of-contract values also continue by the signed instruction semantics. No probability is asserted without an RNG distribution contract.

Continuing path stages the sound tail, RNG(0,1), cleanup8, sample from10212d20 (`slower/slower_pain1.wav` or `slower/slower_pain2.wav`), fresh V.edict, common emit, cleanup1c. There is no health-dependent gate or cooldown write.

## Range predicates and Classify

100728e0 and100728f0 are each exactly XOR EAX,EAX; RET8. ECX and both stack arguments are ignored. They return full DWORD zero, including high EAX bits, and perform no object access/callback/state change. Raw NaN/infinity argument encodings have no floating-point interpretation here. This local predicate evidence is not a claim that the whole class cannot cause ranged damage.

10072900 reads DWORD[W+350] exactly once into ECX, sets EAX=7, tests ECX and CMOVNE copies a nonzero override. All nonzero bit patterns, including signed-negative/high-bit values, pass through unchanged. No range validation, second field load, memory write or callback occurs. Default classification is recorded numerically as7; ABI uses full EAX, plain RET.

## Independent evidence and bounded fixtures

`a_support_capture.py` reads original PE sections independently and prints JSON only:15 raw pins, five source dependencies, two fixed historical REVIEW snapshots from `a_prior_reviews.txt`. Dependencies are100fc9f0 (sound helper),100b4aa0 (engine-table initializer), immutable native VM, SDK progdefs/eiface. Current mutable catalog is never consulted on replay. `c_support.json` supplies class/export identity, and B supplies full event semantics; these are in-packet evidence, not claimed prior accepted reviews.

`a_fixtures.py` independently checks original PE SHA, all eight native ranges/bytes, fresh full objdump output, canonical source SHA, support raw bytes and source hashes before interpretation. It subclasses the unchanged shared `analysis/server-customdecal-senders/native_vm.py` (SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6), adding explicit low-address store faults and external-call mocks only. Actual decoded instructions drive the control flow. Synthetic object/edict/allocation memory is explicit; allocation begins A5 and bytes after first8 are verified unchanged. Engine creation, allocation, RNG and sound calls are mocks; volatile integer/XMM registers are deliberately clobbered, nonvolatiles retained. No unrecognized call is silently accepted.

Result:96 cases,92 completed plus four explicit factory/export symbolic faults;2,121 decoded steps;127/127 primary instruction addresses covered. Cases exercise reuse/allocation/input combinations and exact callback order/arguments; both NULL hazards through factory and export; all seven sound selections; pitch DWORD overflow; signed pain-gate boundaries; callbacks replacing pev; ignored range arguments and classification defaults/overrides. Returns check stack cleanup, stack marker, nonvolatile registers and FPU balance. Sound/range/Classify cases verify unchanged object bytes unless the mock itself deliberately replaces pev.

Instruction-address coverage is not exhaustive path/state equivalence. There is no original DLL execution, actual allocator/RNG/audio behavior, arbitrary memory aliasing, invalid-index/lifetime modeling, engine threading, or in-game observation. No claim is made that CSlowerstuck, its inherited monster system, or original source reconstruction is finished.
