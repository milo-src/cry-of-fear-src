# PASS271 WatcherCount instruction fixtures

Run `python analysis/local/p271_count_fixtures.py`. The file can be copied unchanged to `analysis/<packet>/fixtures_count.py`: repository root is resolved from its containing directory, not from a local scratch filename. It reads the pinned original DLL, never loads it, and parses objdump instructions while independently checking their bytes through PE section mapping. The historical VM is imported under an isolated module name and SHA256-pinned to `7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6`; no historical file is modified.

Result: **PASS — 1,635 cases, 110,863 steps, 108 / 132 instructions** across four complete native bodies (447 bytes). The local interpreter extension adds the unsigned JB flag branch. Actual comparisons/conversions and all reachable control instructions are interpreted; expected events are independently specified from the count relation and initialization contract.

- 2 ObjectCaps cases: null and non-null linked object; callback returns ffffffff and own full EAX must still be zero.
- 8 GetState flag patterns including 200h, 8000h, both, high bit and ffffffff; verifies exact 0/2 return and no callback.
- 2 Spawn cases with and without scheduling callback replacing pev; verifies the original solid write precedes scheduling and no flag/count initialization appears.
- 1,620 Think combinations: counts 0–4; flags 0,1,8000,8001,8200,ffffffff; prior frags -Inf,-1,-0,1,1.5,2,4,+Inf,NaN; thresholds INT_MIN,-1,0,1,2,INT_MAX.
- 3 mutation cases replace pev during scheduling, enumeration or FireTargets. Checks fresh subsequent names, exact previous-return enumeration cursor, latch-before-callback visibility, original caller/activator, and fresh final count destination without latch reassertion.

Mocks explicitly replace virtual scheduling (RET4), linked ObjectCaps, 10118590 enumeration and 10101ff0 FireTargets. They record arguments/order, use arbitrary EAX, clobber volatile ECX/EDX and preserve callee-saved registers. Every body verifies original ESP/EBP/EBX/ESI/EDI at its RET, explicitly pops the sentinel return IP, advances ESP and checks the next caller word. No native external helper body is executed.

The exact 24 unexercised instructions are 10112e6a, e6b, e71, e76, e7d, e7f, e80, e86, e87, e88, e8d, e90 and 10112ec0, ec1, ec7, ecc, ed3, ed5, ed6, edc, edd, ede, ee3, ee6. They form the two optional threshold-event interiors whose conditions contradict their enclosing float relation under consistent normal conversion. They remain part of the complete capture and static audit; fixtures do not manufacture inconsistent comparison flags to count them as covered.

Not tested: real engine enumeration/scheduling/target dispatch, arbitrary reentrant engine execution, MXCSR exception/rounding variations, signaling-NaN traps, count precision at millions/billions of loop iterations or DWORD wrap. Those native boundaries are documented statically, not advertised as executed cases. No DLL, game, graphics or resource changes occur.
