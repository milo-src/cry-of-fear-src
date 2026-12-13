# PASS273 small-body instruction fixtures

Run `python analysis/server-coop-interdoors/fixtures_callbacks.py`; portable unchanged to `analysis/<packet>/fixtures_callbacks.py`. ROOT uses parents[2]. The original DLL SHA256 and historical VM SHA256 are pinned; PE section mapping independently checks every objdump byte. No target code executes.

**150 cases /2712 steps /66 of66 instructions**, five complete bodies225 bytes: 1004aca0 (33),1004ace0 (43),1004acd0 (16),1004b0e0 (12),1004b7d0 (121). Four other assigned behavior bodies1797B are statically audited only.

- 7 raw setter and7 DWORD lock cases including100h, ff, signed-high bits and ffffffff. Setter preserves neighboring bytes and EAX upper24; getter returns exact full0/1.
- 12 ChangeLevel cases combine four handles0,1,80000000,ffffffff with three string-pool pointers0,60000,fffffff0. Checks modulo32 addition, second argNULL, no handle guard and arbitrary engine EAX preservation.
- 4 EndGame cases cover missing/present first player and mutation of edict plus ClientCommand dispatch cell during lookup. No implicit edict guard is invented; input this is unused.
- 120 animation cases: lookup results -2,-1,0,1,7 × sequences0,1,7 × looping0/1 × no mutation/lookup/alert/reset mutation. Checks failure sequence0/frame retention, successful frame reset rules, ResetSequenceInfo on unchanged loop sequence, exact malformed %f format pointer, reread caller name after lookup and fresh pev after alert, callback changes preserved after reset.

External engine cells, FindNextByClassname, LookupSequence, ResetSequenceInfo and AlertMessage are explicit mocks. The local VM extension implements SETNE; no full x86 implementation is implied. Mocks clobber volatile ECX/EDX and return arbitrary EAX where applicable. Callee-cleaned lookup consumes4 bytes; native outer RET/RET4 is explicitly applied with sentinel return-IP, final ESP and callee-saved register checks.

Not tested: real engine map loading, client command execution, model sequence lookup, malformed varargs behavior inside AlertMessage, invalid pointers, callbacks that never return, large-method sphere scans/music transitions/Use reentrancy, or complete gameplay parity. The fixture executes native decoded wrappers, not the target DLL or a mirrored behavior-only algorithm.
