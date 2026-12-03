# PASS262 independent native-byte fixtures

Implementation: analysis/server-resource-selectors/fixtures.py. Run with python -X utf8 analysis/server-resource-selectors/fixtures.py. Result: PASS,3876 cases,60775 interpreted instructions/mock-entry steps. No original DLL loaded or executed. The script reads original server hl.dll and verifies SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, independently maps DOS/NT/PE sections, and admits only the five specified bodies plus the28-byte switch table101168ec. No external Python dependencies.

## Interpreter scope

A small strict decoder executes actual bytes for PUSH/POP EBP or EAX, MOV EBP/ESP, MOV EAX immediate/memory, argument-slot MOV, ADD EAX/ESP, CMP, TEST, JA/JNE, direct CALL/JMP, indexed indirect JMP, and plain RET. Every other opcode is rejected. Registers/addresses/stack math wrap32. The only modeled flags are those actually consumed here: unsigned carry and zero. Helpers10116990 and10116a30 are mocked cdecl boundaries: record target, actual ESP, actual return address, first argument and EBP; preserve callee-saved registers, return arbitrary full EAX and clobberECX/EDX. An additional helper mode mutates its argument slot. No helper resource internals, asynchronous changes, null-pointer validity or actual engine loading are modeled.

## Coverage and independent oracles

36 enum cases:0..31,7fffffff,80000000,fffffffe,ffffffff. All0..6 table entries exercised;2 and5 select USE_UNKNOWN!?; valid mapping0 OFF,1 ON,3 TOGGLE,4 KILL,6 NOT. Values unsigned>6 must bypass jump-table instruction101168bb. Literal strings read from original PE and matched to independent expected names; returned value is the literal pointer.

960 pool-wrapper cases: model/sound ×6 string bases ×8 offsets ×5 arbitrary returned EAX values ×2 helper-mutation modes. Bases include0,80000000,fffffff0,ffffffff. Offsets include0,positive,7fffffff,80000000,fffffff0,ffffffff. Thus signed-looking negative offsets and modulo32 wrap are covered. Offset0 still resolves to string base here; it does not mean default path.

2880 selector cases: model/sound ×same6 bases ×same8 offsets ×3 defaults(NULL,ordinarypointer,ffffffff) ×5 returned EAX values ×2 mutation modes. Offset0 chooses raw default unchanged, includingNULL. Every nonzero offset chooses pooled wrapper; no sign test. Original caller arguments remain unchanged because selector pushes a temporary argument. This contrasts with direct pooled wrapper, which rewrites its own caller's first argument.

Every normal case checks restoredEBP, callee-savedEBX/ESI/EDI, actual finalESP=initialESP+4 after RET, original caller return sentinel, and preserved second caller argument. Resource paths check full EAX, not bool normalization.

## Exact tail ABI evidence

10116940 and101169e0 rewrite [EBP+8] with S+offset, POP EBP, then E9 at10116955/101169f5 jumps to helper. They do NOT CALL it. Direct invocation reaches helper with the original ESP8000, original return addressDEADBEEF and restoredEBP9000. HelperRET directly returns to original caller. Helper argument-slot mutation changes that original caller argument as expected.

Selector10116960/10116a00 first PUSH EBP and push temporary argument, then CALL. Both default and pooled paths reach eventual helper atESP7ff4 with selector's return address and EBP7ffc. In pooled path the nested wrapper restores this selectorEBP before tail transfer. After helperRET, selector ADDESP4/POPEBP/RET returns to original caller; its original two stack arguments are untouched, even when helper mutates its temporary argument. Return-PC oracles explicitly distinguish default call-return10116972/10116a12 from pooled-wrapper call-return1011697d/10116a1d.

## Limitations

The fixture proves these bounded instruction paths against explicit helper contracts. It does not execute actual model/sound helpers, dereference resolved resource strings, establish engine allocation/resource behavior, prove concurrency or reconstructed game equivalence. Full DLL hash and raw-byte admission prevent silently testing an unrelated implementation. The decoder intentionally omits instructions not encountered in these five bodies.
