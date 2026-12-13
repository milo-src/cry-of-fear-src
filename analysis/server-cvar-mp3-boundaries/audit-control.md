# PASS268 — CTriggerChangeCVar control audit

Static original-byte audit only. Original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native bodies read; independent PE section mapping is cross-checked byte-for-byte against objdump by the companion fixture. No target execution, game changes, source reconstruction or whole-class completion claim.

| Entry | End exclusive | Bytes | Native SHA256 |
|---|---|---:|---|
| Think101128b0 | 1011292b | 123 | 3af9e8ac8ab6e131cc78bc0e6417fa72676399d0bbe89cd495181c25c455a3f1 |
| Use10114550 | 10114678 | 296 | 5f893c2b604e47aa62980422b9268929e8afa2621d2f4ffa46d406958310c155 |

Canonical sources: `decompiled/server/partial-pass/functions/0x101128b0.c` and `0x10114550.c`. Think was catalog `символ`, not REVIEW; Use was unreviewed. These are two new primary bodies, 419 bytes, 114 instructions. Dependencies and identity support are not additional new coverage here.

## Identity and field vocabulary

CTriggerChangeCVar vptr101e4028, COL10202124, TypeDescriptor1021fd6c, CHD10202138/BCA10202148 identify a direct CBaseEntity subclass. Slots +e0 and +e8 identify Think and Use. Comparison against 71-entry CBaseEntity vptr101a2360 yields only five own overrides: Save+38=1010ff10, Restore+3c=1010f730, ObjectCaps+40=1010e9f0, Think and Use. No own Spawn or KeyValue. Factory10108010 allocates1dc; export trigger_changecvar ordinal767 at10115e10 jumps to that factory. Boundary101e4144 is the class-name string, not an extra method. Think also has decorated export ordinal324.

Let M be saved original ECX, V=[M+4], G=[10223188], S=[G+98]. Native entvars offsets: spawnflags1a4, netname1d4 (CVar key), message1d8 (new value), armorvalue1c0 (delay). Native descriptor1021af10 has type0/name101e5398=`armorvalue`/offset1c0/count1/flags0. Stored original-value buffer starts M+dc and has256 bytes; own CHARACTER descriptor1021a3c0 confirms this extent, but lifecycle/persistence is audited separately. Runtime active bit is80000h.

Engine table10222f48: pointer10222fe4 is slot39 ServerCommand; pointer10223030 is slot58 CVarGetString. ServerCommand queues text: neither body calls ServerExecute or directly CVarSetString. Exact PE strings:101e4158=`%s "%s"\n`;101e4164=`%s %s\n`.

## Think101128b0

Thiscall, no stack arguments, plain RET1011292a. ESI holds M. Stack frame reserves104h bytes: local256-byte command buffer at EBP-104h and cookie at EBP-4. Initial cookie is [1021baf4] XOR EBP; every normal exit passes restored cookie in ECX to1013dbb3.

1. Read initial V and test80000. Inactive returns without formatting, queuing or state writes.
2. Active converts initial V.netname through current S, passes M+dc as saved value to cdecl formatter1001f160(local256,101e4164,key,saved). **The Think format is unquoted.** There is no netname-zero guard or CVarGetString call.
3. Call ServerCommand(local256) at10112906. This happens before clearing the active bit. Four formatter arguments plus one command argument are removed together by ADD ESP,14h.
4. After the command callback, reread [M+4] and clear80000 on that fresh entity-state pointer. Thus callback mutation of pev/flags affects the final target and result. The queued callback sees the old bit unless an earlier callback changed it.
5. Restore registers/frame, check cookie, return. EAX is incidental; no boolean success contract is present.

There is no scheduling, nextthink cancellation or removal in this body. There is no escaping or bounded-format proof in the wrapper.

## Use10114550

Thiscall four arguments `(activator, caller, useType, floatValue)`, native RET10h10114675. Saved C incorrectly displays only three arguments. Only useType at EBP+10h is consumed; the other arguments are ignored. ESI caches M and, after the gate succeeds, EDI caches fixed M+dc. The same256-byte local and cookie protocol applies.

1. Initial V.netname must be nonzero. This guard occurs only once.
2. Call already-reviewed ShouldToggle100183a0(useType,initialFlags&80000), two stack arguments with helper RET8. Full EAX zero denies; nonzero continues. The known helper accepts types2/3 always; type0 denies when off, type1 denies when on, other values pass. Its existing contract is support, not new coverage.
3. Reread G/S/[M+4]/netname/active bit after the helper. Thus mutation can change the selected action and key; a key changed to zero is still converted as S+0, without repeating the initial guard.

If fresh state is active:

- Format `(local256,101e4158,freshKey,M+dc)` using the **quoted** format.
- After formatting reread [M+4] and clear80000 **before ServerCommand**. No getter, copy, scheduling or explicit cancellation of a pending Think.

If fresh state is inactive:

- Push count256, call CVarGetString(freshKey), remove only its argument. Then call strncpy1016f700(M+dc,returnedPointer,256); count remains the third argument. This is a count-bounded copy; input length>=256 does **not** guarantee a NUL terminator. There is no subsequent explicit terminator.
- After getter/copy, reread G/S/[M+4]/netname/message and format `(local256,101e4158,freshKey,freshMessage)`. ADD ESP,1ch cleans all three copy arguments plus four formatter arguments.
- After formatting reread [M+4], set80000, then reread [M+4] and load armorvalue1c0 as float.
- COMISS(delay,zero101a1370), JB10114647 skips scheduling for negative and unordered NaN values. Ordered zero including negative zero, positive values and +infinity take the scheduling path. Call fresh virtual+8 with original M as ECX and one raw float argument; helper consumes4. Inherited1000e1f0 is a relative scheduler forwarding to virtual+4(delay,0), not proof of exact wall-clock timing.

Both action branches then queue the already-formatted local command through ServerCommand. Flag update and optional scheduling precede queueing. Unlike Think, no state rewrite follows the command. Scheduler mutation cannot rebuild the already-formatted text; callbacks can alter state without a subsequent correction. This is order preservation, not an atomic transaction or reentry safety claim.

There is no formatter capacity argument, escaping or robust quoting in these wrappers. The quoted Use format and unquoted Think restore are observably different for saved values containing whitespace or command syntax. We preserve that evidence rather than replacing it with a cleaner intended behavior. The full parser, CRT formatter, engine CVar implementation and scheduler/reentry implementation are outside these two bodies.

## Evidence and bounds

Dependencies already audited elsewhere: ShouldToggle100183a0 (`analysis/server-button-variants/contract.md`, also bubbling/laser/sprite packets), strncpy1016f700 (`analysis/server-inventory-key-use/contract.md`), base scheduler1000e1f0. Serializer/lifecycle audit belongs to the separate PASS268 report. No dependency is counted anew here.

Companion `p268_cvar_control_fixtures.py`: PASS157 cases /5902 steps /114 of114 original instructions, including both returns, explicit external mocks and normal cookie validation. It verifies quoted/unquoted formats, branch/order, copied extent, schedule NaN gate, fresh reads across callback mutations, single initial key guard, preserved registers/frame and RET16. See fixture notes for limitations. No original DLL function or queued command was executed.
