# PASS266 independent full native observer/target predicate

Primary10109a20..10109c36 exclusive, **534 bytes**, native SHA2567b9d86a2461a52392b8c61ebc294e26c78ef42bea5a1f57a175b3d0bef830755. Original hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Complete canonical C read, hash matched partial-pass/index.json; every native instruction read, DLL never executed. Class binding belongs to separate lifecycle audit.

M=this trigger; O=first private observer arg; T=second private target arg. V=[M+4], OV=[O+4], TV=[T+4], G=*10223188. Addresses/offsets/masks hex. thiscall **two stack DWORD(O,T), RET8**, full EAX exactly0 or1. EDI/ESI/EBX preserve M/O/T; original EBP/ESP and callee-saved registers restored despite alignESP8 and54h local allocation. No general NULL/O/T/pev guards, no alive/player/team/enemy/classname/relationship checks, no target mutation.

Native ENTVARS save descriptors independently corroborate names: health164 at1021adc0/name101e52c4, frags168 at1021add0/name101e52cc, max_health1b4 at1021aee0/name101e5370. The portable SDK differs by4 bytes here; native offsets/descriptors control this audit.

## Range gate: V.frags168

Read ownV.frags float. UCOMISS0/LAHF/TESTAH44/JNP skips range calculation **only ordered +/-0**. Any other float, includingnegative/Inf/NaN, activates it.

Load OV.origin and TV.origin; component delta=observerOrigin-targetOrigin. Scalar float32 SUBSS on x/y/z, MULSS each square; sum in exact order f32(f32(dy²+dx²)+dz²). Promote f32sum to double; UCOMISD(0,sum)/JA negative branch calls1016be90 libm sqrt, otherwise SQRTSD includingNaN; narrow result to float32. Finite ordinary squared sums cannot be negative, so libm branch remains an exceptional/static boundary, not a usual distance path. No hypot rescaling or overflow safety: f32square may overflow toInf before sqrt.

Then reload ownV; COMISS(distance, freshV.frags)/JA rejects **ordered distance>range**. Equality passes. Negative finite ranges reject ordinary nonnegative distances; +Inf permits any finite/Inf distance at this gate; -Inf rejects finite/Inf. NaN distance or range does not take rejection (masked exceptions). Frags0 disables range entirely rather than require co-location. Distances use origins, not eyes and no viewoffset.

## FOV enable and threshold snapshot

Load literal360.0 from101a13cc; COMISS(360,currentV.max_health1b4)/JBE skips whole FOV block when field>=360 **or unorderedNaN**. FOV block only orderedfield<360, including negativeInf and -1. OwnV for this read is entry snapshot when range disabled, or freshly reloaded after range math. It does not interpret this field as cosine directly.

Before callback cache ownV.health164 float as configured threshold in stacklocal. Call cdecl10119320(&OV.angles50), one pointer; existing helper is engine MakeVectors10222f94 tail. It updates global basis and may callback. This is observer entity angles, not v_angle74/punchangle68 or trigger angles. Target and observer pev are reread after MakeVectors. Configured threshold stays pre-call snapshot unless sentinel branch below overrides it.

## Horizontal direction and exact comparison

Read deltaXY=targetOrigin-observerOrigin, both scalarf32. Z ignored. f32 squared sum f32(dx²+dy²), promote to double/SQRTSD/narrow same policy and exceptional libm branch. If narrowed length ordered +/-0, normalizedXY=(0,0). Otherwise includingNaN: recip=f32(1/length), normY=f32(recip*dy),normX=f32(recip*dx). No (0,0,1)fallback, no clamp.

Read fresh G.forwardY2c then forwardX28; dot=f32(f32(forwardY*normY)+f32(forwardX*normX)). Globalforward XY is **not renormalized horizontally**: observer pitch can reduce its magnitude. Equal XY origins give dot0 for finitebasis even with distantZ (Z may still fail earlier range). Save dot on stack before any virtualquery.

Read fresh ownV.max_health again. Only **ordered exact -1.0** (literal101a13d0) calls O.virtual78() with noargs. NULL result -> return0. NonNULL H supplies float threshold=[H+208], existing monster field-of-view. H need not equal O. Dot restored from stack after query, so callback does not force recomputation. Fresh ownfield changed from360/other to-1 after MakeVectors can select this branch, but outer FOV enable is not recomputed; a callback changing it to>=360 does not undo already-entered FOV math. Any other freshvalue includingNaN uses earlier cached ownhealth threshold.

Finally COMISS(threshold,dot)/JAE rejects ordered threshold>=dot: ordinary requirement is **strict dot>threshold**, equality fails. **UnorderedNaN in dot or threshold passes** because CF=1 makes JAE false. Do not write `if (!(dot > threshold)) reject`, which rejectsNaN and changes native behavior. Infinite thresholds/dots follow this orderedcompare (e.g+Inf/+Inf equality rejects). No clamping FOV/cosine, no epsilon.

## Visibility gate and true eye-position ABI

After range/FOV pass, load fresh ownV.spawnflags lowBYTE bit1. Set -> immediate EAX1 with no eyequery/trace. Flag is read after MakeVectors/optionalvirtual78, so callback mutation can bypass tracing. Flag1 does not bypass range/FOV earlier.

Otherwise prepare trace arguments before eye callback:

1. local TraceResult pointer (stackbase+28h),
2. snapshot observer.pev.containingedict20c,
3. glassFlag1, mode1,
4. **pointer** to current target.pev.origin+8,
5. hidden outputvec pointer stackbase+1ch,
6. ECX=O, fresh O.vptr virtual100(&outVec).

The virtual100 call has **one stack DWORD hidden output**, calleeRET4, and returns **start pointer in EAX**. Saved C incorrectly folds five already-prepared TraceLine arguments into this virtual call. Existing concrete helper1000d5f0 (server-calc-position/contract.md) returns origin+viewofs and RET4, but dynamic override may return a different pointer than provided scratch. Native **passes EAX** as start, not a guaranteed local buffer, and does not checkNULL.

Then cdecl1011a820(returnedStartPtr, capturedTargetOriginPtr,1,1,capturedObserverEdict,&trace), exactly6DWORD, cleanup18h. Existing server-event-effects contract establishes mode1/glass1→engine TraceLine flags101h, via10222fc4. Engine trace implementation external. It is not generic FVisible water/entity flag behavior, nor target.eye trace: end is target origin pointer, not center/body/eye. Captured endpoint pointer and ignoreedict precede observer callback; replacing target/observer.pev during eye callback does not change those captured values, although memory behind endpoint pointer can still mutate.

After TraceLine, COMISS(1.0,trace.fraction+10)/JBE immediately succeeds for orderedfraction>=1 **or unorderedNaN**. If orderedfraction<1 (includingnegative and -Inf), reread **fresh T.pev.containingedict** and compare with trace.pHit+30. Equality succeeds, inequality fails. No guards for NULL pHit/targetedict; bothNULL compareequal and pass. Does not read fAllSolid/fStartSolid/inOpen/inWater, endpos, hitgroup or normal. Tracecallback may replaceT.pev; equality uses the replacement, unlike captured endpoint. fraction>1 also passes, no clamp.

## Existing helper dependencies and limitations

- analysis/server-event-effects/contract.md:1011a820 sixargument tracebridge and flags mapping; SDK TraceResultfraction10/pHit30.
- analysis/server-calc-position/contract.md:virtual100 hiddenout + returnedpointer, concrete1000d5f0 f32origin+viewofs.
- Existing weapon/boat/event contracts:10119320 cdeclanglespointer→engine MakeVectors10222f94; globals forward28/2c/30.
- Existing monster/private/visibility contracts:virtual78 dynamic MyMonsterPointer-style result and H208 FOV field. No forced base implementation.
-1016be90 sqrt exceptional support not newly reviewed/executed; ordinary fixtures must not pretend negative sumofsquares is a physical reachable case.

All NaN descriptions assume masked SSE exceptions; signalingNaN/unmasked exceptions, arbitraryMXCSR rounding/DAZ/FTZ and actual libm/engine paths remain outside simulation. This is local fullbody static analysis, not runtime visibility parity. No target execution, game/resource changes or helper recount.
