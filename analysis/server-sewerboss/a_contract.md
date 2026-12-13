# PASS289 A: CSewerboss lifecycle and sound contracts

Status: authored static reconstruction, pending independent acceptance. Eight primary bodies, 913 original PE bytes, 265 decoded instructions. No catalogue credit is assigned by this author. This packet describes original code; it neither runs nor replaces the game DLL.

Evidence: complete canonical C for each address below, full byte-pinned native bodies and instructions in `native.json`, independent PE literals/table/dependency pins in `a_support.json`, fixed historical dependency reviews in `a_prior_reviews.txt`, class/slot/skill provenance in `identity.json`, and stdout-only `a_fixtures.py`. Canonical C is decompiler output, not original source. Native instructions settle its prototype, tail-jump and floating-point ambiguities.

Notation: W = this object, V = W+4 pev pointer, G = [10223188]. Offsets and addresses are hexadecimal unless a decimal value is stated. Fields without independently established type or meaning retain numeric offsets. All ordinary memory stores below are DWORD except the paired view-offset write and explicitly described SIMD scratch operations.

| Entry | Bytes | Instructions | Role / binding |
|---|---:|---:|---|
| 1006c060 | 92 | 35 | cdecl factory, allocate 370 bytes or reuse |
| 1006c0c0 | 82 | 25 | AlertSound, vslot 230 |
| 1006c120 | 82 | 25 | AttackSound, direct call; not a virtual override |
| 1006c5f0 | 99 | 32 | PainSound, vslot 238 |
| 1006c660 | 168 | 45 | Precache, vslot 30 |
| 1006c7b0 | 52 | 18 | SetYawSpeed, vslot 1c0 |
| 1006c7f0 | 333 | 84 | Spawn, vslot 2c |
| 1006c9f0 | 5 | 1 | monster_sewerboss export, tail JMP factory |

## Factory 1006c060 and export 1006c9f0

The factory is cdecl(pev*), returns the pointer in full EAX and ends in plain RET; EBP and ESI are saved. It can replace its incoming stack argument. A NULL argument first calls engine CreateEntity via cell 10222f9c. A non-NULL returned edict supplies pev = edict+80. It then reads pev+20c. If that edict is nonzero and edict.private+7c is nonzero, the existing private pointer returns without object writes.

Otherwise engine AllocEntPrivateData via 10223044 receives (edict, 370); caller removes 8 argument bytes. On successful allocation the only initialization is [object] = vptr101b8c28 and [object+4] = pev. There is no constructor, memset or Spawn call. The rest of the 370-byte block is not initialized by this body.

Two original hazards are explicit, not converted to safe returns: failed CreateEntity with NULL input reaches read[20c] at 1006c081; failed allocation reaches write[4] at 1006c0b6. The fixtures terminate these paths as symbolic faults, without touching host address zero.

The export's complete native body is a single 5-byte JMP1006c060. It shares the caller's cdecl frame and all factory behavior, including the two hazards. Its expanded decompiler pseudocode is not an additional implementation or constructor.

## Shared sound ABI and AlertSound 1006c0c0

These sound routines are thiscall(), plain RET. Alert/Attack preserve ESI for W; Pain preserves ESI and EDI. RNG is engine cell102230b0, called with two signed integer bounds. Four already-pushed arguments for a later sound call are not extra RNG arguments despite the apparent decompiler prototypes.

Alert consumes RNG(0,9), adds decimal95 with DWORD wrap for pitch, then consumes RNG(0,2). The second result indexes the DWORD table10212c40 without a local bounds check. Its three literal strings are slower/slower_alert10.wav, slower/slower_alert20.wav and slower/slower_alert30.wav.

After RNG callbacks it rereads W+4 and V+20c. The final cdecl call is 100fc9f0(edict, 2, sample, float1, float0.8, 0, pitch), with 28-byte caller cleanup. The 1.0/0.8 bit patterns are 3f800000/3f4ccccd. No health, cooldown or AI-state gate and no own-state write occurs here. EAX is an incidental call result, not a declared Boolean contract.

## AttackSound 1006c120

The same sound ABI/order uses RNG(-5,5)+decimal100 for pitch, then RNG(0,1), and table10212c38 containing slower/slower_attack1.wav and slower/slower_attack2.wav. Volume, attenuation, channel, flags, fresh pev read and argument cleanup match Alert. There is no local cooldown or state write.

Class identity inspection does not bind this entry to a vslot. The shared HandleAnimEvent body does bind its use: native1006c354..1006c36c consumes RNG(0,1), tests full EAX, skips on zero and otherwise directly CALLs1006c120 at1006c368 with ECX restored from EDI. This 25-byte call window is independently pinned in a_support.json; the full caller is in native.json and the B contract. It follows the caller's hit/wall/swing audio handling. This establishes a concrete caller without claiming that every attack or every AI path always invokes this sound.

## PainSound 1006c5f0

First consume RNG(0,9) and retain DWORD pitch+95. Next consume RNG(0,5), then remove both RNG pairs with 16-byte cleanup. Signed CMP EAX,2 / JGE suppresses sound for values >=2. Even a suppressed event consumes both random calls. For valid gate outputs, only 0 and1 proceed; a probability claim would additionally require the external RNG distribution.

The taken path stages sound arguments, consumes RNG(0,1), indexes table10212c4c (slower/slower_pain1.wav / slower/slower_pain2.wav), rereads own pev/edict and calls the same channel2 sound ABI. Signed negative out-of-contract gate results also pass the comparison; they are covered explicitly. Table selection itself remains unbounded by this routine. There is no health-based gate or own cooldown timer.

## Precache 1006c660

Thiscall(), plain RET; ESI is saved and used as a loop index. Model ID V+b8 is a string_t: nonzero resolves through G.stringbase+98 plus ID; zero chooses literal models/sewer_boss.mdl at101b8e78. It calls 10116990(model), then10116a30 for mace_hitflesh, mace_hitwall and mace_swing from pointer cells10212c54/58/5c. These first four cdecl arguments are removed together with ADD ESP,16.

Three unsigned byte-offset loops follow, with caller cleanup4 for each call: two attack pointers at10212c38/3c, three alert pointers at10212c40/44/48, two pain pointers at10212c4c/50. Total: one model and ten sound precache calls, eleven calls in fixed order. The three mace literals are boss/sewer/mace_hitflesh.wav, boss/sewer/mace_hitwall.wav and boss/sewer/mace_swing.wav. All pointers and NUL-terminated strings are pinned.

There is no helper-return failure branch, early exit or own-object write. A returned zero therefore does not stop the sequence. Actual resource validity and engine caching side effects belong to the explicitly mocked helpers, whose earlier reviews are preserved separately.

## SetYawSpeed 1006c7b0

Thiscall(), plain RET. Engine CVarGetFloat1022302c receives literal cof_monsterhumanyawspeed. Native conversion is ST0 -> FSTP float32 scratch -> CVTTSS2SI signed32 -> MOVD/CVTDQ2PS signed32-to-float32 -> store to fresh V+b0. This sets yaw_speed, not the current yaw angle.

The cast truncates finite fractions toward zero after the float32 rounding step. With ordinary masked FP exceptions, NaN, infinity and out-of-signed32 range produce integer80000000, then float -2147483648. No clamp or finite guard exists. The native rereads W+4 after the callback, removes the cvar argument and balances the x87 result. Signaling NaN traps, altered FP environments and arbitrary lifetime changes are not modeled.

## Spawn 1006c7f0

Thiscall(), plain RET. The prologue saves the incoming stack anchor in EBX and realigns ESP to16 bytes, preserving EBP/EBX/ESI on return. Call order is own virtual30 Precache -> engine SetModel10222f50 -> CVarGetFloat1022302c -> bounds helper1011a030 -> own virtual13c MonsterInit. No own writes follow MonsterInit.

After Precache, fresh V+b8 again selects custom G.stringbase+ID or models/sewer_boss.mdl. SetModel receives the current V.edict+20c and chosen model. Cvar literal cof_monsterhumanscale is converted by ST0 -> FSTP float32 -> CVTTSS2SI signed32 k. Native ADD EAX,EAX wraps modulo32 BEFORE float conversion and NEG. Let n = signed32(2*k modulo2^32). The exact hull is:

- max = (float32(n), float32(n), decimal100)
- min = (float32(signed32(-n modulo2^32)), same, 0)

Bounds receive fresh pev and pointers to these two stack vectors. The model's V.scale field is not set here. Exceptional cast k=80000000 doubles to zero, so NaN/infinity/out-of-range scale gives zero XY hull under masked exceptions. Conversely k=1073741824 doubles to80000000; NEG wraps to the same value and both XY bounds are -2147483648. Negative/inverted bounds are not normalized. The code spills and restores 128-bit zero scratch across the bounds call rather than assuming XMM registers survive external calls; 16-byte cleanup covers the cvar plus three bounds arguments.

After bounds, fresh V.solid+10c =3 and reread V.movetype+108 =4. W+31c = decimal247. A native UCOMISS / LAHF / TEST AH,44 / JP decision defaults V.health+164 only for ordered exact +0 or -0. Negative/nonzero/infinite/NaN existing health is preserved at this boundary. Default is a raw DWORD copy from1022678c. Identity evidence pins the producer100af810: push101cdc24 at100af9cb, call100fc6c0 at100af9d0, FSTP1022678c at100af9d5, binding sk_sewerboss_health. A nonfinite skill value is not sanitized here.

After the default branch the current V pointer is reloaded. V.view_ofs+178/+17c become0 and +180 becomes decimal28. W+208 receives float0.5, W+224 receives0, W+304 receives340 hexadecimal. The final virtual13c call is inherited100c0200 MonsterInit for this pinned vtable. These are pre-MonsterInit observations; that callback may change the state. W+368 and W+36c are not initialized by this body or the factory; no field meaning is inferred from allocation size alone.

## Evidence and executable limits

`a_support_capture.py` is stdout-only and independently maps PE sections, fixes the entire original binary SHA, and rereads all support bytes. It captures six canonical dependency source hashes and fixed historical REVIEW blocks plus immutable VM and SDK layout dependencies. The fixed REVIEW snapshot was selected from the current catalogue once; replay never reads the mutable catalogue. Native body/source pins are in shared native.json and independently checked by the fixture with fresh objdump instruction decoding.

`a_fixtures.py` runs actual decoded original instructions in a local subclass of immutable native_vm.py. It adds 128-bit scratch widths, low-lane MOVQ/UNPCKLPS, FSTP stack balance, NEG flags and unsigned JB. It verifies all instruction boundaries/bytes against the original PE and fresh objdump before execution. Engine create/allocate/random/cvar/audio/model/bounds/precache and virtual calls are explicit mocks. Mocks clobber volatile EAX/ECX/EDX and XMM registers; callback hooks exercise fresh pev reads and final MonsterInit mutation.

Recorded result: **PASS324 cases, 320 normal returns, four symbolic NULL faults, 20,288 decoded steps, 265/265 instruction addresses reached** across eight bodies/913B. Cases cover factory reuse/new/null paths and export alias, all valid sound selections, pitch wrapping and signed pain gate, sound callback pev replacement, resource call order regardless of helper result, yaw exceptional conversions, 220 model/health/scale/skill combinations, fresh callback boundaries, and nonfinite skill copies. Normal return checks include EBP/EBX/ESI/EDI preservation, stack restoration, return marker, plain RET and balanced x87 results.

Instruction-address coverage is not exhaustive branch/state equivalence. There is no runtime audio, collision, allocator, model-resource, scheduler or MonsterInit validation; no DLL execution, restoration of the entire class, gameplay claim or new catalogue credit. FP checks assume ordinary masked exceptions and the VM's declared numeric model; no signaling-NaN traps, arbitrary pointer/lifetime model or out-of-range sound table indexing is exercised. Native-only observations retain their exact offsets where broader type reconstruction is incomplete.
