# PASS291 C — CSlowerstuck identity, Precache, yaw and Spawn

Status: complete static author analysis; pending independent peer acceptance. Three primary saved C/native bodies, **550 bytes /140 decoded instructions**. No game implementation, original resource modification, DLL execution or catalogue import is performed by these author scripts. Additional RTTI/skill/serializer work supplies shared identity evidence and earns no extra function credit.

| Entry | Bytes | Instructions | Role / actual slot |
|---|---:|---:|---|
| 10072e10 |232|63|Precache /30 |
| 10072f00 |14|3|SetYawSpeed /1c0 |
| 10072f10 |304|74|Spawn /2c |

Complete canonical C and complete original native code of all three were read. Native resolves the decompiler's apparent void returns, stack-local layout and floating comparison. W=this; V=[W+4] entvars; G=[10223188]. Offsets are hexadecimal. `native.json` retains complete primary bytes/sources/decoded instructions. `c_support.json` retains154 original raw pins,12 dependency hashes, nine frozen prior REVIEW blocks, complete identity and section/file coordinates. `c_capture.py` and `c_fixtures.py` emit JSON only. Replay reads the fixed `c_prior_reviews.txt`, never a mutable catalogue.

## Native identity and inherited boundaries

Original DLL SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Factory100727c0 allocates36ch and stores vptr101b9dd8. The observed RTTI name is `.?AVCSlowerstuck@@`; COL101fbc6c, type descriptor1021da1c, CHD101fbc80 and base array101fbc90 establish direct CBaseMonster ancestry. Full chain: CSlowerstuck → CBaseMonster → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity. Each PMD=(0,-1,0), attributes64. Complete145-slot table is compared to parent101a4a3c; its end is101ba01c, followed by literal `models/tenslower2.mdl`.

There are **12 own overrides**, not a copy of the14 CZombie overrides:

| Offset | Target | Role |
|---|---|---|
|2c|10072f10|Spawn|
|30|10072e10|Precache|
|50|10072900|Classify|
|64|10073040|TakeDamage — four arguments/RET16, **not TraceAttack**|
|6c|10072c30|Killed|
|11c|10072920|HandleAnimEvent|
|170/174|100728e0/100728f0|Range predicates|
|1c0|10072f00|SetYawSpeed|
|1dc|10072bc0|IgnoreConditions|
|230|10072820|AlertSound|
|238|10072da0|PainSound|

Factory727c0, direct AttackSound72880 and export730b0 close the15 saved-body scope. Export `monster_slowerstuck`, ordinal704, is a JMP to727c0. No second alias is inferred from related monster names. TraceAttack60 inherits1008c4d0; Think134 inherits100c0430; MonsterInit13c inherits100c0200; death helper144 inherits100876d0. Thus the original CZombie-specific controller-jitter Think must not be copied into this class from the previous packet.

Save38/Restore3c inherit100c1ec0/100c19a0. All49 descriptors at10216e08 are pinned with type, name, offset, count and flags; the native Save count31h/table push is also pinned and existing prior contracts preserve full chain behavior. Names needed here: M208=`m_flFieldOfView`,224=`m_MonsterState`,304=`m_afCapability`,31c=`m_bloodColor`. Related B fields180=`m_afConditions`,228=`m_IdealMonsterState`,2ec=`m_afMemory` are descriptor-backed. M200 is not in this49-field table and its meaning is not invented here. Allocation tail bytes do not establish an own serialization field; the full inherited chain remains a separate dependency.

The original producer100af810 is captured as supporting native evidence: PUSH101cdca4/CALL100fc6c0/FSTP102267b0 at100afa2e/afa33/afa38 establishes `sk_zombie_health`; PUSH101cdcb8 atafa3e, CALLafa43, FSTPafa48→b4 establishes `sk_zombie_dmg_one_slash`; PUSH101cdcd0 atafa4e, CALLafa53, FSTPafa58→b8 establishes `sk_zombie_dmg_both_slash`. These zombie-named skill inputs are shared by this different RTTI class. Only health is read by C's primary bodies; B's attacks consume the damage values. Actual cvar defaults/difficulty resolution remain in the existing100fc6c0 contract, not hardcoded assumptions.

All14 intervals between the15 primary ranges were checked:13 nonempty padding intervals, one zero-length contiguous boundary at73040. No hidden executable gap exists inside this bounded sequence. This does not inventory code outside the sequence or prove whole-binary completeness.

## Precache10072e10

Thiscall(), plain RET, preserving ESI (other nonvolatile registers are untouched). Read V.model string_t at+b8. If nonzero, ADD32 it to G.stringbase+98; otherwise use `models/tenslower2.mdl` at101ba01c. No gore-byte, scale cvar or health check occurs. Invoke cdecl10116990(modelName), cleanup4. Its returned EAX is ignored even if zero. The apparent DWORD-pointer memory operand in alignment NOP instructions does not perform an actual data read.

Then six independent loops each start ESI=0, push the current table pointer, call cdecl10116a30(sample), cleanup4, increment ESI by4 and compare with unsigned JB. Exactly15 requests are made, in this order:

| Table | Count | Samples |
|---|---:|---|
|10212d28|3|slower/hammer_strike1.wav through3.wav|
|10212d3c|3|slower/hammer_strike_wall1.wav through3.wav|
|10212d34|2|slower/hammer_miss1.wav through2.wav|
|10212d0c|2|slower/slower_attack1.wav through2.wav|
|10212d14|3|slower/slower_alert10.wav,20.wav,30.wav|
|10212d20|2|slower/slower_pain1.wav through2.wav|

Table pointers are reloaded at each iteration after previous callbacks. The original does not cache a complete array before calling the resource helper. No return-value failure gate, local retry, sound playback or state write occurs. This body requests one model plus15 sounds; it does not request the head-gib/head-burst resources of the other CZombie class. Resource wrappers may apply existing dependency behavior, and resource availability is not demonstrated by these static calls. Return EAX is incidental and not treated as a stable success value.

## SetYawSpeed10072f00

Thiscall(), plain RET. `MOV EAX,[ECX+4]; MOV DWORD [EAX+b0],0; RET`. This unconditionally writes the **positive-zero float bit pattern** to yaw_speed, regardless of earlier value. No cvar lookup, integer truncation, branch, callback or angle update occurs. There is no local null-pointer guard. EAX happens to contain pev on return; no intended source-level return value is inferred. Fixtures check the whole modeled memory outside these four yaw bytes remains unchanged for signedzero, finite and non-finite initial values.

## Spawn10072f10

Thiscall(), plain RET. Aligned-frame prologue saves the incoming stack anchor in EBX and restores EBX/ESI/EBP and the original return marker. There are no stack arguments and no promised meaningful EAX status.

1. Save W in ESI; invoke its actual virtual30 Precache. After return reload W.pev and its model string_t. The custom/default selection is the same ADD32 rule as above, evaluated again after this callback. Push current V.edict+20c and selected name to engine SetModel cell10222f50, cdecl cleanup8. A callback can change the model field, pev or stringbase; this later model selection is not a cached value from before Precache.
2. Build exact local bounds **mins(-12,-12,0), maxs(12,12,72)**. These are literal IEEE32 bits, unrelated to a monster-scale cvar. Reload W.pev after SetModel and invoke cdecl1011a030(pev,&mins,&maxs), cleanup12. The zero SIMD value is spilled as16 stack bytes before the helper and reloaded after it, so normal caller-clobbered XMM registers cannot corrupt the comparison/view-offset zero.
3. Reload pev after Bounds and write solidV+10c=3; reload again and write movetypeV+108=4. Reload once more into ECX and write W+31c bloodColor247. Those repeated native loads are retained rather than falsely promising a single immutable pev for the whole wrapper.
4. Compare float V.health+164 with saved0 via UCOMISS/LAHF/TEST AH,44h/JP. **Only ordered ±0 health** loads the raw float32 skill value from102267b0 and writes it to health. Nonzero negative values, infinities and NaNs skip replacement. On the replaced path the code reloads pev again before subsequent writes; no sanitization or minimum-health clamp occurs. The skill itself can be negative orNaN and its bits are copied.
5. Write view_ofsV+178/+17c/+180=(+0,+0,28), then W208=.5, W224=0 and W304=340h. These are pre-inherited-init values. This Spawn does **not** call SetYawSpeed itself and does not locally write yaw_speed.
6. Reload W.vtable and invoke virtual13c (actual100c0200 MonsterInit), then unwind/RET without further state correction. Existing MonsterInit may change state, health, pev, scheduler or callbacks. The wrapper's listed defaults are not promised to remain final gameplay values after that boundary.

No allocation, local touch/think callback assignment, engine return check or cleanup on failed model setup exists in this body. Native dereference validity is assumed; synthetic fixture callbacks test fresh-read/order behavior without asserting those mutations occur in the actual game.

## Reproducible bounded checks

Run with Python3 and objdump on PATH from the repository:

```text
python -B -X utf8 analysis/server-slowerstuck/c_capture.py
python -B -X utf8 analysis/server-slowerstuck/c_fixtures.py
```

Fixtures re-open the SHA-pinned PE, map its sections independently, freshly decode the exact three complete ranges, compare all instruction bytes/text and verify every raw/source/dependency pin and fixed REVIEW presence. They subclass immutable native_vm.py SHA2567e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6, adding only needed local128-bit SIMD/move/unpack/float-compare and unsigned-JB handling. The common VM is unchanged. External resource/model/bounds/Precache/MonsterInit calls are explicit named mocks, with volatile integer/XMM clobbering and no target execution. Unrecognized calls fail.

Result: **PASS91 cases /6,684 decoded steps /140 of140 instruction addresses**; no missing primary instructions. Cases:17 Precache cases (ignored returns, default/custom/negative/wrapping string_t, fresh array/iteration pointers), six isolated yaw memory-write cases,63 Spawn model/health/skill combinations, three callback pev swaps, a fresh stringbase case and a last-MonsterInit mutation case. Assertions check literal bounds, exact request order/count, orderedzero/NaN health, saved SIMD zero across callback clobbers, absence of yaw writes in Spawn, pre-init state and surviving final callback changes. Every exit checks nonvolatile registers, original ESP/return marker and zero x87 imbalance.

This proves finite decoded-instruction behavior for these modeled cases, not exhaustive state/path equivalence, actual rendering/audio/resource loading, arbitrary corrupt pointers, callback object destruction, unmasked/nondefault FP modes, inherited helper execution or playable reconstructed sources. No credit is assigned by capture metadata; only these three primary saved-function notes are candidates for the later guarded root import after independent peer review.
