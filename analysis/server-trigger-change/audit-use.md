# PASS264 independent full native Use audit

Original server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. DLL never loaded/executed. Read complete canonical C and original objdump instructions. Canonical C file hashes match partial-pass/index.json. Full exclusive bounds/native hashes:

|Entry|End exclusive|Bytes|SHA256|
|---|---|---:|---|
|10114680|1011475a|218|4569469aed6e126c95188517e771b11e62b5a0e035c35735b5b7b6ad3562d76e|
|10114760|101147d3|115|d55304a1e0b89044c596f49e17918d3653ac11c7d9708eab701868d8ec663706|

Addresses/offsets hex. M=this; V=[M+4]; G=*10223188; S=[G+98]. Both are thiscall four-DWORD Use `(activator,caller,useType,floatValue)` ending RET10h. Only activator read. Caller/type/value ignored, no type gate, float operation, master/spawnflag/time/once checks. Ghidra one-argument declaration loses ABI cleanup. EAX incidental, not boolean result.

## Shared lookup and aliases

Both first call cdecl10118500(NULL,S+V.target1cc,activator), exactly3DWORD, cleanup0c. It is context-aware name lookup (existing server-targets/contract.md), not FireTargets/UseTargets, not literal engine targetname-only lookup. Exact case-sensitive `*locus` returns activator for startNULL, includingNULL. Other names delegate10118590: group path by first dot, exact *player, *alias with fallback original targetname; callback and alias semantics remain existing evidence. These callers process **one returned private object only**, no enumeration/retry/FlushAliases. A returned object may alias M, activator, or another object; no exclusion or lifetime guard. No local nonzero target string_t check precedes lookup. Initial name pointer is S snapshot plus V.target; after lookup callback S/own fields are freshly read for modification. Lookup resultNULL skips every own write and callback below.

## 10114680 CTriggerChangeTarget Use

EBX holds M, EDI snapshots activator **before lookup**, ESI holds returnedT after lookup. After success reread G and S, overwrite original first stack argument `[EBP+8]` with fresh S; this is scratch reuse, not loss of activator (EDI retains it). Comparison reads `S+[M+ec]` against immutable literal101a2d8c `*locus` including NUL. Inlined two-byte unsigned lexical compare; only equality matters. Case sensitive, no trim/prefix acceptance, no null/string bounds guard. String handle0 is still compared via S, not rejected.

- Not exact *locus: read fresh T.pev and raw `[M+ec]`; assign target `T.pev+1cc = raw string_t`. Does not allocate/copy string or resolve replacement as alias. In particular *player/*alias/text remain target string IDs for future consumers.
- Exact *locus with EDI!=NULL: read activator.pev, target.pev, then activator.targetname1d0; assign that raw ID to target.target1cc. A zero activator targetname clears target; no classname fallback, generated name or entity-pointer assignment. Identity T==activator/M not excluded.
- Exact *locus with EDI==NULL: no direct target write. Fresh ownV.targetname+savedS feeds AlertMessage1022303c(4,101e3d9c,name), exact format `trigger_changetarget "%s" requires a locus!` then LF. This is severity4 with all3actualcdeclargs. **Does not return here**.

All three successful-lookup branches then fresh-load T.vptr at1011473f and call T.virtual78() with no stack arguments and ECX=T. This is established MyMonsterPointer-style query (see existing visibility/monster contracts; base helper10013ef0 returns ECX where bound). ResultH nonNULL causes exactly DWORD[H+0c]=0; NULL causes no write. Native BASE descriptors establish+0c=m_pGoalEnt (server-parent-tree/contract.md, also server-monster-attack-policy). Thus clears **returned object's goal pointer**, not necessarily targetT's field, even on missing-locus error. Do not clear the target's enemy/EHANDLE by analogy. It does not recursively change returnedH.target, recalculate route or ensure H==T. A callback can return any supported derived pointer and can mutate target state before final goal clear.

Ordering is observable: target assignment or error log precedes query. Error AlertMessage can alter target vtable, so query uses **new vtable** after callback. It retains saved T pointer rather than repeating lookup. Raw writes before query have no rollback if target override reenters/changes/fails. No further ownV/stringbase read after query. Potential invalid/lifetime behavior is not repaired.

## 10114760 CTriggerChangeValue Use

ESI=M, EDI=savedT. After success read fresh ownV, fresh G, M+ec and V.netname1d4. Construct 16-byte KeyValueData on stack at EBP-10h:

|Offset|Native value|
|---|---|
|+0 szClassName|**UNINITIALIZED**: no native store, retains prior stack bytes|
|+4 szKeyName|S+freshV.netname1d4|
|+8 szValue|S+freshM.ec|
|+c fHandled|0|

These roles are proven by SDK engine/eiface.h KeyValueData order. netname is **1d4**, not targetname1d0/message1d8; raw string IDs converted to pointers, not duplicated. Same capturedG yields stringbase reads for key/value; no intervening callbacks. M.ec read precedes V.netname read. Then fresh T.vptr, thiscall T.virtual34(&localKeyValueData), one DWORD, expected calleeRET4. Wrapper RET16 consumes original Use arguments. Does not pass activator to KeyValue, invoke global DispatchKeyValue/engine EntvarsKeyvalue, change T fields directly or call FireTargets.

Incoming caller/type/value are not KeyValueData. Uninitialized firstDWORD is not NULL/classname, and reading it is a real external override boundary; do not zero-fill the struct in exact reconstruction. No validation of key/value ID0, empty string, unknown key, handled status or callback result. It never reads K.fHandled after callback and has no fallback to base if unhandled. The target's own virtual KeyValue determines mutations, parsing, delegation and failure semantics. Returns whatever volatile EAX remains from callback (or0lookup failure), no normalized success boolean. Local pointer lifetime ends at return; a callback retaining it would retain stack storage, not owned heap. Aliases may resolve a relay itself; dynamic target types/key implementations must not be restricted to guessed map classes.

## Dependencies / limits

- server-targets/contract.md:10118500/10118590 special lookup/group/alias/fallback, **no new REVIEW**.
- server-parent-tree/contract.md: BASE m_pGoalEnt+0c descriptor; server-monster-attack-policy/contract.md repeats native binding.
- Existing concrete virtual78 and helper10013ef0 evidence (server-visibility-policy and monster/cinematic packets): no assumption every target is monster or returns itself.
- external/hlsdk-portable/engine/eiface.h: KeyValueData fourDWORD layout and AlertMessage interface.
- Target.virtual34 overrides, target lifetime, alias recursion/cycles, actual strings/maps and engine callbacks remain external. No game execution or source transplantation.

Optional bounded fixtures are in fixtures_use.py. Native instruction execution on host interpreter is not target runtime equivalence; report fixture result separately after its successful run.

## Final bounded fixture result

`fixtures_use.py`: PASS113 cases /4407 decoded steps /all111 instructions of both primary bodies reached. Script accepts own final-packet location through R=P.parents[1]; reads final server-trigger-change ASM when present, otherwise bounded objdump directly from the original PE. Own PE parser verifies every ASM byte plus exact range digests; no target load. Historical VM SHA fixed, imported in uniquely named independent module, unchanged.

Cases: lookupNULL/success, exact/case/prefix/empty/high-byte replacement strings, locusNULL/nonNULL, zero activator targetname, queryNULL/nonNULL, error callback swaps targetvptr, lookup callback changes ownpev/stringpool/replacement/key, returned-query pointer differs or aliases targetfield, lookup resolves to this/activator, string IDs0, and three poisoned values in uninitialized KVD firstDWORD. KeyValue mock sees exactly local16bytes and one argument; handled write is ignored. Every wrapper exit restores stack/callee-saved registers with RET16. Scope excludes executing actual alias/group resolver or dynamic target overrides; their results/callback mutations are explicit mocks. This proves bounded caller instruction observations, not game equivalence.
