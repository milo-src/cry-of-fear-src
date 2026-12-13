# PASS272 — PlayerTouch native-instruction fixtures

Run `python analysis/local/p272_touch_fixtures.py`, or copy to the portable packet as `fixtures_touch.py`. The module exports `run()` and only runs fixtures under `__main__`. ROOT uses parents[2]; no analysis/local dependency is needed after copying.

**PASS94 cases /4810 original instruction steps /66 of66 instructions**, one complete200-byte body `[1010eb90,1010ec58)`. Original DLL SHA and independent PE32 mapping are checked, then every ASM byte is matched. Packet1010eb90.asm is preferred when present; otherwise the script obtains bounded objdump text. No target code is loaded or executed.

The immutable interpreter `analysis/server-customdecal-senders/native_vm.py` is imported with an isolated module name and SHA pin `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`. All instructions in this wrapper use its existing subset; the historical file is untouched.

Cases cover NULL other, zero/full-nonzero IsPlayer results including high-bit values, mode0/positive/negative/unknown values, and clock/formatter EAX0 orffffffff. Exact arguments and ordering are checked for IsPlayer, clock, formatter, ProFont(style2,broadcast0), Alert(type1,correct branch format,same local time buffer), deferred removal of originalM, and successful cookie check. The three output argument groups remain on the simulated stack until original ADD ESP,28h; balanced return and nonvolatile checks detect wrong cleanup or extra arguments.

Eight adversarial freshness probes mutate the caller other slot, M.pev during IsPlayer, mode/pev during clock, mode after formatter/ProFont, the Alert function-pointer cell during ProFont and pev during Alert. Tests prove that the branch samples mode only after clock, the original player/object pointers remain cached, later mode changes do not reselect the console format, and the engine Alert cell is loaded freshly. These are callback-boundary probes, not claims about actual engine side effects.

Mocks explicitly delimit proof: clock always writes `23:59:58`, even when its configured return is0/ffffffff; formatter always writes the valid expected fixed-format string, even when its configured EAX is0/ffffffff. This tests that the caller ignores return values, **not real CRT failure output semantics**. ProFont returns0, yet Alert/removal still occur. Network eligibility/transport, real wall clock/timezone, CRT formatting internals, removal cleanup and cookie-failure backend are not executed or claimed equivalent.

At every normal exit saved ESP/EBP/EBX/ESI/EDI are checked. The captured RET4 is applied explicitly by popping the sentinel return IP and advancing ESP by8; final ESP and the next caller word are verified. Cookie ECX must match the pinned simulated cookie. Coverage of all66 instructions is a bounded instruction result, not recovered source/runtime/gameplay equivalence.
