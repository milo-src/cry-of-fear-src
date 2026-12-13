# PASS270 — CTriggerMotion Use10114a20

Full saved-C/native audit of original `D:/Steam/steamapps/common/Cry of Fear/cryoffear/cl_dlls/hl.dll`, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static only; no DLL/game execution or resource/source restoration. Companion JSON independently PE-maps all2638 bytes and matches objdump byte continuity for10114a20..1011546e exclusive,659 instructions, native SHA `4f56ba95a6e0f637e0b1c4ece23106e0ce9843b54b5c4f2ef252c953daf2dd9f`. Canonical C SHA `d418b0056bf02e4c381582225807fcb4ed7953b45b5419b7b4819e4a6b8c7fe7`.

This is one primary function. The following two bytes1011546e..70 (`66 90`) are alignment padding;10115470..80 is four-entry jump-table data, not another function's instructions or part of the canonical2638-byte body. Table raw `e34e11106a4f1110145011104b511110`: indices0/1/2/3→10114ee3/10114f6a/10115014/1011514b. The executable body itself is contiguous; the jump table is external support.

## ABI, receiver, target and helper conventions

Thiscall `(M,activator,caller,useType,floatValue)`, native RET10h1011546b. Only first stack argument activator C is used; caller/useType/value ignored. EDI caches originalM; ESI initially caches selected target T. Target pointer is also saved in an aligned stack local and restored after velocity-rotation scratch use. EBP anchors incoming arguments; ESP aligned8, local38h, callee-savedESI/EDI. No stack cookie in this own body. Normal return restores original stack using EBP. EAX is incidental, no success bool.

At10114a47 call cdecl10118500(NULL, S+M.pev.target1cc, C), cleanup12. Lookup happens **before testing C==NULL**, and target string_t has no zero guard. NonNULL returned T is required; then fresh caller-stack C must be nonNULL. Lookup side effects occur even if C isNULL and the action subsequently exits. No loop or second lookup: affects only one resolved T, not all matching targetnames. Existing resolver supports *locus/alias/group; it is not merely engine FindEntityByTargetname. T need not equal C or be a player; no master, alive, movetype, solid or class gate.

Helper ABI already reviewed elsewhere:

- P=100b8110 `CalcPosition(out,M,C,expression)`, four cdecl DWORD, EAX=out.
- Q=100b8240 `CalcVelocity(out,M,C,expression)`, same four cdecl DWORD, EAX=out. Virtual calculator callbacks and diagnostic/fallback behavior are real dependencies, not pure arithmetic assumptions.
- A=1011a8d0 `VectorAngles(out,inputVector)`, two cdecl DWORD, EAX=out; engine VecToAngles via10222f70 slot10. There are no extra M/C arguments to A even when previous Q arguments remain below its own arguments.
- Parse=1011a590(out,source), two cdecl DWORD; random-range support/CRT parsing are inherited. Returned EAX not used.
- Make=10119320(angleVector), one cdecl DWORD; native six-byte tail JMP[10222f94], engine slot19 MakeVectors, writes global forward28/2c/30.
- Alert=[1022303c], engine slot61, cdecl variadic; type1 diagnostics.

No expression helper's output is checked for success/finite values. Q/P failure can produce their mutable shared fallback vector. C is reloaded from caller stack for each P/Q invocation; it is not globally cached at function entry. OriginalM remains diagnostic owner. Every name expansion uses current G=[10223188], S=[G+98] at that site. Name arithmetic is modulo32, without handle validation.

## Sequential stages and fields

The stages run in order **position → angles → velocity → angular velocity**. Earlier writes and callbacks are visible to later stages. Own data pairs are dc/e0(position expression/mode), e4/e8(angle expression/mode), ec/f0(velocity expression/mode), f4/f8(angular-velocity text/mode). These numerical offsets are direct native facts; descriptor/map-key naming comes from the lifecycle/parser audit.

Position, angles and velocity each skip if their expression handle is0, then choose the mode once. Unsupported modes skip only that stage. Angular velocity has **no f4-handle guard at all**: mode0/1 parses S+f4 even when f4==0. Unsupported f8 exits to common return. No local timer, scheduling, touch dispatch or target firing occurs.

Each debug check freshly reads M.pev.spawnflags lowBYTE bit1. Initial diagnostic prints target classname/targetname using current T.pev/S. Each before/after vector print reloads current T.pev and promotes each float component to double (`CVTPS2PD`,3 QWORD varargs), then calls Alert(type1,format,x,y,z), cleanup32. There is no single cached debug flag; callbacks may affect whether later prints occur. Own mode branches are not reselected after a debug callback. Do not treat logging as a guaranteed pure no-op when documenting freshness/order.

## Position dc/e0

Gate dc!=0; mode0 entry10114b66; mode1 entry10114ac5; other mode→angles.

- mode0: optional origin-before diagnostic, then P(out,M,currentC,S+currentdc) at10114bce. Reload T.pev after P and copy returned12 bytes directly to origin8/c/10.
- mode1: optional same diagnostic, then Q(out,M,currentC,S+currentdc) at10114b2d. Reload T.pev and add each Q component to current origin by separate float32 ADDSS; pack/store XY then storeZ. Operand order Q.x+origin.x, Q.y+origin.y, Q.z+origin.z.

Before-diagnostic path explicitly reloads dc after Alert (10114b0d/10114bae). Without that callback it uses the initially gated dc. There is no repeated nonzero guard after reload, so a callback zeroing dc still passes S+0 to the resolver.

After either valid mode, optional after-origin diagnostic at10114c2a, then **fresh T.pev.flags1a8 ANDfffffdff** at10114c36 (clear bit200/FL_ONGROUND). A post-log callback can change the pev or flags targeted by that clear. This happens even when resolver gives fallback/no displacement, but not for skipped/unsupported position mode. No SetOrigin/SetAbsOrigin, model relink, absbox update, collision/teleport check, MoveWith local-offset sync, groundentity clear or velocity reset in this body. Direct field writes are not a complete engine teleport operation.

## Angles e4/e8

Gate e4!=0; modes0/1/2 only. All write T.pev.angles50/54/58 directly, optionally print after-angle, and proceed without setting player fixangle/view angles or clearing ground flag.

- mode0 entry10114dd5: Q(out,M,currentC,S+gatede4) at10114dec; copy returned vector into local D; optional `Set angles from` diagnostic; A(out,&D) at10114e5a; reload T.pev after A and replace all angles with returned A vector. **Input text is a direction vector/calculation, not raw Euler angles.**
- mode1 entry10114d10: **native10114d1b loads M+ec, not M+e4**. Q(out,M,currentC,S+M.ec) at10114d2b despite e4 gate and e8 mode selection. Copy D; optional `Rotate angles from`; A(out,&D) at10114d99; reload T.pev and add A components to current angles with float32 A.x+angles.x etc. This cross-field behavior is original evidence and must not silently be repaired to e4.
- mode2 entry10114c6f: Parse(&D,S+gatede4) at10114c82; optional `Rotate angles from`; reload T.pev and add raw parsed Euler D to current angles, operand order currentangles.x+D.x etc. No Q/VectorAngles here.

For all angle modes the vector is evaluated **before** the before-angle diagnostic, whereas position evaluates after its before-origin diagnostic. Thus a debug callback can alter the current angles used for addition without changing the already-evaluated D. A can itself call engine code; T.pev is reloaded after it. No wrapping, normalization, clamp or finite test. Rounding/NaNs follow native copies/ADDSS and helper behavior.

## Velocity ec/f0

Gate ec!=0; unsigned CMPmode,3/JA at10114ed3 rejects all mode values>3 including negative DWORD encodings. JMP table above dispatches the four cases. Modes0/1 optionally print `Set velocity from`, explicitly reload ec after that callback, then Q(out,M,currentC,S+ec).

- mode0 (10114ee3): Q at10114f4b, fresh T.pev, raw12-byte replace velocity20/24/28.
- mode1 (10114f6a): Q at10114fd2, fresh T.pev, separate float32 addition. X uses currentvelocity.x+Q.x; Y/Z use Q.y+currentvelocity.y and Q.z+currentvelocity.z. Do not collapse operand order if preserving NaN payload/rounding edge behavior.
- mode2 (10115014): Q at1011502b from gatedec; local D. A(out,&currentT.pev.velocity) at1011504d→B, then A(otherOut,&D) at1011505e→C. ESI temporarily holds B pointer; originalT remains in local. Add B.x+C.x, B.y+C.y, C.z+B.z into local sum; Make(&sum) at1011509e. Total cleanup24h covers Q4 + A2 + A2 + Make1 arguments: the still-present Q arguments are not extra arguments to A. Restore originalT after Make. This is addition of direction-derived angles, not a local rotation matrix/quaternion.
- mode3 (1011514b): Parse(&D,S+gatedec) at1011515e, then A(out,&currentT.pev.velocity) at1011516f. Add raw D.x+B.x, D.y+B.y, D.z+B.z into local sum; Make(&sum) at101151b3. Combinedcleanup14h covers Parse2 + A2 + Make1. This is raw Euler offset addition.

Modes2/3 share the following order: Make finishes, optional `Rotate velocity from` Alert executes, **then** reread T.pev and cache that pev inESI; read its current velocity to compute magnitude. Thus actual velocity used for magnitude can differ from the earlier vector passed to A, and global forward can differ from the immediate Make result if an intervening Alert changes them.

Magnitude arithmetic: separate float32 x*x,y*y,z*z; float32 `(x²+y²)+z²`; widen sum to double, `UCOMISD(0,sum)`/JA. Ordered negative sum invokes external CRT1016be90 at1011512d or1011523e. Otherwise SQRTSD, **including unordered NaN**. Narrow result to float32 magnitude withCVTSD2SS. Normal finite squares cannot form a negative sum; the retained CRT branch is not discarded as unreachable in analysis. No zero epsilon, maximum speed, finite/range guard or normalization fallback. Overflow/Inf/NaN propagation, signedzero and current FP control remain original behavior; unmasked exceptions need not return normally.

After sqrt, load current G and compute forward*magnitude. mode2 X uses magnitude*forwardX; mode3 X uses forwardX*magnitude; Y/Z use forwardY/Z*magnitude. Read all three forward components through that captured G; write packedXY andZ into the **cached pev used for magnitude**, even if exceptional CRT helper changes T.pev. Restore originalT, freshly read T.pev, then flip its velocityZ sign bit via XORPS signmask101a13e0 (four DWORD80000000, low lane used). Thus the sign-flip write can target a different pev from the preceding vector store under exceptional helper mutation. Sign inversion preserves magnitude/payload bits, it is not a float subtraction fromzero. No additional origin/groundflag writes.

All accepted modes0..3 perform optional after-velocity diagnostic and continue to angular velocity. No repeated ec/mode guard after callbacks. Direction convention comes from original engine VecToAngles/MakeVectors plus explicit Z sign flip, not inferred modern Euler conventions.

## Angular velocity f4/f8

At101152e2 tests modef8 directly, without testing f4. mode0 entry1011539c, mode1 entry101152fa; all other values return. Both first Parse(&D,S+M.f4) at101153b3/10115311, then optional `Set avelocity from` diagnostic (same wording even in addition mode).

mode0 reloads T.pev and replaces avelocity5c/60/64 from localD. mode1 reloads T.pev and adds float32 D.x+oldX, oldY+D.y, oldZ+D.z. Optional after print, common return. Parsed D precedes diagnostic; current old vector is read afterwards. No VectorAngles, MakeVectors, Q/P lookup or unit conversion. A zero f4 handle still passes S+0; parser's empty-source behavior is its own contract, not an automatic skip. No normalization, clamp, timer or physics-state validation.

## Debug literal addresses and provenance boundaries

Companion JSON captures exact NUL-terminated strings:101e3798 initial `DEBUG: trigger_motion affects %s "%s":\n`;101e37c0 origin-before;101e37e4 common `to %f %f %f\n`;101e37f4 angles-set;101e3818 angles-rotate;101e383c velocity-set;101e3860 velocity-rotate;101e3888 avelocity-set. Initial print has4 DWORD arguments(type,format,two strings); vector prints32 argument bytes(type,format,three doubles). API slots are verified existing engine table10222f48, not inferred from debug names.

Dependencies: `analysis/server-calculation-resolvers/contract.md` (P/Q/Parse including random ranges and mutable fallback), `analysis/server-calc-velocity-polar/contract.md` (VectorAngles ABI/engine conventions), `analysis/server-calc-subvelocity/contract.md` (MakeVectors/CRT boundary), `analysis/server-targets/contract.md` (context-aware single lookup). Already-reviewed bodies are not recounted. Class metadata/persistence/parsers are separately assigned PASS270 work.

Full native/C read and byte continuity prove this function's branches/ABI/order, not runtime equivalence, complete original sources, physics relinking, actual engine trigonometry, alias lifetimes or safe arbitrary strings. There is no atomic rollback of earlier stages if a later callback fails. No original DLL function was executed.

Bounded companion `fixtures_trigger_motion.py`: PASS379 cases/75697 steps/657 of659 instructions. The two exceptional CRT CALLs1011512d/1011523e remain statically audited, not naturally exercised. Explicit helper mocks cover complete mode matrix, debug boundaries/fresh reads, hidden arguments, angle1/ec behavior, unguarded angularvelocity, float NaN/Inf/zero paths and actual bounded RET16 semantics. See fixture notes; mock VectorAngles/MakeVectors results are not original engine trigonometry.
