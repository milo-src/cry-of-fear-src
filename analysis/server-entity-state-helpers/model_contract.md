# Player-model suicide-state helper — server 1001f0f0

Complete static native body: `1001f0f0..1001f160` (exclusive), 112 bytes,
34 instructions, single contiguous saved C body. Proposed name
`set_suicide_frame_player_model_guard`; `set_suicide_frame` is a very close
local SDK source analogue, not a recovered Cry of Fear private symbol.

## Identity, inputs, and ABI

The function takes one 32-bit stack argument at `[entry ESP+4]`, treated as
an entvars pointer. It does not consume an incoming ECX receiver. It saves
and restores EBP and ESI, uses a frame, and ends with plain RET at1001f15f;
caller cleans the argument (cdecl-shaped). No calls, allocation, engine
callbacks, or indirect branches occur in this body. There are no globals
written. EAX/ECX/DL are scratch. The saved C declares void; native EAX happens
to retain the internal comparison result (0 or -1/+1), but no semantic return
contract is established by a caller.

At1001f0f3 load global pointer DWORD10223188, then at1001f101 read its
DWORD+98 string base. At1001f107 add argument DWORD+b8 model string offset.
The literal pointer is101a8464, bytes `models/player.mdl\0`. This is a
string-table offset lookup, not a modelindex comparison or direct pointer
stored in entvars. Base/offset are read once; there is no null validation,
string bounds validation, model precache, or entity-type check.

## Comparison and branch behavior

1001f110..1001f12a implements bytewise, unsigned, case-sensitive equality:
compare byte0, return mismatch if different, exit equal if NUL; then compare
byte1, return mismatch if different, advance both pointers by2 and continue
unless byte1 was NUL. No path reads past a matched terminator. Mismatch at
either byte uses SBB EAX,EAX / OR EAX,1 to form -1 if source byte is unsigned
less than literal, otherwise+1. Equality gives EAX0 at1001f12c. TEST/JNE at
1001f135/137 skips *all* stores on mismatch.

Therefore alternate player models, differently cased paths, prefixes,
suffixes, slash variants, empty strings, or other model paths receive no
writes. This body does not normalize paths. Null/invalid input and invalid
string-table pointers may fault; a safe no-op for those inputs is not the
original contract.

## Exact equality writes, in native order

| Instruction | Destination relative to argument | Value | SDK-supported interpretation |
|---|---|---|---|
|1001f139|DWORD+10c|0|solid = SOLID_NOT|
|1001f13f|DWORD+108|6|movetype = MOVETYPE_TOSS|
|1001f149|DWORD+174|2|deadflag = DEAD_DEAD|
|1001f153|DWORD+104|bf800000|-1.0f nextthink|

These are unconditional full32-bit stores once equality succeeds. No old
state is tested, no time is added, and no global state is changed. No health,
velocity, animation frame, sequence, flags, model, or modelindex is written.
In particular, despite the SDK function name, **this body does not set an
animation frame**. It makes no damage call, emits no sound/message, and does
not itself remove an entity or implement engine toss physics.

Field names derive from the 32-bit entvars layout in the pinned local
`external/hlsdk-portable/engine/progdefs.h`; the local SDK `dlls/client.cpp`
set_suicide_frame body has this exact guard and assignment sequence, and
`common/const.h` defines SOLID_NOT0/MOVETYPE_TOSS6/DEAD_DEAD2. These source
analogues support names and semantics; the native offsets and values above
are authoritative. The existing Stranger links independently identify
player entvars+174 as deadflag. No claim is made that the entire SDK layout
or player class is identical to CoF.

## Callers and export boundary

The SHA-pinned PE export table contains846 function entries and846 names;
none resolves directly to1001f0f0. A reproducible byte scan across all mapped
raw sections found zero E8/E9 rel32 byte candidates targeting this address
and zero literal32-bit absolute pointer occurrences. This is stronger than
an empty saved-C name search, but **does not establish the function is
unreachable**: arithmetic/indirect addresses, external module calls,
inlining of equivalent code and unexamined runtime mechanisms remain
outside the scan. The SDK comment says its analogue is used by kill and
disconnect commands; that comment is not native evidence for CoF callers.
No exported identity or live CoF caller is claimed. Do not wire this helper
into kill/disconnect solely from the analogue.

## Evidence and reproduction

`model_capture.json` contains complete original-body bytes, SHA256,
assembly/instructions, literal pin, original DLL hash, source hashes and
reference/export scan outputs. The original DLL is opened as data only.
The immutable capture helper is reused from server-stranger-player-effect.

Run from repository root:

```
python -B -X utf8 analysis/server-entity-state-helpers/model_capture.py --verify
```

This reconstructs the capture read-only from the original DLL and compares
to the saved JSON exactly. It does not execute game code or validate runtime
physics, animation, kill/disconnect reachability or gameplay. No interpreted
instruction fixtures or native DLL runtime tests are claimed. No game code,
resources, builds or installs were changed by this analysis.
