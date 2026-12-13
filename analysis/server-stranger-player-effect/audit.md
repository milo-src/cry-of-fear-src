# PASS294 — independent native/control audit

Result: **PASS**

Reviewer `/root/rifle_c_peer285`, independent of the body-contract author. Read the
complete canonical C and every native instruction of100e2560..100e2a26 exclusive:
1222 original bytes /304 instructions. Independently mapped original PE sections,
checked bytes/hash and source bounds/hash, and freshly disassembled the complete
range. The body contract and its sole complete note were then read in full and
compared against this audit. Root's navigation/summary contract was also checked;
its local behavior and static-only limits agree. No discrepancy requiring author
correction was found.

This PASS is static/control-flow verification only: **zero interpreted cases and
zero interpreted-instruction coverage**. It is not a native execution, gameplay
test, source reconstruction or transitive engine-behavior proof.

## Accepted evidence versions

| Artifact | SHA256 |
|---|---|
| body_contract.md | 5ba3099b8be923ed9c6fed97690f6d383ead69a81510999373306162dfb603d9 |
| body_notes.json | c03b690eb78e831b3ee3ef3c529dc4f1500adc15ee1db47b27c57cc5b95c69d5 |
| native.json | bb152a4f0c81a96e6c5d3ad0b631fe29e98c5c4822bbf4bb929a8d795787713b |
| scope.json | 1457ebe54041829712413d1a83975556e8ee6ea8023e0d477c7295e663282501 |
| audit_checks.py | 0177d7513bba626ce3a883a7c5c369eeae43e4c5e78477f5933184d50b1832aa |
| audit_checks.json | 10394b01e2338e1c2048b6384d07292de30ed62183a88d6725208e748fb958a9 |

Original DLL SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641;
native range SHAb43b37fe81c66825c7748ae8f6072d576995c137b2471b60f5558077390e06f1;
canonical C SHA61202facb53a5c2ff6c2c32114c5d3f673b718e31d2e2f95f3505756f6cfbd33.

Final note classification uses registered subsystem `vitals`. Independently checked
the change from the initially reviewed version: `player`→`vitals` plus LF→CRLF
line endings. Reversing the classification and normalizing CRLF to LF reproduces
former SHA6687fe77222a1e521d84e6b3a85d07f86d6772af27970f9dba997a56be247652.
All semantic text and the body contract remain unchanged; no semantic replay repeat
was needed for this navigation/line-ending correction.

## Independently checked branch partition

1. Entry uses ECX=this, preserves EBP/EBX/ESI/EDI, aligns ESP to8, then restores
   through EBP and plain RET. There are no explicit arguments or defined EAX result.
   Full-EAX virtualbc must succeed; byte1f04 must be nonzero and byte1ea4 zero.
   Each early failure goes directly to epilogue without latch/timer/flag cleanup.
2. The sphere helper receives(start, fresh receiver origin pointer,250.0f). The
   initial start isNULL; later start is the original enumerated candidate saved
   at stack+10, not the separately returned object Q. Every next iteration reloads
   receiver pev. Candidate virtualbc uses full EAX. Classname comparison is exact,
   case-sensitive, NUL-terminated and unbounded; branchless edict conversion does
   not avoid the read at address0 when edict isNULL.
3. Candidate virtual78 returns Q. Q must be nonNULL; the existing resolver receives
   ECX=&Q184 and must return the receiver pointer. Then low byteQ180 bit20 must be
   absent and byteQ9 zero. These are concrete byte tests, not whole-DWORD boolean
   equivalents. The returned object is not automatically interchangeable with the
   original enumerated pointer. External helper implementations remain boundaries.
4. BH becomes1 at100e266d BEFORE distance calculation. Consequently a qualifying
   relationship with zero,NaN,infinite or out-of-band distance can still prevent
   byte1f04 from being cleared. BH is neither a successful fade nor damage flag.
   At loop exhaustion only BH==0 clears byte1f04; sound/damage tail still follows.

## Distance, timer and shared latch

Distance preserves float32 subtraction, squares and `(dy²+dx²)+dz²` accumulation,
double square root and final float32 narrowing. The ordered-negative-sum CRT call
is retained at100e26b8; ordinary nonnegative squares do not establish its runtime
reachability. NaN goes through the non-CRT sqrt path under masked FP comparisons.

| Distance band | Timer increment | Fade alpha |
|---|---|---:|
| (200,300] | float32 ADDSS1.0 | 64 |
| (100,200] | widen time,double+.75,narrow | 96 |
| (75,100] | widen time,double+.5,narrow | 128 |
| (0,75] | widen time,double+.25,narrow | 192 |

All lower bounds are strict and upper bounds inclusive. Zero/NaN/Inf select no
band. The original search radius250 and upper distance bound300 are both real;
the packet must not silently reconcile them, or prove engine spatial reachability
from this body. No nearest-target reduction exists: candidate order matters.

For each selected band, rescheduling requires ordered `now>timer`, global byte
10226474==0, and BL==0. Equality/unordered fails COMISS/JBE. BL, initially0, becomes1
and stays in nonvolatile EBX, limiting arming to one per invocation. The first two
bands set global latch before the timer store and reload time from the already
loaded globals pointer. The last two use captured time, set BL, store timer, then
set the global latch. Callback-free sequencing remains explicit even when a normal
single-threaded execution would produce the same result.

Each matched band calls10119c00 with(this,local black RGB,.5f,1f,alpha,0), cleanup24,
irrespective of whether timer/latch/BL blocked arming. Therefore fades can recur for
multiple candidates while damage arms once. After each of the first three fades,
the spilled distance and threshold are reloaded; callback movement does not cause
a distance recomputation. Exact boundary constants and callback ordering match the
body contract. Wider ScreenFade/client rendering behavior is outside this audit.

## Final sound and damage order

After the optional byte1f04 clear, reload time and compare strict `now>timer`.
When global latch is nonzero, emit100fc9f0 using fresh receiver pev/edict, channel0,
literal `stranger/st_hearbeat.wav`, volume1,attenuation.8,flags0,pitch100; cleanup28.
The misspelling `hearbeat` is original. The global latch is cleared AFTER the sound
callback. Sound can therefore occur without a currently qualifying candidate and
is not identical to the new-arming/damage condition. Early entry-gate returns skip
this entire tail, leaving the global state unchanged.

BL alone gates the final damage call. First call engine1022305c(0) and convert its
result toNULL or edict+80, retaining it in EDI as attacker. Make a separate second
call with0 and independently convert its result as inflictor. After that callback,
load raw float damage10226830 and fresh receiver vptr. Virtual64 receives exactly
(secondResult,firstResult,damage,0), ECX=this, and the calling code relies on callee
cleanup16. There is no local health recheck, damage clamp or new timer check. No
merging of the two lookups, no per-candidate TakeDamage, and no requirement that
the heartbeat just played may be introduced. Callback time changes can allow
both final sound and the damage tail in one invocation.

## Reproducible checks and preservation

`audit_checks.py` is a stdout-only independent structural checker. It validates
all304 fresh decoded instructions and contiguous native bytes,52 exact selected
instruction assertions,46 direct branch target memberships and10 literal raw pins.
It does not interpret instructions, manufacture covered paths or count assertions
as behavioral test cases. The report explicitly records interpreted_cases=0 and
interpreted_instruction_count=0.

Replayed `python -B -X utf8 .../audit_checks.py` with PYTHONDONTWRITEBYTECODE=1:
the result exactly matched audit_checks.json. Outer SHA256,size,nanosecond-mtime
snapshots remained equal for11 paths: checker/report,scope/native,body contract
and notes,canonical source,original server DLL and three central files. Only the
three assigned audit artifacts were written; no author/history/catalog/game files
were changed, no REA session started and no DLL loaded.

## Limits

No blocker found in the complete local body. The purpose of1ea4, original field
names, concrete receiver/candidate dispatch, producer of10226830, other global
latch writers, callers and engine/client implementations require their separate
evidence. NULL dereferences, lifetime changes, arbitrary memory aliasing, recursion,
concurrent mutation and exceptional FP environments are not proved safe. In
particular, global latch plus per-receiver timer must not be presented as an
independent per-player timer system. This audit grants no extra primary/helper
credit and does not authorize implementation changes.
