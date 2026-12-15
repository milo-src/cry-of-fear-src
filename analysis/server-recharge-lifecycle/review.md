# Independent audit — CRecharge lifecycle and actions

2026-12-15. **PASS for all 11 declared complete local bodies.**

Independently read the original SHA-pinned PE and canonical C boundaries, inspected
all primary disassemblies, and compared both authored contracts and all11 notes
with the native control flow. Primary total1544 bytes/461 instructions.
`check.py` retains independently obtained hashes for every complete body and80
selected instruction pins, plus native RTTI/vslots, five exact descriptors,
binary64 constants and an independent PE export lookup. It imports the established
read-only PE/objdump helper, not either author's capture module. Both author JSON
capture replays also passed. None of these checks executes hl.dll.

## Findings preserved by the final contracts

- Factory reuses existing private data without stores/type validation, otherwise
  allocates194h and initializes only vptr/pev. The unsafe null-create and
  null-allocation paths are preserved. Export func_recharge is a5-byte tail jump.
- slot5c returns fullEAX4 when sound state equals2; otherwise2 for any nonzero
  juice, including negative values, else0. This is not a positive-juice predicate.
- KeyValue ignores values for style/height/value1/value2/value3 while marking them
  handled. Only dmdelay parses/stores184. Unknown keys delegate to10102480 and do
  not get an invented local handled=0 assignment. Native equality helper and
  fresh value-pointer call ordering agree with the saved C and full instructions.
- Precache requests three samples in the exact loop/deny/start order; its bridge
  delegates to the engine. Spawn dynamically calls Precache, reloads pev between
  solid/movetype/origin/size/model stages, reads capacity only after model callback,
  uses CVTTSS2SI, stores juice then fresh pev.frame=0. Other save fields are not
  initialized locally. Invalid masked conversion stores80000000, not a clamp.
- Save/Restore preserve full callee EAX and context receiver ABI. Parent zero
  short-circuits own fields; this does not prove no parent effects. Save selects
  diagnostic name by numeric targetname offset, not string contents. Five native
  descriptors establish real m_flNextCharge/m_iReactivate/m_iJuice/m_iOn/
  m_flSoundTime names and time/integer types; no extra own fields are invented.
- Use reads only its first incoming argument but consumes all four with RET10h.
  Exact player classname comparison precedes all state changes and has no NULL
  activator guard. Empty/negative juice sets frame and calls Off, then rereads
  juice. The suit condition is a signed high-bit test, not arbitrary nonzero.
- Success scheduling virtual+8 precedes assigning think=Off. Its callback can
  mutate state; subsequent reads and stores use the actual native order. The
  charge-rate gate COMISS(deadline,now)/JAE blocks ordered >=, but unordered
  proceeds with masked invalid exceptions. This differs from an ordered now>
  predicate. Sound/deny COMISS(now,deadline)/JB reject unordered; armor comparisons
  also reject unordered. check.py's flag truth table is explicitly arithmetic,
  not interpreted/native execution coverage.
- Embedded handle assignment and every resolution remain separate. Resolved
  pointer is not null-checked before virtual+d0 or armor dereferences. Startup
  sound changes state before callback and reloads state/time afterwards. Armor
  check, increment, clamp check and clamp store may use distinct resolver results.
  Decrement uses current juice without a new positive guard. Full or NaN armor
  still permits the successful path to update next-charge time.
- Startup, successful-charge and denial timers use double literals0.56/0.1/0.62
  with float-to-double addition then float rounding. Armor increment uses ADDSS.
  Timer expressions are not silently replaced by reassociated binary32 arithmetic.
  Denial updates its shared sound deadline before sound callback; startup updates
  after callback. Sound arguments remain wrapper requests, not actual output.
- Off stops loop only for signed sound state>1, then clears state after callback.
  Rules lookup runs only with exact juice==0; negative juice does not qualify.
  It overwrites configured reactivate from ST0 conversion before testing positive,
  and assigns Recharge after scheduling callback. Fallback installs SUB_DoNothing
  without inventing scheduler cancellation or resetting unrelated deadlines.
- Recharge truncates current capacity with CVTTSS2SI and performs only juice,
  frame and think stores. No sound/reset of other fields is present. Off's x87
  conversion helper is distinct from this SSE conversion, with its documented
  FISTTP/manual-extraction/exception paths; it is support, not another primary.

Exact PE bindings for exported Off ordinal217, Recharge ordinal236 and
func_recharge were independently checked. RTTI and vslots corroborate class
identity; they do not prove map activation or dynamic callback implementation.
Already reviewed ObjectCaps and all helpers/serializer bodies receive no new
primary credit. Supporting key-equality/precache-bridge/x87 conversion are bounded
static evidence. Field/global lifetimes, engine behavior and real gameplay remain
outside the claims.

No blocking semantic discrepancy remains in the reviewed contracts/notes. No
instruction interpreter, native execution, visual/game testing, game-source or
resource changes, catalog writes or commits were performed by this audit.
