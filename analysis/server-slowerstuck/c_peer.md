# PASS291 independent peer review — group C

Result: **PASS**

Independent peer: `/root/rifle_b_peer285`. No substantive defects or unresolved blockers found.
Only this `c_peer.md` is written by the peer. The seven frozen C artifacts, original DLL,
shared VM, canonical sources, prior-review baseline and root scope/native captures were not edited.

## Frozen artifact bindings

| Artifact | SHA256 |
|---|---|
| `c_capture.py` | `42b31986304803576a03b054abb3ed33c39c7e61bc5c798534f05e387608a9b5` |
| `c_support.json` | `752249d83ba9686fe40d72ac3bdd1f78477e5ec4a3bd7701448dcdcd0c71170c` |
| `c_contract.md` | `a8d71a577fd3f7b0dde2acd4e4775fe613b0c520c80d811e65e01d534cb5cef2` |
| `c_notes.json` | `246645a494dc9cc5831c45669b0e59061266d3a0b73094ab8ca2109681b2a829` |
| `c_prior_reviews.txt` | `d547b734e2b4796b7ec1d639e3b849584dc48665408e14ca370183a47fb64e1d` |
| `c_fixtures.py` | `926c083a5903ba0740b165273618c9ef23418ecbae056cd18ce6e444a17c4a4e` |
| `c_fixtures.json` | `3bfe69f419522fb1e80788ade3a8de580476aa0c83a5ac40922e61229f385257` |
| `native.json` | `156944b9164b4f18c13c73b71049073170b0122ac6fc9525188eadd99cd11169` |
| `scope.json` | `08a7e487cac612495e8b1e83749bea536621ba205a1560996e1d686685b4b364` |

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.
Immutable VM SHA256: `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`.

## Read and independent native verification

Read the complete canonical C and every native instruction of all three primary bodies:
`10072e10` Precache232 B/63 instructions, `10072f00` SetYawSpeed14 B/3 instructions,
and `10072f10` Spawn304 B/74 instructions: **550 bytes /140 instructions** total.
Read the complete capture and fixture implementation, its independent assertions/oracles,
frozen report, contract and all three notes. Reviewed relevant frozen dependency contracts,
including resource wrappers, engine-table initialization, skill reader, MonsterInit and Save/Restore.
The skill refresh is supporting provenance only: the three relevant producer sequences were
read semantically; the entire refresh routine is not claimed newly reviewed here.

A separate inline peer verifier (not importing author capture or fixture code) parsed DOS/PE32
headers and section ranges from the original DLL. It independently checked **154 raw pins**,
their byte sequences, SHA256 and file offsets; **12 source dependency hashes**; and all **nine**
REVIEW bodies against the frozen PASS291 prior JSON and `c_prior_reviews.txt`.
Fresh objdump decoded contiguous instruction bytes and matched every primary captured instruction
and source range/hash. The factory `100727c0`92 B and export `100730b0`5 B were also read in full
and independently byte/objdump/source checked to establish the allocation/vptr/export connection.

Identity checks independently confirm vptr101b9dd8, 36ch allocation, CSlowerstuck RTTI,
COL/type/CHD/base array and all six ancestry descriptors, PMDs(0,-1,0), attributes64.
All **145 slots** were compared against CBaseMonster101a4a3c, confirming **12 own overrides**.
The override set plus factory727c0, direct AttackSound72880 and export730b0 exactly closes the
15-body bounded scope. TraceAttack60 remains inherited1008c4d0, TakeDamage64 is73040;
Think134 remains inherited100c0430. No previous CZombie-specific Think is attributed here.

The independent export scan enumerated all **846 named exports /846 function slots** and
verified monster_slowerstuck ordinal704 at730b0 plus its actual relative JMP727c0.
All **49 parent serializer descriptors** were decoded separately (type/name/offset/count/flags),
including the native PUSH31h/PUSH10216e08 Save provenance. The raw skill producer bytes/source
hash and all three PUSH/CALL/FSTP windows establish sk_zombie_health→102267b0,
sk_zombie_dmg_one_slash→b4 and sk_zombie_dmg_both_slash→b8.
All **14 interfunction gaps** agree with original bytes:13 nonempty padding intervals and one
zero-length boundary at73040. Scope closure is bounded to this sequence, not a whole-DLL claim.

## Behavioral and oracle assessment

Precache requests the custom string_t via wrapping ADD32 or models/tenslower2.mdl, then exactly
15 sounds in flesh3/wall3/miss2/attack2/alert3/pain2 order. Table addresses are loaded per iteration,
callbacks can replace later entries, and wrapper results have no caller failure gate. No head-gib
or head-burst resource requests occur in this body. The documented unsigned loop tests and
alignment NOP non-access behavior agree with native code.

SetYawSpeed is exactly MOVpev/MOV DWORD yaw_speed,0/RET: positive-zero bits, no cvar/conversion
or other state writes. The six cases check modeled memory outside the four yaw bytes as well.

Spawn's aligned stack, callee-saved registers and original return marker are preserved. Fresh
pev/model/stringbase after Precache, fresh pev after SetModel/Bounds, literal mins(-12,-12,0)
and maxs(12,12,72), saved128-bit SIMD zero across callback clobbering and the orderedzero health
branch all agree with native. UCOMISS/LAHF/TEST AH,44h/JP replaces only ±0, excluding NaNs;
raw skill bits are copied without clamping. The listed solid/movetype/blood/view/FOV/state/capability
values are explicitly pre-MonsterInit values. No yaw write or post-init correction is invented.
The last-callback mutation tests correctly preserve changes performed by mocked MonsterInit.

## Replays and preservation

Ran stdout-only `python -B -X utf8` replays of `c_capture.py` and `c_fixtures.py`; both parsed
JSON outputs equal their frozen reports exactly. Result: **91 cases /6,684 decoded steps /
140 of140 instruction addresses**, no missing primary instructions. Groups are17 Precache,
6 yaw and68 Spawn cases. Fixture callbacks explicitly clobber volatile integer/SIMD registers;
all return paths verify stack/nonvolatile state and x87 balance.

An outer SHA256/size/mtime_ns snapshot across **26 distinct paths** before and after both replays
was unchanged. It included all seven C artifacts, original DLL, native/scope, shared VM,
dependency files, all three canonical primary C sources and the frozen prior baseline.

## Limits retained

No original DLL/game execution, resource mutation, audio/rendering check or live callback trace
occurred. External resource, SetModel, Bounds, Precache and MonsterInit calls remain named mocks;
this validates the caller contracts and finite cases, not inherited/helper runtime equivalence.
Pointer validity, object lifetime, arbitrary recursive engine behavior, unmasked/nondefault FP
and resource availability are not established. Static analysis is not recovered original source
text or a playable restoration. Supporting identity/producer/descriptor checks create no extra
primary-function credit. The author contract and notes preserve these boundaries accurately.
