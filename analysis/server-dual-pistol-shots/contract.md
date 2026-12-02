# Dual Glock, P345 and revolver shot contracts

Pass188. Three full new primary C/native bodies, six full unchanged support bodies. Original hl.dll only; static analysis, no target execution, game changes or runtime parity claim. W=CDualWeapon, P=[W+160], V=[P+4], WV=[W+4], G=[10223188], R=global102118c0. All offsets hexadecimal. Primary route reads W204 and passes1; secondary reads W200 and passes0. Raw native route/remap tables bind IDs3/7/21 to10032330/10033c90/10035050. These names are analysis labels supported by routes and fire sound literals, not recovered source filenames.

## Shared mechanics and ABI

All three entries: ECX=W, one stack DWORD mode, only its low BYTE matters, RET4. BL snapshots that byte after preliminary state/flags gates and keeps it for the rest of the call. Later the original stack argument slot is reused for temporary float data: Ghidra's `_param_1` assignments do NOT change hand selection. Unlike VP70's repeatedly read W1fc mode, these bodies never change mode after callbacks. Owner/pev/ammo/IDs/times are nevertheless reloaded at specific points; a fixed hand does not imply a fixed player pointer.

Common entrance order: W128==0, DWORD[102119d0]=R110==0, V.flags lacks40000h and contains200h, then snapshot mode and P22b0 latch. Mode!=0 requires bit1(mask1), selected attack W1cc and signed P5dc>0. Mode0 requires mask800, selected W1d0 and signed P5e0>0. Attack-deadline COMISS(deadline,now)/JA rejects only ordered future; equal and unordered pass under masked FP exceptions. No alive/active-ID/health/stamina/W140/null-owner guard here. No local clear of P22b0. Waterlevel3 is tested after ammo succeeds. Empty/water policy differs below.

Successful shot first ejects a shell BEFORE refreshing MakeVectors: velocity uses existing G.right40/44/48*220 + G.up34/38/3c*200, then +G.forward28/2c/30*40, with separate float32 MULSS/ADDSS operations. Shell position uses WV.view_ofs+WV.origin, then +forward*80, then mode!=0 MINUS right*20 or mode0 PLUS right*20. Source is weapon pev, not player pev. Float angle=WV+54, model index=W21c, mode1; cdecl1011cf70(position*,velocity*,angle,model,1),20-byte cleanup. Stack local addresses swap roles between branches; callers still pass position first, velocity second. This helper sends a client shell message, not a locally allocated shell entity; upstream basis freshness is intentionally preserved.

Only mode0 sends Particle after shell: MessageBegin(1,id[10226490],NULL,currentPlayerEdict), WriteShort(IndexOfEdict(WV.edict)), WriteString("aurora/gunsmoke.aur"), WriteByte1, WriteString(10031f00(W,currentW200,0)), WriteShort0, MessageEnd. Mode!=0 skips it. IDs and owner are reloaded after earlier callbacks. Client visibility and resource execution are separate from server message emission.

Next apply100f91b0(P,x,y,z) using variant/hand-dependent triple below; then ScreenShake10119de0(currentV.origin,amplitude,frequency,duration,radius). The impulse helper sends the original triple as viewpunch event for nonzero rules.virtual20, else changes native vuser3 by(-20*x,+20*y,+20*z); it does not directly assign camera angles. Shake recipient/ground/radius gates may suppress actual output. Then100f2a50(P,5), fresh V.effects118|=2, MakeVectors10119320 on float32(V68+V74,V6c+V78,V70+V7c). These two angle vectors are read after the preceding effects, not before shell. P.virtual228(out source) supplies origin+view_ofs for concrete CBasePlayer;100dfea0(P,out direction,floatbits3e31d0d4) simply copies fresh G.forward and ignores its second parameter. There is no autoaim trace/normalization in that helper.

Bullet call10088ca0: ECX=fresh P, hidden output Vector*,count1,source BY VALUE3DWORD,direction BY VALUE3DWORD,spread BY VALUE W18c/W190/W194,distance8192(float46000000),kind3,tracerFrequency2,damage signed DWORD(mode!=0?W210:W218),attacker=fresh P.pev,seed=P2288. Total17 DWORD,callee RET44. Source/direction snapshots survive later owner changes; attacker/seed are loaded before the branch, while ECX owner is loaded immediately before the call. Returned spread vector is unused. Seeded helper ignores tracerFrequency; argument2 does not prove a tracer every second shot. Damage is integer field content, not float reinterpretation or a fixed numeric skill constant. Its producers and derived victim policies remain separate.

Immediately after bullet: fresh now ADDSS1→R.f0=102119b0 for mode!=0 OR W1d8 for mode0. Only that hand's idle timer is stored. Then ViewKnock100f9100(P,variantFloat), RandomLong(0,10) whose return value is unused but still consumes RNG. Fire PlaySFX10116a40 has eight DWORD args: path,operation0,byteArg1,Vector XYZ BY VALUE from player.virtual104,sourceP,sendToAll1; the source pointer is pushed before virtual104, and XYZ is written to the reserved stack local by that virtual call. Caller ADD ESP20h. Concrete player vtable pins104→1000d5a0 and228→100e01e0. Existing network PlaySFX contract defines multiplayer fanout; three-argument Ghidra display is incomplete.

When debit occurs, BYTE currentP21ea!=0 exempts ammo decrement; this does not bypass initial signed clip>0 gate. No repeat positive-clip check before decrement after callbacks, no clamp/refund, and only the fixed selected hand is decremented. Synchronizer10036540 walks inventory for BOTH hand IDs/counters; it is not just a decrement of the current inventory item. Interval helper10031dd0(currentW204 orW200) returns float in ST0; caller x87 FADD fresh now / FSTP selected W1cc/W1d0. Raw table pins unmodified ID3→float.2,ID7→float.25,ID21→float.9. Calls use freshly read ID, so callback changes can select a different interval. Variant-specific position of sync/cooldown/sound/animation is retained below.

Mode!=0 animation uses10038f10(R,currentP,sequence), which writes P418 then DualAnim; mode0 uses W.virtual198(sequence,1,0). Mode!=0 also sends DualFlash MessageBegin(1,id[10226614],NULL,currentPlayerEdict),WriteByte0,End; mode0 does not. No body schedules burst Think/R118, cancels existing callbacks or emits a general PlaybackEvent shoot call. Input dispatch, client-side effects and cancellation must not be inferred solely from this server trace.

## 0x10032330 — CDualWeapon_GlockShootByHand

Исполняет одиночный выстрел Glock выбранной рукой, включая собственную обработку пустого магазина и воды, отдачу, расход патрона и анимацию последнего выстрела.

Shared low-byte BL snapshot, gates, shell/smoke, bullet17-DWORD ABI and mode-dependent messages apply. On selected clip<=0, immediately call W.virtual190, then selected W1cc/W1d0=float32(double(freshnow)+0.8). No separate R.ec/W1b0 throttle, no idle timer update on this branch. Existing deadline gate controls admission. Raw CDualWeapon vptr101ad704+190→1011e4a0 chooses empty or noclick sample from W1b4 and clears that latch; a virtual call is not a guarantee of audible click.

With ammo>0 and waterlevel3: call virtual190, compute float32(double(freshnow)+0.25), then mode!=0 writes SAME float firstR.f0 thenW1cc; mode0 firstW1d8 thenW1d0. No shell, recoil, bullet, debit or fire-sound on these returns. This differs from P345/revolver's W1b0-only water throttle.

On real shot, recoil helper gets(mode!=0?+6:-6,2,2), confirmed by raw6/-6 constants and stack placement at10032763..10032778. Local vuser3 deltas are(-120,+40,+40) or(+120,+40,+40); multiplayer event keeps original triple. Fresh V.flags4000 set→ScreenShake(origin,2,.1,.1,2), clear→(origin,5,.25,.15,2). W19c is NOT assigned in this body, unlike P345/revolver. Bullet uses the shared spread and kind3 plus hand-selected damage.

Post-bullet order: selected idle now+float1→ViewKnock5.0→unused RandomLong(0,10)→conditional selected ammo decrement→PlaySFX weapons_new/glock/glock_fire.wav→10036540 inventory sync→fresh P2298=1→fresh P22a0=float32(double(now)+.2). Sound therefore observes the post-decrement counter under ordinary callbacks, whereas the other two fire sounds precede debit. Callback side effects and owner reloads remain possible.

Then mode!=0: read fresh P5dc; exact0 chooses sequence3, any nonzero (including negative) chooses2 via NEG/SBB/ADD3; send DualAnim; read freshW204→interval+freshnow→W1cc; send DualFlash0. Mode0: freshP5e0 exact0 sequence3 else2; W.virtual198(seq,1,0); freshW200→interval+freshnow→W1d0; return. Thus both animations precede their cooldown calculation, and inventory sync precedes both. Dynamic ID3 interval is float32.2, not empty-delay double.8. No burst counter/reset or Think store.

## 0x10033c90 — CDualWeapon_P345ShootByHand

Исполняет одиночный выстрел P345 с разными ограничителями пустого магазина для рук, собственными параметрами отдачи и порядком синхронизации боезапаса.

Shared entrance and successful-shot pipeline apply. Mode!=0 empty clip: strict ordered now>R.ec=102119ac required; equality/unordered returns. If passed, W.virtual190 then R.ec=float32(double(freshnow)+.25), leaving selected attack/idle timers unchanged. Mode0 empty clip: strict ordered now>W1b0; then virtual190 and W1b0=float32(double(freshnow)+.8). Waterlevel3 for EITHER mode goes to this SAME W1b0/.8 path, using the now snapshot already read for selected deadline. No shell/bullet/ammo debit on dry/water returns. These empty-throttle clocks are shared external state, not per-call reset values.

Real-shot recoil100f91b0(P,mode!=0?+10:-10,4,4). Local vuser3 deltas(-200,+80,+80) or(+200,+80,+80); event mode preserves triple. Fresh flags4000 set→ScreenShake(origin,5,.2,.15,2), clear→(origin,6,.35,.15,2). After source/direction helpers and before bullet args, W19c=floatbits5.0(40a00000). This is a separate field store, not directly the shot's damage or replacement for spread vector W18c/190/194.

Post-bullet: selected idle now+float1→ViewKnock8.0→unused RandomLong(0,10)→PlaySFX weapons_new/p345/p345_fire.wav→freshP2298=1→freshP22a0=float32(double(now)+.2)→conditional selected ammo decrement. Then fresh selected ID→interval+freshnow→selected attack deadline, THEN10036540 sync. With unchanged ID7 interval isfloat.25.

Only after cooldown and sync: fresh selected ammo exact0→sequence3 else2. Mode!=0 sends DualAnim then DualFlash0; mode0 sends W.virtual198(seq,1,0), returns. For mode0 there are two separate callsites for sequences2/3 but identical third/second arguments. This order differs from Glock's sync/state→animation→cooldown and from VP70's repeated mutable mode field. No Think/burst event or W1fc store.

## 0x10035050 — CDualWeapon_RevolverShootByHand

Исполняет одиночный выстрел револьвера выбранной рукой; устанавливает поле W19c в8 и использует одну анимацию выстрела независимо от остатка патронов.

IDs21 and sound path weapons_new/revolver/revolver_fire.wav establish weapon identity. Shared fixed-BL mode, input/state gates, shell, mode0-only smoke and bullet17-DWORD ABI apply. Empty and water policy is exactly the P345 structure: nonzero-mode empty→strict now>R.ec then virtual190/freshdouble+.25→R.ec; zero-mode empty or either-hand water3→strict now>W1b0 then virtual190/freshdouble+.8→W1b0. Attack-deadline JA admits equality/unordered, whereas these throttle JBE gates reject equality/unordered. No debit or firing effects on dry returns.

Recoil is(mode!=0?+10:-10,4,4); shake flags4000 set→(5,.2,.15,2),clear→(6,.35,.15,2), matching P345 values despite different register allocation. Before bullet W19c=floatbits8.0(41000000), not5.0. Shared bullet kind remains3 even for revolver; integer damage comes from W210/W218. Do not silently substitute a different bullet kind by weapon name.

Post-bullet selected idle now+float1→ViewKnock8→unused RandomLong(0,10)→PlaySFX revolver path→P2298=1→P22a0=float32(double(now)+.2)→conditional selected debit→fresh selected ID interval+freshnow→selected attack deadline→10036540 sync. Unmodified ID21 interval=float32.9, separately proved by remap index20→10031e2c→FLD101ae080.

Animation always sequence3: mode!=0 DualAnim3 then DualFlash0; mode0 W.virtual198(3,1,0). There is a native CMP P5e0,0 in mode0 but NO conditional branch/select that consumes it before PUSH3/CALL; zero and nonzero counters produce the same animation. This is a real difference from P345/Glock; decompilation must not invent an empty/full split. No reload/cylinder advancement, model-body change, burst scheduling or Think cancellation in this body. These belong to other functions if present.

# Reconstruction navigation

With prior VP70 packet, concrete routed dual firearm actions IDs3/7/19/21 now have full static contracts. This does not close all dual weapon behavior: remaining flare action10031ab0, weapon configuration/spread/damage producers, selector A/B/C callers, reload reachability, cancellation and ownership still need work. Client DualAnim/DualFlash/Particle/ViewKnock/PlaySFX consumers and runtime timing parity remain separate. Existing support cards stay unchanged; comparison focuses on native caller contracts and preserves source resources.
