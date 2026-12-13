# PASS293 C — CStranger resources, yaw, Spawn and identity

Status: complete static audit of the three saved bodies below. Original PE reads only;
no DLL execution, resources, gameplay changes or source-reconstruction claim.
Canonical Ghidra C and every native instruction were read; native ordering and widths
take precedence over pseudocode. `native.json` owns the complete primary ranges;
`c_support.json` owns supporting raw PE pins, RTTI, descriptors, dependencies and gaps.

| Entry | Proposed role | Bytes | Instructions |
|---|---|---:|---:|
| 10076310 | CStranger::Precache | 65 | 17 |
| 10076360 | CStranger::SetYawSpeed | 52 | 18 |
| 100763a0 | CStranger::Spawn | 331 | 83 |
| Total | Three saved C bodies | 448 | 118 |

All three use ECX=this, no explicit stack argument, plain RET. No meaningful status
is assigned. Precache can incidentally leave the final sound callback's EAX; do not
invent a success return. Yaw preserves ESI/EBP; Spawn preserves EBX/ESI/EBP and uses
an aligned local frame, restoring original ESP through saved EBX before RET.

## Native identity and scope boundary

Factory `10075f30` requests `0x36c` private bytes and stores vptr `101bac60`.
RTTI COL `101fbf18` names type descriptor `1021db00` (`.?AVCStranger@@`),
CHD `101fbf2c`, base array `101fbf3c`. The captured hierarchy is the same ordinary
single-inheritance base chain ending through CBaseMonster; all descriptors and PMDs
are retained. Comparing all 145 slots to parent vptr `101a4a3c` gives 11 overrides:

| Byte slot | Native target |
|---|---|
| 2c Spawn | 100763a0 |
| 30 Precache | 10076310 |
| 50 Classify | 10075fe0 |
| 64 TakeDamage | 100764f0 |
| 6c Killed | 10076140 |
| 11c AI hook | 10076060 |
| 134 MonsterThink | 100762b0 |
| 1c0 SetYawSpeed | 10076360 |
| 1dc IgnoreConditions | 100760d0 |
| 22c DeathSound | 10076000 |
| 230 AlertSound | 10075f90 |

The table ends at `101baea4`, immediately followed by `models/stranger.mdl`.
Inherited slots include 38 Save→100c1ec0, 3c Restore→100c19a0,
bc IsAlive→10013550, 13c MonsterInit→100c0200, 144→100876d0,
238 PainSound→10014050. No own serializer override is present. The complete native
49-descriptor parent table `10216e08` is captured with type/count/flags/name/offset,
and the parent Save PUSH49/PUSHtable provenance is pinned. These descriptors name
M208 m_flFieldOfView, M224 m_MonsterState, M304 m_afCapability and M31c m_bloodColor.
They do not name Stranger's trailing M368 runtime field. No claim is made that every
runtime field is serialized or that a diagnostic field name reconstructs its writers.

Full named-export scan finds only `monster_stranger` at `100766e0`, ordinal706, for
this class. Its jump to the factory is in group A. Eleven overrides plus factory and
export exactly close the 13 saved entries in this packet. Twelve adjacent intervals
were checked: eleven nonempty intervals contain only CC padding; one is zero-length
(`10076310..10076310`). There is no omitted executable interval in this local group.
This is not a global proof about unindexed code elsewhere or all external callers.

## 10076310 — resource ordering and ABI

Read `this->pev` then DWORD model string_t at V+b8. ID==0 chooses literal
`101baea4` (`models/stranger.mdl`). Otherwise read global pointer10223188, its
string base+98, and ADD32 the ID; no signed-negative rejection, overflow check,
NULL check or string validation here. Call cdecl `10116990(name)` once.

Then load pointer10212df4 and call `10116a30`, followed by pointer10212df0 and a
second call. Strings are `stranger/st_death.wav` then `stranger/st_voiceloop.wav`.
Each pointer is read after the preceding callback, not cached before the first call.
All three arguments remain on the caller's stack until final ADD ESP,0c. They are
three independent one-argument calls, not growing variadic parameter lists. All
results are ignored; resource failure does not skip the following sound precache.
The sample name alone does not establish a looping sound scheduler.

Supporting complete wrapper raw ranges are pinned: `10116990` (78 B) validates a
nonempty/non-inline-model name, probes and releases a model file before engine
precache; `10116a30` (10 B) is prologue/epilogue then JMP [10222f4c], preserving the
incoming stack argument; `1011a030` (29 B) adapts bounds below. Their existing
review snapshots remain unchanged. Fixtures mock these boundaries; they do not
claim to execute file loading, resource decoding or the engine.

## 10076360 — cvar-to-integer yaw

Push literal `101aaf1c` = `cof_monsterhumanyawspeed`, call engine table cell1022302c
(CVarGetFloat, slot57 relative to proven table base10222f48). Return is x87 ST0;
FSTP [EBP-4] first narrows to float32 and pops it. CVTTSS2SI converts that stored
float32 to signed int32 with truncation toward zero; MOVD/CVTDQ2PS converts the
integer back to float32. Reload this->pev AFTER the callback and store the low lane
at V+b0 yaw_speed. The cdecl cvar argument is popped by ADD ESP,4.

There is no clamp, default, health gate or sign check. For ordinary masked FP,
NaN/infinities/out-of-range conversion yield INT_MIN; the stored yaw is then
-2147483648.0. Negative fractions truncate toward zero; signed zero becomes positive
float zero. Input1.999999999 first narrows to2.0 and yields2, not1. Default rounding
and masked exceptions are the fixture model; alternate x87/MXCSR rounding, FTZ/DAZ
and unmasked exceptions are not established. A callback replacing pev directs the
write to the new object; this is explicitly exercised rather than inferred from C.

## 100763a0 — ordered Spawn contract

1. Call fresh virtual30 Precache. Reload pev/modelID/global string base; select the
   same default or wrapped ADD32 model pointer as above. Call engine SetModel cell
   10222f50 with `(V->edict at20c, name)`. Clean its eight argument bytes.
2. Push literal101aaf80 `cof_monsterhumanscale`; CVarGetFloat returns ST0. Narrow
   with FSTP float32, CVTTSS2SI to int32 n, then integer-to-float conversions.
   Construct mins=(-n,-n,0), maxs=(n,n,72), where NEG is wrapping 32-bit integer
   negation. A negative scale produces inverted XY bounds. For INT_MIN, NEG wraps
   to INT_MIN, so both XY sides are -2147483648.0. There is no sanitize/clamp or
   automatic reorder. Height72 remains independent of the scale.
3. Reload pev after cvar callback; call cdecl1011a030(pev,&mins,&maxs). This helper
   loads edict+20c and calls SetSize10222f5c with the same min/max pointers. Caller
   ADD ESP,10 removes these twelve bytes plus the still-pending cvar argument.
   A zero XMM vector is spilled to a 16-byte aligned local before the bounds call
   and reloaded after it, preserving the later health comparison across volatile
   XMM register clobbering.
4. Fresh pev: solid+10c=3; fresh pev: movetype+108=4. Fresh pev plus M31c=247 blood.
   UCOMISS current health+164 against zero, LAHF, TEST AH,44, JP means replace only
   ordered equality (both +0 and -0). Read rawDWORD `1022682c` on that branch.
   Negative/nonzero/infinite/NaN current health is retained. The skill value itself
   is copied without positivity/finite checks. Successful replacement reloads pev.
5. Write view_ofs at178/17c/180=(0,0,28), then this ECX and fresh vptr. Store
   M208=float0.5, M224=0, M304=0x340. Invoke virtual13c MonsterInit as the last call.
   Its result is ignored; all callback modifications survive, with no post-call
   repair. Spawn does not directly set yaw_speed or direct nextthink, does not OR
   flags itself, and does not directly call its own Think.

MonsterInit is an inherited, separately reviewed routine with rules gates and
deferred scheduling. The listed fields describe writes and state before that
callback, not a guarantee of final engine/runtime state. Native paths reload pev
after Precache, SetModel and scale callback, and after bounds. Fixtures deliberately
replace it at each boundary, replace the health global/vslot after bounds, and
let the last callback overwrite state to verify ordering.

Health provenance is direct: in existing RefreshSkillData100af810, native
100afc64 PUSH101cdfac `sk_stranger_health`, 100afc69 CALL100fc6c0, 100afc6e FSTP
DWORD1022682c. The full producer native bytes/assembly, source hash and prior review
are pinned. This is a dynamically refreshed health slot, not a hardcoded value or
proof of any installed configuration's current contents.

## Reproducible bounded checks and limits

`python -B -X utf8 analysis/server-stranger/c_capture.py` emits JSON to stdout only.
It reads the original server PE and fixed `c_prior_reviews.txt`, not the live mutable
catalog. It emits 144 raw pins, 12 source dependencies, nine preserved prior blocks,
PE section/file mapping, full145slot identity,49descriptors, export/skill/gap data.

`python -B -X utf8 analysis/server-stranger/c_fixtures.py` rechecks PE/source/dependency
hashes and raw data, freshly disassembles all three primary ranges and interprets
their decoded instructions using a subclass of the immutable native VM. All external
engine/resource/cvar/virtual operations are explicit mocks. It checks stack cleanup,
callee-saved registers, x87 push/pop balance, callback order, integer/FP edges,
fresh pointers, health equality semantics and four incoming stack alignments.

Result: 984 cases, 75524 decoded steps, all118/118 primary instructions reached,
missing[]. Precache12, yaw16, Spawn956 cases. This is finite instruction-path evidence,
not exhaustive symbolic equivalence, actual engine integration, visual/sound testing,
or a measured percentage of reconstructed compilable source. No primary instruction
is hidden behind a semantic-only implementation. Fresh provider boundary evidence
is separately retained by root; captures do not create or rerun REA sessions.
