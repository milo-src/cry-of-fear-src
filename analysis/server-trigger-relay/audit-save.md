# PASS263 — CTriggerRelay persistence independent audit

Original server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Full saved C for both derived wrappers and both immediate CBaseDelay parents read. Native disassembly of all four complete bodies checked byte-for-byte and contiguously against independent DOS/NT/PE section mapping. No DLL loaded/executed, game/resources/catalog/historical packets unchanged. This report is the only file written by this audit. M=this, V=[M+4], G=[10223188], S=[G+98]; hexadecimal addresses/offsets.

## Correct naming and identity

The initial task labels were reversed. Native1010f8b0 is **Restore**, calls CBaseDelay Restore10102850 then **ReadFields10117010**. Native10110150 is **Save**, calls CBaseDelay Save10102ac0 then **WriteFields1011adc0**. Do not copy the reversed names into catalog.

Raw CTriggerRelay vptr101e04d4, preceding COL pointer101e04d0→1020140c; COL20 bytes000000000000000000000000c0f8211020142010; TypeDescriptor1021f8c0/name1021f8c8 '.?AVCTriggerRelay@@'. Slot+38 at101e050c→10110150 Save, slot+3c at101e0510→1010f8b0 Restore. Each is the sole exact preferred-VA pointer hit for that function in raw.rdata, though such a scan is not proof of every possible runtime caller.

## Native CTriggerRelay descriptor table

Block literal101e05f0 = CTriggerRelay. Table1021a5a0,count2. Descriptor stride16, fields: DWORD type,namePointer,objectOffset; signed WORD count; WORD flags.

| Record | Exact bytes | Type | Native field name | Object offset | Count | Flags |
|---|---|---:|---|---|---:|---:|
|1021a5a0|0a00000048001e10ec00000001000000|10 INTEGER|m_triggerType at101e0048|ec|1|0|
|1021a5b0|010000007c471a10f000000001000000|1 STRING|m_sMaster at101a477c|f0|1|0|

m_triggerType is rawDWORD integer serialization, not a byte, boolean or enum-range clamp. Invalid/raw values survive this wrapper; future consumers decide their behavior. m_sMaster is a string_t: generic writer serializes NUL-terminated string content; reader uses0 for empty string, otherwise engine AllocString. The original process string-pool index is not persisted as a stable raw pointer. Native type1 does not perform model/sound precache. Count1/flags0 are exact; neither field is exempt from generic reader clearing by its own flags during global-overlay mode.

## 0x1010f8b0 — CTriggerRelay_Restore

Full range[1010f8b0,1010f8e1),49 bytes. Thiscall ECX=M, one reader context pointer on stack, RET4. Saves EBP/ESI, captures original M inESI. Pushes incoming reader from[EBP+8] and directly calls10102850 with ECX stillM. Parent returnEAX==0 takes immediate epilogue returning exactly0. Parent nonzero permits derived block.

After the parent, **rereads reader from original argument slot[EBP+8]** intoECX. It does not retain the reader in a callee-saved register across parent. Pushes count2,table1021a5a0,M fromESI,block101e05f0, then calls reader.ReadFields10117010(block,M,table,2). That method consumes16 stack bytes. This wrapper returns the full EAX unmodified (not normalized to0/1) and removes its own4-byte reader argument.

Thus original this is retained across the parent call, while the reader argument is fetched again afterwards. This distinguishes literal native behavior from caching all inputs up front; actual ancestor callbacks need not mutate stack arguments for this distinction to be documented. No other M/pev/global read occurs in this wrapper after parent. No own Spawn/Use invocation, target firing, master lookup, mode validation, alternate-target reset or callback rebinding after ReadFields.

The alreadyreviewed CBaseDelay parent10102850 calls CBaseEntity Restore10017f30 first, then its three-field block only on nonzero. Base Restore can perform model/bounds fixup even when returning0. Therefore this wrapper's early0 does not imply no earlier state changes. Derived mismatch/failure does not roll back completed parent restoration.

## 0x10110150 — CTriggerRelay_Save

Full range[10110150,101101af),95 bytes. Thiscall ECX=M, one writer context pointer, RET4. Saves EBP/ESI/EDI; captures original writer inEDI and original M inESI before direct10102ac0(M,writer). EAX0 returns0 immediately; nonzero enters own writer. This wrapper preserves the original context inEDI, unlike the Restore reread from its argument slot.

After parent, read fresh V=[ESI+4], fresh G=[10223188], V.targetname+1d0, then S=[G+98]. Nonzero targetname offset uses S+targetname; zero uses S+V.classname0. Test is offset!=0, not string nonempty. Negative-looking offsets and addition wrap are not rejected. No new callback occurs between these loads and WriteFields; they are fresh relative to the parent but not multiple independent strings fetched during writer execution.

SetsECX=originalEDI writer and pushes five stack arguments in cdecl-order: diagnostic ownerLabel, blockName101e05f0, originalM, table1021a5a0,count2. Writer1011adc0 is a thiscall method and consumes20 bytes. Complete EAX result is returned unchanged despite Ghidra void. Diagnostic ownerLabel is separate from blockName and descriptor names; it does not select which fields are stored. No own calls to master/target dispatch, no clamp of mode, no separate entity label validation, and no own private-field writes.

Immediate parent10102ac0 has the same owner-label mechanism but runs earlier and may call shared base machinery. Relay recomputes label after that entire parent call; it does not reuse parent's captured V, string base or label. Its own context/M remain stable through EDI/ESI. The writer may itself mutate state as an external callback boundary; wrapper does not read it again after the call.

## Base coverage and the private +f4 field

Immediate CBaseDelay table10219a68,count3 independently decoded:

| Offset | Type | Native name | Count/flags |
|---|---:|---|---|
|dc|0 FLOAT|m_flDelay@101a490c|1/0|
|e0|1 STRING|m_iszKillTarget@101df0a0|1/0|
|e4|4 EHANDLE|m_hActivator@101df0b0|1/0|

Exact records respectively000000000c491a10dc00000001000000;01000000a0f01d10e000000001000000;04000000b0f01d10e400000001000000. The type4 destination handle spans8 bytes e4..eb, although genericSize lookup reports4 for its serialized ID. It does not overlap own integerec or masterf0.

Earlier chain is ENTVARS/BASE22 via CBaseEntity10018000/10017f30. Independently decoded BASE22 at10211760: offsets0c,18,14,1c,20,60,64,24(vector3),30(vector3),74,58,5c,40(vector3),4c(vector3),78,7c,80,84,08,88,0a,09. Their defined destination ranges stay belowdc. This matches existing server-parent-tree contract. None covers privatef4.

Therefore private DWORD M+f4 (the alternate-target field identified by the separate Relay gameplay audit) is **absent from the explicit BASE22 + DELAY3 + RELAY2 private descriptor chain**. ENTVARS serializes the separate pev object, not all private object bytes. These wrappers also do not explicitly copy or initialize privatef4. Do not call typeec/masterf0 unsaved: they are exactly the two derived records. Do not claim a whole-game loss/repro from absence alone: engine allocation zeroing, save dispatch, global overlay, callback side effects, map recreation and any external post-load rebuilding are outside these local wrappers. No post-restore f4 reconstruction appears in either wrapper, but broader engine lifecycle equivalence remains unproved.

## Generic serializer boundaries reused, not recounted

ReadFields10117010/WriteFields1011adc0 are alreadyreviewed. ReadFields checks block token; mismatch rewinds4 and returns0, although token lookup may already mutate token table. Matched block clears eligible destination fields and reads records; missing own records can leave mode/master cleared. It does not clear unrelatedf4 through this two-record table. WriteFields omits all-zero fields; owner label is for diagnostics. Writer's ordinary1 return does not guarantee every lower-level buffer write succeeded. Neither wrapper adds transactionality, robust payload validation, rollback or permission to call restoration complete based on a nonzero result.

Useful pinned support routes: analysis/server-toggle-persistence/contract.md; analysis/server-parent-tree/contract.md; analysis/server-serializer/contract.md. All base/serializer functions remain support, not new coverage counts.

## Byte hashes

1010f8b0..1010f8e1 49 473489587cefd421e5ef7c29c10362338edb54a0af5e4bf076ed55dae1dc83e7
10110150..101101af 95 b24e02303158b9e564d94de6e90d429f1d68c3699bb2b0fca8e251b81d69228f
support10102850..10102881 49 d40bfc7cb71b0a7bb1fe902876b77e33ccfdc15f3438fdbeec0eed09f872f19c
support10102ac0..10102b1f 95 db25a9321abd42f6f388cd2f123b2d1ac199646da8ae3ecc4a36147af1304f6b

144 primarybytes plus144 supportbytes; all exact body bounds and machine bytes checked. No interpreter tests or original runtime execution are claimed by this report.
