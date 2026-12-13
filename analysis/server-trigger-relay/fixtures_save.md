# PASS263 persistence instruction fixtures

Run: python -X utf8 analysis/server-trigger-relay/fixtures_save.py.
Result: PASS,256 cases,5120 native-subset steps including each final RET4 effect.

The fixture reads original hl.dll only, pins SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, independently maps DOS/NT/PE sections, disassembles bounded1010f8b0..1010f8e1 and10110150..101101af, and checks every native byte and continuous coverage. It interprets those actual saved instruction strings through an isolated import of analysis/server-customdecal-senders/native_vm.py. Original DLL is never loaded/executed. Descriptor1021a5a0's exact32 bytes are asserted independently.

Cases:2 wrappers ×4 base results(0,1,80000000,ffffffff) ×4 derived results(0,1,80000001,ffffffff) ×4 targetname indices(0,1,80000000,ffffffff) ×2 parent-mutation modes=256.

Each parent mock records originalECX=this and original context, consumes its4-byte argument, returns chosenEAX and clobbers volatileECX/EDX. Mutation mode replaces original caller argument slot with a newcontext, changes object.pev, changes globalvars pointer and string base, and provides a new targetname/classname. This specifically tests:

- Base0 causes immediate return0 and skips derived serializer, despite parent side effects.
- Any nonzero base result enables derived serializer; complete derivedEAX propagates without bool normalization.
- Restore1010f8b0 rereads context from original stack slot after parent and thus uses mutated context.
- Save10110150 retains original context inEDI, despite mutated caller argument. Its label uses freshpev/globals/stringbase after parent, including fallback to fresh classname and modulo32 pointer addition.
- Both retain originalthis and pass block101e05f0,table1021a5a0,count2 in exact order. Reader owns16 argument bytes; writer owns20.
- RestoredESP/EBP/EBX/ESI/EDI, original return address and next caller stack word are checked. After validating actual RET4 opcode, its final8-byte stack effect is applied explicitly.
- M+ec/f0/f4 sentinels remain untouched by the wrappers when serializers are no-op mocks. This checks absence of local writes; it does NOT claim actual ReadFields preserves ec/f0.

Explicit limits: no serializer implementation or full CBaseDelay/baseentity execution, no real save-file validity, no demonstrated runtime caller-stack mutation, no caps/Spawn fixtures, no DLL or game execution. The mutation case tests exact load order and register retention as a reconstruction constraint, not a claim that ordinary engine callbacks rewrite arbitrary stack arguments.
