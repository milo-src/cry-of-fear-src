# PASS293 A — CStranger factory, sound, classification and conditions

Original-only static audit of six complete canonical C/native bodies,361 bytes/114 instructions. Binary SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Every native instruction and full canonical C body was read, including the original hazards; no inference from a previous monster substitutes for these bytes. `native.json` retains exact ranges, native bytes/hashes, instructions and source hashes. No original DLL was loaded or executed. Six proposed notes, zero author-granted catalog credit; not a claim that original source text or full gameplay has been restored.

## Identity and conventions

CStranger vptr101bac60; allocation36ch bytes. `c_support.json` retains independent RTTI/vtable/export provenance. A independently pins slots50/1dc/22c/230. W=this; V=DWORD[W+4], G=DWORD[10223188]. Offsets and addresses are hexadecimal; explicitly named activity IDs are decimal. Unknown members retain numeric offsets. Literal sound constants are exactly float32 bits3f800000/3f4ccccd. Engine callback cells are tied to the original GiveFnptrsToDll initializer and pinned SDK table layout.

| Entry | Bytes/instructions | Binding | Return ABI |
|---|---:|---|---|
|10075f30|92/35|factory|cdecl(pev*), RET, EAX pointer|
|10075f90|67/20|AlertSound, slot230|thiscall(), RET|
|10075fe0|17/5|Classify, slot50|thiscall(), RET, EAX DWORD|
|10076000|82/25|DeathSound, slot22c|thiscall(), RET|
|100760d0|98/28|IgnoreConditions, slot1dc|thiscall(), RET, EAX DWORD mask|
|100766e0|5/1|monster_stranger export|tail JMP factory|

## 10075f30 — CStranger_Factory_ReuseOrAllocate36C

Возвращает существующий объект CStranger либо выделяет приватные36ch байт.

cdecl(pev*),92B/35 instructions; preserves EBP/ESI, plain RET, full EAX pointer result. NULL input calls engine CreateEntity10222f9c; nonNULL returned edict yields pev=edict+80. It reads pev+20c; nonNULL edict.private+7c returns unchanged with no reset/constructor/Spawn.

Otherwise AllocEntPrivateData10223044(edict,36c), including NULL edict if supplied by input, caller cleanup8. NonNULL allocation receives exactly two DWORD stores: vptr101bac60 and pev+4; remaining bytes untouched by this body. Incoming argument stack slot is overwritten first with pev and later allocation on that path.

Original hazards remain: NULL input with failed creation reads address20c at10075f51; failed allocation takes XOR EAX,EAX then writes[4]=pev at10075f86. Existing-private path does not execute this low-address write. Ghidra void/iRam00000004 rendering is not a valid replacement for the native ABI/control flow. Fixtures cover both symbolic faults and A5 allocation preservation after first8 bytes; real allocator behavior stays external.

## 10075f90 — CStranger_AlertSound_FixedPitchVoiceLoopSample

Передаёт st_voiceloop.wav в звук с фиксированным pitch100 и channel1.

Actual slot230 is AlertSound, not IdleSound. Complete67B/20 instructions, thiscall()/RET, preserves ESI=W. Stage pitch100,flags0,attenuation0.8f,volume1.0f; then one RNG102230b0(0,0), cleanup8. Indexes table10212df0 containing stranger/st_voiceloop.wav. Do not remove the degenerate RNG call; it is an actual callback.

After RNG reload W+4 then V+20c; EmitSound100fc9f0(fresh edict,1,sample,1,.8,0,100), cleanup1c. Four pre-staged sound arguments are not extra RNG arguments despite misleading pseudocode. No randomized pitch, pre-gate, timer/state write or index clamp. Incidental EAX is not a success contract. Sample filename does not prove a repeat scheduler or runtime looping; this body emits once per invocation. Fixtures check exact arguments/order and pev replaced by RNG.

## 10075fe0 — CStranger_Classify_OverrideOr7

Возвращает ненулевой override класса, иначе числовой default7.

Slot50,17B/5 instructions, thiscall()/plainRET. Exactly one DWORD[W+350] read into ECX, EAX=7, TEST ECX, CMOVNE EAX,ECX. Every nonzero bit pattern including negative/high-bit values passes through without validation.

No callbacks, writes or second field load. Full EAX result, not AL. Fixtures exercise0/1/7/ffffffff/80000000 and unchanged object bytes. Default is numeric7; no unsupported enum name is introduced.

## 10076000 — CStranger_DeathSound_SingleSampleRandomPitch

Передаёт st_death.wav с pitch=RNG(-5,5)+100.

Actual slot22c DeathSound;82B/25 instructions, thiscall()/RET, preserves ESI=W. RNG(-5,5), cleanup8, DWORD wrapping add100 decimal. Stage sound tail; second RNG(0,0), cleanup8; table10212df4 contains stranger/st_death.wav. The second RNG must remain despite one sample.

After callbacks fresh W+4/V+20c, EmitSound100fc9f0(edict,2,sample,1,.8,0,pitch), cleanup1c. Literal float bits3f800000 and3f4ccccd; no conversion from approximate text during original execution. No health/timer/cooldown write or local index guard. Fixtures check both pitch endpoints, zero, signed/high-bit wrap and fresh pev. This method alone does not establish when the full death lifecycle invokes it or actual sound playback.

## 100760d0 — CStranger_IgnoreConditions_MeleeCooldown368

Расширяет inherited condition mask и обновляет float deadline+368.

Slot1dc,98B/28 instructions, thiscall()/RET, full DWORD EAX. First100bf880 BaseIgnoreConditions, preserve result in EDX; then read fresh activityW214, timerW368 and G.time. Decimal activity30: COMISS(timer,now)/JB skips less and unordered. Only ordered timer>=now returns baseMask OR300h; there is no timer write in that branch.

Decimal activities26/27: COMISS(now,timer)/JBE skips <= and unordered; only ordered now>timer stores float32(now+2.0f) atW368. Equality does not extend, NaN excludes writes, signed zeros compare equal. Other activities do not change mask/timer. After BaseIgnoreConditions there are no further callbacks. Do not copy previous class offset36c into this body.

Fixtures526 cases cover timer/time ordering, NaN/±Inf/±0, high-bit masks and a base callback changing activity/deadline/global pointer. +368 remains a numeric float consumer, not an asserted own save-descriptor name. Inherited cinematic/schedule mask behavior is a bounded external dependency.

## 100766e0 — monster_stranger_FactoryTailThunk

Экспорт monster_stranger передаёт управление фабрике CStranger.

Complete5B/1 instruction: JMP10075f30. Original cdecl frame and full factory pointer result preserved. Export identity is confirmed in c_support.json; expanded decompiler pseudocode is not another implementation.

Fixture interprets the thunk together with its factory across reuse/allocation and original NULL create read20c / allocation write4. No separate constructor or Spawn is introduced. This is a local export contract, not restoration of the entire class.

## Evidence and bounded interpretation

`a_support_capture.py` reads original PE sections independently and prints JSON only. Nine raw pins: two-pointer sample table, two NUL strings, complete engine-table initializer, exact float2 literal and four method slots. Six dependencies: three prior reviewed helpers100fc9f0/100b4aa0/100bf880, immutable VM and two SDK headers. `a_prior_reviews.txt` was selected from frozen prepass293 snapshots; replay uses this file and source hashes, never the mutable current catalog. No support-helper address gains primary credit.

`a_fixtures.py` checks fixed original binary SHA, primary PE bytes/hashes, canonical C source bounds/SHA, complete fresh objdump instruction strings, raw support pins and dependency source hashes. It interprets decoded native instructions with a subclass of unchanged shared native_vm.py SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6. Local extensions implement required JB and explicit low-address store faults. Engine creation/allocation/RNG/audio/base-mask calls are named mocks; unknown calls fail. Volatile EAX/ECX/EDX and XMM registers are deliberately clobbered, nonvolatiles preserved. Every normal return verifies cleanup/stack marker/canary/nonvolatile registers/FPU balance. Synthetic allocation is A5-filled; exact allocation arguments and untouched bytes after first8 are checked.

Actual result:559 cases;555 completed plus four factory/export symbolic NULL faults;8,809 decoded steps;114/114 instruction addresses covered. Groups:10 factory,10 export,2 AlertSound,6 DeathSound,5 Classify,526 IgnoreConditions. All 114 instructions are genuinely encountered across those cases; no manufactured helper result makes a statically blocked branch appear covered.

Instruction-address coverage is not exhaustive path/state equivalence. There is no real engine/allocator/RNG/audio/base AI observation, original DLL execution or game test. Arbitrary invalid table indices, aliasing, pointer lifetime/destruction and recursive callbacks are not modeled. Symbolic NULL faults are expected reads/stores in a sparse VM, not native process exceptions. Unmasked FP/MXCSR/denormal behavior and NaN payload identity are not established. State/timing of wider class invocation remains a separate contract. Central catalog, historical packets, game code/resources and original binary were not modified.
