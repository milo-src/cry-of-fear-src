# PASS261 — CCrab behavior: six complete native bodies

Original server `hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C in `decompiled/server/partial-pass/functions/0xADDRESS.c` and original byte-checked disassembly in `analysis/local/p261_behavior_ADDRESS.asm` read for all six bodies. Identity is CCrab (default model slower2; exported classname monster_crab), established independently by lifecycle/factory RTTI, not inferred from sound filenames. No target execution or game changes. Addresses/offsets hexadecimal; M=this, V=[M+4], G=[10223188], S=[G+98]. Proposed semantic names are analytical labels, not recovered PDB symbols.

| Entry | End exclusive | Bytes | Original range SHA256 |
|---|---|---:|---|
|1002a940|1002a99a|90|93cbb7233ce557af47af609a1805cbf75da7c83dddaf7f51350470482417c97d|
|1002a9a0|1002a9fb|91|e125be7a210eb5c70c535efcbc2968d435321e24955baa425ce4e972b36c2f3e|
|1002ad50|1002ad53|3|4bc724f3b1d0caf4fe369c18cba3102e6c4ea057f63fe1587e3973134a7f755e|
|1002ad60|1002aec2|354|d0e00ce34a0397d438142bc9e5c94a0f36e61c61b068b4b34aacbde46e3422af|
|1002aed0|1002af08|56|99d4b37709f26a234cb82ea12fa4ccd0b99b7dfa63444213072ea37d25bf8875|
|1002af30|1002af9b|107|efa3e594f7cd383c5b332baa805405aba69f3594af8ec146d57c8139a5f919bd|

Total 701 bytes. Every body byte/contiguity compared to original PE. Portable packet copies under `analysis/server-crab` are parent's canonical captures.

## Sound tables and ABI

Engine RandomLong pointer slot102230b0 takes exactly two cdecl DWORD arguments. Sound wrapper100fc9f0 takes seven cdecl arguments `(edict,channel,sample,volume,attenuation,flags,pitch)`. The saved C incorrectly attributes already-stacked future sound scalars to RandomLong and loses emitter arguments. Native stack order is authoritative.

| Table | Entries and exact NUL-terminated literals |
|---|---|
|1021209c|101ac3c0 `slower/slower_attack1.wav`;101ac3dc `slower/slower_attack2.wav`|
|102120a4|101ac3f8 `slower/slower_alert10.wav`;101ac414 `slower/slower_alert20.wav`;101ac430 `slower/slower_alert30.wav`|
|102120b0|101ac44c `slower/slower_pain1.wav`;101ac464 `slower/slower_pain2.wav`|

Raw table DWORD bytes respectively `c0c31a10dcc31a10`, `f8c31a1014c41a1030c41a10`, `4cc41a1064c41a10`. Alert suffixes really are 10/20/30, not 1/2/3. No index clamp exists after RandomLong. Each method loads fresh M.pev.edict20c after its final RNG callback; pitch is a saved earlier RNG snapshot. Sound callbacks return incidental EAX, not a normalized Boolean.

### 1002ad50 — constant-false helper

Full original bytes `33 c0 c3`: XOR EAX,EAX;RET. No reads, calls or state writes; returns full DWORD zero, updates integer flags. All three sound methods call this helper directly on M and test EAX. Their nonzero early exits cannot occur with this original helper. Do not invent a suppression setting or fixture a true result as native-reachable behavior. Exact original method name requires vtable association; safe provisional label is CCrab_ConstantFalse.

### 1002a940 — CCrab_AlertSound

thiscall(M), no stack arguments, plain RET. Direct constant-false helper, then RandomLong(0,9), add95 decimal with 32-bit wrap and save pitch. Future sound pitch/flags0/attenuation0.8f (`3f4ccccd`)/volume1f (`3f800000`) are already stacked when RandomLong(0,2) runs. Its two arguments alone are removed by ADD ESP8; result selects alert table102120a4. Emit `(freshV.edict,2,sample,1f,0.8f,0,pitch)`, ADD ESP1c. Both RNG calls always occur on unchanged original path. Requested pitch95..104 under valid inclusive engine RNG; no local clamp. No timer/activity/health gate or scheduling. First lower bound PUSH EAX depends on constant helper's zero, rather than a separate literal PUSH0.

### 1002a9a0 — CCrab_AttackSound

Same full native ABI/order as AlertSound, except first RandomLong(-5,5), pitch=result+100 decimal, second RandomLong(0,1), table1021209c. Channel2, volume1, attenuation0.8, flags0 unchanged. Requested pitch95..105 under valid range. No automatic relation between emitting attack sound and applying damage is established by this body alone.

### 1002af30 — CCrab_PainSound

thiscall(M), no stack arguments, plain RET. Constant-false helper then RandomLong(0,9). Before cleaning its arguments, push second RNG arguments(0,5), save first result+95 in ESI, call RandomLong again, ADD ESP10 clears all four argument DWORDs. CMP EAX,2/JGE exit is SIGNED: only values<2 continue; negative invalid RNG outputs also pass. Thus pitch RNG is consumed even when pain sound suppressed. With uniform inclusive valid RNG this gate would pass2/6; that is conditional inference about external RNG, not a local probability guarantee.

On passed gate, prepare saved pitch/flags0/0.8/1, RandomLong(0,1), lookup pain table102120b0, then seven-argument emitter on channel2 and fresh V.edict. No damage argument, cooldown timer, hit-count or health read. Return EAX is either last RNG or emitter incidental result depending branch. Do not reorder sample RNG before frequency gate or omit pitch RNG on a rejected event.

## 1002ad60 — CCrab_Killed_StatsAndCorpse

thiscall(M,attackerEntvars*,gibPolicy), RET8. Full body independently read, even though its structure matches prior CBookSimonSledgehammer death override.

1. First test low BYTE M.memory2ec&80h. If latched, direct1008ac70(M,policy), which original `33c0c20400` always returns zero/RET4, then return without reading attacker. Nonzero branch would call10087940(M), itself no-op `c20000`, but is unreachable with original false ShouldGib.
2. Otherwise read attackerEntvars+20c without attacker-null guard. Null edict calls engine PEntityOfEntOffset1022305c(0), cdecl one argument/cleanup4. Null returned edict or edict.private7c skips credit. Nonnull private saved in EDI receives virtuald0 with ECX=private and no stack arguments. Full EAX nonzero permits credit.
3. M200 bit04000000 selects INC attackerPrivate670; otherwise INC674. DWORD wrap, names unresolved. Obtain fresh V.classname+S and call100befc0(ECX=M,classnameString,attackerPrivate), callee RET8. Known survival reward helper's first argument is unused internally; own globals/drop/time gates apply. Counter increment and reward happen BEFORE memory latch, so reentrant callbacks are not fully guarded. Do not promise reward or rename counters without evidence.
4. Capture V, OR full DWORD M2ec with80h, then sound100fc9f0(capturedV.edict,1,`common/null.wav`@101a4068,1f,0.8f,0,100), seven cdecl arguments/cleanup1c. Read fresh V after sound. M180 conditions|=100h; M228 idealMonsterState=8.
5. Read fresh V.owner19c edict. Null owner also calls engine offset0 fallback. Nonnull owner private receives virtual54(current M.pev), ECX=ownerPrivate, one argument/callee cleanup4. Owner notification, not attacker callback; return ignored.
6. Direct ShouldGib1008ac70(M,policy) always false. Fresh V.flags1a8 low BYTE&20h gates clearing M.Touch7c=0 BEFORE M.virtual144(). Read V again after callback. Common slot is BecomeDead100876d0; concrete slot binding is lifecycle evidence. Known helper changes health to max_health*0.5 and other corpse fields: it cannot be replaced with plain health=0.
7. MOVSS(-99f@101ab020)/COMISS(-99,health164)/JBE skips for health>=-99 and unordered NaN. Only ordered health<-99 writes DWORD positive zero. -99 unchanged; -Inf resets, +Inf/NaN unchanged with masked FP exceptions. M228=8 again; RET8.

Not present: direct generic Killed call, healthbar100177b0 call, explicit removal, Think cancellation, V.deadflag write or M224 actual-state write. Attacker null is unsafe on first kill and unread on repeated kill. Reuse known contracts `server-monster-death`, `server-monster-decisions`; do not infer missing generic SDK behavior.

## 1002aed0 — CCrab_MonsterThink_BoneControllersAndBase

thiscall(M), no stack arguments. Exactly three iterations with indices0,1,2. Each engine RandomLong(-10,10) receives two DWORDs. ADD ESP4 removes only one argument slot, then MOVD/CVTDQ2PS converts signed result to float32. Remaining RNG slot is overwritten with float value, index pushed, and1000eb70(M,index,value) called with callee RET8. This is the established SetBoneController wrapper (`server-animation-state`), not direct vector/angles writes. INC index followed by FSTP ST(0) explicitly discards each helper float result; CMP3/JL repeats.

Order is RNG0→controller0→discard→RNG1→controller1→discard→RNG2→controller2→discard. ECX restored M, callee-saved registers popped; JMP100c0430 at1002af03 tails to known common MonsterThink (`server-monster-initialization`). No own RET, nextthink write, time/health/enemy/frags guard or rollback. The common tail still executes after all three controller updates. Conversion obeys MXCSR; fixtures use masked exceptions/nearest rounding. No local clamp on invalid RNG output; INT_MAX rounds to2147483648f under nearest.

## Remaining limits / fixture plan

Full six wrapper bodies and their argument/order/branch semantics are bounded here. External callback behavior remains under linked contracts/mocks; table lookup does not prove external RNG distribution. Controller updates are not a complete skeleton animation implementation. Class-specific concrete virtual slots must be pinned by lifecycle evidence; semantic counter field names remain unresolved. Meaningful fixtures: actual decoded six bodies, constant helper execution, complete alert/attack valid RNG combinations, pain signed gate/sample ordering, full Killed health/NaN/owner/callback cases, Think three controller calls/x87 discard/tail and signed conversion edge cases. No claims of complete original game restoration.

Portable instruction fixtures now pass: **331 cases / 13233 decoded instruction steps / six complete bodies**, in `analysis/server-crab/fixtures_behavior.py`; result JSON alongside. Constant-false body is interpreted both directly and inside each sound call. Covers all valid alert/attack pitch and sample combinations, all valid pain gates/samples, signed out-of-contract gate probes, Think three controller calls and x87 discards, full Killed credit/owner/corpse/health cases with callback mutation. External callees remain mocks, including fixed-original false ShouldGib. Interpreter source is immutable pinned server-customdecal-senders/native_vm.py, SHA2567e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6.
