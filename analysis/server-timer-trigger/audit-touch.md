# PASS272 — CFuncTimer::PlayerTouch, original-native audit

Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native body `[1010eb90,1010ec58)` read: **200 bytes /66 decoded instructions**, native SHA256 `46c1f15a3756a3822421ff8bf599581a2cca4be0e0f86cd9ef903119f900b611`. Independent PE mapping matched every objdump byte row. `p272_touch.json` includes canonical source hash, complete ASM/native bytes, four exact literals and existing dependency pins. No original DLL function or game was executed.

## Behavior and ABI

This is the exported CFuncTimer::PlayerTouch, thiscall `(M, other)`, **RET4**. EDI caches original M, ESI caches original other; EBP anchors the caller. Frame reserves0x90 bytes: formatted message starts at EBP-90 and occupies128 bytes; time buffer starts at EBP-10 and has12 bytes before the security cookie at EBP-4. The cookie is `global1021baf4 XOR EBP`.

NULL other returns through cookie checking without any virtual/clock/output/removal calls. Otherwise call other.vptr+d0 with ECX=other and no stack arguments (IsPlayer role); test **full EAX**. Zero returns, every nonzero DWORD proceeds. There is no low-byte normalization, alive/team/master/flags/Touch-latch check. The original other pointer remains cached in ESI across all callbacks even if the caller argument slot changes.

The first successful action is cdecl **10174f1b(timeBuffer)** at1010ebc8, one DWORD with caller cleanup4. This is the actual common_strtime-style entry, not game time or elapsed-time arithmetic. Its return value is ignored. The separate clock dependency audit establishes local wall-clock production; this wrapper only requests a string. There is no initial clearing of either local buffer and no successful-conversion/NUL/length check here.

Only **after the clock call**, read fresh M.pev and compare DWORD at+248 with0. Zero selects START; **any nonzero value**, including negative/unknown values, selects END. No enum validation, count/duration calculation, stored start timestamp, timer subtraction, monotonic clock or formatter branch change occurs afterward. The named native field at+248 is handled by the separate descriptor audit; no stock-SDK assumption is needed for this comparison.

|Mode|HUD format|Console format|
|---|---|---|
|0|101e4ba4: `STARTING TIMER AT %s - SAVED IN CONSOLE`|101e4bcc: `Start time was %s\n`|
|Nonzero|101e4be0: `ENDING TIMER AT %s - SAVED IN CONSOLE`|101e4c08: `End time was %s\n`|

The branch calls existing cdecl1001f160(messageBuffer,HUDformat,timeBuffer), three DWORDs. This is the unlimited-size variadic formatter wrapper, **not snprintf(buffer,128)**. Its EAX result is ignored; the caller provides no capacity. For ordinary short strtime output the fixed message fits, but safety under malformed output is not established by this wrapper or the later cookie check.

Next cdecl **10119810(cachedOther,messageBuffer,2,0)**, four DWORDs. Existing REVIEW identifies it as **ProFont**, not CenterPrint/TextMsg: style BYTE2 plus STRING, recipient mode with broadcast byte0. The helper has its own recipient virtual+d4 eligibility and ordinarily sends MSG_ONE_UNRELIABLE destination8. Style2 is not a two-second duration. The Touch's earlier virtual+d0 gate does not prove that the ProFont helper will actually send. ProFont result/eligibility is not inspected here.

Then cdecl engine AlertMessage cell1022303c receives `(1,consoleFormat,timeBuffer)`, three DWORDs. Its function pointer is loaded freshly at the call. HUD and console have distinct formats but use the same local time string address. Arguments for format/ProFont/Alert remain on the stack until **one ADD ESP,28h** at1010ec3a removes all ten DWORDs (3+4+3). The decompiled call shapes are consistent only when these independent argument groups are kept separate.

Finally cdecl **10119900(originalM)**, one DWORD/cleanup4. Existing REVIEW is deferred UTIL_RemoveWithBossBarCleanup: cleanup and mark-for-removal behavior, not immediate memory free. This happens after console output regardless of formatter result or whether the ProFont helper sent anything, assuming calls return normally. There is no local Touch disabling, early one-shot latch or removal-result check. A reentrant successful Touch before removal can repeat the sequence; actual runtime reachability is not tested.

All exits load the saved cookie, XOR it with EBP and call1013dbb3, then restore frame/nonvolatile registers and RET4. Cookie-failure backend is a dependency and is not simulated as a normal return. EAX is incidental, not a success or measured-duration result.

## Freshness and failure boundaries

- Other and M are preserved across the IsPlayer, clock, formatter and output calls. No reread of the caller's other slot or target lifetime/serial validation occurs.
- M.pev and +248 are read after the clock callback, so changes during IsPlayer or clock can change which message is selected. Later mode/pev changes during formatting/ProFont/Alert cannot reselect the branch or original removal receiver.
- The timeBuffer address is formed afresh for format and console, but its storage is shared. The wrapper does not snapshot a second string or query time twice.
- Formatter, clock and ProFont return values are ignored. Failure without a usable string can expose uninitialized/unterminated local data to later operations; no synthetic fallback is added to the contract.
- Alert, output and deferred removal may have external effects. There is no rollback or transaction and no local guard against callback reentry.

## Existing contracts reused

`analysis/server-client-effects/contract.md` and evidence establish ProFont transport/ABI. `analysis/server-skill-refresh/contract.md` establishes formatter1001f160 and its unlimited backend size. Existing10119900 REVIEW and the Booksimon trigger contract establish deferred removal; no additional review count is assigned to these helpers. Clock10174f1b is owned by the separate clock audit, not guessed from a function-name label.

This is a full static contract for one200-byte wrapper, not recovered source/runtime equivalence. Real system clock/timezone, CRT error/locale behavior, formatter backend, recipient eligibility, message rendering and engine removal remain explicitly separate dependencies.
