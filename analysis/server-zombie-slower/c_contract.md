# PASS290 C — CZombie identity and omitted head-burst native helper

Status: static identity/support analysis complete; manual helper native analysis and bounded decoded fixtures PASS. **No new canonical C file, REVIEW credit, or game implementation is claimed by group C.** The 19 saved C bodies belong to A/B; this file supplies their identity and records a real omission in the provider inventory.

Evidence: `c_capture.py` → `c_support.json`, frozen `c_prior_reviews.txt`, `c_fixtures.py` → `c_fixtures.json`. Original DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. PE image base/section mapping and raw file offsets are retained. The capture has 150 raw pins, 12 canonical source/prior-review dependencies, seven already-reviewed supporting native ranges, and the complete 637-byte omitted helper. Scripts print JSON only; they neither load the original DLL nor write files during replay.

## Class, table, exports and skill provenance

Factory `10071950` allocates `0x36c` and stores vptr `101b9b74`. COL `101fbc10`, type descriptor `1021da04` names `.?AVCZombie@@`; hierarchy descriptor `101fbc24`, base-array `101fbc34` identifies the chain CZombie → CBaseMonster → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity. Each PMD is `(0,-1,0)`, attributes64. Complete 145-slot table is compared to CBaseMonster `101a4a3c`; next literal at `101b9db8` is `models/slower_newgore.mdl`. There are **14** own overrides:

| Slot offset | Entry | Role established by A/B and native binding |
|---|---|---|
| 2c | 10072150 | Spawn |
| 30 | 10072000 | Precache |
| 50 | 10071a90 | Classify |
| 60 | 10072730 | TraceAttack |
| 64 | 10072540 | TakeDamage |
| 6c | 10071dd0 | Killed |
| 11c | 10071ab0 | HandleAnimEvent |
| 134 | 10071f40 | Think |
| 170,174 | 10071a70,10071a80 | range attack gates |
| 1c0 | 10072110 | SetYawSpeed |
| 1dc | 10071d50 | IgnoreConditions |
| 230 | 100719b0 | AlertSound |
| 238 | 10071f80 | PainSound |

`10071a10` is a direct sound helper (CALL at `10071d38`), not an own vslot. Zero-return `10071dc0` likewise is not an own override; A/B describe its direct callers. Named exports `monster_slower` (ordinal702, entry100727a0) and `monster_zombie` (ordinal715, entry100727b0) both jump to factory10071950. Other slower variants are separate classes and outside this identity. All 846 export names/function slots were inspected; no named export points into the omitted helper.

Save38/Restore3c inherit `100c1ec0`/`100c19a0`. The complete49-entry CBaseMonster descriptor table `10216e08` is pinned; native Save explicitly pushes count31h/table10216e08 before invoking the writer. Thus M+208=`m_flFieldOfView`,214=`m_Activity`,21c=`m_LastHitGroup`,224=`m_MonsterState`,304=`m_afCapability`,31c=`m_bloodColor` are descriptor-backed, not guessed from analogous monsters. Existing serializer contracts remain the authority for restoration/time relocation. No own serializer or serialized meaning for CZombie tail bytes is inferred from allocation size alone.

Original producer `100af810` is supporting evidence, not new credit. Exact three sequences call `100fc6c0` and store returned x87 float:

| String/address | PUSH/CALL/FSTP addresses | Global |
|---|---|---|
| sk_zombie_health /101cdca4 | 100afa2e/afa33/afa38 | 102267b0 |
| sk_zombie_dmg_one_slash /101cdcb8 | 100afa3e/afa43/afa48 | 102267b4 |
| sk_zombie_dmg_both_slash /101cdcd0 | 100afa4e/afa53/afa58 | 102267b8 |

The saved prior review of100fc6c0 records difficulty-dependent cvar resolution. These raw strings/global bindings identify the source of the values; C does not substitute skill defaults or treat globals as immutable.

## Omitted helper boundaries and reachability

The interval between Spawn and TakeDamage is **664 bytes**, not padding:

| Interval | Size | Meaning |
|---|---:|---|
| 100722a8..100722af | 8 | INT3 padding |
| 100722b0..1007252c | 637 | helper, 150 decoded instructions, final RET12 |
| 1007252d..1007252f | 3 | NOP |
| 10072530..1007253f | 16 | four DWORD switch targets, not instructions |

The other17 interfunction gaps in the saved19-function scope are padding only. The switch targets are723c2/723e3/72404/72425. `rea/019-procedure_info.json` and `rea/020-procedure_pseudo_code.json` explicitly report **No procedure exists** for722b0; `rea-summary.json` retains the two failures alongside19 successful indexed boundaries. There is real executable code in the original PE despite this provider-coverage omission. No invented C file or fabricated provider result was supplied.

An overlapping byte scan of every file-backed section finds **no absolute entry reference and no outside direct E8/E9 candidate into any byte of the637-byte body**. The only interior DWORD references are its own switch table. The E8 byte candidate at724d4→724d9 lies inside the displacement of `MOV DWORD PTR [ESI+e8],0` beginning724d2, so is not a CALL instruction. This bounded scan does not establish dead code: computed addresses, external consumers or runtime-generated bindings remain unproven. In particular **normal CZombie death invoking this effect is not established**. A's Killed contract and this helper must remain separate until a real incoming path is found.

## Manual native contract — analysis name `HeadBurstAtVector`

This name describes observed behavior only; original C++ name/class membership is unknown. Incoming ECX is unused. Three stack DWORDs at entryESP+4/+8/+c are copied as an XYZ vector. Aligned-frame prologue saves the original ESP in EBX and restores EBX/ESI/EDI/EBP; final RET0xc removes12 argument bytes. No stable result type is established from the incidental final EAX value. Ordinary cdecl parameters would be incorrect because this helper cleans its arguments.

1. Calls cdecl `1009f400(model="sprites/head_burst.spr", &incomingXYZ, animate=1)` and uses its result without a null check. Reuses the outgoing animate argument slot as zero, then ADD ESP,8: the remaining zero DWORD is the argument to the subsequent virtual8 call, not leaked stack data.
2. With fresh sprite.pev reads, writes scaleV+148=1, ThinkM+78=`10092660` (`CSprite::AnimateUntilDead`), framerateV+13c=20. Computes `dmgtimeV+1e8 = f32(f32(spriteM+e0 /20.0f) + gpGlobals.time)` using SSE DIVSS/ADDSS; M+e0 is the sprite max-frame state in the existing sprite contract. Invokes virtual8(0.0f).
3. Reloads pev after that callback and writes rendermodeV+14c=4, rendercolorV+154/+158/+15c=(32,0,0), renderamtV+150=255, renderfxV+160=14. The scheduler callback precedes these render writes. Actual sprite/gib virtual8 pins both resolve1000e1f0, the existing delay wrapper forwarding virtual4(delay,0), RET4. It does not promise immediate execution; the reviewed10017110 path handles desired/actual nextthink and parenting.
4. Initializes loop indexEDI=0 and creates **five** gibs. Before iteration0, two local scratch reads are not initialized by this body (`[EBP-18]`64bits and `[EBP-10]`32bits). Their copies are overwritten by case0 before contributing to output. Do not repair them by inventing source initialization or label the normal output undefined.
5. Each iteration calls cdecl `1002a8e0(NULL)` (CGib factory), dereferences its result without a null guard, and copies incoming XYZ bit-for-bit to fresh pev.origin+8/+c/+10. The switch writes velocities:

   | Body index | Velocity XYZ |
   |---:|---|
   | 0 | (50,0,50) |
   | 1 | (-50,0,50) |
   | 2 | (0,50,50) |
   | 3 | (0,-50,50) |
   | 4 | (0,-50,50), reused from previous scratch state |

   There is no case4: unsigned index>3 takes the scratch-reuse default. This fifth/fourth duplicate is an original quirk, not a random direction or a symmetric fifth vector.
6. Invokes thiscall `1008ac80(gib,"models/slower_headgibs.mdl")`, RET4. Existing full helper contract sets model/physical defaults, schedules4.0, then establishes default lifetime25, WaitTillLand Think and BounceGibTouch. It does not locally overwrite velocity; engine callback side effects remain a boundary. After return this caller reloads pev, sets gibM+dc bloodColor247 and pev.body+114=index.
7. Captures `remaining=f32(gibM+58 − gpGlobals.time)` **before** the random callback. Calls engine RandomFloat cell102230b4 with float bounds0.95/1.05, multiplies ST0 by float constant2.0 using x87, then narrows to32bits `maximum`. Sets gibM+e8=maximum. `COMISS remaining,maximum; JBE` means only ordered `remaining>maximum` calls virtual8(maximum); afterwards M+e8 is explicitly zeroed, even if the callback changed it. Equal, smaller and unordered cases retain maximum and skip that scheduler. The random call can change global time, but the already captured remaining interval is used.
8. Calls RandomFloat(100,200), then reloads pev and writes avelocity.xV+5c from ST0. Reuses the two outgoing argument slots for RandomFloat(100,300), reloads pev again, increments index and writes avelocity.yV+60. There is **no local avelocity.z write**. Every random return is consumed; loop ends when signedEDI reaches5. No effect cleanup/rollback occurs in this caller.

The native caller's two unchecked allocation-result dereferences are722e8 and723a4, each reading address4 if the mocked result isNULL. The real factories have their own previously reviewed failure behavior; fixtures isolate this caller boundary instead of asserting an actual engine allocation can returnNULL normally.

## Replay and limits

Run from the repository with Python3 and objdump on PATH:

```text
python analysis/server-zombie-slower/c_capture.py
python analysis/server-zombie-slower/c_fixtures.py
```

The capture re-reads the hash-pinned original PE and canonical dependencies, using the fixed prior snapshot rather than the mutable central catalog. Fixtures independently re-disassemble the637 bytes, compare all150 instruction strings/bytes and raw/source pins, then subclass the immutable shared native VM (SHA256 `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`). Original DLL/game execution is never used.

**124 cases /44,492 decoded steps /150 of150 helper instructions reached.** 112 delay/callback cases cover less/equal/greater/unordered float gates, two clocks, and callback mutations of pev/time/lifetime;10 cases cover frame-count boundaries, non-finite origin bits copied unchanged and zero/nonzero initial stack scratch;2 cases record the unchecked null-result reads. ABI checks preserve nonvolatile registers, return marker, balanced15 x87 results/pops and RET12 cleanup. Tests assert all5 directions, index4 reuse, exact random-call bounds, body/blood values, render writes after scheduler, and untouched angularZ.

External SpriteCreate, CGib factory, SpawnModel, scheduler and RandomFloat are explicit mocks. The seven full supporting native ranges are pinned/read as supporting evidence, not interpreted transitively by these fixtures or newly credited. Host binary64 models x87 for the selected exactly representable random inputs and multiplication; arbitrary x87 precision/exceptions, all engine callbacks, rendering, resource loading, real gameplay reachability and runtime effects remain outside this finite proof. This manual native helper adds **zero** to restored-source/C-review percentages.
