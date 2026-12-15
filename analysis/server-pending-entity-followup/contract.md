# CSubtitleChange — configuration, spawn and dispatch

Three complete local server bodies: `10076fe0` (339 bytes), `100771f0` (71), `10077240` (129); total **539 bytes / 198 decoded instructions**. Native bytes come from the SHA-pinned original `hl.dll` (`751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`), read as data. Saved C hashes, full local disassemblies and support pins are in `native.json`. No DLL execution, interpreted execution cases, gameplay or visual verification is claimed.

## Identity and fields

The bounded factory support at `10076f80` writes vptr `101bb148` and object+4=entvars on successful allocation. Its COL at `101fbfc4` points to type descriptor `1021db34`, containing `.?AVCSubtitleChange@@`. This concrete vtable contains +2c→`100771f0`, +34→`10076fe0`, +e8→`10077240`; names Spawn/KeyValue/Use are analytical method roles, not recovered private symbols. This binding does not validate the dynamic type of every reused private object.

Descriptor `10212e18` is type10, name `LineToChange`, offset dc, count1, flags0. This supports an integer field in CSubtitleChange. It differs from **CSubtitle.CurrentLine**, the float at its own object+dc documented in `analysis/server-subtitle-main-lifecycle/contract.md`. The equal offsets do not imply equal types or the same object. Save/Restore methods and factory are support only; no new complete-review credit for those bodies.

## 10076fe0 — CSubtitleChange_KeyValue

ECX receiver; one stack pointer K; every exit uses RET4. EBP/EBX/ESI/EDI are preserved. Reads K+4 once into ESI as key pointer; no NULL, length, case folding, whitespace or prefix guards. Four inline NUL-terminated case-sensitive comparisons occur in this order: `linechange`, `movewith`, `skill`, `style`. Two-byte comparison loops check NUL after each byte. K+0 is unused.

| Exact key | Call with fresh K+8 value pointer | Receiver write | Final handled write |
|---|---|---|---|
| linechange | cdecl `1016b55e(value)` | full EAX to +dc | DWORD[K+c]=1 |
| movewith | indirect engine slot `10223054(value)` | full EAX to +18 | DWORD[K+c]=1 |
| skill | cdecl `1016b55e(value)` | full EAX to +60 | DWORD[K+c]=1 |
| style | cdecl `1016b55e(value)` | full EAX to +64 | DWORD[K+c]=1 |

The integer converter is the already documented narrow integer/atoi path; the string slot is the already documented engine AllocString path. Their detailed parsing, locale, failures and ownership are dependencies, not newly executed here. Locally there is no integer range clamp, no positive-number requirement and no checking of converter failure. Negative values and zero are stored as returned; later Use treats zero specially. Callbacks occur before receiver-field and handled writes. Both writes use saved receiver/K pointers; the value pointer is fetched at the selected call, and callback mutations of destination fields can be overwritten by these subsequent stores.

Unrecognized key writes only K+c=0; it does not delegate to a parent KeyValue and does not change receiver fields. Recognized branches overwrite their field irrespective of previous handled state. No own allocation, free, subtitle playback, entity search or network emission occurs. RET4 does not establish a meaningful boolean return: EAX is incidental converter/comparison state, not uniformly handled=1. Invalid pointers can fault; safe wrapper semantics must not be attributed to this native body.

## 100771f0 — CSubtitleChange_Spawn

ECX receiver; no explicit stack arguments; ESI saved; plain RET. First cdecl `10119fe0(receiver, &receiver.pev.origin)` where origin pointer is formed from the entry pev+8. This helper owns origin relinking and its callbacks, documented separately. The pointer is not a copied vector. After it returns, reload pev, write solid+10c=0; reload pev again and **assign**, not OR, effects+118=80h; reload pev again and copy QWORD from global `10222f34` to pev+74, then DWORD from `10222f3c` to pev+7c. The three vector components belong to v_angle, not angles or bounding-box size.

The global vector is runtime data in the PE virtual tail; no raw-backed bytes exist at this address in the pinned mapping. Loader initialization does not establish the vector value at this call, so the contract is a global vector copy, not constant zero. The same final pev pointer is used for both vector stores. No callback occurs between those stores. No initialization of LineToChange, movetype, health, model or own think callback is present. No meaningful success result is established. The helper's internal player-cache branch and exact SetOrigin engine behavior remain in the dependency contract.

## 10077240 — CSubtitleChange_Use

ECX receiver, four incoming stack arguments consumed by RET10h on every normal exit; none of those arguments is read. EBX/ESI and conditionally EDI are saved/restored. This explains why activator/caller/use-type/value from the original caller are not forwarded.

1. Call `10118460(NULL,"subtitle_main")`, preserving returned pointer S in ESI. If NULL, return immediately: no player lookup, field read or diagnostic.
2. Call `10118460(NULL,"player")`, preserving returned pointer P in EDI. If NULL, return: no LineToChange read or diagnostic. These calls use the separately reviewed classname-search helper; they request the first matching private object from a NULL starting point, not all matches. No local alive/team/type validation is added.
3. Only after both callbacks read signed DWORD receiver+dc into EBX as N. If N==0, call indirect `1022303c(1,"SUBTITLE CHANGE: Could not change number!\n")`, clean its two stack arguments and return. Missing entities do not take this diagnostic path.
4. For N!=0, call cdecl `1005fbc0(S.pev)` with S.pev freshly read at call. This is the separately reviewed subtitle private-data resolver/factory. Preserve original S and P across the call. N remains the pre-call cached value even if the resolver changes receiver.LineToChange.
5. Convert signed N using MOVD/CVTDQ2PS; store the low binary32 result into **resolver-return object R+dc**. Conversion follows current MXCSR rounding/exception behavior; it is not unsigned conversion, truncation or a bit reinterpretation. Large signed integers may round; negative N is accepted. No clamp and no R==NULL guard exists.
6. Reload **original S.vptr** after the resolver and float store, and call S.virtual+e8 with `(P,P,3,0)` and ECX=S. The fourth argument is raw zero bits, suitable for float +0. The virtual call receiver is S, not R; no local assertion equates them. Resolver may return the same private object under ordinary conditions, but the code does not test that. The vtable load is fresh, so callback mutation must not be hidden by caching it before the resolver.

The write occurs before the virtual call; there is no rollback if playback faults or does not return. No receiver LineToChange reset/increment, target enumeration loop, direct subtitle-file read or direct network message is implemented in this function. Playback behavior belongs to `analysis/server-subtitle-playback/contract.md`, including its own limitations and fanout. The factory can reuse private data without checking class, and invalid pointers/NULL-result writes are not safely guarded here. Return EAX is incidental to the selected external path; no normalized bool is promised.

## Verification and boundaries

Run `python -B -X utf8 analysis/server-pending-entity-followup/capture.py --verify` for exact capture replay. It checks the original DLL SHA, primary saved range boundaries/source hashes, complete contiguous objdump bytes, RTTI/vtable/literal/descriptor pins, and dependency document hashes. Three support ranges total211bytes/82instructions; they are contextual evidence, not three additional newly completed methods. The primary method semantics were read instruction by instruction; this static check is not execution or a proof of runtime parity.

Remaining work includes own Save/Restore contracts, actual map/caller activation, shared-vector writers, all dynamic callback behavior and runtime tests. Original private method symbols are not recovered solely by the role names. No game code/resources/deployment changes. Catalog integration is performed separately by catalog_stage.py after independent review.
