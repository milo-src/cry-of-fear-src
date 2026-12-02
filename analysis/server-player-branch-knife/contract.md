# Player branch/knife hit resolution and surface decals

Pass187. Static original hl.dll only. Eight new primary bodies, eleven unchanged full support bodies. No game execution, source reconstruction or runtime-equivalence claim. P=CBasePlayer, V=[P+4], G=[10223188]; hexadecimal addresses/offsets. Four hit bodies are exported thiscall methods with no stack arguments and plain RET; EAX is not a defined success value. This packet continues the actual player destinations of the four 15-byte wrappers in server-dual-deferred-actions, rather than counting Ghidra-inlined wrapper C as independent hit algorithms.

## Shared hit pipeline

After the per-variant prelude, MakeVectors10119320(V+74 v_angle) calls engine slot19; P.virtual228 writes start into a local12-byte output. Raw CBasePlayer vptr101a4da8/RTTI pins slot228=100e01e0, whose concrete implementation writes float32(view_ofs+origin) and RET4. The callers consume the output buffer, not EAX. Forward is read from fresh G+28/2c/30 AFTER this callback. End components are float32(start+float32(forward*reach)), no normalization.

TraceLine1011a800(start,end,0,currentPlayerEdict,&trace) ignores the player but passes engine noMonsters=0. Knife variants next apply their view impulse even on a miss, before examining trace.fraction. COMISS(fraction,1)/JB skips hull for ordered fraction<1 AND unordered NaN. Ordered fraction>=1 invokes TraceHull1011a7e0(start,end,0,3,currentPlayerEdict,&trace). Hull result must satisfy ordered fraction<1: COMISS(1,fraction)/JBE rejects equal,greater,NaN. Initial NaN skips hull but is rejected by the common final check; masked-exception behavior is stated, no FP trap configuration is changed.

For a successful hull result, resolve trace.pHit; when NULL call engine PEntityOfEntOffset(0) at1022305c. If edict/private+7c absent OR private.virtualc0 returns nonzero, call100df820(start,&trace,mins(-16,-16,-18),maxs(16,16,18),currentPlayerEdict). ECX is supplied but unused by this RET14 helper. Its extended ray/eight corners and whole56-byte replacement are already documented in server-punch-resolution. Afterward copy trace.endPos into local end. The final ordered fraction<1 gate applies to both line and hull paths. No local allsolid/startsolid gate; engine fills an initially uninitialized TraceResult.

On accepted hit, resolve pHit/private again, including world-offset fallback. When private exists: ClearMultiDamage1011c070; victim.virtual60(attackerPev,damage,forward BY VALUE12 bytes,&trace,0x04001000); ApplyMultiDamage1011b8f0(freshPev,freshPev). There are seven DWORD stack arguments to virtual60, not a forward pointer or only the two arguments shown by Ghidra. Forward and skill damage are reread AFTER ClearMultiDamage; the vector can differ from the one used to compute end if callbacks changed globals. Apply does not clear the accumulator. Damage is dynamic, not a fixed guessed number: server-skill-refresh binds10226848=sk_cof_branch,1022683c=sk_cof_switchblade,10226840=sk_cof_2switchblade.

Only AFTER damage, choose effects: first victim.virtual50 result0 selects environment; otherwise call virtual50 AGAIN and result1 selects environment; all other second results take body effects. This is not a single cached classification, and it does not test damage acceptance, health loss or death. Missing edict/private also selects environment. Saved victim pointer is reused after callbacks without lifetime revalidation. Individual derived callbacks and engine collision semantics remain separate boundaries.

All ScreenShake arguments below are (currentV.origin,amplitude,frequency,duration,radius). They are calls to10119de0, whose ground/client/radius gates may suppress actual messages. All ordinary sample sends use100fc9f0(currentPlayerEdict,channel1,sample,1.0,0.8,0,pitch); sound emitter policy may alter effective volume. No hit body clears Think, sets cooldowns, spends stamina, checks equipped item/alive/pressed input, or schedules another hit. Admission/timing is owned by callers, as pinned in the prior packet. Damage pipeline does not prove complete weapon/client behavior.

## 0x100e6e90 — CBasePlayer_MeleeHitThinkBranch_Resolve40

Разрешает попадание веткой на дальности40: line/hull trace, skill damage, звук удара и отдельные последовательности тряски для цели и поверхности.

Export ordinal179, no-argument thiscall/plain RET. Shared pipeline above applies with reach40.0 (raw101ab670), damage float[10226848]=sk_cof_branch. There is NO initial vocal helper, swing sound or view-impulse100f91b0 call in this body. After MakeVectors and eye-position callback, end uses fresh forward; hull3 fallback and refinement use the same bounds as knife.

After ClearMultiDamage→victim.virtual60(mask04001000,forward by value)→ApplyMultiDamage, two distinct virtual50 calls select body/environment. Environment (including missing private) first calls ScreenShake(origin,2,.25,.15,2), then RandomLong(-10,10). Body skips that first shake but makes the same RandomLong(-10,10). Both converge to channel1 weapons/branch/branch_hit.wav, pitch=100+returnedRandom, then ScreenShake(origin,2,.25,.1,2). Thus environment receives two shake calls in order, body only the final one; final amplitude is2, not the punch handler's1. No decal helper and no P1f08 update. Miss exits without impact sound/shakes/damage. Effective audio/camera output depends on shared helpers.

The ordered-final-fraction gate rejects NaN after the initial JB hull bypass. Damage and current V/edict/forward are fetched at their native points, not cached from swing scheduling. No local hit-success boolean or Think cancellation. See shared pipeline for full trace/ABI/null/classification behavior, and server-dual-deferred-actions for main-player Think versus right event10 callers.

## 0x100e80b0 — CBasePlayer_MeleeHitThinkSwitchblade2_Resolve32

Разрешает второй вариант попадания ножом: дальность32, отдельный skill damage, импульс камеры и условное увеличение счётчика игрока.

Export ordinal190, no-argument thiscall/plain RET. Prelude always invokes100f5db0(P) swing vocal selection, then emits weapons/switchblade/switchblade_swing.wav on player channel1,volume1,attenuation.8,flags0,pitch100. These occur before MakeVectors/eye-position/TraceLine. After the initial line trace, before any fraction test,100f91b0(P,-4,1,0) applies the view impulse; in its local branch this means vuser3 delta(+80,+20,0), whereas multiplayer-rules branch sends the original triple as event parameters. No actual view-angle equivalence is asserted.

Shared pipeline uses reach32.0(raw101a9728), hull3/refinement, and damage float[10226840]=sk_cof_2switchblade without multiplier. On body effects: ScreenShake(origin,1,.25,.1,2) FIRST; RandomLong(0,1); exact result1 selects switchblade_hitbody1.wav, every other result selects hitbody2.wav; emit channel1 with pitch100. Then victim.virtual70 must return exact0xf7. Only then signed P1f08<10 increments P1f08 by1. Negative counter values increment as well; values>=10 are left unchanged, not clamped back to10. No kill/health/damage-success condition is checked here. Prior server-monster-death identifies virtual70 as BloodColor; 0xf7=247 is BLOOD_COLOR_RED in the pinned header. Exact meaning/consumers of P1f08 remain separate.

Environment effects: ScreenShake(origin,2,.25,.15,2), then1011c0c0(&trace,5), then RandomLong(0,1), exact1→switchblade_hitwall1.wav else hitwall2.wav, then channel1 sound pitch100. No counter update on this path. Decal helper can decline the surface, but random and wall sound still follow. Initial swing/vocal/view impulse still occur on a trace miss; accepted hit is required for subsequent damage/impact effects. Shared pipeline covers NaN/null handling, by-value damage ABI and callback ordering.

## 0x100e8440 — CBasePlayer_MeleeHitThinkSwitchblade3_Resolve32Scaled

Разрешает третий вариант удара ножом: урон второго варианта умножается на1.5, импульс камеры сильнее, а счётчик увеличивается без проверки virtual70.

Export ordinal192, no-argument thiscall/plain RET. Always vocal100f5db0 then channel1 switchblade_swing.wav(1,.8,0,100), before MakeVectors/eye-position. Same32-unit shared trace pipeline. Immediately after TraceLine,100f91b0(P,-15,12,6) runs even on miss; helper local branch adds(+300,+240,+120) to native vuser3, event branch sends unchanged(-15,12,6). These are not direct punchangle stores.

Damage reads float[10226840]=sk_cof_2switchblade, converts to double with CVTPS2PD, MULSD literal1.5@101a1e88, then CVTPD2PS to float passed to virtual60. Preserve this arithmetic path and surrounding Clear/Apply order. No local cap or minimum. Body/environment selection still invokes virtual50 twice as described above.

Body: ScreenShake(origin,1,.25,.1,2)→RandomLong(0,1)→exact1 hitbody1 else hitbody2→channel1 emit pitch100→signed P1f08<10 then increment. Unlike variants1/2 there is NO victim.virtual70 call or0xf7 check. Environment: ScreenShake(origin,2,.25,.15,2)→1011c0c0(trace,5)→RandomLong(0,1)→exact1 hitwall1 else hitwall2→emit. No counter update on environment or miss. Do not normalize these differences when reconstructing a shared helper; whether intentional is not established by static evidence.

## 0x100e87d0 — CBasePlayer_MeleeHitThinkSwitchblade_Resolve32

Разрешает обычный удар ножом: вероятностная реплика, базовый skill damage, импульс камеры и эффекты попадания с собственным порядком вызовов.

Export ordinal194, no-argument thiscall/plain RET. First RandomLong(1,10); signed result<=7 invokes100f5db0(P), >7 skips it. With the engine's usual inclusive range this is7of10; the native branch also admits out-of-range negative results. No switchblade_swing.wav emission here: dual caller already has its own sound; other callers must be traced individually. After MakeVectors/eye-position/TraceLine,100f91b0(P,2,-5,0) occurs before fraction tests, even on miss. Local helper delta is(-40,-100,0); event mode sends(2,-5,0).

Shared32-unit line/hull/refinement path; damage float[1022683c]=sk_cof_switchblade. Body effects ORDER differs from variants2/3: RandomLong(0,1)→exact1 hitbody1 else hitbody2→emit channel1 pitch100→ScreenShake(origin,1,.25,.1,2)→victim.virtual70==0xf7→signed P1f08<10 increment. Native re-reads current player pev after RNG/sound for later arguments. No implicit successful-kill check.

Environment: ScreenShake(origin,3,.25,.15,2), then1011c0c0(trace,5), RandomLong(0,1), exact1 hitwall1 else hitwall2, channel1 sound pitch100. Its environment amplitude is3, not2 as in variants2/3. No counter update here. Trace miss still consumed the initial probability RNG, possible vocal helper RNG/sound, and view impulse; no impact effects follow. Shared pipeline documents exact FP/null/vector ABI and lack of own Think/timer/stamina gates.

## 0x1011c0c0 — ImpactSurface_SelectDecalPolicy

Проверяет поверхность попадания и выбирает тип декали и способ её отправки по числовому виду атаки.

Native cdecl(TraceResult*,kind), plain RET; not thiscall, no defined status. First101191d0(trace.pHit) must return nonzero; then trace+0c fInWater must be exact0. Check edict+18c==4 (solid BSP) OR edict+188==13 (movetype PUSHSTEP), using entvars base+80 and offsets10c/108. These are native direct field checks, not private.virtualc0. The emitted null-address alternatives108/10c are unreachable in normal execution because the preceding pure validity helper rejects NULL; don't present them as a supported NULL fallback. No own fraction gate; downstream sender has one.

Resolve private for decal selection only if pHit nonNULL AND engine EntOffsetOfPEntity(pHit)@10223060 returns nonzero. Thus world edict offset0 keeps entity=NULL even if it has private data, and selector1011c090 uses random default. After nonzero offset reread trace.pHit, with PEntityOfEntOffset(0) fallback if that pointer changed during engine callback, then private+7c. No type/lifetime guard after callbacks.

kind5→selector(entity,mask0x80)→101180b0(trace,returnedDecal), ordinary world/entity decal. kind6→selector(entity,mask0x02000000)→10118c20(trace,returnedDecal), gunshot decal message. ALL other kinds, including9 and negative values,→selector(entity,2)→10118c20. The native SUB3 in the default path has no tested result; it is not an extra kind9 condition. The selector result is used as signed table index downstream; helper itself does not validate it.

No local material/sound/damage/RNG beyond delegated selector, no local mutation of TraceResult, no explicit spark send. The knife callers always pass5; they still emit their wall sounds after this helper returns, even if validity/water/surface gates rejected decal output. Ordinary sender101180b0 is pinned unchanged: it has its own fraction/index/virtualc0/network rules.

## 0x101191d0 — Edict_IsNonFreeAndNotKillMarked

Возвращает полный0/1 для edict: указатель существует, free равен0 и флаг удаления не установлен.

Native cdecl(edict*), plain RET. NULL returns EAX0 without dereference. Any nonzero DWORD[edict+0] returns0. If DWORD[edict+228]&0x40000000 is nonzero, return0; otherwise full EAX1. Native layout has entvars atedict+80, flags atpev+1a8; header FL_KILLME=1<<30 corroborates mask. It does NOT require private data, positive health, entity index>0, nonworld object, model, or a particular solid type. No stores/callbacks. This predicate is eligibility/lifecycle checking, not proof of pointer validity or player alive status.

## 0x1011c090 — DamageDecal_EntityVirtualOrRandomDefault

Возвращает индекс декали через virtuala4 объекта либо engine RandomLong(0,4), когда объекта нет.

Native cdecl(entity*,damageMask), plain RET/engine tail. NonNULL: ECX=entity, push unchanged damageMask, call[entity.vtable+a4], preserve returned full EAX. No validation of the returned signed index, object type or mask. NULL: overwrite original caller argument slots at[ebp+8]=0,[ebp+c]=4, pop EBP, JMP[102230b0] engine RandomLong. This preserves original return address and cdecl caller cleanup; it is not a jump table, and the original damageMask is ignored on this path. Returned EAX from RNG remains the decal index, despite Ghidra's void signature. RNG0..4 replaces absent-object policy, not a generic clamp for a virtual result.

## 0x10118c20 — GunshotDecalTrace_PASMessage

Отправляет клиентам в PAS temp-entity сообщение109 с координатами попадания, индексом edict и индексом декали.

Native cdecl(trace*,signedTableIndex), early plain RET or successful tailJMP engine MessageEnd. If signedTableIndex<0, return before reading trace; else signed resolved=DWORD[1021b944+tableIndex*8], return if resolved<0. No upper-bound check on index, no clamp on resolved. Then UCOMISS fraction,+1 / LAHF / TEST44 / JNP rejects ORDERED exact1.0 only; NaN,negative or>1 can pass this helper. It does not duplicate caller validity/water/surface checks, does not reject null hitEdict, and does not call private.virtualc0.

MessageBegin@10223000(MSG_PAS5,SVC_TEMPENTITY23,&trace.endPos,NULL), WriteByte109(TE_GUNSHOTDECAL), three WriteCoord(floattrace+14,+18,+1c), IndexOfEdict(trace.pHit)@10223064, CWDE of low16 then WriteShort(signedLow16), WriteByte(full cached resolved argument), tail MessageEnd@10223004. Engine WriteByte determines byte encoding; no high-decal variant/subtract256 path in this body. Position components and pHit are read successively after earlier callbacks, not snapshotted. Resolved index is cached before MessageBegin. No explicit ricochet sound call here; header describes client temp-entity behavior, which is not independently proven by this server sender.

SVC/TE/PAS names corroborated by pinned header, engine slot binding by pinned eiface and prior server-client-effects evidence. Runtime decal-table initialization and receiver behavior remain external. The ordinary sender101180b0 used by knife kind5 is different: broadcast world/entity codes and its own private/low16/high-index policy; these senders must not be merged as identical output.

# Navigation and open work

Completed here: four full player hit targets previously queued in Pass186 plus four surface/decal helpers, with comparisons against originals. Shared support cards remain unchanged. The earlier packet's pending-target sentences are historical snapshots superseded by this packet and current WORKBOARD/TOPICS. Continue with concrete dual firearm actions, alternative knife attack producers/caller timing, consumers/naming of P1f08, derived TraceAttack/Classify/DamageDecal policies, client message/event handling and runtime parity. Do not infer completion of all melee weapons or all game functions from these eight bodies.
