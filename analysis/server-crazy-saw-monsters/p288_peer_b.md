# PASS288 B independent peer review

Result: **PASS, no remaining blockers** after the author corrected one verification-description sentence. Scope: all16 canonical C bodies, complete2337B original native /621 decoded instructions, capture, audit, fixtures, fixture report,16 proposed catalog notes and referenced root identity facts. No author file was edited by this peer. No DLL/game execution, central catalog edits or historical mutations.

## Independently reproduced evidence

Read every canonical C body and every complete native instruction list, including full Killed, Think, Spawn and TakeDamage, not only entry names. Parsed PE sections independently from the original DLL pinned SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Re-ran objdump with16-byte instruction width for each entry, checked contiguous complete byte ranges against PE, native SHA/hex, every normalized instruction, canonical source SHA, every raw pin and dependency SHA. All17 stored historical REVIEW snapshots were confirmed present at this pre-import review. Every dependency with an address has a prior REVIEW; support is not new primary credit.

Read-only fixture rerun suppressed Path.write_text so the author report was not changed; returned full report equals stored report. PASS955 cases,38651 decoded steps,615/621 reached instructions.10 expected symbolic faults:8 allocation NULL writes at4,2 create NULL reads at20c. Full16 entries represented. Five excluded gib-action addresses1006ad8f/ad91/ad96/ad97/ad98 are dominated by original1008ac70 constantzero;1006b47c CRTnegative-sqrt call stays static-only. No PC forcing or modified target bytes. Immutable VM SHA7e129367c3fd53e9ed53002b17e176cb38bc59b14aa57cb221cfee16879a61f6 unchanged.

## Semantic checks and concrete findings

- Factory92B and5B exported tail JMP preserve cdecl argument/EAX, existing-private return,36c allocation, exactvptr101b857c, onlytwo own writes and original NULL hazards. Decompiler void/global-write artifacts are not treated as source semantics.
- Four false predicates are separate5B entries with RET8, not plainRET. Root table placesMelee1/2 at178/17c andRange1/2 at170/174. Classify uses entire DWORD350 or7. DeathSound channel2 and all seven arguments/caller28 verified.
- IgnoreConditions uses post-base reads, ordered>= atactivity1e and ordered> for1a/1b; NaN excludes writes/OR. Full mask result preserved. SDK activity naming does not replace numeric proof.
- Killed original order is award→stoploop channel0 flags20/zero volume+attenuation→latch80→common/null channel1→conditions/state→owner→falsegib→optionalBecomeDead→orderedhealth<-99→state8. In particular sound stop precedes latch, so reentry protection is not invented. BYTE gate versus DWORD OR, numeric counter increments, fresh pointer loads and RET8 checked.
- Think always reaches base100c0430. Three timing gates are strict ordered >, NaN/equality blocked. Loop sound can run without alive guard. Melee helper receivesfloat55/int200/bits4/0/0 before target IsPlayer/IsAlive gates; those later gates do not undo helper damage. Two target IsPlayer calls must remain distinct. SecondIsPlayer0 still emits hit sound but skips impulse. Fresh rightbasis/pev after callbacks verified.
- Critical timer quirk: attack gate readsV25c but aftermath writesV258=roundfloat(double(now)+.25). V25c is not updated in this function; V258 is the idle timer below. This is native behavior, not an inferred quarter-second attack cooldown. Random selection0/1/outside and signed delay→float32+freshnow retained.
- Precache allsix requests occur in exact order with one24B cleanup. Touch has unused ownECX, target alive fullEAX gate, health0 before targetKilled(target.pev,1), RET4 and targetcalleeRET8. No player/takedamage filter. Root identity export ordinal265 and bounded no-reference finding checked; no claim of proven normal collision binding.
- YawSpeed ST0→FSTPfloat32→CVTTSS2SI→signed float→freshpev+b0; negative/NaN/out-of-range behavior retained. Finding: initial prose claimed callback mutation was fixture-tested for yaw, but this case is not present. Author correctly changed md and notes to distinguish fixture edge checks from native fresh-pev proof. This documentation issue is resolved; no native semantic discrepancy.
- Spawn realigned stack and128-bit zero spill survive callbacks; bounds use truncated int scale and wrappingNEG; healthdefault150 literal onlyordered±0, notskillglobal. ActualMonsterInit precedes fresh globaltime→V260→V25c→V258 chain. No own SawTouch assignment or W368 init inferred.
- TakeDamage exactbits==2 rather thanbitmask; float32center/direction/products/sum, double sqrt thenfloat32, orderedzero fallback, cached direction versusfreshpev forcewrite, double.3 reduction and original arguments forwarded. Alive result fullEAX and byte1fc gate preserved; inherited238 is no-op, not an invented pain effect. Full baseEAX propagates. No total gameplay impulse claim since base helper may add effects.

## Limits

This accepts bounded static contracts and proposed notes, not fully rebuilt sources, class completeness, engine behavior or runtime equivalence. Helpers/engine callbacks are explicit mocks except nested decoded Precache. Nonvolatile preservation, stack cleanup, ST0 balance and volatile clobbering are checked within the interpreter; arbitrary callback lifetime/reentrancy and floating exception modes are not modeled. No claim that every syntactic branch or indirect runtime target was executed. Current catalog stillOPEN is a pre-import condition, not a future portable verifier dependency; portable fixture must use frozen prior-review text.

## Frozen files read

- `p288_b.md` SHA256 `6fb90fabb9ec298b9f65858e38b87bdb6119e21c869d7a17039830f3e8571704`
- `p288_b.json` SHA256 `4665fc0bfb82adf3b883f63ef11c2a7034dcbfa7a0e9ce835b0d06537f0197e5`
- `p288_b_capture.py` SHA256 `74d36594ad6b5c04fa1555aef3b7b099cb16b549a082bd7beaefe1a2dcfe6d77`
- `p288_b_fixtures.py` SHA256 `5832b0086b95608fad72996e96888afdad59e744627a5702948118f780cadda8`
- `p288_b_fixtures.md` SHA256 `1a7fb0a0ee9c6d4a51fdd65e66d1989ab40823d91ad6c5ee1a0946c8d84d5a9a`
- `p288_notes_b.json` SHA256 `7eb1fece7201248aee184dcab5bc6d6450bd2b45cd9b9311aace9e7b4955545a`
- `p288_identity.json` SHA256 `2ff0497973987179e65680b45f5cad17fe1b8f1080b5560a09f0781e4be09eec`
