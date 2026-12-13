# PASS265 independent complete Use audit

Original server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Full saved C read and hashes checked against partial-pass/index.json; every native instruction read using bounded objdump, DLL never loaded/executed. Classnames deliberately left to separate RTTI/export audit.

|Entry|End exclusive|Bytes|Native range SHA256|
|---|---|---:|---|
|101159f0|10115a5c|108|1376c5ba399a521ec939b2bc9c974557cbfcd35df3911aae64cd1a7ed2330689|
|10115a60|10115ae3|131|83f2161ff6d749b920cabda37fa05a9f8f3fa64050146f9b8da48d3062d4d872|

Offsets/addresses hex. M=this, V=[M+4], G=*10223188,S=[G+98]. Both ECX=this with four DWORD Use arguments(activator,caller,useType,floatValue), RET10h. Only activator read. Caller/type/value ignored: no special ON/OFF/TOGGLE rule, float computation, once/master/time/spawnflag gate. Ghidra one-argument declaration misses cleanup ABI. EAX incidental, not normalized success.

## 101159f0: resolve two objects then prepare returned monster toward goal

Save M in EDI and incoming activator in ESI before callbacks. First cdecl10118500(NULL,S+V.target1cc,activator) -> A saved EBX. **Unconditionally** second cdecl10118500(NULL,freshS+[M+ec],same savedactivator) -> B saved ESI, even if A==NULL. Stringbase/global and M.ec are reread after first callback; first target object and activator remain snapshots. Six total pushed DWORDs across two calls, then shared cleanup18h; each lookup actually has three args, not six. No caller/float passed.

Only after both lookups: A==NULL or B==NULL -> return. Otherwise fresh A.vptr virtual78 noargs/ECX=A -> H. H==NULL -> return. Otherwise direct100c2650 with **ECX=H**, single stack B; helperRET4. Not ECX=A unless actual callback returnsA. Query callback can change fields/pointers but saved B is not resolved/reloaded again. A/B/H/M/activator may alias; no RTTI, life/health/team/relationship/range guard or anti-self check. Only one result per name; no enumeration or FlushAliases. Names may be empty string IDs and special aliases; raw field0 not locally rejected.

Lookup contract is existing analysis/server-targets/contract.md: exact *locus returns activator for start0; other names delegate alias/group/*player/targetname resolver. Do not model two engine FindEntityByString calls or direct targetname equality. Neither lookup mutates its own input pointer in this caller; resolver callbacks/reentrancy and recursion remain external.

The downstream helper is **Monster_ReadyTargetRouteAndIdleSchedule**, fully reviewed in analysis/server-monster-attack-policy/contract.md section100c2650. It is not a minimal enemy assignment. On this caller's nonNULL B path it writes H.goal0c=B, H2b8=10h, movementActivity2d0=5 for cached movetype5 else3; RefreshRoute100bddb0, diagnostic on failure but continue; SetState100c2a70(H,1), fresh virtual18c(2), then ChangeSchedule1000aa50(returnedSchedule) without NULL schedule guard. State helper can clear serial-valid enemy; route failure is not rollback. Current Use does not consume EAX or synchronously execute future tasks/teleport/movement. Existing support notes list10115a50 as previously pending caller; this analysis closes caller, not recounts helper. Route implementation dependency: server-monster-route-execution/contract.md.

## 10115a60: recipient selection and TextWindow message

Save M in EDI, inputactivator in ESI. If ESI!=NULL invoke fresh activator.virtuald0 noargs with ECX=activator. **Full EAX nonzero**, not merely AL==1, keeps the saved activator pointer. It does not guard alive/connected or require a concrete player RTTI. A virtual callback may replace activator.pev before recipient extraction; native reads it afterward. If NULL or virtuald0 returns0, fallback selection is:

1. engine cell10223068(1): SDK pfnPEntityOfEntIndex, index1, one cdeclDWORD.
2. Only if returnededict==NULL: engine1022305c(0), SDK pfnPEntityOfEntOffset, offset0, one cdeclDWORD. This is not a second index0 lookup.
3. If chosenedict nonNULL, ESI=edict.private7c **without checking private or virtuald0 on it**. If both engine callsNULL, ESI=0.
4. Unconditionally read [ESI+4] and then pev.containingedict20c. Thus no-edict or privateNULL reaches invalid [0+4], not a benign skip. No edict.free/maxClients check. A returned fallback edict could be nonplayer/world/privatewrongtype; original has no repair.

The message recipient is the selected private object's **current pev.containingedict**, which need not equal fallback edict pointer. Null containingedict is passed on to engine with no local guard. Original activator=NULL is not by itself failure if fallback produces usable private.

MessageBegin10223000 gets four cdeclDWORD **(1, currentIDglobal10226540, NULLorigin, selectedContainingEdict)**. SDK msg_dest1 is MSG_ONE; do not claim broadcast or allplayers. Existing analysis/network/usermessage-registry.md binds10226540 to variable-size **TextWindow**, server10115a60/client1006ebc0. Runtime ID is loaded at send time, not an assumed constant numeric message number. Body does not register it or check0.

After MessageBegin callback reread ownM.pev.message1d8, G and S, then WriteString10223020(S+message). No source string snapshot before Begin, no messageID reread, no length/emptyhandle guard, allocation or conversion. A callback changing ownpev/stringpool/message changes the string pointer sent. One STRING payload only, no byte prefix/terminator manually emitted. WriteString owns protocol string encoding; literal NUL comes from engine semantics, not an explicit native store here. Four Begin args are left on stack while WriteString pushes its one arg; cleanup14h occurs after WriteString, proving those prior four are not extra WriteString args. MessageEnd10223004() noargs then RET16. No followup FireTargets, UseTargets, removal, HUD toggle or game-state write in this wrapper. Actual textwindow UI/client behavior separate.

## Existing evidence dependencies / boundaries

- server-targets/contract.md:10118500/10118590, alias/group resolution.
- server-monster-attack-policy/contract.md section100c2650 and server-monster-route-execution/contract.md: ready goal/state/schedule side effects.
- Existing server-visibility-policy/monster vtable contracts: virtuald0 IsPlayer-style predicate, virtual78 MyMonsterPointer-style result. Preserve dynamic receiver/results rather than force base implementations.
- external/hlsdk-portable/engine/eiface.h: independently enumerated enginefuncs_s base10222f48 verifies10223068 pfnPEntityOfEntIndex;1022305c pfnPEntityOfEntOffset;10223000 pfnMessageBegin;10223020 pfnWriteString;10223004 pfnMessageEnd.
- analysis/network/usermessage-registry.md: TextWindow variable-size registration and clientconsumer mapping.

Original pointers are unguarded where specified. No claim of safe malformed entities, callback lifetime protection or equivalence of mocks to engine. No requeue/recount of existing helpers, and no reconstruction changes applied to game.

## Final bounded fixture result

fixtures_use.py/.md: PASS94 scenarios,2810 decoded steps, all86 instructions of both primary bodies reached. Successful return applies RET16 and validates return/caller sentinels. Missing edict/private cases stop at attempted [0+4], before messaging. Resolver/route/virtual/engine implementations explicitly mocked; no target execution. Root/lifecycle RTTI/export corroboration identifies101159f0 as CTriggerSetPatrol Use (trigger_startpatrol) and10115a60 as CTriggerTextWindow Use (trigger_textwindow); this report's behavior remains derived from native addresses independently of those names.
