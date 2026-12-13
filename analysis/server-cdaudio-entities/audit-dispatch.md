# PASS267 CDAudio dispatch and bounded original engine bridge

## Evidence and scope

Original server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Primary **[1010eac0,1010eb5b),155 bytes**, SHA256 cea860077d38c600211d0251bd344c57a086b655109e7d2efac0ed9eff589fcf. Canonical C decompiled/server/partial-pass/functions/0x1010eac0.c fully read, source SHA256184292c70c73e3045fb4f56fe35ab4c3dcc548cb352bdb264e981037e965a564. Catalog status before this pass: not reviewed. Full native body independently disassembled/read. Formatter1001f160/removal10119900 support reused, not recounted.

Original hw.dll SHA2569dd34e536c4bb7cda3bc1bc4f0f5f6163687566a16f35c0ea0be59f93da62875, preferredbase01d00000. Exact bounded supporting engine ranges, table/literal bytes and SHA256 are in bridge.json. These are bounded native support, not newly counted engine REVIEWs or complete audio subsystem recovery. No game/DLL execution, REA session duplication, source/resource/historical edits.

## Primary1010eac0: TriggerCDAudio_DispatchTrackToFirstClient

cdecl(trackDWORD),plain RET; ESI/frame preserved, EAX incidental rather than normalized success. Native64-byte command buffer occupies [EBP-44..EBP-5]; cookie atEBP-4 is entry global1021baf4 xorEBP. Every normal exit checks it with1013dbb3,ECX=savedCookie xorEBP.

First unconditional PEntityOfEntIndex slot72 at10223068 receives exactly(1); ESI caches returned edict. NULL skips track read, validation, formatting, commands and diagnostics, then cookiecheck/return. NonNULL accepted without own free/player/fakeclient/maxClients guard. Recipient is index1, not activator and not all players. Recipient snapshot survives callbacks.

Only after lookup callback read caller track[EBP+8]. LEA(track+1 modulo32),unsigned CMP31/JA rejects outside signed **[-1,30]**. Includes0, does not include31. No clamp. -1/ffffffff sends ClientCommand(edict,literal101e1c6c=`cd pause\n`),two cdecl DWORD, no formatter. Values0..30 call known unbounded formatter1001f160(local64,literal101e1c78=`cd play %3d\n`,track),three cdecl DWORD, then ClientCommand(edict,local64),two DWORD. Single ADD ESP14h reclaims all five afterward: formatter args are not extra ClientCommand args.

%3d means minimum decimal width3 with spaces: 0 -> `cd play   0\n`,30 -> `cd play  30\n`. Accepted commands are short and contain no '%' after formatting; unbounded general formatter does not imply this fixed validated format overflows64. Formatter result ignored. ClientCommand cell10222fec read fresh after formatter; track not reread after formatter. No loop/resume/playMP3 protocol, assetpath generation or queue writes in primary.

Invalid track invokes AlertMessage slot61 at1022303c with exactly **(1,101e1c44)**, format `TriggerCDAudio - Track %d out of range\n`. Required %d argument genuinely absent, not lost Ghidra prototype: only two pushes/cleanup8. Next stack DWORD is saved caller ESI, not track. Do not repair original ABI, promise the rejected value is logged correctly, or format this undefined vararg in a test. Diagnostic callback result ignored; cookiecheck/return follows, no command.

Known callers1010eaa0/1010eb60 convert own original entvars health164 with CVTTSS2SI, dispatch and unconditionally remove if callbacks return normally, even missingrecipient/rejectedtrack. Root audit-helpers.md documents exact wrappers. Independent read-only review of report and fixtures found no discrepancy: trigger alone clears m_pfnTouch7c afterdispatch/beforeremoval; removal may rewrite it; original this preserved; combinedcdeclcleanup8 correct. No runtime removal verification.

## Server callback bootstrap

Existing analysis/graphics/engine-wire-contract.md + analysis/abi/GiveFnptrsToDll.asm establish engine loader01df3929 supplying enginefunc table01eced18 and server100b4aa0 copying144DWORD to10222f48. SDK eiface.h slot positions agree. Independently mapped original cells:

|Server cell|Slot decimal|Original table cell|Target|
|---|---|---|---|
|10222fec|41 ClientCommand|01ecedbc|01da3f26|
|10223068|72 PEntityOfEntIndex|01ecee38|01da865d|
|1022303c|61 AlertMessage|01ecee0c|01df3aca|

This is engine ClientCommand(edict,format,...), not gameDLL ClientCommand receiving player input, and not custom usermessage PlayMP3. Runtime callback-table substitution remains possible outside static bootstrap evidence.

## Bounded engine command transport

Entire callback[01da3f26,01da3ffe) read. Gets recipient index via existing01da8405; formats varargs into shared1024-byte0242ecf0 through01e725ae, then forces byte0242f0ef=0. Checks signed index1..global0251f328. Out-of-range reports supplied command/index/maxClients and returns. In-range text must pass01da3ee2: strlen>0 and lastbyte newline10 or semicolon3b; fixed CDAudio outputs satisfy. Failure prints `Tried to stuff bad command %s\n`.

Success saves global currentclient027fc11c, sets it to clientbase0251f324+(index-1)*5018h, calls01d7e256("%s",formattedBuffer), restores original global. Shared mutable staging/context does not guarantee reentrancy-safe independent commands.

Entire writer[01d7e256,01d7e2d6) read: DWORD currentclient+2548!=0 returns without write (field interpretation not newly established). Otherwise formats into1024-byte stack buffer, force-terminates finalbyte, appends byte9 via known01d4705f and NUL-terminated string via known01d47171 to currentclient+7c. Existing graphics/engine-message-buffer-contract.md/engine-wire-contract.md prove primitive writer semantics. Actual delivery/buffer success/connection lifetime/timing not established by writes alone.

Raw service record01eae6d4 (12 bytes): opcode9,nameptr01eae9a0=`svc_stufftext`,handler01d38bf6. Entire handler[01d38bf6,01d38c35) read: read string01d48238; filter01d38bb1; reject logs `Server tried to send invalid command:"%s"`; accept invokes known command-buffer append01d440eb(string). Filter uses six-byte prefix compare against `alias ` and case-fold substring search01de2a5d for `connect `. It accepts only prefix-not-equal and substringNULL. Fixed emitted cd strings meet conditions. No arbitrary untrusted command acceptance or malformedreader behavior inferred.

Known append[01d440eb,01d44140) reread: signed compare strlen+currentSize againstcapacity; >=capacity logs `Cbuf_AddText: overflow\n` and drops append, otherwise passes strlen bytes to01d48557. It appends, does not execute synchronously. Entire transport/tokenizer/scheduler/registry traversal not closed here.

## Bounded original engine audio endpoint

Registration window[01d86414,01d86429) pushes callback01d1fae5,name01ebeb60=`cd`,calls01d44eff. Wrapper[01d1fae5,01d1faf4) sets ECX=singleton01eef990,calls01d2057b. Thus recognized cd endpoint is engine singleton, not client.dll PlayMP3 receiver. Complete registry lifecycle remains outside scope.

Dispatcher prefix[01d2057b,01d2090b) and commonreturn[01d20a38,01d20a3c) read. CmdArgc01d44cee<2 exits; argument1 via01d44cfe compared with literals. Earlier on/off/reset/remap/close/mp3info/mp3track branches are separate from produced commands. Relevant branches:

- `play` literal01ea9608, match01d207dd..01d207fe: get argument2,numeric conversion01e71a46,then **singleton.virtual+8(track,0)**,commonreturn. Secondparameter0 is pushed before temporary argv/conversion calls, not their extra argument. No local0..30 validation in this branch; server already restricts values.
- `pause` literal01ea9640,match01d208fb..01d20906: **singleton.virtual+10()**,no stackargs,commonreturn. Adjacent `fadeout` literal01ea9638 calls01d211dc instead; do not confuse fadeout with pause.

These demonstrate requested controls/ABI only. Dynamic singleton vptr implementations, track-to-file/disc remapping, audio backend/state/mute/device, loop/fade behavior, successful playback/duration remain **unclosed**. No actual track asset can be inferred solely from server health value. This pass deliberately stops at proven bounded command-to-audio virtual boundary.

## Native dispatcher fixtures

analysis/server-cdaudio-entities/fixtures_dispatch.py: **134 cases/3970 decoded steps/all58 native instructions**,155 bytes. Original PE/function SHA and every byte checked. Portable packet path analysis/server-cdaudio-entities/1010eac0.asm, fallback bounded read-only objdump until capture exists. Pinned historical VM7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6 unchanged.

Tests cover all accepted tracks and invalid negatives31/32/INT extrema/wrap; missing/nonnull recipient; width-spaced strings; missingdiagnosticvararg as savedESI, not formatted; callbacktrackwrite before its read; savedrecipient/freshcommandcell afterformatter; ignoredformatterreturn; exactdeferredcleanup,cookieECX,preservedregs/plainRET/caller sentinel. Engine/formatter/security checker are mocks; no engine/network/audio or originalDLL execution and no runtime equivalence claim.
