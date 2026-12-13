# PASS290 A — CZombie / slower factory, sound and death contracts

Author status: static analysis complete, pending independent peer acceptance. Eleven primary bodies, **827 original bytes /256 decoded instructions**. No catalogue credit is assigned by this author. No original DLL execution or game/source implementation occurred.

Complete canonical C and complete native bodies were read for every primary entry. `native.json` retains the source and native hashes and instructions. `a_support.json` independently pins original PE support, literal strings, sound tables and dependency sources; `a_prior_reviews.txt` contains nine fixed historical REVIEW blocks selected from the pre-pass snapshot. Replay never uses the mutable catalogue. `c_support.json` supplies the class/slot/export context; raw slot values relevant here are also independently pinned in A support.

Notation: W=this private object; V=[W+4] entvars; G=[10223188]. Offsets/masks are hexadecimal unless a decimal value is stated. Fields without verified source names remain numeric. Original binary SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Decompiler C is recovered pseudocode, not original source; native settles its ABI and return-value artifacts.

| Entry | Bytes | Instructions | Role |
|---|---:|---:|---|
| 10071950 |92|35|cdecl factory, reuse or allocate36c |
| 100719b0 |90|28|AlertSound, vslot230 |
| 10071a10 |91|28|AttackSound, direct call; not own vslot |
| 10071a70 |5|2|CheckRangeAttack1, vslot170 |
| 10071a80 |5|2|CheckRangeAttack2, vslot174 |
| 10071a90 |17|5|Classify, vslot50 |
| 10071dd0 |354|97|Killed, vslot6c |
| 10071f40 |56|22|MonsterThink controller jitter, vslot134 |
| 10071f80 |107|35|PainSound, vslot238 |
| 100727a0 |5|1|monster_slower tail export |
| 100727b0 |5|1|monster_zombie tail export |

## Factory10071950 and exports100727a0/100727b0

The factory is cdecl(pev*), full EAX pointer return, plain RET, preserving EBP/ESI. It may overwrite its incoming argument slot. NULL pev invokes CreateEntity through10222f9c; nonNULL edict yields pev=edict+80. It reads pev+20c and, when edict.private+7c is nonzero, returns that existing pointer without object writes.

Otherwise AllocEntPrivateData10223044(edict,36c) is called with caller cleanup8. A successful allocation initializes exactly two DWORDs: vptr101b9b74 and pev at+4. No constructor, memset, Spawn or initialization of the remaining36c-byte block occurs locally. The class identity is CZombie; both entity export names map to the same factory, not distinct subclasses inferred from their names.

Original failure behavior remains explicit: NULL CreateEntity with NULL input reaches read[20c] at10071971. NULL allocation reaches write[4] at100719a6. Neither is a safe NULL return. These paths are symbolic faults in the interpreter, never accesses to host address zero.

Both exports are exactly one five-byte JMP10071950, preserving the original cdecl frame and all factory behavior. Expanded C for the exports does not imply duplicate native factory implementations. Factory and each export have independent normal and failure-path fixtures.

## Shared sound gate and sound ABI

Alert, Attack and Pain are thiscall() with plain RET. They first directly call10071dc0. Its complete original bytes33c0c3 are XOR EAX,EAX;RET; therefore the local nonzero suppression branch is unreachable with this exact unmodified helper. This is a fixed zero result, not a reconstructed health/dead/stun predicate. The helper is support-only for A and a primary body in B; it earns no additional A credit.

Engine RNG cell102230b0 receives two signed integer bounds each time. Four staged sound arguments visible below a later RNG pair are not extra RNG arguments despite misleading decompiler prototypes. Final100fc9f0 is cdecl(edict,2,sample,float1,float0.8,0,pitch) with caller cleanup28. Native volume and attenuation bits are3f800000 and3f4ccccd. The private object/pev/edict is reloaded after RNG callbacks. There is no own timer/state write or local index clamp; output EAX is incidental.

### Alert100719b0

ESI preserves W. After the zero helper, the first lower bound is pushed from EAX (which is proven0), upper9. Pitch is that RNG result plus decimal95 with DWORD wrap. Then RNG(0,2) indexes table10212cd8 without a bounds check. Its three samples are slower/slower_alert10.wav, slower/slower_alert20.wav and slower/slower_alert30.wav. First RNG cleanup8 precedes staging the sound arguments; second RNG cleanup8 leaves the staged four sound arguments intact.

### Attack10071a10

ESI preserves W. RNG(-5,5)+decimal100 gives pitch; RNG(0,1) selects from table10212cd0, slower/slower_attack1.wav and slower/slower_attack2.wav. Volume, attenuation, channel, flags and fresh pev behavior match Alert. There is no virtual override for this entry.

A concrete caller is in the shared event body10071ab0: window10071d25..10071d3c pushes RNG(0,1), tests full EAX, skips on zero and otherwise restores ECX=W and directly CALLs10071a10 at10071d38. This24-byte window is pinned separately. It establishes this call relationship; it does not claim that every possible attack path invokes the voice.

### Pain10071f80

EDI preserves W; ESI holds pitch. After the fixed-zero gate, consume RNG(0,9), retain pitch+95, then consume RNG(0,5). Cleanup16 removes both random argument pairs. Signed CMP EAX,2/JGE suppresses sound for values>=2. Both random calls have already occurred on the suppressed path.

If the gate is signed<2, consume RNG(0,1), select table10212ce4 containing slower/slower_pain1.wav or slower/slower_pain2.wav, and call the shared sound ABI with fresh own pev. Negative out-of-contract gate results also pass the signed check; the fixtures explicitly exercise this. For valid gate outputs only0/1 proceed, but exact probability additionally depends on external RNG distribution. No local health threshold or cooldown exists.

## Range predicates10071a70/10071a80 and Classify10071a90

Each range predicate is exactly XOR EAX,EAX;RET8. Two stack DWORDs are ignored, as is ECX; full EAX0 is returned. The concrete vslots170/174 supply their roles. These local predicates do not prove an absence of all ranged damage mechanisms elsewhere.

Classify is thiscall(), plain RET. It reads full DWORD W350 once into ECX, prepares EAX7, then CMOVNE selects the custom value when nonzero. Negative and high-bit custom values pass through unchanged. It neither masks to a byte nor normalizes classification. Numeric default7 is retained without inventing an enum meaning. The common class field provenance is in the identity evidence.

## Killed10071dd0

Thiscall(attackerV*,gibPolicy), RET8, preserving EBP/ESI and conditionally EDI. First test only BYTE[W2ec]&80. A latched entry calls1008ac70(policy) and returns. Its independently pinned exact bytes33c0c20400 force EAX0/RET4. Thus the gib-action block10071def/10071df1/10071df6/10071df7/10071df8 is unreachable with the original helper. Its target10087940 is itself exact RET0(c20000). These five primary instructions are read statically and intentionally not fixture-covered with a fabricated true helper result.

On an unlatched entry, attackerV+20c supplies an edict; zero triggers engine fallback1022305c(0). A nonNULL edict/private7c then gets virtuald0 with full EAX Boolean semantics. There is no NULL attackerV guard before the20c access. A positive player predicate increments actorDWORD670 when W200&04000000h, otherwise actorDWORD674; increment wraps32. It calls100befc0(W,own-classname-pointer,actor), RET8, with classname resolved from current V[0]+G.stringbase98. Counter semantics are numeric here; inherited award/drop/time side effects remain a dependency.

After that callback, own V is reread and DWORD W2ec is ORed with80 BEFORE audio. The code calls100fc9f0(current edict,1,"common/null.wav",1,.8,flags0,pitch100). This is a null sample with flags0, not an SND_STOP flag. All remaining bits in the latch DWORD are retained; only the initial test was byte-sized.

After sound, fresh V is read; W180|=100h and W228=8. Owner edict fromV19c uses the same zero/fallback/private pattern. A nonNULL owner receives virtual54(fresh ownV), RET4. ShouldGib1008ac70 is called again and returns exact0. If fresh V.flags lowBYTE&20h, W7c is cleared and own virtual144(actual100876d0) is called; V is reread after it. This is a callback-member clear (the established engine base layout calls it Touch), not a direct Think replacement. The inherited death helper has its own effects and is not expanded into a fake local state assignment.

Finally only ordered V.health164<-99 becomes+0; equality, greater values and NaN are preserved at this boundary. W228=8 is written again. The helper result is not used as a stable gameplay result contract. Synthetic callbacks verify latch-before-audio and fresh pev after award/audio/death; they do not establish live-engine reentrancy or lifetime safety.

## MonsterThink10071f40

Thiscall(), saves ESI/EDI, no local scheduling. EDI retains W and signed loop index ESI starts0. Exactly three iterations use indices0,1,2. Each consumes RNG(-10,10), converts the returned signed DWORD through MOVD/CVTDQ2PS to float32, and calls1000eb70(W,index,floatValue). The code first ADD ESP,4 removes one of the two RNG arguments; it overwrites the remaining slot with the float before pushing the index. SetBoneController's RET8 removes those two arguments.

The full51-byte helper wrapper is independently pinned: it gets the model from current pev.edict, then calls1000f880(model,fresh pev,index,value), returning its ST0 float and RET8. Canonical C's apparent void return is an artifact. Prior contracts describe lower-helper quantization and controller-byte writes; the caller itself does not directly write pev.controller. Missing model/descriptor behavior belongs to that helper.

After every controller call the caller executes FSTP ST(0), including the third iteration, discarding the returned quantized value and balancing the x87 stack. It does not feed that return into the next RNG or iteration. Even an out-of-contract signed RNG result is converted as signed32 to float32; large integer rounding is preserved. The fixtures vary discarded helper ST0 results through0,NaN and infinity.

At the end ECX=W is restored, EDI/ESI are popped and a tail JMP100c0430 enters inherited MonsterThink with the original return address. The three random/controller updates happen before inherited Think. Their actual model appearance, inherited scheduling/AI effects and live randomness are not runtime-validated here.

## Verification and explicit limits

`a_support_capture.py` reads the pinned PE and prints JSON only. It retains24 raw pins,13 dependency source hashes (nine fixed earlier REVIEW blocks, same-pass sound gate source, immutable VM and two SDK files), NUL strings and the direct Attack caller window. Body capture is shared native.json. `a_fixtures.py` independently maps PE sections and freshly decodes all eleven exact bodies with objdump before interpreting any instruction. It checks every support/source/dependency hash and fixed REVIEW presence.

The fixture is a local subclass of immutable native_vm.py SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6. It changes no shared VM. It adds a symbolic low-address-write fault and explicit call mocks, using the existing decoded arithmetic/branch/SSE/x87 operations. External create/allocate/RNG/audio/player/owner/death/award/controller/baseThink calls are mocks; exact-zero gate and ShouldGib mocks are justified by complete pinned helper bodies. Unrecognized calls fail. Mocks clobber volatile EAX/ECX/EDX and XMM registers. Each normal primary exit checks preserved EBP/EBX/ESI/EDI, incoming ESP/return marker and exact RET cleanup or the original tail boundary; x87 pushes/pops must balance.

Result: **PASS634 cases, 627 normal exits, seven symbolic faults, 26,699 decoded steps, 251/256 primary instruction addresses reached**. The seven faults are two factory hazards repeated through both exports plus the unguarded NULL attackerV Killed path. The only five uncovered addresses are the statically impossible gib-action block. Cases include all ordinary sound choices, wrapped pitches, signed pain gates, fresh sound pev, predicates/classification widths, low-byte versus high-byte death latch/flags, counter wrap, all lookup paths, ordered health thresholds/NaN, callback mutations and84 controller-loop cases.

This is bounded decoded-instruction evidence, not exhaustive state/path equivalence or original recovered source. Resource playback, actual allocator, model-controller quantization, virtual helper internals, engine fallback semantics, save/load, rendering, scheduler and gameplay behavior remain separate boundaries. FP cases assume ordinary masked exceptions and the VM's declared numeric model; signaling-NaN traps, alternate FP modes, arbitrary corrupt indices/pointers and object destruction during callbacks are not proven safe. No new credit is assigned for dependencies, and no whole-class/game-completion claim is made.
