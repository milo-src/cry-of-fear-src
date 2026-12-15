# Independent audit — linked capability variants

2026-12-15. Complete-body independent findings.

Scanned all8,000 canonical server C records and required exact inclusive native
body length and exact original SHA-pinned bytes. Template1001e610 has10 complete
28-byte matches, of which two were pending before integration:10078510/100b3ea0.
Template1001e660 has five complete18-byte matches, of which one was pending:
100b2c90. Fixed selected total:3 bodies,74 bytes,29 instructions. The already
reviewed templates/matches receive no new credit. `check.py` independently pins
selection, literal bytes/hash and every decoded instruction for all3 bodies.

Both variants read this+14 once into ECX, replacing the original receiver.
NULL-link handling is distinct from a linked callback returning zero. With a
nonNULL link, read its vptr and call slot40 with ECX=link, no explicit arguments.
The wrapper does not protect incoming this, link lifetime, vptr or call target.
Callback faults/nonreturn and side effects remain outside local return promises.

For the28-byte variant, normal callback result R is reduced to `(R & 2) | 8`.
Every bit except bit1 is discarded, and bit3 is forced. Thus a callback returning
zero yields8, while a NULL link yields10 through MOV EAX,2 / OR EAX,8. Signedness
of R does not create sign extension here; the operations act on full32-bit EAX.
Both normal paths end in OR and plain RET; arithmetic flags are altered, not
preserved. There is no loop, second call or reload after the callback.

For the18-byte variant, the optional callback is still performed. MOV EAX,10h
then forces full32-bit result16 and plain RET follows. The callback result is
ignored, but its side effects are not erased. MOV does not redefine flags: the
NULL path retains the preceding TEST flags, whereas the callback path can retain
callback flags. It is incorrect to claim either universal flag preservation or
that this shares the XOR-zero variant's post-return flag values.

No local object/global store, allocation, argument cleanup immediate, receiver
restore or safe failure return is added. CALL still writes a return address to
the stack. No complete implementation of any indirect target was reviewed here.
Byte identity does not establish owning classes, original field names, dynamic
callee identities, gameplay meanings of individual bits or map reachability.

`check.py` includes simple mask-expression assertions labelled arithmetic checks;
they are not executed x86 fixtures. Full-body identities and instruction sequence
checks remain static. No native DLL load/execution, game changes, catalog changes
or commits were performed by this audit.

Final local semantic audit: **PASS.** Read completed contract and proposed notes;
they correctly preserve numeric masks, NULL-versus-zero distinction, flags and
callback effects. Separate identity-link evidence, if added, must be audited on
its own native pins; it is not established by this exact-body audit.

## Separate identity-link audit

**PASS for the bounded bindings in links.md/links.json.** Independently reread all
five vtable+40 entries and COL/type-descriptor chains from the pinned PE:
CSuicider101bb570→10078510; CCycler101d03f4, CGenericCycler101d0644 and
CCyclerProbe101d088c→100b3ea0; CRecharge101cebb8→100b2c90. The shared100b3ea0
must not be attributed exclusively to one of these three classes.

Independently checked the four decoded C7 00 vptr stores10077c78,100b3bd8,
100b3b18,100b2b48 against original bytes and compared complete support-body hashes.
They write the declared vtables, then link pev; successful allocation is distinct
from reuse, which bypasses those writes. Supporting allocation sizes are390h,
36ch,36ch,194h respectively. CCycler itself has a proven RTTI/table binding but
no factory store established by this bounded scan. Absence of an immediate hit
is not proof of no runtime instances or constructors.

These extra bindings improve identity evidence without adding primary methods,
proving live dispatch, or establishing the linked object's dynamic call target.
They supplement the generic local behavior rather than inferring ownership from
byte identity. Support remains368 bytes/140 instructions, separate from74/29
primary totals. links.md accurately preserves these boundaries.
