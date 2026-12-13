# PASS272 bounded clock fixtures

Run `python analysis/local/p272_clock_fixtures.py`. The file is portable unchanged to `analysis/<packet>/fixtures_clock.py`: ROOT comes from parents[2]. Only the pinned original DLL, objdump and immutable historical `analysis/server-customdecal-senders/native_vm.py` are dependencies; the scratch capture script and JSON are not needed to run it.

PASS: **521 cases, 34,875 instruction steps, 84/84 instructions** for native10174f1b..10174f37 and10174da4..10174e52, 202 bytes total. The wrapper invokes the actual interpreted formatter body, not a result-only replacement.

504 success cases test both entries for the Cartesian product hours[0,1,9,10,12,19,23], minutes/seconds[0,1,9,10,30,59]. Sixteen formatter boundary cases combine null/non-null buffer with unsigned sizes0,1,2,8,9,10,7fffffff,ffffffff. One additional null wrapper case verifies error-to-null conversion. Expected strings use independent decimal formatting; guards after byte8 ensure no extra buffer writes. Error paths check 22/34, first-byte clearing only when buffer and size are nonzero, callback order, and return of the saved error code despite the callback's arbitrary EAX. Success preserves preexisting error storage.

The local subset adds unsigned DIV, NOT, LEAVE, JAE, and correct NEG flags (the historical NEG does not set them). DIV's inputs are exactly native zero-extended WORD values and divisor10; unsupported divide-error behavior is not guessed. Undefined DIV flags are unused before the next relevant flag-setting instruction. GetLocalTime is an explicit stdcall mock writing a sixteen-byte SYSTEMTIME-shaped snapshot; errno-pointer, invalid-parameter and cookie helpers are explicit mocks. The invalid handler is modeled as returning, not terminating or throwing. Cookie mock checks the reconstructed expected value without corrupting the output EAX.

Both entry returns verify ESP/EBP/EBX/ESI/EDI preservation. RET actually pops a sentinel return IP and preserves caller arguments; nested formatter RET is executed via the historical invoke operation, with return-IP and stack assertions plus explicit instruction accounting. Every decoded instruction is exercised, but this is not a complete x86 CPU model.

No DLL or OS API executes. Real time zones, clock adjustments, invalid-parameter abort/exception behavior, TLS ownership, invalid memory and the complete CRT formatting runtime are outside this scope. The helper bodies lack saved canonical C/catalog cards and remain supporting evidence with **zero new primary REVIEW credit**.
