# PASS272 — timer clock and inherited helper boundaries

Static original-DLL evidence only. No target execution, game/resource changes, or additional catalog credit. Parent owns the four CFuncTimer primary bodies. This report follows PlayerTouch's clock call and rechecks three already-reviewed helpers; it does not reconstruct CRT source or claim entire engine behavior.

Original binary: `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `p272_clock.json` preserves full raw bytes, original disassembly, individual hashes and available canonical C hashes for all six bodies. Independent PE mapping verifies every disassembly byte; import descriptors are decoded independently of objdump's printed names. `p272_clock_capture.py` reproduces this evidence without loading the DLL.

## Scope and credit

| Entry | End exclusive | Bytes | Status |
|---|---|---:|---|
| 1010eb90 | 1010ec58 | 200 | CFuncTimer::PlayerTouch, parent's primary |
| 10174f1b | 10174f37 | 28 | Complete static CRT wrapper support; no saved C/catalog card |
| 10174da4 | 10174e52 | 174 | Complete static CRT clock formatter support; no saved C/catalog card |
| 1001f160 | 1001f191 | 49 | Existing REVIEW variadic formatter |
| 10119810 | 10119896 | 134 | Existing REVIEW UTIL_ProFontMessage |
| 10119900 | 10119ac1 | 449 | Existing REVIEW UTIL_RemoveWithBossBarCleanup |

No additional primary set is proposed. The two clock helpers are full native support (202 bytes, 84 instructions), not absent game source files newly marked recovered. PlayerTouch's decompiler name `FID_conflict_common_strtime<char>` does not by itself prove the implementation; native instructions and import metadata do.

## Exact wall-clock chain

PlayerTouch calls 10174f1b at 1010ebc8 with one cdecl pointer to its stack `[EBP-10h]`, then cleans four bytes. The pointer reserves twelve bytes before the cookie at EBP-4; the clock writes only nine. This is separate from the 128-byte message buffer at EBP-90h. Clock return EAX is ignored.

**10174f1b**, cdecl `(char *buffer)`, plain RET: pushes literal size 9 and the original buffer, then calls 10174da4. Its two arguments are caller-cleaned by two POP ECX instructions. `NEG EAX; SBB EAX,EAX; NOT EAX; AND EAX,[EBP+8]` returns the original buffer if the helper returned full EAX zero, otherwise null. This is not a low-byte success test. The no-op `MOV EDI,EDI` is part of the 28-byte body.

**10174da4**, cdecl `(char *buffer, unsigned size)`, plain RET and cookie-protected frame:

1. If buffer is null or size is zero, calls 10175fa9, writes decimal 22 through its returned pointer, calls 1016fa52, and returns 22 if that callback returns. It does not write the buffer first.
2. With non-null buffer and nonzero unsigned size, writes buffer[0]=0 before checking size >=9. A size below9 writes decimal34 through 10175fa9's returned pointer, calls 1016fa52, and returns34 if the callback returns. Only the first buffer byte is cleared. Negative signed bit patterns are large unsigned sizes, not rejected as negative.
3. For size>=9, invokes the original IAT **101a1104** with pointer `[EBP-14h]`. The API uses stdcall one argument. That 16-byte local is read as WORD hour at +8, minute at +a, second at +c. Three unsigned DIV-by-10 operations create tens/remainder bytes; adding ASCII '0' emits `HH:MM:SS` at offsets0..7, colons at2/5, NUL at8. It returns full EAX0 and does not clear a preexisting errno value.

The import is independently proven as **KERNEL32.dll!GetLocalTime**:

- Import descriptor 10210020: `7000210000000000000000006802210000101a00`.
- DLL name 10210268: `KERNEL32.dll`.
- Lookup slot 10210174 and original IAT slot 101a1104 both contain `fe062100`, pointing to hint/name RVA2106fe.
- Hint is 612 decimal (264h); name at10210700 is `GetLocalTime`.

Thus this samples the machine's local wall clock, not `gpGlobals->time`, an elapsed game timer, UTC, or a persisted stopwatch duration. The wrapper formats the supplied hour/minute/second directly; no locale lookup, 12-hour conversion, date, timezone name, milliseconds or arithmetic between start/end appears in these bodies. Output reflects one API snapshot. Valid clock ranges produce fixed eight characters plus NUL; arbitrary invalid WORD inputs are not range-checked and would produce truncated ASCII arithmetic. OS clock/timezone behavior remains external.

10175fa9 is treated here as a returned error-storage-pointer boundary and 1016fa52 as the subsequent invalid-parameter callback boundary; their complete TLS/handler machinery is not reviewed or credited. The stored values and ordering are native facts, while a nonreturning handler remains possible. All returns call existing cookie helper1013dbb3; it is not a buffer-capacity guard.

## PlayerTouch ordering and iuser1 identity

ENTVARS descriptor **1021b040** raw `0a0000003c541e104802000001000000`: type10 INTEGER, name pointer101e543c=`iuser1`, offset248, count1, flags0. This agrees with prior `analysis/player-map-bootstrap/evidence.json`; it is not inferred solely from portable headers.

PlayerTouch retains original M in EDI and original touching entity in ESI. Null toucher skips everything; otherwise its no-argument virtual+d0 must return full EAX nonzero. After this callback, it samples the local clock, then rereads M.pev and tests iuser1 against zero. Zero selects STARTING, any nonzero value (including negative) selects ENDING. No iuser1 write, elapsed time calculation or state transition occurs here.

Exact literals:

| Address | String |
|---|---|
| 101e4ba4 | `STARTING TIMER AT %s - SAVED IN CONSOLE` |
| 101e4bcc | `Start time was %s\n` |
| 101e4be0 | `ENDING TIMER AT %s - SAVED IN CONSOLE` |
| 101e4c08 | `End time was %s\n` |

Calls 1001f160(messageBuffer, selectedFormat, clockBuffer), then 10119810(original toucher, messageBuffer, 2, 0), then engine AlertMessage at1022303c(1, selectedConsoleFormat, clockBuffer), then 10119900(original M). All outputs use the same local clock buffer. Delayed cleanup at1010ec3a removes40 bytes: 12 formatter +16 ProFont +12 alert arguments. Removal has separate four-byte caller cleanup. The body's final return is RET4; cookie check runs on gated-out paths too. It does not reread/validate the toucher after callbacks, and print failure does not suppress console output or removal.

## Existing helper contracts, rechecked against full native and C

**1001f160** is an unbounded-size variadic sprintf-like wrapper. It prepares `(destination, ffffffff, format, locale0, va_list)` before calling10001790 to obtain runtime options; then pushes option high DWORD and low DWORD OR1 for1015cf61. Earlier five arguments stay on the stack, so the final formatter consumes seven cdecl arguments; cleanup is28. Signed-negative EAX is normalized to -1, otherwise retained. PlayerTouch ignores that result. The fixed format and nine-byte clock output make this caller's ordinary message short; this does not establish a general bound in the formatter or audit all printf internals.

**10119810** is cdecl `(recipient, text, style, broadcastByte)`. Only the low byte of arg4 controls broadcast. With0 as passed here, null recipient or recipient.virtual+d4()==0 suppresses the message. An accepted recipient gets MessageBegin(8, globalID10226568, NULL, fresh recipient.pev.edict), WriteByte(style), WriteString(text), tail JMP MessageEnd. The existing registration contract identifies ProFont; ID storage is not a constant wire ID. Nonzero broadcast uses destination2 and null recipient. This call does not prove delivery, rendering or client text lifetime. PlayerTouch's +d0 gate does not replace the helper's separate +d4 gate.

**10119900** is cdecl `(entity)` with null guard. For a non-null entity, BYTE entity+0a may trigger existing boss-bar cleanup: clear that byte, enumerate player indices1..fresh maxClients, require player virtual+d0 and private player pointer, compare tracked-name string with the entity targetname, emit BossBar mode2 and clear tracking fields for matches. This read-only audit does not add new credit to that chain. Then it calls10102c50 with ECX=original entity, rereads pev to OR flags1a8 with40000000h, rereads pev again to clear targetname1d0. Removal is cleanup plus a kill flag, not immediate engine free/delete in PlayerTouch. No output target dispatch is added to the timer body.

## Bounded fixtures

`p272_clock_fixtures.py`: **521 cases / 34,875 steps / 84 of84 instructions** across the two complete clock support bodies. Original bytes are checked against independent PE mapping; the historical instruction VM is hash-pinned. Explicit mocks supply GetLocalTime, error storage, returning invalid-parameter handling and cookie verification. Coverage includes null/zero/short buffers, unsigned large sizes, midnight/noon/end-of-day digits, full return values, nested calls and real RET effects. See companion fixture notes. No OS API, target DLL, game or real CRT error handler is executed, and the 202-byte support coverage gives zero added catalog primary credit.
