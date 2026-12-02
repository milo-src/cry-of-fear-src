# CBoat — steering and bounded ClientCommand routes

Pass203: three new full native/C bodies (factory and both turns), seven full support bodies, four bounded ranges in already partially reviewed ClientCommand10018d60. Original server SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. B=CBoat private, V=*(B+4), P=player private; offsets hex. No target execution, reconstruction/deployment, or original resource modification. Native input branches are linked here without marking the entire ClientCommand body reviewed or counting it again.

## 0x100184a0 — CBoat_GetOrCreatePrivateData

Фабрика CBoat возвращает existing private либо выделяет11c bytes и устанавливает vtable/pev; используется пятью серверными командами управления лодкой.

Cdecl(entvars*), full EAX pointer on normal return, plain RET. If inputNULL call CreateEntity10222f9c; nonNULL edict maps to+80 entvars. Failed creation leaves NULL entvars and then native reads [NULL+20c], rather than safely returningNULL. For nonNULL V.edict20c and nonNULL edict.private7c, return existing private unchanged: no RTTI/classname test, no vptr overwrite, no pev reassignment or Spawn.

Otherwise engine AllocEntPrivateData10223044(edict,11c). On success store vptr101a7eb8 (native COL/type identifies .?AVCBoat@@), then[result+4]=V. No own fields, timers, private110/114/118 or handles are initialized here. On allocation failure XOR EAX; MOV[EAX+4],ESI attempts a write at4. Ghidra void/iRam00000004 obscures the normal return ABI. Allocation/create failure, private-data type correctness and engine zeroing are not silently repaired or inferred as safe.

Bounded ClientCommand1001bdd5..1001bfc3 compares command bytes with1000aba0 in this order: boatdisembark→10022b20; boatup→10022e60; boatdown→10022cd0; boatleft→10023340; boatright→10023490. Literal names are pinned from original PE. Comparator returns full EAX0/1 and uses exact, case-sensitive equality through paired byte comparisons. A mismatch advances to the next branch; after boatright mismatch control goes1001bfc4 outside this scope. These are command strings, not raw usercmd button flags.

Each matched branch follows the same sequence:100125e0(EBX) resolves player P; NULL→common return1001cc40. Set ESI=P+380 (native descriptor m_pBoat, FIELD_EHANDLE4);10017780(ESI) must returnnonzero, else common return. Then100177a0(ESI) resolves private object again; read its pev, call this factory, ECX=returned EAX, invoke the selected boat method, restore registers/check cookie and return. After a successful command match it does not fall through to later boat commands. No Cmd_Argv(1), numeric parsing or additional argument use occurs inside these five branches.

Handle details:10017ba0 returns stored edict only when nonNULL and edict.serial+4 equals handle.serial+4.10017780 normalizes this edict to full EAX0/1;100177a0 repeats resolution and returns edict.private7c without checking that private pointer. Therefore the first check establishes handle validity, not a nonNULL/type-checked private object; the subsequent [EAX+4] has no extra guard. Local branch does not verify B118==P, current health, FL_FROZEN, angle, distance, water, rate or permission; this describes only the inspected range, NOT the absence of upstream dispatcher/client gates.

Captured entry10018d60..10018d8b shows ESI=first stack argument and EDI=Cmd_Argv(0);100190af binds EBX=ESI+80. These establish the usual edict/entvars and command-pointer setup, but intermediate modal/early-return paths are not re-audited here. Whole-dispatcher reachability is explicitly bounded. Existing ClientCommand REVIEW and historical notes are preserved. The new connection points to established boarding/motion contracts for method-local gates and effects, not a new whole-function completion claim.

## 0x10023340 — CBoat_TurnLeftAngularImpulse

Поворот влево прибавляет0.25 к yaw angular velocity, ограничивает длину всего углового вектора20 и обновляет анимационное состояние.

Thiscall ECX=B, no stack args, plain RET. Called by bounded boatleft command branch1001bf4b. There is NO initial opposite-direction/occupant/row-state/time gate: first MakeVectors10119320(V.angles50), then fresh V.avelocity.y+60 becomes float32(double(oldY)+double0.25). The basis outputs from MakeVectors are not used in the subsequent arithmetic but its engine side effects remain. Input is angular velocity, not orientation angle; no direct V.angles write or linear velocity change.

Reload V, compute full 3D angular speed: float32(x*x), float32(y*y), add those, float32(z*z), add, widen sum to double, SQRTSD unless ordered negative sum calls external1016be90, narrow result float32. If ordered speed>float20, normalize each component using float32 reciprocal1/speed, then multiply each by20 with distinct rounding. This caps vector magnitude, not just yaw. NaN speed skips the cap. Dormant ordered-zero branch inside already->20 path builds(0,0,1); the normal finite path cannot reach it. No finite guard or fallback sanitation; full exceptional CRT semantics remain separate. Reread V after cap stores before state logic.

If current V.iuser1==0, call10023130(B,"row_left_for") and reload pev; other iuser1 values preserve sequence but still receive angular impulse. iuser1 is not changed here. Repeated turn commands while iuser1 remains0 repeatedly call the sequence helper; actual frame reset follows that helper's current sequence/loop conditions. Then B108= float32(double(fresh G.time)+double0.2). Finally load V.iuser2: values1 and5 are retained, every other DWORD becomes1. The write is after animation callback and timer refresh. This is not a turn cooldown: every invocation applies the impulse.

BoatThink previously linked in server-boat-motion later observes yaw speed outside±2 and iuser2==1 to set controller−60 and latch5; inside the inclusive band it resets state/controller0. The left method itself neither sets bone controller nor sound. State5 remains unchanged even if the player immediately commands the opposite turn; steering velocity can reverse while the controller state stays latched until Think resets it. Invocation order/frequency and physics integration remain upstream/runtime concerns.

## 0x10023490 — CBoat_TurnRightAngularImpulse

Поворот вправо вычитает0.25 из yaw angular velocity, ограничивает длину углового вектора20 и обновляет состояние правого весла.

Thiscall ECX=B, plain RET; bounded boatright branch1001bfae. Always MakeVectors(V.angles), then float32(double(V.avelocity.y)−double0.25), with no initial gate. Full three-axis angular length/cap and FP order match the left helper: square/add float32, sqrt double, narrow, ordered >20, reciprocal and component multiplication float32; NaN skips, exceptional1016be90 remains external. Pitch/roll angular components can be scaled by the cap even though only yaw receives the initial impulse. This is not a yaw-only clamp.

If V.iuser1==0 call10023130(B,"row_right_for"), otherwise skip the animation call only. Write B108=float32(double(fresh now)+double0.2). Retain iuser2==2 or5; all other values become2. No iuser1 assignment, occupancy/health/water/deadline check, direct sound, controller or linear velocity write. A prior left state1 changes to2 while latched state5 remains5. In BoatThink state2 with angular speed outside±2 later requests controller+60 and latch5. Opposite turning is accepted immediately, unlike the forward/backward row state gates.

# Current navigation and boundaries

Three previously unreviewed full bodies closed; ClientCommand only gains a documented bounded connection through this packet/TOPICS, not a changed existing REVIEW or a new counted file. Native steering is now10023340/10023490. The earlier preliminary10023030/10023070 turn labels were corrected in Pass202; those addresses remain persistence wrappers to audit. Next: CBoat lifecycle, native Save/Restore result and table ordering, hull sequence bounds100230d0, rowing event10022c30, exit/hide marker classes, and client Boat/Ripple/command producers. Keyboard key mapping, repeat frequency and complete end-to-end multiplayer behavior are not inferred from server string handlers alone.
