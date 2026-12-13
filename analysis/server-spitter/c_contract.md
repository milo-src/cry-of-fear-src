# PASS292 C — CSpitter resources, persistence, Spawn and identity

Static original-PE analysis only. Five complete saved C/native bodies, **738 bytes / 203 instructions**, receive five proposed notes. The separate manually decoded sound helper has **82 bytes / 25 instructions**, no canonical C and **zero additional REVIEW/C-file credit**. No DLL, game, resource loader or audio device was executed.

| Entry | Role | Bytes | Instructions |
|---|---|---:|---:|
| 10073940 | Precache | 194 | 49 |
| 10073a10 | Restore | 49 | 20 |
| 10073a50 | Save | 95 | 40 |
| 10073ab0 | SetYawSpeed | 14 | 3 |
| 10073ac0 | Spawn | 386 | 91 |

Complete canonical bodies live in `decompiled/server/partial-pass/functions/0xADDRESS.c`; `native.json` retains their full bytes and instructions. Canonical C is provider pseudocode, not original source, and its void declarations are not ABI evidence. `c_capture.py` reads the original SHA-pinned PE and emits `c_support.json` deterministically to stdout. Fixed prior REVIEW bodies in `c_prior_reviews.txt` replace dependence on a later mutable catalogue.

## Identity and field evidence

Factory 100730c0 allocates 378h bytes and writes vptr **101ba038**. Original RTTI is `.?AVCSpitter@@`: COL101fbcc8, type descriptor1021da38, CHD101fbcdc, base array101fbcec. The full 145-slot table and complete RTTI base descriptors are pinned; direct parent is CBaseMonster table101a4a3c. The following literal at101ba27c is `CSpitter`. Fifteen own overrides are:

| Offset | Target | Role |
|---|---|---|
| 2c | 10073ac0 | Spawn |
| 30 | 10073940 | Precache |
| 38 | 10073a50 | Save |
| 3c | 10073a10 | Restore |
| 50 | 10073220 | Classify |
| 64 | 10073c50 | TakeDamage |
| 6c | 10073430 | Killed |
| 134 | 100735a0 | MonsterThink |
| 170 /174 | 10073200 /10073210 | Range predicates |
| 1c0 | 10073ab0 | SetYawSpeed |
| 1dc | 10073290 | IgnoreConditions |
| 22c /230 /238 | 10073240 /10073140 /100738d0 | Death /Alert /Pain sound |

Inherited slot8→1000e1f0, slot4→10017110, slotbc→10013550, slot13c→100c0200, and slot60→1008c4d0. The latter is inherited TraceAttack; 10073c50 is TakeDamage. Fifteen overrides plus factory730c0, Activate73120, Inactive73300 and export73e40 close all 19 saved primary entries. Export ordinals are 3 `?ActivateSpitter@CSpitter@@QAEXXZ`→73120, 147 `?InactiveThink@CSpitter@@QAEXXZ`→73300, and 705 `monster_spitter`→73e40. This records real decorated names where available, without inventing names for unindexed code.

Full producer100af810 is retained as supportive native evidence, not newly credited. Its push101cda38 at100af878 / call100fc6c0 at100af87d / FSTP10226738 at100af882 binds **sk_spitter_health** to the health global. No copied zombie-health binding is used. Import table provenance100b4aa0 pins the real engine table base10222f48; SetModel uses cell10222f50, RandomLong102230b0. Global10223188 points to globals; +98 is the engine string base, and pev+20c is its containing edict, consistent with pinned SDK declarations and native call shapes.

The inherited 49-field table10216e08 is retained in full with original type/name/offset/count/flags. CBaseMonster_Save's count49/table push and direct base Save/Restore chaining establish its provenance. CSpitter's own table has exactly two stride16 records:

| Descriptor | Type | Name pointer / name | Object offset | Count /flags |
|---|---:|---|---|---|
| 10212d48 | 10 | 101b3b74 /m_iActivated | 370 | 1 /0 |
| 10212d58 | 10 | 101b3b84 /m_iActivating | 374 | 1 /0 |

These are raw 32-bit integer fields, not bool normalization or TIME descriptors. Timers at368 and36c are absent from this own table and inherited49. This does not prove that no external mechanism ever preserves them, nor that entire save/load parity is established. The prior serializer contract proves type10 writer raw DWORD, generic size4, all-zero skip; reader clears permitted fields and copies raw DWORD, also updating global1023105c. Unlike type15, these flags do not subtract/add save time. Field names are evidence for their intended role, not permission to normalize arbitrary native nonzero values to1.

## 10073940 Precache

Thiscall with no stack arguments, plain RET, preserves ESI. Reads current pev.model string_t at+b8. Zero selects literal101ba288 `models/spitter.mdl`; nonzero adds that DWORD to globals.stringbase with 32-bit wrapping arithmetic. Cdecl10116990 receives the selected pointer; the caller ignores its result.

Then the exact call order is: two attack sound pointers at10212d68/6c; death pointer10212d7c; two alert pointers10212d70/74; pain pointer10212d78; model resources `sprites/bigspit.spr`, `sprites/tinyspit.spr`, `sprites/xssmke1.spr`, `sprites/flier_spit.spr`; sound resources `flygare/flygare_acid_hit.wav` and `flygare/flygare_fallhit.wav`. Attack/alert use two iterations each; death/pain are single calls. There are five model calls including the initial body model, and eight sound calls. Each array pointer is loaded on its iteration after previous external callbacks.

The last pain argument stays on the cdecl stack while four model and two final sound arguments are pushed; ADD ESP,1ch cleans all seven together. Those retained arguments are not extra arguments to later callees. No gore/health/scale gate, local allocation, return-value check, head-gib resource or rollback is present. Resource existence and successful actual precaching are not asserted by static calls.

## 10073a10 Restore

Thiscall(reader*), RET4, preserves ESI/EBP and returns full EAX. Caches this in ESI, calls **100c19a0 CBaseMonster_Restore** first. Exact EAX0 returns immediately; every nonzero DWORD proceeds, not just AL1. The base can already have mutated state even when its own final result is zero, as recorded in the existing base contract.

After the base callback, Restore reloads reader from the caller argument at[ebp+8]. It calls 10117010 with ECX=that fresh reader and four stack arguments (`CSpitter`, cached this, table10212d48, count2), callee RET16. The exact reader EAX passes through the final RET4. No derived cleanup, timer initialization, schedule restart or rollback follows. The base's cleanup is not duplicated as derived behavior. Generic ReadFields returns0 for a block token mismatch, but its normal1 does not certify every low-level read or unknown-field condition; that limitation remains the serializer's prior contract.

## 10073a50 Save

Thiscall(writer*), RET4; preserves ESI/EDI/EBP, returns full EAX. Unlike Restore, caches the writer in **EDI before** base100c1ec0 CBaseMonster_Save. EAX0 returns immediately. After a successful base callback, reads fresh this.pev and global stringbase. Diagnostic ownerLabel = stringbase + pev.targetname(+1d0) if its entire DWORD is nonzero, otherwise stringbase + classname(+0); the ADD wraps32. This label is not an extra serialized property or a replacement for block name `CSpitter`.

Calls 1011adc0 using ECX=cached writer and five arguments (ownerLabel, `CSpitter`, this,10212d48,2), RET20. Thus a base callback changing the incoming argument slot changes derived Restore's reader but **does not** change derived Save's cached writer. Parent changes to pev, targetname/classname or global stringbase are observed in the later label. Final EAX is the writer's result, with no postprocessing. The generic writer's normal native return is1 even after several diagnostic conditions; arbitrary callback result fixtures test this caller's forwarding, not invented generic writer return behavior. Neither wrapper rolls back derived callback field changes or implements actual container IO in its fixture.

## 10073ab0 SetYawSpeed

Three instructions: read pev from[ECX+4], store DWORD42f00000 atpev+b0, RET. Exact float32 **120.0**, not zero copied from Slowerstuck, not a cvar, angle increment or clamp. No calls, NULL guard or other write; incidental EAX=pev is not a declared boolean result.

## 10073ac0 Spawn

Aligned-stack thiscall(), RET; preserves EBX/ESI/EBP. Initial virtual30 Precache is resolved from current vtable. Fresh pev/model/global stringbase after that callback determine SetModel's current edict/name. Fresh pev after SetModel is passed to cdecl1011a030 with literal bounds **(-12,-12,0)/(12,12,72)**. No scale cvar is read. XMM zero is spilled as16 bytes across the bounds call and reloaded; clobbered external XMM registers must not change the default view vector.

After bounds, fresh pev receives solid3, movetype5 and flags|1, with other flag bits preserved. M31c blood=247. Only ordered health equal to +0 or-0 is replaced by the raw sk_spitter_health DWORD; nonzero, negative and NaN health remain. Skill values themselves are not clamped. View offset=(0,0,4); M208 FOV=0xbf333333 (float32 approximately-0.7), M224 monsterstate=0, M304 capabilities=340h.

Next direct100c20c0 requests **`appearidle`**. Its separately reviewed contract calls virtual1c0 on successful sequence lookup, so successful inherited sequence processing can produce yaw120 through this class's override; on lookup failure it follows a different diagnostic path. Spawn does not independently force yaw and does not check the helper's incidental result. It also **does not call virtual13c MonsterInit** here.

After sequence returns, fresh vtable is loaded. Own DWORDs370 and374 are set0, then virtual8 receives float32.1. Actual inherited virtual8 is the relative scheduler wrapper1000e1f0, forwarding(delay,0) to virtual4=10017110; this is not an unconditional local nextthink write. Callback modifications to activation fields after that point survive.

On return from scheduler, Spawn writes Think pointer M78=10073300 InactiveThink. Then cdecl10119790 precaches temporary entity **`acidspit`**; no Spawn of the temporary entity is implied by that helper. Its argument stack slot is overwritten with float32 zero, then controller index1 is pushed for thiscall1000eb70(this,1,0), RET8. The actual x87 ST0 result is discarded by FSTP ST0. No extra acidspit argument is passed to SetBoneController. No final field corrections follow that callback. The sequence/scheduler/resource/controller calls remain explicit mocks in primary fixtures; their deeper behavior is represented by pinned prior contracts, not claimed executed transitively.

## Omitted sound helper and gap audit

All 18 intervals between the 19 saved bodies are captured byte-for-byte. Seventeen contain only padding. The remaining73192..73200 interval has14 INT3 bytes, **731a0..731f2 exclusive:82 bytes /25 instructions**, then14 INT3 bytes. The entire helper is retained in `c_support.json.omitted_helper`, with source=null, canonical_source_present=false and new_review_credit=0.

Two retained REA procedure_info attempts explicitly report **No procedure exists** at731a0; the requests are duplicates and the error artifacts have identical hashes, not independent provider observations or a pseudocode query. This is a provider inventory limitation, not absence of native code. No fabricated canonical file, provider procedure or extra REVIEW note is created.

Native helper is thiscall/no arguments, plain RET, ESI-preserving. It caches this, calls RandomLong(-5,5), adds100 modulo32 for pitch; stages pitch, flags0, attenuation float32.8, volume1; calls RandomLong(0,1); reads fresh selected pointer from attack table10212d68; reads fresh pev.edict; calls cdecl100fc9f0(edict,2,sample,1,.8,0,pitch) and cleans28 bytes. No zero-helper gate, bounds clamp or other local state write. This strongly suggests an adjacent unused attack-voice helper using the class's resource table; no original symbol establishes its exact C++ name.

The capture scans every file-backed section at every byte for overlapping absolute DWORD targets and E8/E9 relative-byte candidates into the entire helper interval. Both candidate lists are empty. No own vslot or retained named export points to it. This bounded lack of static references does **not** prove unreachable/dead code: computed pointers, external calls or runtime registration remain unobserved. It is not linked to the ordinary Think/attack path merely because its table contains attack sound names.

## Fixtures, replay and limits

`c_fixtures.py` reopens the original PE, checks bytes/hash/source/dependency/prior pins, freshly disassembles all five complete bodies and interprets those decoded instructions through a local subclass of immutable `native_vm.py`. Explicit local additions handle full128-bit SIMD spills, low64 stores/unpack, scalar ordered/unordered comparisons and JB. External functions are named mocks with exact argument cleanup and deliberately clobbered volatile registers. Full stack/nonvolatile state and x87 push/pop balance are checked. Actual result: **350 cases /12,139 decoded steps /203 of203 primary instructions**, no missing instructions.

Tests cover resource order/stack cleanup, table pointer reloads, ignored resource results, string arithmetic wrapping, exact yaw bits, both parent failure/derived return branches, high-bit results, targetname/classname labels, Restore fresh reader versus Save cached writer, no rollback, Spawn zero/negative/NaN health, bounds, flag preservation, XMM clobbering, fresh pev/stringbase/vtable, activation reset order, scheduler mutations, Think overwrite and final controller effects.

`c_helper_fixtures.py` has a separate zero-credit report: **16 cases /400 steps /25 of25 helper instructions**. It freshly decodes original helper bytes and tests pitch wrap, both sample indices and callback-induced fresh pev/table reads with explicit RNG/audio mocks. Its metrics are not added to primary C progress.

No exhaustive state/path equivalence, arbitrary invalid pointer/index lifetime, FP trap or NaN payload identity, actual save container, engine resource success, runtime sound/visuals or compilable game-source parity is claimed. Inherited descriptor coverage is layout/serializer evidence, not whole-object persistence proof. Originals, historical files, shared VM and central catalogue remain unchanged by this author packet.
