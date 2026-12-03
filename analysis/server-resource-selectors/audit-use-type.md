# PASS262 independent native use-type decoder and caller audit

Static original PE only. No target execution, resource edits or historical packet edits. Full canonical C and all native instructions read for the three ranges below. Canonical C hashes match partial-pass/index.json. SHA256 original hl.dll: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

| Entry | End exclusive | Bytes | Native range SHA256 |
|---|---|---:|---|
|101168b0|101168ec|60|1f0753a8e16965a558a799662f7bba1a805cfec1128ca5f9d677519ec60e3fbd|
|10016070|1001649f|1071|d5b7d9620e0f2759874017459084794e1d35987fccb37dddc62451f0d80e7f9b|
|10115680|101159e6|870|13e6cc97d330bcd22eae64b12acbffaa52790ea996a8f7799a745c501c2260f8|

Original mapping independently obtained from DOS/NT PE32 headers and section raw offsets, not loading DLL. Below addresses/offsets/masks are hex unless explicitly decimal. M=this; V=[M+4]; G=*10223188; S=[G+98]. ABI names activator/caller/useType/value correspond to SDK USEPTR and native argument positions; original symbolic function names are not asserted solely from decompiler labels.

## 101168b0: exact decoder, including outside-body table

cdecl `const char *name(uint32_t rawType)`, one DWORD at [EBP+8], plain RET; EBP preserved. EAX receives borrowed static pointer, ECX/this never read, no calls, allocation, writes, validation callbacks or string construction. C's mutable `char *` is not ownership permission. Returned strings are in PE `.rdata`, characteristics 40000040 (initialized/readable, not writable). Lifetime is mapped module lifetime; callers must neither free nor modify. Runtime protection changes are not analyzed.

CMP EAX,6 / **unsigned JA** at 101168b9 sends all unsigned values greater than 6 to default. Therefore every negative signed32 input also defaults; do not use signed `type <= 6` followed by unchecked indexing. Inputs 0..6 use seven DWORD entries at **101168ec..10116907**, outside Ghidra's 60-byte body. Table raw SHA256 `c8f635049bd91f573020d60f4a3399a7e86b8b377d303829c2223d616fe2429a`. The data must not be interpreted as executable LEAVE/IN/ADC instructions from linear objdump.

| Input | Table cell | Branch target | Returned literal pointer | Exact NUL-terminated text |
|---:|---|---|---|---|
|0|101168ec|101168c9|101e586c|USE_OFF|
|1|101168f0|101168c2|101e5864|USE_ON|
|2|101168f4|101168e5|101e5894|USE_UNKNOWN!?|
|3|101168f8|101168d0|101e5874|USE_TOGGLE|
|4|101168fc|101168d7|101e5880|USE_KILL|
|5|10116900|101168e5|101e5894|USE_UNKNOWN!?|
|6|10116904|101168de|101e588c|USE_NOT|
|all others|no table read|101168e5|101e5894|USE_UNKNOWN!?|

Holes 2 and 5 are deliberate original behavior. SDK names 2 USE_SET, but decoder does NOT return USE_SET. Relay recognizes configured5 as same/incoming, but decoder does NOT return USE_SAME. Name decoding is diagnostic only and does not reject either value from gameplay. Known target dispatch semantics must not be inferred just from the six strings. Bounds stop at 10116908 exclusive for table; CC alignment follows, and a distinct procedure begins 10116910.

## 10016070: env_state Use and decoder callers

ECX=M, **four** stack DWORD `(activator,caller,useType,floatValue)`, all returns RET10h. Saved C incorrectly displays only three parameters. ESI initially stores useType from EBP+10. Incoming caller and float value are never used; activator is used only in immediate target paths. First direct10018350 receives this M and one actual useType DWORD; its caller ABI is hidden in C. If it returns zero, skip initial master call. Otherwise call existing Master10119060(M+e8, **NULL context**, not activator). Rejection of either predicate enters diagnostic branch. Success calls fresh virtual5c and switches on its full EAX, unsigned >3 returns immediately without diagnostic.

State table100164a0..100164af = [10016248,100160b7,100160b7,10016248], SHA256 `e0e4848913412cfcc956ff5fc54356e3b86353b65a7746da1031015e19482e6f`, beyond primary body (1001649f is alignment NOP). State0/3 goes turn-on path; state1/2 goes turn-off. These state numbers are not useType values and must not be decoded using101168b0.

Turn-off: read floatM+e4. UCOMISS0/LAHF/TEST AH,44/JNP immediate path only for ordered +/-0. Any nonzero, negative, infinity or masked NaN writes M+dc=3; optional debug emits promoted double delay, then **rereads delay after diagnostic callback**; calls fresh virtual8(floatDelay), RET16. With debug disabled, the originally loaded delay is passed. Immediate path writes M+dc=0, optional logging, then FireTargets10101ff0(S+freshV.target1cc,activator,M,type0,value+0), then freshV.noise2? rawfield1f4 via same helper with type3/value+0. No local nonzero-target gate surrounds either FireTargets call. Then CancelThink10017ad0(M).

Turn-on is symmetric using delayM+e0; delayed stateM+dc=1; immediateM+dc=2; first FireTargets type1, second rawV1f0 type3, both value+0. Targets/ownV/stringbase are freshly read between calls. Original caller is replaced by M. No rollback/lifetime guarantee around callbacks. C misses each helper's actual five stack DWORDs and virtual8's float argument. Do not equate delayed state write with actual completion; completion callback is outside this body.

Rejected branch: first freshV.spawnflags lowBYTE bit2 gates all diagnostics. If absent, return, **no second master test**. If present, emit prefix `DEBUG: env_state "%s" ` with fresh targetname; then re-evaluate Master10119060(fresh M+e8,NULL). This test is performed even when the first predicate failed and initial master was skipped. It is not a cached reason for initial rejection. Logging/master callbacks may change state.

- Second master false: at1001642d push already computed S+master; at1001642e push ESI useType;1001642f calls **decoder with one DWORD**, cleanup4 leaves prepared master pointer. Then AlertMessage1022303c(1,format,decoderResult,masterString). Thus Ghidra's apparent second decoder argument is actually a later variadic alert argument. Correct format: `ignored trigger %s; locked by master "%s".` plus LF. Return RET16.
- Second master true and useType exactly1: literal already-on diagnostic; no decoder.
- Exactly0: literal already-off diagnostic; no decoder.
- Every other32bit value: push ESI at10016482, call decoder10016483, push its result, format/type, AlertMessage; combined cleanup10h covers decoder4 plus alert12. The C noarg decoder call is wrong.

The returned name pointer is only consumed by AlertMessage as `%s`; it never becomes a type or affects the accepted/rejected decision. Missing-master/inversion/context rules remain in existing server-targets/contract.md. Shared scheduling/CancelThink contracts remain existing work.

## 10115680: trigger_relay Use and diagnostic versus dispatch semantics

ECX=M, fourDWORD Use signature `(activator,caller,useType,floatValue)`, RET10h. EBX snapshots activator; incoming caller unused. Initial Master10119060(M+f0,activator) is called before other branches. Debug means current spawnflags lowBYTE bit2, separate from the signed/high-bit test described next.

### Locked master

Read alternate handle M+f4. If zero, optional diagnostic then return; **neither dispatch nor remove-once path runs**, even if spawnflags bit1. If nonzero, compare whole signed V.spawnflags against0 at101156b3. Choose incoming useType if **signed spawnflags<0** (high bit80000000); otherwise choose configured M+ec. At101156d0 PUSH ECX merely reserves floatValue slot, overwritten +0 at101156d1; another PUSH ECX101156da is actual type. FireTargets10101ff0(S+alternate,activator,M,chosenType,**0.0f**) at101156de. This bypasses UseTargets delay/killtarget and does not evaluate V.message or use incoming value. Configured5 is NOT resolved to incoming type on this locked path unless high-bit condition selected incoming independently. After dispatch freshV and optional diagnostic read fields again, then current flags feed remove-once tail.

### Allowed master

EDI captures original incoming useType. If debug, decoder at10115787 receives EDI, then diagnostic `was sent %s`; combined cleanup14h includes decoder4 plus fourDWORD AlertMessage. Activator label is V.targetname if nonzero else V.classname (both pool strings), or literal no-locus when activatorNULL. No original caller label.

FreshV.target1cc==0 AND M.killtargete0==0 causes optional newline then **early return bypassing removal**, even if bit1. If either present, V.message1d8 nonzero evaluates100b81e0(activator,S+message), stores ST0 narrowedfloat into original `[EBP+14]` value slot. OwnV is read again after evaluator.

Then capture configured type ECX=[M+ec] and branch:

| Configured type at10115857 | Type passed to UseTargets | Float value |
|---|---|---|
|5|original incoming type snapshot EDI|incoming/evaluated value reread from stack after optional diagnostics|
|2|fresh M+ec reread at101159a0|incoming/evaluated value reread from stack after optional diagnostics|
|all other32bit types|fresh M+ec reread at101159a0|positive zero|

Normal same5 does not pass raw5. Ratio2 retains value; generic type including0/1/3/4/6/negative discards value to+0. The optional evaluator can still run before discard. `M+ec` is reread on non-same paths **after diagnostic callbacks**, so logged configured type and dispatched type can diverge under mutation. Same5 chooses its branch before logging and retains original incoming type even if callback changes M+ec. UseTargets10102930(M,activator,chosenType,value) is exactly thiscall3DWORD RET12 (existing server-queue-b/contract-extra.md); source C falsely shows no arguments. This caller does not ensure ultimate delayed value preservation: existing delay helper deliberately loses float value in temporary entity.

### All five decoder calls in relay

-10115787: incoming EDI for initial was-sent diagnostic.
-1011588c: incoming EDI for same5 delayed diagnostic; eight-byte double delay already below arg, not extra decoder args. Decoder cleanup4 then AlertMessage(1,format,name,doubleDelay), cleanup14h.
-101158b0: incoming EDI for same5 immediate diagnostic; decoder arg kept until combined cleanup10h after AlertMessage.
-1011596b: configured ECX snapshot for generic delayed diagnostic; same double/cleanup pattern.
-10115987: configured ECX snapshot for generic immediate diagnostic; same combined cleanup pattern.

Configured2 logs ratio as promoted double without invoking decoder. Delay comparisons in all diagnostic branches use UCOMISS0/LAHF/TEST44/JNP: only ordered +/-0 prints now; nonzero/negative/Inf/maskedNaN prints in-seconds. These are diagnostic decisions, not independent scheduling implementations. Float values/delays are promoted to double for `%f`; no float pointer argument.

### Removal tail and native logging defect

After successful UseTargets, reload freshV.spawnflags. After alternate FireTargets, flags are likewise fresh after any optional locked diagnostic. Bit1 triggers removal; bit2 additionally calls AlertMessage(1, `trigger_relay "%s" removes itself.` + LF) at101159cd **without providing a `%s` argument**. Two pushes, cleanup8 only. This is a real native varargs mismatch, not a Ghidra formatting artifact. Arbitrary stale stack data may be consumed by external AlertMessage; do not claim a valid targetname output, benign behavior or repair the original silently. Then cleanup10119900(M). No decoder call in removal tail, no direct free here, no re-read of removal decision after logging. If bit1 clear return. Ignored/empty-target early exits never reach this tail.

## Reconstruction boundaries and key corrections

1. Decoder holes2/5 remain UNKNOWN; do not normalize unknown types or complete enum names to match SDK.
2. Decoder requires one DWORD everywhere; prepared varargs/float doubles below stack argument are not decoder parameters.
3. Both Use methods have four args/RET16; Ghidra loses env_state fourth unused value and several helper arguments.
4. Exact signed spawnflags gate on alternate-target dispatch differs from configured same5 handling in accepted relay path.
5. Logs are native engine callbacks with fresh reads afterward; do not cache all state before diagnostics.
6. Return EAX from both Use functions is incidental, not a stable boolean status. Decoder EAX is an exact static pointer.
7. Complete callers read statically; no native-subset fixtures or runtime verification were performed in this task. Engine RNG, resources, maps, callback lifetime and exception behavior are outside scope. Unmasked SSE exceptions can trap before reported masked-NaN paths.
