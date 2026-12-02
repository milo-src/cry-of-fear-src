# Trigger hurt, radiation and ViewEntity bridge — PASS214

Static reverse of original server hl.dll, SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Six previously pending saved C files, complete native bodies. No execution,
game changes or source-port claim. P/H are private player/trigger objects;
V=object.pev at +4, E=edict, E.entvars=E+80h. All offsets hexadecimal.
Provider C is retained unmodified, including its wrong factory control flow
and missing TakeHealth argument. ASM and independent PE verification decide ABI.

## 0x10108430 — GetClassPtr_CTriggerHurt

Cdecl(entvars*), plain RET, returns the existing or allocated private pointer in EAX. Allocates 180h bytes and binds CTriggerHurt vtable101e1774 and pev; native failure paths are not safe nullable returns.

If input V is NULL, calls CreateEntity[10222f9c], uses returned E+80 only when E is nonnull. Afterwards unconditionally reads V+20c; failed CreateEntity therefore reaches a null-derived read. Nonnull E with E.private7c returns that private pointer unchanged: no RTTI check, reinitialization, vptr/pev rewrite or allocation. Otherwise PvAllocEntPrivateData(E,180h), even if E itself is NULL. Nonnull allocation receives vptr then pev. Allocation NULL executes XOR EAX,EAX followed by MOV [EAX+4],ESI; not a successful NULL return. Ghidra's iRam00000004 assignment on the existing-private path is a decompilation error; native jumps directly to epilogue at10108489.

RTTI COL102016e8 → type1021f9c8 → .?AVCTriggerHurt@@. Checked vtable: +4=10017110, +8=1000e1f0, +24=1000dac0, +2c=10110de0 Spawn, +30=1000df90, +38=10102b20, +3c=10102890, +d0=1000db80. This does not claim that every inherited slot or all private fields are understood. New allocation performs only the two observed explicit stores; engine allocator initialization is external.

## 0x10115ee0 — trigger_hurt_ExportFactoryThunk

Export trigger_hurt, ordinal783, is exactly five native bytes: tail JMP10108430. It preserves the caller's cdecl argument/return frame and returns through the factory.

Saved C expands the factory algorithm under the export name. There is no second native allocation body at this entry, no Spawn call and no additional check. Both saved records count separately in the existing corpus; the thunk is not a second gameplay implementation.

## 0x10110de0 — CTriggerHurt_SpawnBindTouchUseAndRadiation

Thiscall H, no stack arguments, plain RET. Calls InitTrigger1010ba80, binds HurtTouch, optionally binds ToggleUse and RadiationThink, applies start-off solidity, then relinks the original origin.

Order: InitTrigger(H); H+7c=1010b700; H+80=(V.targetname1d0!=0 ? 10112f60 : NULL). A nonzero string_t is sufficient; contents are not tested. If DWORD H+178 &40000h, H+78=1010f100, RandomFloat(0.0f,0.5f) from engine slot91/ST0 is rounded to float32 and passed to H.virtual8. Vtable8=1000e1f0 forwards delay plus second argument0 to virtual4=10017110. Scheduling has its own entity-time/parent rules; do not replace it with an unconditional direct nextthink write. Without damage bit40000, this body does not clear an already installed Think callback.

Then spawnflags byte &2 sets V.solid10c=0; otherwise this body leaves InitTrigger's value. Both paths call10119fe0(H,&V.origin8). InitTrigger's confirmed model/showtriggers behaviour remains its prior contract; start-off does not undo its effects mask or clear Touch/Use/Think. In particular radiation scheduling occurs before start-off handling and there is no solid/active test inside RadiationThink. Parent scheduler and engine execution are external.

## 0x10112f60 — CBaseTrigger_ToggleUseSolidAndForceRetouch

Thiscall H with four Use arguments, RET10h. Ignores activator, caller, useType and value: every call toggles solidity, independently of ON/OFF/SET requests.

V.solid10c==0 → write1 (SOLID_TRIGGER), then G.force_retouch+8=float32(old+1.0f), then10119fe0(H,&fresh V.origin8). Any nonzero solid becomes0 and also relinks, without increasing force_retouch. No ShouldToggle, spawnflag, health, cooldown or touch-callback change. The global float addition is not an integer counter increment. Symbol/export ordinal332 establishes the original CBaseTrigger::ToggleUse ABI; inherited uses outside trigger_hurt need their own caller analysis.

## 0x1010b700 — CTriggerHurt_HurtTouchDamageHealAndViewReset

Thiscall H, one entity T argument, RET4; original exported HurtTouch ordinal144. Filters damage eligibility, applies CoF pre-damage death-view flags, enforces SP/MP contact timing, calls damage or healing, updates timers and optionally fires targets.

No NULL guards on H/T/pev. Ordered T.V.takedamage170 == +0/-0 returns; NaN passes the equality gate (assuming FP execution continues). Spawnflags20h rejects T.virtuald0()==0; flag8 rejects nonzero result. Calls are fresh, not cached. With a stable IsPlayer result both flags exclude all entities. Then independently calls virtuald0 again, and nonzero → factory100125e0(T.pev); nonnull returned P enables the CoF additions.

Before rules/timers: if H.V.iuser1(+248)!=0 and ordered H.V.dmg1e4 >= P.V.health164, writes BYTE P+1f2a=1 (native name m_bNoDeadFade). Then fresh trigger pev if that store happened; if H.V.iuser2(+24c)!=0 and the same ordered full-dmg >= health condition, calls10117180(P.V.edict,P.V.edict). This clears ModelAttach, caches self index and calls engine SetView as documented in the bridge below. Threshold uses full dmg, whereas actual hurt below uses HALF dmg. Therefore this is not proof of a lethal hit: e.g. dmg100/HP75 meets the extension condition but nominal damage is50. Flags/view changes can happen even when a later cooldown check rejects damage. No reset of m_bNoDeadFade here. NaN in either comparison skips that extension.

If rules10222ee4 is NULL or virtual20 returns0 (SP path), reject only when ordered dmgtime>now AND now is not ordered-equal to pain_finished. An equal timestamp allows another hit. Unordered dmgtime/now takes the accepting JBE path; unordered pain_finished with a future dmgtime takes the rejecting parity branch. Preserve these native predicates rather than the C's usual <= rewrites.

MP path: when dmgtime<=now OR comparison is unordered, clear V.impulse188=0; if fresh T.virtuald0()!=0, IndexOfEdict(T.V.edict) and OR bit 1<<((index-1)&31). No index range check: 1 and33 collide,0 selects bit31. Otherwise dmgtime is strictly future: ordered now==pain_finished bypasses the mask completely, including for nonplayers. If timestamps differ or unordered, a nonplayer returns; a player already in the mask returns, else OR its bit and continue. The mask is shared by this trigger, not a per-player timer. Same-timestamp accepted touches can repeat and do not necessarily mark another player's bit. Acceptance later extends dmgtime for every accepted entity.

Compute amount=float32(double(V.dmg)*0.5). Before branching, push DWORD H+178 (damage-type mask) and a float argument slot. Ordered amount<0 calls T.virtual68(-amount,mask), using sign-bit XOR; **two arguments**, although saved C shows one. Otherwise, including NaN and -0, call T.virtual64(inflictor=H.pev,attacker=H.pev,amount,mask). Both results ignored. Virtual implementation, resistances and actual health changes are external. No clamp, minimum damage, alive test or success-dependent target firing.

After the virtual call, read fresh G.time and write fresh H.V.pain_finished204; read time again and set dmgtime1e8=float32(double(now)+0.5). Then only if V.target1cc!=0: spawnflags10h requires fresh T.virtuald0()!=0, otherwise return AFTER damage/timers. Call10102930(this=H,activator=T,useType3/TOGGLE,value0.0). Afterwards reread spawnflags; bit1 clears target string_t to0. This does not delete trigger, clear killtarget or cancel delayed target work. Target-only-once gates target firing, not future damage. No callback lifetime/reentrancy safety is added by this body.

## 0x1010f100 — CTriggerHurt_RadiationThinkNearestPVSRange

Thiscall H, plain RET, original exported RadiationThink ordinal233. Temporarily centers its visibility query, finds one engine-selected client, lowers that player's geiger range, then requests another update after0.25 seconds.

Save all12 bytes of V.origin8 and V.view_ofs178. Replace origin with float32((absmax+absmin)*0.5f), independently rounded SSE add and multiply per axis. View offset is multiplied componentwise by +0.0f, not assigned literal zero: signed-zero and NaN/infinity semantics remain. Call FindClientInPVS[10222f8c](H.V.edict), then restore saved origin and view_ofs using fresh H.pev before testing returned E. No SetOrigin/relink during this temporary override. A callback change to those fields is overwritten by the restore; this is not exception-safe code.

E!=NULL and EntOffsetOfPEntity[10223060](E)!=0 are the gates. The second call is **EntOffsetOfPEntity**, not IndexOfEdict or a private-data query. Then factory100125e0(E+80); returned P is not NULL-checked before eventual P24a0 access. No local IsPlayer/alive/team/suit/distance-radius check or scan of all clients; FindClientInPVS chooses one candidate with engine semantics still external.

After the callback, compute fresh centers from H.pev.absmin(c4,c8,cc)/absmax(d0,d4,d8) and E+(144,148,14c)/(150,154,158). Subtract coordinates as float32, square each, sum Y²+X² then Z² with float32 rounding. Convert the sum to double, use SQRTSD (negative ordered sum alone calls1016be90 fallback), then round result to float32. If ordered old P24a0 >= distance, write distance; equal writes again, NaN comparison skips. No clamp or normalization of a bad existing range.

All ordinary branches end with H.virtual8(0.25f), including no PVS client or zero entity offset. No solid/start-off gate. P24a0 is the producer for the geiger sender already described in server-player-environment: sender quantizes range, conditionally sends Geiger and probabilistically resets range. RadiationThink neither emits a sound nor sends Geiger directly, and does not apply radiation damage itself. Contact HurtTouch owns damage; Think scheduling and engine client selection remain separate.

# ViewEntity bridge (bounded support, no claim of complete PostThink)

Registration100e64de..100e64f8: RegUserMsg("ViewEntity",-1), returned runtime ID stored102265a8. This is a variable registration, not a fixed2-byte declaration. Parent registration gate is already documented by LinkUserMessages; no new unconditional registration claim.

10117180 has the already-reviewed order ModelAttach SHORT-1/BYTE-1 → factory player → IndexOfEdict(view) → full32-bit P2038 m_iViewEntIndex → engine SetView(original client,view). Client receives the index separately, not from this helper directly. Two native PostThink blocks100ee6fe..100ee746 and100ef068..100ef0b0 compare DWORD P203c with P2038. If different: MessageBegin(MSG_ONE1,[102265a8],NULL,P.V.edict), WriteShort(P2038), MessageEnd, then P203c=fresh P2038. No local entity-index range or message-ID guard. Comparison/cache are32-bit; wire payload is one SHORT. Client10071af0 decodes signed16 into HUD31c0/global1018d280; bridge to client10072710 is now explicit.

Cache is updated AFTER MessageEnd with a fresh value, not necessarily the value read before WriteShort if a callback mutates it. A second send block does not guarantee two packets: unchanged cache skips it; intermediate changes can produce another send. These bounded blocks do not establish all paths reaching them, initial P203c/reset state, all P2038 aliases or full PostThink behaviour. Engine delivery/sign/truncation implementation and actual view alignment are not runtime-verified.

# Queue and evidence limits

- Closed six previously pending records: factory, export thunk, Spawn, ToggleUse,
  HurtTouch, RadiationThink. Their callbacks, return cleanup, timing and FP branches
  are native-backed. Other original REVIEW cards remain unchanged.
- Newly connected: hurt iuser2 → SetView/cache → two PostThink sends → client decoder;
  radiation producer → existing geiger sender. Follow contract links for dependencies.
- No ASCII or UTF-16LE `follownext`/`specmode` occurrences in this exact server DLL.
  This is a whole-file literal observation, **not** absence of functionality: engine
  parsing, generated strings and arbitrary dispatch remain untraced. Client ordinary
  ServerCmd path versus spectate-only local selection must not be conflated.
- Remaining: inherited trigger KeyValue/Save/Restore and fields178/17c lifecycle,
  full camera callers/teardown, ViewEntity index/cache reset aliases, engine command
  dispatch and PVS selection, all other pending corpus records and runtime parity.
- The six C files were already present. They reduce pending by6, do not add C files,
  and are static analysis rather than recovered compilable original sources.
