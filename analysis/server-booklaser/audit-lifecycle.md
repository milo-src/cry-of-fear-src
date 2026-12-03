# PASS259 — CBookLaser lifecycle independent native audit

Original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Six entire saved C functions read and compared against bounded objdump. All 565 native bytes matched individually and contiguously against an independently parsed original PE section map (struct-only DOS/NT/section reads, not capture.py/index_evidence). No DLL loading/execution, source implementation, resource changes or shared catalog changes. Native captures are analysis/local/p259_lifecycle_<entry>.asm. W=this, V=W.pev at+4, S=global10223188->stringBase98. All addresses/offsets hex.

## Identity and descriptors

Factory stores vptr101aa990. Its preceding pointer101aa98c points at COL101f94b4,20 bytes 00000000000000000000000080cb2110c8941f10. TypeDescriptor1021cb80 name at1021cb88 is .?AVCBookLaser@@. Hierarchy descriptor101f94c8. Vtable slots+2c=10024510 Spawn,+30=100240e0 Precache,+38=10024450 Save,+3c=10024410 Restore.

Save table10212000 one16-byte record: 0c00000080a91a10f801000001000000. Fields: type12 FIELD_BOOLEAN, name101aa980=m_bShooting, offset1f8, count1,flags0. The native SDK FIELD_BOOLEAN enum is12 (external/hlsdk-portable/engine/eiface.h). Critically, existing analysis/server-serializer/contract.md pins genericSize1021b140[type12]=4 and writer count*4/rawDWORD restore. Thus the derived saved field covers W1f8..1fb, even though gameplay accesses BYTE1f8. Do not silently normalize to one-byte bool, or assume surrounding3 bytes zero. Allocated size1fc includes allfour. No claim about runtime save-file validity follows.

## 0x10023610 — CBookLaser_EnsurePrivateFactory

Native [10023610,1002366c),92 bytes; cdecl(entvarsPointer),plainRET, saves EBP/ESI. Copies input to ESI and writes it back into caller argument slot[EBP+8]. NULL input calls CreateEntity10222f9c(); nonNULL return chooses edict+80 as selected entvars. It writes selected pointer back to argument slot. Reads containing edict from[ESI+20c]; nonNULL edict whose private pointer[edict+7c] is nonNULL returns existing private pointer EAX unchanged, with no vptr/class/pev verification or writes to private object. Saved C iRam00000004 on this branch is a decompiler merge artifact.

Otherwise calls PvAllocEntPrivateData10223044(edict,1fc),cdecl cleanup8. Writes result into argument slot; nonzero stores vptr101aa990 and object+4=selected ESI, returning EAX object. There is no constructor chain, Spawn invocation, memset, shooting reset, timer initialization, or own assignment of engine edict.private pointer. Engine allocation zeroing/linkage is external. Input selected ESI is retained across callback, not reread from callback-mutated argument slot.

CreateEntity NULL leaves ESI0 then attempts read[20c] at10023631. Allocation NULL branches10023664 XOR EAX,EAX then MOV[EAX+4],ESI at10023666; not a graceful NULL return. These access sites are native evidence, not actual faults induced in original process. Normal reachability/engine fatal policy remains external.

## 0x10024670 — weapon_booklaser_ExportThunk

Native [10024670,10024675),5 bytes E9 9b ef ff ff: tail JMP10023610. Preserves original caller argument/return address and inherits factory behavior. Saved C expands factory but is not a second92-byte implementation and does not mean factory runs twice. Export PE/name identity is for root capture to pin independently.

## 0x100240e0 — CBookLaser_Precache

Native [100240e0,10024157),119 bytes. Thiscall W,no stack args,plainRET. In order: cdecl model helper10116990(view literal101aabe0 `models/weapons/booklaser/v_booklazer.mdl` — original spelling with z), model helper(world101aab88 `models/weapons/booklaser/w_booklaser.mdl`), model helper101a9af4 `models/null.mdl`. Those three arguments remain below calls until cleanup0c. If W16c nonzero call string_t model helper10116940(W16c),cleanup4. Then fresh W170 nonzero invokes same helper; ESI restored before second helper. It does not interpret custom handle as rawchar*.

Then model helper10116990(101aac0c `models/flash3.mdl`), and sound helper10116a30 for101aac20 `weapons/booklaser/flamethrower_burn.wav`,101aac48 `weapons/booklaser/flamethrower_end.wav`,101aac70 `weapons/booklaser/flamethrower_ignite.wav`. One cleanup10 after these4cdecl calls. Return values neither checked nor stored; incidental EAX final sound result is not a proved lifecycleboolean. No engine event index, shell, ammo model or particle registration here. Existing helper summaries in server-boat-lifecycle/server-axe contracts: model wrapper checks resource and may fail, sound wrapper tailcalls engine; requests do not prove resources loaded successfully.

## 0x10024510 — CBookLaser_Spawn

Native [10024510,100245dd),205 bytes. Thiscall W,no stack args,plainRET. Writes V.classname0 = literal101aab74 `weapon_booklaser` minus S without AllocString; calls virtual30 Precache using current vptr. Reads W170, writes W168=19h (25), chooses world pointer S+W170 if nonzero else literal101aab88; calls engine SetModel10222f50(current V.edict20c,chosen world),cdecl cleanup8. It does not check SetModel return. Sets W1e4=ffffffff (clip−1), then CALL1011d150(W) FallInit with continuation, not a tailcall.

Known FallInit (analysis/server-item-lifecycle/contract.md) sets V.movetype6,solid2,origin and zero bounds, Use and conditionalTouch/caps, FallThink and schedule0.1; does not initialize all state. Its callbacks are not collapsed away in this lifecycle.

If W110 is zero after FallInit, native loop10024590 rereads S, computes inventory literal101aabb4 `inventoryitems/weapons/weapon_booklaser.txt` minus S and stores W110; JE100245a6 tests SUB flags (MOV does not overwriteflags), so repeats if computed string_t0. No intervening reread/comparison of W110 insideloop. Existing nonzero script skips loop. Afterwards nonzero W174 overrides W110. Fresh V.renderfx160=99 then W10c=default world model literal101aab88−fresh S, even if actual SetModel used custom W170. Final EAX happens to contain globalvars pointer; no meaningful result established. No local m_bShooting reset, ammo debit, owner reset, event setup or parent Spawn. In particular Spawn does not guarantee byte1f8 is zero on reused object.

## 0x10024410 — CBookLaser_Restore

Native [10024410,10024441),49 bytes. Thiscall W, one reader context stack argument,RET4. First directly calls known CBasePlayerWeapon Restore1011e7a0 with ECX=W and same reader. EAX0 returns0 immediately; nonzero then ECX=reader, calls ReadFields10117010(block literal101aab68 `CBookLaser`, W, table10212000,count1). Full EAX returned with no boolean normalization despite Ghidra void. Parent has own PlayerItem/Animating chain and27fieldtable per server-spread-callers contract; do not recount these known functions.

No local reset/sound start/stop/particle recreate or fixup after reading shooting state. Generic serializer return status does not establish a valid whole save. Parent mutations already performed are not rolled back if derived block fails.

## 0x10024450 — CBookLaser_Save

Native [10024450,100244af),95 bytes. Thiscall W,one writer argument,RET4. First known CBasePlayerWeapon Save1011ede0(W,writer); EAX0 returns immediately. Otherwise read current V.targetname1d0 and S. Nonzero targetname chooses S+targetname, zero chooses S+V.classname0 as diagnostic ownerlabel. Nonzero emptystring is not fallback. ECX=writer, cdecl-order stack ownerlabel,block `CBookLaser`,W,table10212000,count1 to method1011adc0 (callee cleanup14). Full returned EAX preserved. No nullstring validation, mutation of W/shooting or rollback. The ownerlabel is not the blockname.

Generic writer may return1 on ordinary return despite low-level capacity failures per server-serializer contract; these wrappers do not supply transactional guarantees.

## Bounds and hashes

10023610..1002366c ca5f12391aa2be274ab85b5a8e015d37f19316f86f9b9041d0fe56c6bfdf41de
10024670..10024675 caa6150e7623e11e49e1904927171cc54579c2bd07c60e3ba8413149c31c6e9e
10024510..100245dd 9ea277cd3ad64277658e3c044e7754918e969fa57dae7fa78af84a8cbdbcdd85
100240e0..10024157 c3369955a0d7a883fcc7d9bc4b1d2ad84af1547f4357b38884499dc02802aec6
10024410..10024441 67d51639322ca615c0592057faa551d233e83543290051ff0003baba574ee424
10024450..100244af 6ec0e040db7cc7b90356e3d8254ed6bf653133b86a08e634c841b9805d2191ff

## Remaining boundaries

Original allocator behavior/zeroing and engine failure policy; actual model/sound resource availability; generic serialization's already-documented limitations and runtime resumption effects of saved active byte without local restoration side effects. These six bodies do not prove full end-to-end weapon lifecycle or reconstructed compiling source. Root's independent actions/frame work supplies gameplay links; static byte audit is not original game execution or visual testing.
