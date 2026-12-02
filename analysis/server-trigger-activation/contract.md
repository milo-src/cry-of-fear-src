# Trigger activation, counter, once and parameter parsing — PASS215

Original server hl.dll SHA-256
`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Static full-body analysis of17 previously pending saved C records; no execution,
game changes or reconstruction claim. H is the trigger private object, A the
activator, V=object.pev(+4), K=KeyValueData, E=edict. Offsets hexadecimal.
Unmodified Ghidra C is interpreted against native ASM. Tail jumps and callbacks
are explicitly distinguished from new bodies and verified runtime reachability.

Native TOGGLE descriptors bind H10c=m_flWait, H14c=m_cTriggersLeft,
H178=m_bitsDamageInflict, H17c=m_sMaster. BASE H58=m_fNextThink.
ENTVARS V194=enemy, V1d4=netname, V1ec=noise. Native save metadata gives
flags1a8 type0/FLOAT despite DWORD bit-tests, and noise1ec type17/SOUNDNAME
despite string_t operations. Keep descriptor and runtime use distinct; do not
silently replace either descriptor by INTEGER/STRING. Inherited Save/Restore slots
38/3c are10102b20/10102890 for hurt/counter/multiple/once; their existing
[persistence contract](../server-toggle-persistence/contract.md) stores wait,
count, master and damage mask. No new custom save block exists in these checked
vtable slots. This settles those specific inherited links from PASS214, not
all serializer or lifetime behaviour.

## 0x1010d050 — CTriggerHurt_KeyValueDamageMaskAndGibFlags

Разбирает damage/damagetype/cangib для trigger_hurt; тип урона накапливается через OR, а cangib1 добавляет оба бита2000h и1000h.

Thiscall(H,K), RET4; native hurt vtable101e1774+34 binds this entry. K.key+4, value+8, handled+c. Exact case-sensitive full byte comparisons, no NULL/length guards. damage→1016f5ec(value), x87 ST0 FSTP32 then fresh V.dmg1e4. No finite/range/sign clamp. Wrapper takes narrow input plus NULL locale into1016da44; saved wchar_t annotation is not an actual wide-string API.

damagetype→atoi1016b55e(value), OR full EAX into H178; repeated keys accumulate, including negative values' bits. cangib→same atoi: result1 OR2000 then falls through OR1000; result2 only OR1000; all other values leave mask unchanged. No branch clears an earlier bit. Native damage-mask names in SDK are ALWAYS_GIB2000 and NEVER_GIB1000, so value1 really sets both; do not silently repair to an exclusive selection. All recognized keys mark handled1, even ignored cangib values. Unknown key forwards10102480(H,K) without first clearing handled. Detailed numeric grammar/error/overflow stays with the parser dependency.

## 0x10109c40 — CBaseTrigger_CanTouchByDisableNetnameAndFlags

Проверяет, допускается ли касание: iuser1 блокирует всё, netname задаёт точный фильтр classname/targetname, иначе используются flags и spawnflags.

Thiscall(H,candidateEntvars), RET4, full EAX; not a normalized bool on every success. If H.V.iuser1(+248)!=0 →0 before dereferencing candidate. With H.V.netname1d4==0: candidate.flags&FL_CLIENT8 → (~(H.spawnflags>>1))&1; else FL_MONSTER20 → spawnflags&1; else exact classname func_pushable → spawnflags&4; otherwise spawnflags&8. Class priority is client, monster, pushable, other. Nonzero4/8 are accepted by MultiTouch. No IsPlayer virtual, HP, owner, direction, solid, master, team or line-of-sight test here.

With nonzero netname, form filter=G.stringBase+netname and bypass those category spawnflags entirely. Exact classname helper1000aaf0(candidateV,filter) succeeds→1; else candidate.targetname1d0 must be nonzero and exact1000aba0(stringBase+targetname,filter)→1; otherwise0. These helpers return equality, not strcmp difference, and do not support wildcard/substring/case folding. Empty resolved string with nonzero string_t is still tested. H/V/string pointers are not protected; candidateNULL only escapes dereference in the initial disabled branch.

## 0x10108bc0 — CTriggerMultiple_ActivateMasterTargetsAndWait

Общий путь активации: проверяет срок следующего Think и master, обрабатывает секрет/звук/activator, вызывает цели, затем назначает повторное ожидание либо удаление.

Thiscall(H,A), RET4. Reject only ordered H.m_fNextThink58 > G.time; equality or unordered passes. Then Master10119060(H17c,A), zero→return. That helper's existing contract includes permissive missing-master and inversion/context; this caller does not duplicate its rules. Neither m_flActivateFinished104 nor V.nextthink is read by this gate. No local CanTouch or iuser1 gate: direct activation through another caller can bypass the contact filter.

If exact H.V.classname==trigger_secret, require V.enemy194 nonnull and enemy.edict.entvars.classname==player (exact string), otherwise return. It is the trigger's enemy edict, NOT input A or an EHANDLE. On success increment G.found_secrets+24 with float32 +1.0; this is not an integer counter and can run again if reactivated. No serial/free/HP validation. Other classnames bypass this entire secret branch.

V.noise1ec!=0 →100fc9f0(V.edict,channel2,stringBase+noise,volume1.0,attenuation0.8,flags0,pitch100); sound is requested before saving activator. Then10017740(this=H+e4,A) stores the entity handle; resolve it with10017790; call10102930(this=H,resolvedPrivate,useType3/TOGGLE,value0). Argument pushes3/0 before resolver are caller arguments, not resolver inputs. Targets may reenter/mutate the trigger before scheduling below; no busy flag or deadline is installed before target dispatch.

After targets, if fresh V.message1d8!=0, call virtuald0 on the ORIGINAL A, not resolved/still-valid handle. Nonzero result →1011a180(stringBase+fresh message,A). A is not NULL-checked here; saved handle resolution does not protect this dereference. The message and scheduler follow target side effects; no local transactional rollback.

Read fresh H.m_flWait10c. Ordered >0: first install Think H78=1010e870 MultiWaitOver, then virtual8(wait). Otherwise (<=0 OR NaN): clear Touch H7c, call virtual8(0.1f), THEN install H78=101028e0 SUB_Remove. Thus positive/one-shot ordering differs. NaN uses removal path despite saved C's usual <=0 expression. Does not clear Use H80, target, stored activator or count; removal is deferred. Virtual8 forwards to scheduler10017110 under the checked concrete vtables; parent/time rules and engine Think execution remain inherited dependencies.

## 0x1010e840 — CTriggerMultiple_MultiTouchFilterThenActivate

Обработчик Touch передаёт entvars коснувшейся сущности в фильтр и при любом ненулевом результате вызывает общий Activate.

Thiscall(H,T), RET4; native export ordinal207. Reads T.pev without a NULL guard; calls10109c40(H,T.pev), tests full EAX. If nonzero, calls10108bc0(H,T) with original private pointer. No velocity/facing dot-product check, trace, own health gate or timer write in this wrapper. Filters, master and wait have the exact sequence in the two callees, not interchangeable preconditions.

## 0x1010e870 — CTriggerMultiple_MultiWaitOverClearThink

Сбрасывает только указатель Think H78 в0; повторное касание остаётся установленным.

Native export ordinal208, thiscall H, no stack args, plain RET. Eight bytes MOV DWORD[ECX+78],0; RET. Does not directly clear H58, V.nextthink, activator, Touch, target or wait. Do not treat this callback as a full timer reset or removal. Scheduler dispatch bookkeeping is outside this tiny body.

## 0x10110f40 — CTriggerMultiple_SpawnTouchAndPrecacheTail

Spawn повторяемого триггера задаёт wait0.2 только при точном нуле, вызывает InitTrigger, назначает MultiTouch и передаёт управление виртуальному Precache.

Thiscall H, no stack args. Ordered wait==+0/-0→store0x3e4ccccd; nonzero or NaN preserved. InitTrigger1010ba80(H) establishes model/solid/showtriggers behaviour already reviewed. Then H7c=1010e840. Restore ESI and tail JMP vtable+30, not a local jump table or non-returning opaque callback despite Ghidra warning. Checked multiple/once vtables bind +30=1010f040; it returns to the original Spawn caller. Does not install a Use callback, clear Think or initialize activator in this body.

## 0x10111000 — CTriggerOnce_SpawnForceNegativeWait

Spawn одноразового триггера принудительно пишет wait=-1.0 и tail-jump вызывает Spawn повторяемого триггера.

Exactly15 native bytes: store0xbf800000 to H10c, JMP10110f40 with same ECX/frame. Parsed prior wait is overwritten. Multiple Spawn's zero-only default cannot turn -1 into0.2; successful activation therefore uses delayed remove. Inherited Touch/filter/master logic is shared, with no special once cooldown or immediate deletion here.

## 0x1010f040 — CBaseTrigger_PrecacheNoiseIfNamed

Precache регистрирует V.noise, только если его string_t ненулевой; путь совпадает со звуком общей активации.

Thiscall H, plain RET. Read V.noise1ec; nonzero→10116a30(G.stringBase+noise), one cdecl argument then cleanup4. Wrapper10116a30 is an indirect tail JMP engine[10222f4c], slot1/pfnPrecacheSound. No result-based behaviour, default sound selection, model precache, string-empty check or reallocation. Counter Spawn does not call this method locally; another caller/engine lifecycle would be needed to establish its execution for counters.

## 0x1010cf70 — CTriggerCounter_KeyValueFloatingCountToInteger

Ключ count читается через floating parser с последующим усечением в signed DWORD, а не через atoi; неизвестные ключи уходят CBaseToggle.

Thiscall(H,K), RET4, counter vtable+34. Exact count at101e2398; value→1016f5ec→ST0→1013df50→EAX→H.m_cTriggersLeft14c; handled1. No intermediate FSTP float32 in this caller, no lower bound, no count clamp. For finite in-range values the helper truncates toward zero (e.g.2.9→2, -2.9→-2); count0 is later defaulted to2 by Spawn. It does not impose positive-only map input.

Native helper1013df50 checks signed global102328ec>=2: FISTTP32 consumes ST0; otherwise extracts80-bit sign/exponent/mantissa and forms the truncated result, consuming ST0 through its FP paths. Invalid/out-of-range ordinarily yields integer-indefinite80000000 when FP execution continues; exceptions/processor-mode lifecycle are not redefined by this parser. The backend numeric grammar/locale is external. Unknown key forwards10102480(H,K), no own handled reset. Saving count as FIELD_INTEGER is already linked through the native TOGGLE descriptor.

## 0x10110cf0 — CTriggerCounter_SpawnCountDefaultAndUse

Spawn счётчика задаёт wait=-1, назначает CounterUse и заменяет только нулевой count на2.

Thiscall H, plain RET. Initial CMP H14c,0 flags survive intervening stores: H10c=bf800000; H80=1010a4c0; only EQ writes H14c=2. Negative and positive nonzero inputs remain. No InitTrigger, model/solid/Touch initialization, Precache or Think scheduling inside this body. Counter is activated by Use; do not copy multiple Spawn's brush setup into it without separate evidence.

## 0x1010a4c0 — CTriggerCounter_CounterUseConsumeThenActivate

Каждый Use сначала уменьшает count и сохраняет activator; при достижении0 пытается запустить общий Activate, независимо от типа ON/OFF/SET.

Thiscall(H,A,caller,useType,value), RET10h; export ordinal61. Ignores last three arguments. DEC DWORD H14c (32-bit wrap), then10017740(H+e4,A), then signed compare current count<0→return. Even exhausted calls mutate count and handle. Not saturating: INT_MIN decrement wraps toINT_MAX. For nonnegative count resolve100177a0(H+e4), immediately read returned.private.pev.classname without NULL validation; missing/stale handle can fault. Exact classname player plus !(V.spawnflags&1) enables diagnostics; no virtual IsPlayer check here.

Read count again. Positive with diagnostics: count1/2/3 selects literal Only 1/2/3 more to go..., other positive selects There are more to go.... Uses engine AlertMessage(type1), not a HUD/user-message/centerprint call and not necessarily visible to the activator. At0, optional AlertMessage(type1,"Sequence completed!"), fresh resolve10017790(H+e4), then10108bc0(H,resolved). No return-result check or restoration of count if master/time gate declines activation. Thus count0 can be consumed without targets firing; next ordinary Use becomes-1 and stops. A later external count reset or wrap would be required to retry. Diagnostics may occur before the declined activation.

# Factory and export binding

Each factory below is cdecl(entvars*)/plain RET with EAX private result. The full
92-byte bodies match the PASS214 CTriggerHurt factory apart from vptr immediate:
input NULL→CreateEntity→if nonnull use E+80; then read V20c. Existing nonnull
E.private7c returns unchanged with no RTTI/initialization. Otherwise allocate180h,
nonnull→vptr then pev. Create failure proceeds to a null-derived V read; allocation
failure executes XOR EAX,EAX then MOV[EAX+4],ESI. Saved C's iRam00000004 existing
path is wrong. No automatic Spawn, default count, memset or safe failure return
is inserted. Vtable/RTTI bytes and all three relative control-flow graphs checked.

## 0x10108250 — GetClassPtr_CTriggerCounter

Фабрика CTriggerCounter: выделяет180h байт и привязывает vtable101e2278; существующий private возвращает без перепроверки класса.

Shared factory ABI/failure behaviour is described above. Native RTTI names CTriggerCounter. Vtable Spawn+2c=10110cf0, Precache+30=1010f040, KeyValue+34=1010cf70, Save+38=10102b20, Restore+3c=10102890. Successful allocation itself does not install CounterUse or default count; Spawn does that separately.

## 0x10108610 — GetClassPtr_CTriggerMultiple

Фабрика CTriggerMultiple: выделяет180h байт и привязывает vtable101e1dac; существующий private возвращает без перепроверки класса.

Shared factory ABI/failure behaviour applies. Native RTTI names CTriggerMultiple. Spawn+2c=10110f40, Precache+30=1010f040, KeyValue+34=10102480, Save/Restore=10102b20/10102890. Common damage parser1010d050 is NOT this class's KeyValue binding; its map parameters go through CBaseToggle directly.

## 0x101086d0 — GetClassPtr_CTriggerOnce

Фабрика CTriggerOnce: выделяет180h байт и привязывает vtable101e1ee0; существующий private возвращает без перепроверки класса.

Shared factory ABI/failure behaviour applies. Native RTTI names CTriggerOnce. Spawn+2c=10111000; Precache/KeyValue/Save/Restore same checked targets as multiple. Own native Spawn's negative-wait write provides one-shot policy; no distinct contact handler or separate countdown storage is constructed here.

## 0x10115e80 — trigger_counter_ExportFactoryThunk

Экспорт trigger_counter ordinal776: пять байт tail JMP10108250, без отдельной логики Spawn.

Preserves original cdecl frame and factory EAX. Saved C expands the factory algorithm; this record is a native export bridge, not another allocator implementation.

## 0x10115f40 — trigger_multiple_ExportFactoryThunk

Экспорт trigger_multiple ordinal790: пять байт tail JMP10108610, без отдельной логики Spawn.

Preserves original cdecl frame and factory EAX. Expanded provider C and native five-byte thunk are deliberately distinguished; no additional validation or lifecycle call.

## 0x10115f50 — trigger_once_ExportFactoryThunk

Экспорт trigger_once ordinal791: пять байт tail JMP101086d0, без отдельной логики Spawn.

Preserves original cdecl frame and factory EAX. This entry does not set wait itself; the separately bound virtual Spawn10111000 does. Engine export dispatch order is not established by the thunk alone.

# Queue / scope

-17 previous pending records now have full native-backed local contracts. Three
  are five-byte exports and three share the factory algorithm; counts do not imply
  seventeen unique complex gameplay systems or compilable recovered sources.
- PASS214 hurt damage mask now has its KeyValue producer and native save field.
  Counter count producer→Spawn→Use→master/targets→delay/removal is connected.
- Closed local contact filter, secret increment, noise precache/play link,
  callback installation and exact wait/NaN/tail-call order. Vtable bindings connect
  already reviewed CBaseToggle Save/Restore; historical contracts remain untouched.
- Still open: engine Touch/Use scheduling and forced retouch, all alternate callers
  and indirect writes, trigger_secret creation/enemy assignment, complete parent
  scheduler/reentrancy lifetime, use-message display details and runtime parity.
  KeyValue iuser1/netname engine assignment remains its own producer path.
- Do not infer direct Use support for multiple/once from the common Activate body:
  their examined Spawn does not install H80. Counter explicitly does.
