# PASS257 independent static customdecal senders audit

Original server hl.dll at D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll independently SHA256 checked:751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Read full original-machine-code bodies with bounded objdump:10098980..10098afb inclusive380bytes;1009bc60..1009be19 inclusive442bytes. Compared existing partial-pass C. Static only, no target execution. Only this scratch report written.

## SDK and native layout distinction

Engine table10222f48, pointer stride4, independently indexed from external/hlsdk-portable/engine/eiface.h:

| Cell | SDK slot | API |
|---|---:|---|
|10223000|46|MessageBegin|
|10223004|47|MessageEnd|
|10223008|48|WriteByte|
|1022301c|53|WriteCoord(float)|
|10223020|54|WriteString|
|1022303c|61|AlertMessage|
|10223064|71|IndexOfEdict|

These engine callbacks use caller stack cleanup. WriteCoord is a single float32 DWORD, not a C vararg double. TraceResult follows SDK56bytes: allsolid+00,startsolid+04,inopen+08,inwater+0c,fraction+10,endpos+14/18/1c,planeDist+20,planeNormal+24/28/2c,pHit+30,hitgroup+34. Original entvars are NOT blindly interchangeable with vendored SDK: native descriptor1021acb0 identifies skin+110(type10),1021ab00 origin+08(type8),1021af60 netname+1d4(type1). Vendored SDK netname is+1d0; original extra4bytes after light_level established in analysis/doors/review.md. Original containingedict+20c is corroborated by native entity factory and prior engine contracts; vendored SDK has+208. Globals.stringBase+98 agrees SDK. Object+4 is pev.

## 10098980 — directional trace and one-recipient static decal

Thiscall ECX=self; stack(directionDWORD,recipientObjectPointer), RET8. EAX1 when message sent,0 on either rejection. Preserves ESI; source object held inESI across callbacks. No self/pev/recipient checks.

Zero vec3 on stack EBP-c/-8/-4. Delta = odd direction lowbit ? +10.0f : -10.0f. Axis is SIGNED direction/2 truncated toward0: CDQ; SUB EAX,EDX; SAR EAX,1. Thus directions0..5 map -X,+X,-Y,+Y,-Z,+Z. Ghidra uint parameter label must not cause unsigned shift reconstruction. There is no range guard; direction6 writes at EBP (saved frame), negative large indices write before vector, malformed values are not normalized/modulo6. For example direction-1 truncates axis0 and uses+10; direction-2 axis-1 writes the adjacent trace hitgroup area before trace call. Do not repair original behavior silently.

Endpoint assembled as float32(origin+axisDelta), with unselected components still actual +0 float arithmetic, not untouched bit copies. X adds deltaX+originX; Y/Z origin+delta. Trace1011a800(&V.origin,&endpoint,1,V.containingedict,&localTrace). Local TraceResult atEBP-44 is not initialized. Known wrapper contract normalizes ignoreMode==(exact1), then engineTraceLine10222fc4; no fresh reverse count for that helper. This trace ignores monsters and skips source entity; it does not skip recipient.

Gate1: UCOMISS fraction against literal1.0, LAHF,TEST AH44h,JNP reject. Rejects exactly ordered fraction==1.0; finite less/greater,Inf and masked NaN all pass. Not fraction<1. Gate2: if pHit nonnull, IndexOfEdict(pHit) must return0; pHitNULL bypasses that call and passes. Thus intended world hit predicate is index0, but NULL pHit also accepted. No allsolid/startsolid,normal validity,hitgroup,planeDist,nonzero message ID or resource-name guard.

On acceptance MessageBegin(1,global10226558,NULL,recipient.pev.containingedict). Destination1=MSG_ONE. Six WriteCoord calls in order trace.endposXYZ then trace.planeNormalXYZ; WriteByte(1); WriteString(G.stringBase+fresh self.pev.netname); MessageEnd(); EAX1. Netname and stringBase loaded after WriteByte, not before trace/message. They can reflect callback mutations. All trace payload words reread per writer call. Name is engine string-table reference resolved at send time, not copied/owned by sender. No direction transmitted, no planeDist, no hit entity index, no name remapping or normalization. Exact string format length/coord quantization belongs to engine and known clientreader contract.

MessageBegin's16bytes are mostly released with ADD ESP0c leaving one scratch argument slot; six coord writes reuse it. Byte and string add two more DWORD args; ADD ESP0c after WriteString removes all3. Avoid Ghidra-inferred stack-argument drift.

## 1009bc60 — configured direction or first successful axis

Thiscall ECX=self, one recipient pointer, RET4. Reads signed V.skin+110 once. If nonzero AND signed >6: AlertMessage(at_console1,'Invalid dir value in static decal entity!\n'),return. Nonzero signed<=6 calls10098980(skin-1,recipient) retaining originalECX, then returns. This checks NO lower bound: negative skin forwards negative/wrapped direction, with helper's out-of-vector behavior. INT_MIN decrement wraps toINT_MAX. Named valid skin1..6 picks -X,+X,-Y,+Y,-Z,+Z.

skin0 scans EBX=0..5 in that exact order; no call to10098980 here, equivalent trace/send path is inlined. Each iteration resets delta vec3, computes axis by SHR EBX,1 (safe because local0..5), rereads fresh pev/origin/ownEdict, creates separate endpoint atEBP-18 and TraceResult atEBP-50. Same ignoreMonsters1 and same fraction/index gates. Rejection advances to next direction; first acceptable trace sends one message and immediately exits. No nearest-hit optimization, six messages, fallback after configured-direction failure, trace-result retention across loops or aggregated geometry. skin itself is not reread inside scan.

Message layout equals helper:MSG_ONE to suppliedrecipient,global10226558,6coords,byte1,name via netname+1d4/stringBase+98. In this inlined variant after WriteByte it loads globals pointer before fresh self.pev, whereas helper loads self.pev/netname before globals pointer; all still after the callback. Normalized boolean return is NOT established for wrapper: configured-direction branch preserves helper EAX; invalid path preserves alert EAX; successful scan preserves MessageEnd EAX; sixfailed scan preserves incidental comparison/index state. Treat wrappervoid, not universalbool.

## Proven class, export and caller bridge

Raw PE vtable101c2f90 has slot+118 at101c30a8 =1009bc60. Vtable[-4]=COL101fd3b4; COL.typeDescriptor1021e1a0 contains '.?AVCStaticDecal@@'; hierarchy101fd3c8/array101fd3d8 lists CStaticDecal,CPointEntity,CBaseEntity, each mdisp0. This is native RTTI identification, not a guess from diagnostic. PE export env_static_decal100aa810 is JMP10092260. Bounded factory native100922a8 stores vptr101c2f90 after allocatingDCh, and+4=pev; this proves export-to-class connection. Nearby unrelated export string '?StaticDecal@CDecal@@QAEXXZ' must not be used to name these functions: it belongs to CDecal, notCStaticDecal.

Direct helpercall1009bc97→10098980 is proven. Generic all-entity dispatch in existing100f1f30 at100f29c5..100f29ec: skip edict.free!=0 or privateNULL,loadECX=edict.private, PUSH EBX recipient, CALL[vtable+118],incrementedict32Ch and index untilglobals.maxEntities+94. Native explicitly supplies the recipient though saved Ghidra C omits it. This route can reachCStaticDecal virtual+118 when encountered in that entity traversal. Full player initialization lifecycle/caller reachability remains its existing contract, not re-counted here. Other C hit10094060 uses+118 on explicitly createdCParticle and is NOT direct evidence of static-decal execution.

## Important gaps and reconstruction constraints

Do not port SDK numeric offsets verbatim into reconstructed SDK structs. Preserve local negative-skin and NaN behavior in analysis rather than presenting it as input validation. EngineTraceLine collision/initialization and IndexOfEdict policies remain external; NULL pHit acceptance is local fact, not proof engine returns it on valid hits. No local static-decal count, suppression latch, resend deduplication, delayed send, PVS filtering, sound or resource loading. Clientflags1 link is established by PASS255 message reader and PASS248 static allocation path, but client capacity and persistence are downstream. New10117fe0 sender is root-owned; not inspected here.

## Follow-up fixture review

Read parent packet native_tests.py and arithmetic/parity/call parts of native_vm.py, including10117fe0 ASM as supporting cross-check for the shared gate/message fixtures (root remains its primary analyst). No substantive discrepancy found:405cases cover ordered1/NaN, world-index/nullhit, ignored solid flags, explicitdirections, firstsuccess scan, invalidpositive/negative skin interception and late field reads. Suggested optional extra: invoke directional helper directly with directionFFFFFFFF(-1), whose signed/truncatedaxis0 is safe and gives+X; this would distinguish signed arithmetic from unsigned indexing beyond the existing tests stopping before malformed-direction call. Existing player-map-bootstrap/contract.md already fully covers100f1f30 and caller100f29d4; use it as known lifecycle support rather than enqueueing that reviewed body again.
