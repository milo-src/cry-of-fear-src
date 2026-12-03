# CBookLaser — оригинальные серверные состояния, атака и сохранение

Статический разбор 14 полных тел оригинального `hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Файлы C уже находились в partial-pass; этот пакет добавляет объяснение и native-проверку, а не новые исходники. Ghidra C не является оригинальным кодом. Свежие 14 REA procedure_info подтверждают границы; DLL не загружалась и не исполнялась.

## Быстрый маршрут

`weapon_booklaser10024670 → factory10023610 → vptr101aa990`. Spawn10024510 вызывает virtual30 Precache100240e0; GetItemInfo10023760 задаёт ID25. Deploy10023670 / Holster100237c0 управляют сбросом эффекта; Primary10024160 только включает его, ItemPostFrame10023900 повторяет звуки и вызывает seeded bullet10088ca0. Save10024450 / Restore10024410 оборачивают базовую сериализацию и собственную таблицу10212000. Ранее разобранный unlock callback100244c0 (+118) не посчитан повторно.

Обозначения: W=this, WV=[W+4], P=[W+160], V=[P+4], G=*10223188; offsets шестнадцатеричные. Время — float[G], stringBase=[G+98]. Виртуальный Anim(n)=W.virtual198(n,1,0), слот связывается с1011f5d0. P.virtual228 возвращает указатель на hidden vec3 output; concrete CBasePlayer target100e01e0 возвращает origin+view_ofs. Внешние callbacks могут менять владельца/анимацию; перечитывания и snapshots ниже намеренно различаются.

## Поля и связи

| Поле | Роль в этих телах |
|---|---|
| W1f8 | `m_bShooting`: игровые обращения BYTE; descriptor type12/count1 сохраняет DWORD1f8..1fb |
| W128 / W12c | Состояние анимации движения / его float deadline |
| W140 / W1f0 | Дополнительные guards; reload W1f0, opaque W140 сохраняется численно |
| W1cc / W1d0 / W1d8 | Primary / secondary / idle deadlines |
| WV258 / WV25c | Таймер повторного burn sound / таймер попаданий |
| P5d0 bit10h | Маска эффекта игрока; только этот бит меняется |
| P22b4 / P22b0 / V184 | Объединяемые input masks для удержания атаки |
| P2288 | Seed, передаваемый seeded bullet helper |
| W16c / W170 / W174 | Pooled overrides view/world/inventory; фактическое использование различается между методами |

## Общая точность таймеров и ABI

`deadline01(now)` = float32(double(float32 now)+double0.1@101a1df8), а не ADDSS0.1f. Повторный burn deadline = float32(now+2.0f). GetModelPtr получает только weapon edict: sequence заранее помещается в стек, остаётся после ADD ESP4, затем duration1000f390(model,sequence) получает два аргумента. Сначала sequence snapshot, потом model callback. Ghidra ошибочно присоединяет sequence к GetModelPtr.

Holster, Primary, Idle и отпускание атаки в Frame складывают ST0 duration с now через x87 и лишь затем сохраняют float32; motion paths сначала сужают duration до float32, затем считают SSE. FP guards описаны при masked exceptions, без утверждения про изменённые MXCSR/x87 modes. Значения таймеров записываются как float32 bits; `(int)` в сохранённом C не означает числовую конвертацию.

## 0x10023610 — CBookLaser_EnsurePrivateFactory

Возвращает существующий private object либо выделяет 0x1fc байт и записывает vptr/pev; ошибки allocation/create не обработаны безопасным возвратом.

Native [10023610,1002366c),92 bytes; cdecl(entvarsPointer),plainRET, saves EBP/ESI. Copies input to ESI and writes it back into caller argument slot[EBP+8]. NULL input calls CreateEntity10222f9c(); nonNULL return chooses edict+80 as selected entvars. It writes selected pointer back to argument slot. Reads containing edict from[ESI+20c]; nonNULL edict whose private pointer[edict+7c] is nonNULL returns existing private pointer EAX unchanged, with no vptr/class/pev verification or writes to private object. Saved C iRam00000004 on this branch is a decompiler merge artifact.

Otherwise calls PvAllocEntPrivateData10223044(edict,1fc),cdecl cleanup8. Writes result into argument slot; nonzero stores vptr101aa990 and object+4=selected ESI, returning EAX object. There is no constructor chain, Spawn invocation, memset, shooting reset, timer initialization, or own assignment of engine edict.private pointer. Engine allocation zeroing/linkage is external. Input selected ESI is retained across callback, not reread from callback-mutated argument slot.

CreateEntity NULL leaves ESI0 then attempts read[20c] at10023631. Allocation NULL branches10023664 XOR EAX,EAX then MOV[EAX+4],ESI at10023666; not a graceful NULL return. These access sites are native evidence, not actual faults induced in original process. Normal reachability/engine fatal policy remains external.

## 0x10024670 — weapon_booklaser_ExportThunk

Экспорт weapon_booklaser — пятибайтовый tail JMP в factory10023610; развёрнутый Ghidra C не является вторым конструктором.

Native [10024670,10024675),5 bytes E9 9b ef ff ff: tail JMP10023610. Preserves original caller argument/return address and inherits factory behavior. Saved C expands factory but is not a second92-byte implementation and does not mean factory runs twice. Export PE/name identity is for root capture to pin independently.

## 0x100240e0 — CBookLaser_Precache

Запрашивает четыре штатные модели, два условных pooled model overrides и три звука в фиксированном порядке.

Native [100240e0,10024157),119 bytes. Thiscall W,no stack args,plainRET. In order: cdecl model helper10116990(view literal101aabe0 `models/weapons/booklaser/v_booklazer.mdl` — original spelling with z), model helper(world101aab88 `models/weapons/booklaser/w_booklaser.mdl`), model helper101a9af4 `models/null.mdl`. Those three arguments remain below calls until cleanup0c. If W16c nonzero call string_t model helper10116940(W16c),cleanup4. Then fresh W170 nonzero invokes same helper; ESI restored before second helper. It does not interpret custom handle as rawchar*.

Then model helper10116990(101aac0c `models/flash3.mdl`), and sound helper10116a30 for101aac20 `weapons/booklaser/flamethrower_burn.wav`,101aac48 `weapons/booklaser/flamethrower_end.wav`,101aac70 `weapons/booklaser/flamethrower_ignite.wav`. One cleanup10 after these4cdecl calls. Return values neither checked nor stored; incidental EAX final sound result is not a proved lifecycleboolean. No engine event index, shell, ammo model or particle registration here. Existing helper summaries in server-boat-lifecycle/server-axe contracts: model wrapper checks resource and may fail, sound wrapper tailcalls engine; requests do not prove resources loaded successfully.

## 0x10024510 — CBookLaser_Spawn

Инициализирует мировой предмет ID25, выбирает world model, вызывает FallInit и задаёт inventory script/renderfx99; shooting latch не очищает.

Native [10024510,100245dd),205 bytes. Thiscall W,no stack args,plainRET. Writes V.classname0 = literal101aab74 `weapon_booklaser` minus S without AllocString; calls virtual30 Precache using current vptr. Reads W170, writes W168=19h (25), chooses world pointer S+W170 if nonzero else literal101aab88; calls engine SetModel10222f50(current V.edict20c,chosen world),cdecl cleanup8. It does not check SetModel return. Sets W1e4=ffffffff (clip−1), then CALL1011d150(W) FallInit with continuation, not a tailcall.

Known FallInit (analysis/server-item-lifecycle/contract.md) sets V.movetype6,solid2,origin and zero bounds, Use and conditionalTouch/caps, FallThink and schedule0.1; does not initialize all state. Its callbacks are not collapsed away in this lifecycle.

If W110 is zero after FallInit, native loop10024590 rereads S, computes inventory literal101aabb4 `inventoryitems/weapons/weapon_booklaser.txt` minus S and stores W110; JE100245a6 tests SUB flags (MOV does not overwriteflags), so repeats if computed string_t0. No intervening reread/comparison of W110 insideloop. Existing nonzero script skips loop. Afterwards nonzero W174 overrides W110. Fresh V.renderfx160=99 then W10c=default world model literal101aab88−fresh S, even if actual SetModel used custom W170. Final EAX happens to contain globalvars pointer; no meaningful result established. No local m_bShooting reset, ammo debit, owner reset, event setup or parent Spawn. In particular Spawn does not guarantee byte1f8 is zero on reused object.

## 0x10024410 — CBookLaser_Restore

После успешного базового Restore читает блок CBookLaser с одним DWORD-полем m_bShooting; эффект и звуки повторно не запускает.

Native [10024410,10024441),49 bytes. Thiscall W, one reader context stack argument,RET4. First directly calls known CBasePlayerWeapon Restore1011e7a0 with ECX=W and same reader. EAX0 returns0 immediately; nonzero then ECX=reader, calls ReadFields10117010(block literal101aab68 `CBookLaser`, W, table10212000,count1). Full EAX returned with no boolean normalization despite Ghidra void. Parent has own PlayerItem/Animating chain and27fieldtable per server-spread-callers contract; do not recount these known functions.

No local reset/sound start/stop/particle recreate or fixup after reading shooting state. Generic serializer return status does not establish a valid whole save. Parent mutations already performed are not rolled back if derived block fails.

## 0x10024450 — CBookLaser_Save

После базового Save записывает блок CBookLaser с четырьмя байтами m_bShooting; диагностическое имя выбирает из targetname или classname.

Native [10024450,100244af),95 bytes. Thiscall W,one writer argument,RET4. First known CBasePlayerWeapon Save1011ede0(W,writer); EAX0 returns immediately. Otherwise read current V.targetname1d0 and S. Nonzero targetname chooses S+targetname, zero chooses S+V.classname0 as diagnostic ownerlabel. Nonzero emptystring is not fallback. ECX=writer, cdecl-order stack ownerlabel,block `CBookLaser`,W,table10212000,count1 to method1011adc0 (callee cleanup14). Full returned EAX preserved. No nullstring validation, mutation of W/shooting or rollback. The ownerlabel is not the blockname.

Generic writer may return1 on ordinary return despite low-level capacity failures per server-serializer contract; these wrappers do not supply transactional guarantees.

## 0x10023760 — CBookLaser_GetItemInfo

Заполняет ItemInfo для ID25: slot2, position0, weight1, без ammo и clip; flags+24 остаётся как у вызывающего.

thiscall(W,out), RET4, EAX1. Exact writes in order: out+18=(WP.classname DWORD+G.stringBase98), out+08=0, +0c=-1, +10=0,+14=-1,+1c=-1,+00=2,+04=0,+20=25decimal,+28=1. SDK ItemInfo maps these to name, ammo1/maxAmmo1,ammo2/maxAmmo2,maxClip,slot2,position0,id25,weight1. out+24(flags) NOT WRITTEN; cannot infer0 without caller initialization. No args validation, ID read from W168, ammo granting, allocation, or status failure. Name is borrowed string-base pointer. Fixed writes are not safe against arbitrary out aliasing W/pev/globals.

## 0x10023670 — CBookLaser_Deploy_StopEffectsAndDefaultDeploy

Останавливает прежние звуки при активном луче, сбрасывает latch и отправляет KillWpnPart0, затем возвращает результат DefaultDeploy.

thiscall(W), plain RET; meaningful EAX is DefaultDeploy helper result, despite saved C void. If BYTE W1f8!=0, stop burn on current player then end sound on fresh weapon edict. If W1f8==0 no sound. In either case write BYTE W1f8=0, then fresh time deadline01→current WP.fuser2(+25c). Send MessageBegin(8, runtime KillWpnPart ID at10226660,0,current P.edict), WriteByte(0), MessageEnd. Native cleanup14h combines four Begin args and one WriteByte; no payload args to MessageEnd.

Then DefaultDeploy1011c1a0(ECX=W,view=`models/weapons/booklaser/v_booklazer.mdl`@101aabe0,world=`models/null.mdl`@101a9af4,anim2,extension=`crowbar`@101a9b48,0,0). Helper RET18h; wrapper returns its complete EAX unchanged. Its own CanDeploy/model/time behavior in existing server-glock-deploy contract. Wrapper doesn't clear P5d0 light bit10h, does not call Anim3 or set P308, does not undo preceding sound/reset/message when helper fails. Clearing fire state is unconditional, but sound uses entry byte before callbacks.

## 0x100237c0 — CBookLaser_Holster_StopEffectsAndLockPlayer

Останавливает эффект, очищает световой бит, запускает animation3 и ставит player next-attack lock по длительности текущей анимации.

thiscall(W), no consumed stack arguments, plain RET (not RET4; any hypothetical SDK int parameter is not read/cleaned here). Entry BYTE W1f8 controls same two stop/end sound callbacks. Regardless: first write deadline01(freshnow)→WP25c; then capture current P, set BYTE W1f8=0, clear only P5d0 bit10h via ANDffffffef; preserve other light mask bits. Order differs from Deploy: timer before state reset. Re-read P for KillWpnPart dest8/BYTE0 message. Always send, even already inactive.

Anim3 then obtain duration for current player weaponanim/current weapon model (not hardcoded seq3: callbacks can alter player/model/anim). Write fresh current P308=float32(x87duration+fresh G.time). P308 is the player next-attack lock from shared contracts. No local primary/secondary/idle deadline changes, removal of weapon, health/ammo handling, or success result; EAX after epilogue happens to hold current P, not a declared Boolean. No callback error tests or rollback.

## 0x10024160 — CBookLaser_PrimaryAttack_StartContinuousFire

Запускает непрерывную атаку: fade/shake, animation1, таймеры, звуки, shooting latch, light bit и две сетевые команды; попаданий здесь нет.

thiscall(W), plain RET. Gate1 COMISS(W1cc,G.time), JA exit: reject only ordered primary deadline>now; equality and unordered NaN continue with masked FP exceptions. Then DWORD W128==0, DWORD W140==0, BYTE W1f8==0, in that short-circuit order. Nonzero states exit. Does NOT check W1d0/W1d8, ammo, player water/alive/stamina, owner NULL or callbacks. No recheck of gates after external calls.

Successful path exact order:

1. MakeVectors10119320(current P.pev+74), i.e. native v_angle location per existing weapon contracts, forwarded engine callback. Then current P.virtual228(&localVec). This initial result is immediately overwritten and unused locally, but the virtual call still occurs and may have effects.
2. Overwrite local vector with float32 RGB(255,0,0). ScreenFade10119c00(current P,&RGB,0.2f,0.0f,alpha64,flags0). No branch on outcome. Fade support may reject recipient; weapon progression continues. First vector-query output is NOT fade origin.
3. Prepare four pending stack scalars amplitude5.0f,frequency0.5f,duration0.2f,radius25.0f. Re-read P and call virtual228(&same localVec), one hidden-output arg ONLY, not5args as saved C. It overwrites RGB with eye position for concrete CBasePlayer. Use returned EAX pointer in ScreenShake10119de0(returnedPointer,5,.5,.2,25), cleanup14h. It is not necessarily &localVec for overridden virtual returning other pointer. First eye query, fade, second eye query, shake must remain ordered.
4. Anim1. Fresh now snapshot produces deadline01 once, store W1d0 then W1cc same bits. Fresh current player weaponanim/weapon edict→GetModelPtr→duration. W1d8=float32(x87duration+fresh G.time).
5. Fresh now ADDSS2→WP.fuser1(+258). Fresh now deadline01→WP.fuser2(+25c). These time reads and output WP pointers are distinct native reads (no callback between them but faithful alias/thread model should not invent snapshot sharing).
6. Play burn(current P.edict,ch1), then fresh owner play ignite(ch0). Set BYTE W1f8=1 AFTER both sound callbacks; OR current P5d0 with10h. Original code reads P immediately before setting state byte then writes captured P mask. No ammo consumed and no trace/damage directly in this function; continuous frame does that later.
7. Send KillWpnPart to current P using destination8 (MSG_ONE_UNRELIABLE), originNULL, BYTE1; End. Name notwithstanding this1 is original activation payload. Then fresh P MessageBegin(1,Particle runtime ID10226490,0,P.edict). MessageBegin occurs before obtaining weapon entity index.
8. IndexOfEdict10223064(current WP.edict); WriteShort(EAX), WriteString(`aurora/booklaser.aur`@101aac9c), WriteByte(1), WriteString(`models/weapons/booklaser/v_booklazer.mdl`), WriteShort(0), MessageEnd. The short truncation belongs engine writer. Particle dest1 is MSG_ONE, unlike earlier dest8. Do not substitute player index for weapon index, nor attach resource to world model.

ABI stack subtlety: burn cleanup1c occurs before ignite; ignite seven arguments remain until later ADD ESP40h100243ba combines ignite28+KillBegin16+KillByte4+ParticleBegin16. Subsequent ADD ESP18h cleans IndexOfEdict4 plus five writer arguments20. These are not additional hidden API args. MessageEnd has no parameters. Return isn't success1.

## 0x100244b0 — CBookLaser_SecondaryAttack_NoOp

Пустая secondary attack: RET0, без записи результата EAX и без изменения состояния.

Exact bytes C2 00 00 = RET0. No reads, writes, call, or EAX definition. Thus it preserves incoming EAX; not `return 0`. Receives ECX under vtable dispatch but does not touch it. No alternate melee/fire toggle.

## 0x100245e0 — CBookLaser_WeaponIdle_AnimationZero

После трёх проверок времени запускает idle animation0 и обновляет только idle deadline.

thiscall(W), plain RET. Call clock1011ab20(), round returned ST0 to float32 local. COMISS(W1d8,localClock)/JA rejects only ordered future; then read fresh G.time once into XMM1, gate W1cc and W1d0 against SAME snapshot, each COMISS/JA. Equality/unordered pass all three under masked FP exceptions. No check of W128/W140/W1f8, player buttons, phone, owner, or ammo. Passing gates calls Anim0, then current player weaponanim/current weapon model duration as above, sets W1d8=float32(x87duration+fresh now). No writes W1cc/W1d0, statebyte, or lights. Animation callback can change current P before duration lookup; helper/time reloaded. Failed gate has no action beyond clock call.

## 0x10024500 — CBookLaser_ShouldWeaponIdle_True

Всегда возвращает полный EAX1; наличие этого predicate само по себе не доказывает вызов Idle для ID25.

Exact MOV EAX,1;RET. No read, write, or branch. Virtual1cc predicate binding as established by sibling weapon contracts; this does not prove common-frame will call Idle for ID25. Existing common frame1011d560 gate restricts specific tail idle calls to ID17; own ItemPostFrame routing must establish the concrete CBookLaser idle invocation, separately.

## 0x10023900 — CBookLaser_ItemPostFrame_ContinuousFireAndMotion

Обрабатывает удержание и отпускание атаки, повторные попадания и звуки, затем последовательные состояния прыжка/движения и общий weapon frame.

Notation: W=this, P=[W+160], V=[P+4], WV=[W+4], G=*10223188, now=float[G]. Offsets hex. The parent pins CBookLaser vptr101aa990, slot158. This is a thiscall with no stack arguments and plain RET. Saves ESI/EDI, aligns ESP to8, restores through EBP. Every normal path calls known1011d560(W) at100240c6 before returning; this is CALL, not tail JMP. Its return is not normalized. No whole-frame owner/alive/ammo/stamina guard.

### Active beam and released attack: 1002390d..10023bb1

Only the active prefix checks PNULL: BYTE W1f8!=0 AND P!=NULL. Then reads P22b4 | P22b0 | V.button184 and tests bit1. This is a union of three input fields, not just current button. No other bit opens this gate.

If bit1 is absent:

1. Set BYTE W1f8=0 BEFORE virtual198(1,1,0) on W.
2. Read fresh now, compute f32(double(now)+double0.1). Store same result W1d0 then W1cc. W1d4 and P308 untouched here.
3. Obtain current animation duration by the special ABI described below. Add fresh now to ST0 using x87 FADD and store directly into W1d8 (no caller intermediate duration narrowing).
4. Reread P, clear P5d0 bit10h; reread P/V for MessageBegin(MSG_ONE_UNRELIABLE8,global10226660,NULL,P.edict). WriteByte0, MessageEnd. Existing usermessage-registry names this ID KillWpnPart, declared payload size1.
5. Reread P/V, call100fc9f0(P.edict,channel1,burnPath,volume0,attenuation0,flags20h,pitch100). This is a sound-stop request. Then read WV fresh and call100fc9f0(W.edict,channel0,endPath,1.0,0.8,flags0,100). Owner edict and weapon edict differ.
6. Continue common speed/motion handling; no early frame return.

If bit1 remains set:

- Strict ordered now > WV.fuser1+258 permits burn sound. COMISS/JBE rejects equality and unordered NaN under masked exceptions. Sound100fc9f0 uses player V captured at prefix input check, channel1,burnPath,1.0,0.8,flags0,pitch100. After callback reread G/time and WV; write WV258=f32(now+2.0) via ADDSS. Sound outcome is not checked. If not due, WV pointer remains the earlier read for the next gate; after sound it is reloaded.
- Independently reread now; strict ordered now > WV.fuser2+25c permits damage. Same equality/NaN rejection. A burn refresh does not itself block damage unless its callback changes relevant state.
- Call current P.virtual228(hidden Vector*out), obtaining source. Reload P; call100dfea0 with ECX=P, stack(hidden directionVector*out, floatbits3db27eb6). This is approximately0.0871557444, not a byte argument. Helper ABI has hidden result storage; support semantics belong to existing player-aim contracts.
- Call seeded bullet10088ca0 with ECX=current P and exactly17 DWORD stack arguments (RET44h): hidden spread-output pointer; count6; sourceXYZ by value; directionXYZ by value; spreadXYZ each3d32aae3 (approximately0.0436200015); distance400.0 (43c80000); kind32h; tracerFrequency0; signed integer damage5; attacker=current P.pev; seed=current P2288. Attacker and seed are read before final ECX reload. No ammo debit, explicit recoil, RNG call, damage-result branch or use of returned spread in this body. Six pellets, not32 pellets or damage50.
- After bullet callback, fresh now and WV; write WV25c=f32(double(now)+double0.1). No repeated active/input guard after source/aim/bullet callbacks.

Known server-bullet-traces contract establishes kind32h suppresses impact decals and bubble trail in seeded callee; this is a cross-link, not another newly reviewed bullet body. Full collision/damage behavior remains that existing contract.

Literals verified directly from PE: double0.1 at101a1df8, double0.5 at101a1e48, float2 at101a1380, burnPath101aac20='weapons/booklaser/flamethrower_burn.wav', endPath101aac48='weapons/booklaser/flamethrower_end.wav'.

### Animation/model duration ABI

Every duration call first PUSHes fresh P.V.weaponanim+21c, then PUSHes WV.edict+20c and calls engine GetModelPtr10223070. ADD ESP4 removes only the edict argument, leaving sequence. PUSH returned model; call1000f390(model,sequence). This is NOT a two-argument GetModelPtr. The sequence snapshot precedes GetModelPtr callback; the returned model follows it. Engine slots and duration helper are already reviewed support.

Virtual198 always receives three DWORD arguments (sequence,1,0), including branches where Ghidra omits arguments. Known callee returns animation duration through x87 ST0. Released-attack branch adds now with x87 before FSTP to W1d8; all movement duration branches FSTP to float32 d first and then use scalar SSE arithmetic. Do not silently unify their operation sequence.

### Common speed and outer motion gates: 10023bb1..10023c35

Always reread P into EDI and immediately dereference P+4, even if prefix skipped because PNULL. The earlier guard is not a whole-body NULL guard.

Save speed s = f32(sqrt(double(f32(f32(vx*vx)+f32(vy*vy))))), using V.velocity20/24, not velocityZ. A negative ordered sum takes known fallback1016be90; otherwise SQRTSD including NaN. Normal finite squared sum cannot be negative, but fallback remains in native. Saved speed is a stack snapshot across later callbacks. Large values may overflow toInf; tiny values may underflow to0.

Motion suffix allowed only if DWORD W1f0==0, DWORD W140==0, W128!=2, AND strict ordered now>W1cc. Failure goes directly to base frame. Speed computation occurs even on failure. W1f0 corresponds to shared reload state; keep other opaque fields raw unless separately named by existing descriptor support.

Call known JustJumped100f5da0 on the saved EDI player. Existing server-glock-frame proves fullEAX0/1 from BYTE P3aa and does not clear the latch. Read W128 after that callback. All subsequent motion blocks are sequential, not a switch. Timers modified by an earlier block are not subjected to the outer primary gate again.

### Jump transition

When JustJumped nonzero and current stateW128==0:

- Store W128=5 BEFORE animation(4,1,0).
- After animation, test current BYTE W1f8. If nonzero, perform cancellation sequence below.
- Get current sequence duration, narrow d to float32. Write W1cc=f32(double(d)*0.5+double(now)). Reload G/time; write W12c=f32(d+fresh now). No W1d8 write in this branch.

When JustJumped zero and current state==5:

- Animation(6,1,0), get d=f32duration.
- W1cc=f32(d+now); reload G/time; W128=0; W1d8=f32(d+fresh now).
- W12c untouched. No active-latch cancellation here.

When JustJumped true but state!=0, neither jump entry nor state5 exit runs. This is the actual branch shape, not independent if predicates.

### Motion entry

After jump processing, require saved s ordered>0, fresh player V.flags1a8 bit40000h set, and state neither5 nor1. Then W128=1 BEFORE animation(4,1,0). After callback, perform cancellation below iff current W1f8 nonzero. Get d=f32duration; W1cc=f32(d+now), then W12c=f32(d+fresh now). Unlike jump start, primary wait is FULL duration, not half. Jump exit can setstate0 and enter this block during the same frame. Do not rename40000h as FL_DUCKING based on stock expectations; preserve known original flag evidence.

#### Cancellation shared by jump-entry and motion-entry only

After animation(4), if W1f8 still nonzero: fresh now and WV, write WV25c=f32(double(now)+0.1); then clear BYTE W1f8; reload P/V and call known1001e990(P.edict,1,burnPath). Existing server-ambient-routing proves this wraps100fc9f0 with volume0/attenuation0/SND_STOP20h/pitch100. Reread P, clear P5d0 bit10h, then fresh recipient for KillWpnPart(0) MSG_ONE_UNRELIABLE. No endPath sound and no immediate secondaryW1d0 update. After message end, the duration work uses fresh P/WV and G/time. Do not merge this with released-attack cancellation: order, animation, sound tail and deadline writes differ.

### Motion loop and stop

Loop stage rereads P into ECX and snapshots it in EDI; reads V. Require flag40000h set, saved s ordered>0, state!=5 and state==1, strict ordered now>W12c. Recompute fresh speed from this V with the same SSE/double sqrt sequence. UCOMISS freshspeed,0; LAHF; TEST AH44; JNP skips ONLY ordered equality. Nonzero and masked NaN permit animation(5,1,0). Thus initial s must be orderedpositive, but fresh NaN after earlier callbacks can still loop. Animation callback, duration d=f32, then W12c=f32(d+now). After duration callback reload EDI=current P for stop stage. If no loop animation, keep the P snapshot taken before loop tests. W1cc/W1d8 untouched by loop.

Stop stage uses that EDI player and its freshly loaded V.flags. If flag40000h absent, speed is irrelevant. If flag present, compare0 against SAVED s and JB skips stop for positive OR unordered s. Therefore stop continues only for ordered s<=0 with flag present; initial savedNaN is not a generic stop condition. Require additionally strict ordered now>W12c and state==1 (explicit state!=5 check precedes it).

Stop animation(6,1,0), d=f32duration; W1cc=f32(d+now); reload G/time; W128=0; W1d8=f32(d+fresh now). W12c untouched. Then CALL1011d560(W). That already-reviewed shared frame can further alter state and invoke attacks in this same frame; derived stores are not asserted final gameplay state.

### Precision, native/decompiler corrections and limits

- All ordinary cooldown tests use COMISS now,deadline/JBE, hence strict orderedgreater only. Equality and masked NaN fail; unmasked floating exceptions are outside this static analysis.
- Stop's COMISS0,savedSpeed/JB and fresh loop's UCOMISS-not-ordered-zero are different NaN rules; ordinary C inequalities in the decompilation must not be uniformly substituted.
- C casts of stored timer values toint are decompiler typing artifacts. Native stores float32 bits to timer fields, not numeric integer conversions.
- Frame records no explicit reserve/clip decrement; any such action in common frame/downstream functions is separate. Attack can damage before motion gates, because active prefix runs first.
- Saved velocity speed, saved JustJumped player, current owner rereads, saved EDI for stop, and pre-pushed sequence are distinct snapshots. No null/lifetime/reentrancy guard protects callback mutation of owner or model.
- Full native body and literals were read and byte-checked. No instruction interpreter fixture was added by this analyst; complete modeled callback/FP checks belong to parent packet. Hardware x87 precision, external GL/engine behavior, sounds and animation appearance are not runtime-validated.
- Known support reused: server-bullet-traces10088ca0; server-glock-frame100f5da0 and1011d560; server-ambient-routing1001e990/100fc9f0; server-axe duration ABI and analogous motion contract. None counted again.


## Проверки и область доказательства

verify.py независимо читает PE и проверяет каждый байт всех 14 ASM, saved C/index, свежие REA границы, экспорт, RTTI, slot/descriptor/literal bindings и выбранные checkpoints. native_fixtures.py исполняет семь action bodies в ограниченном интерпретаторе. lifecycle_fixtures.py проверяет factory/export и обёртки Save/Restore с явными mocks; исходный serializer не симулируется. frame_fixtures.py ограничен префиксом до10023bb1: полное движение и общий base frame не объявляются исполненными. Полные тела Spawn/Precache и motion suffix прочитаны и сверены по native, но не имеют execution fixtures в этом пакете. Числа сценариев и инструкций берутся из verification output, не подменяют объём анализа.

## Границы и следующий разбор

Полностью разобраны именно 14 перечисленных тел, а не весь класс с внешним движком. Shared helpers и unlock100244c0 уже имеют отдельные REVIEW и не пересчитаны. Native flag40000 не переименован по stock SDK (там тот бит имеет другое имя); его producer и точная политика CoF остаются отдельной связью. Внешняя работа audio/particles, resource availability/MDL sequences и сетевое исполнение не подтверждены runtime. Precache string_t helper10116940 остаётся в очереди; повторно захватывать известные shared тела для повышения счётчика не нужно. Проверенный статический разбор не равен восстановлению собираемых исходников.
