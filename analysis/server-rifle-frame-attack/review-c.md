# PASS286 C — independent peer review of CRifle Frame

Reviewer `/root/rifle_c_peer285`; 2026-12-13.

**PASS for the complete local Frame behavior and bounded fixture results, with one required provenance correction before central integration.** The inherited descriptor address for `m_bJustJumped` is wrong. The getter and Frame instructions are correct; the correction below must be preserved in the integrated evidence. No author file was edited by this review.

## Frozen five-file identity

| File in `analysis/local` | SHA256 |
|---|---|
| p286_c.md | a5c3a6627df622173e29e945afb2a56694e905cde0a62d76cd3e5330f76d737e |
| p286_c.json | 7123175e2ab98a29701eaa3a62f4d695b133456789b3f28685161a8ad093bea9 |
| p286_c_capture.py | 948950742d45e6e13165c4a4bc784b14631cdb48835b62d43d84a623ba346db9 |
| p286_c_fixtures.py | 3b7caa626cf5cc212690be663098162f1e55573abe8b1c58d7d831d0d05dcee2 |
| p286_c_fixtures.md | 177f732f018cbfd564f89844985c36ce578df0a99da615277e73e0bd9e841147 |

Original DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

## Independent verification

Read the complete canonical C for10066540, all569 native instructions, the author audit, full capture script, full fixture/mocks/oracles and limitations report. The immutable shared VM had already been read during this peer session and is pinned by the fixture.

An independent inline PE reader decoded headers and section ranges directly, mapped the entire `[10066540,10066f51)` body and checked all2,577 bytes and hashes. Fresh objdump output was verified byte-row by byte-row, including continuation rows, and its569 instruction records match the saved records. All569 semantic pins, all31 raw pins, all21 dependency file hashes and all10 captured dependency REVIEW texts were checked against current disk/catalog evidence. This includes actual CRifle vtable slot158, script/animation/reload slots, literals, double constants and message-registration slices.

Reran `python -X utf8 analysis/local/p286_c_fixtures.py`: exit0, **813 cases /68,383 steps /567 of569 instructions**; only10066b4f and10066e0f uncovered, exactly as declared. One case is an expected modeled NULL-owner dereference fault, not a successfully completed frame or native crash. The original DLL was never loaded/executed.

## Required correction: inherited JustJumped descriptor provenance

The captured existing REVIEW100f5da0 says native PLAYER table10217fe8 establishes `m_bJustJumped` at3aa. Direct PE bytes contradict that address:

- **10217fe8** = `0f000000fc961d10a422000001000000`: type15, name pointer101d96fc (`m_flFlashLightTime`), offset22a4, count1. The author's raw pin accurately labels this as FlashLightTime, but it does not support JustJumped.
- Independent NUL-string search plus pointer-reference scan found **101da58c** = `m_bJustJumped\0`.
- The corresponding native descriptor is **10218c98** = `0c0000008ca51d10aa03000001000000`: type12, name pointer101da58c, offset3aa, count1, flags0.
- Getter100f5da0 bytes `33c03881aa0300000f95c0c3` directly establish XOR EAX,EAX / CMP BYTE[P+3aa],AL / SETNE AL / RET. Thus its normalized BYTE predicate is independently correct; it is not a sprint predicate.

Before integrating the refined central claims, root should add the correct descriptor/name pin and explicitly correct the old descriptor-address attribution in current navigation or an addendum, retaining historical evidence unchanged. No need to alter or rerun frozen Frame logic to make that correction. This is a provenance defect, not evidence that the Frame behavior or JustJumped field identity is different.

Additional independent proof for that limited correction: freshly disassembled the complete12-byte getter range `[100f5da0,100f5dac)`:100f5da0 XOR EAX,EAX;100f5da2 CMP BYTE[ECX+3aa],AL;100f5da8 SETNE AL;100f5dab RET. There are no stores, callbacks, stack arguments or NULL guard; EAX is exactly0/1 from the low-byte comparison. Raw SHA256 values verified directly from PE sections:

| Address / size | SHA256 |
|---|---|
| 100f5da0 /12 | 513a6ae705673726cafe3b81dcb398fb2e74b2e83f25b0f74a9e490e23bdb647 |
| 10218c98 /16 | 6a76a16de74d39f9d72b218f5ca9865bfcf35617464b778d075ada05bdb88628 |
| 101da58c /14, including NUL | 3de4d11b4f5b9501d426dfa1d835dd87e94a1aed14e77f617ed73230b643cb98 |

Root's planned addendum and exact correction of the existing getter REVIEW descriptor address is a further refinement with zero credit. Preserve the frozen author pin and old REVIEW as historical evidence rather than silently replacing them.

## Native behavior findings

1. **Entry and ABI:** EDI retains W through aligned ESP frame; EBP/EBX/ESI/EDI are restored. Final base CALL1011d560 receives ECX=W and its full EAX propagates. The initial NULL-owner guard protects only hold/cock; later velocity access10066b24 is unguarded.
2. **Hold/cock:** stamina COMISS/JB rejects NaN; strict cooldown JBE rejects equality/unordered. Held flag is a BYTE store after MessageEnd; owner/time rereads can change recipients. Cock uses signed positive phase clearing when unraised; phase1→2 and phase2→0 use strict deadlines, exact ±15 view-impulse packets, and sound-slot reuse followed by RET0c. Fresh phase/time after callback permit two cock phases in one frame.
3. **Ejection:** only mode2 decrements clip with wrap32, before clearing mode and calling the shell helper. Other nonzero modes still invoke the helper. A suppressed shell effect cannot undo preceding ammo decrement; callback can rearm mode after the local clear.
4. **Script phases:** state2 Fade precedes the DWORD input mask801, wrapped count increment and signed threshold. First RNG supplies frequency, second amplitude; staged .15/2 arguments belong to ScreenShake, not RNG. Saved P survives RNG callbacks for origin; optional sound rereads owner. Stop can change state to1 and allow preparation in the same frame. Settle state1 animation11 does not fall directly into Start; Start observes state140=2 written before virtual178.
5. **Forced unzoom:** BYTE106 clear precedes animation8, then a real direct PostZoom call that rereads its own raised state. Release and CameraZoom argument packets and stack cleanup match the audit. The final90 goes to vuser2.x274, not fov. No local Think cancellation or repeated raised clear occurs after callbacks.
6. **Reload boundary:** BYTE208 dispatches virtual1c0 before Frame snapshots BYTE104 into BL. Cancellation tests the low BYTE of P22b0 bit1, writes BYTE105 only when previously zero, and resets state2 only when cached BL==0. This agrees with independently audited Reload publishing104/208 and shell200/204 state.
7. **Jump and movement:** full native reads establish JustJumped100f5da0, not sprint. Outer eligibility uses cached BL/state and strict primary deadline; jump-entry sets state5 before animation20. Jump-exit uses fresh BYTE104, animation21 and clears state afterwards. Motion flag is exactly40000. Cached initial planar speed survives callbacks; loop recomputes speed and permits masked unordered NaN through LAHF/TEST44/JNP nonzero classification. Exit tests differ and do not treat cached NaN as ordinary <=0. Same-frame sequential animation transitions are possible.
8. **Duration ABI:** all five sites stage fresh owner weaponanim21c before GetModelPtr(WV.edict), then call duration(model,staged sequence). Ghidra's extra GetModelPtr argument is misleading. ST0 is stored to float32 before SSE ADDSS with fresh time; this differs from the x87 sum in Reload's scoped branch. Requested sequence numbers are not substituted for actual staged sequence.

## Coverage and limitations

The two unexecuted CALL instructions target sqrt_precise1016be90. Their guard compares zero against a sum of float32 squares; with ordinary masked IEEE arithmetic the finite sum is nonnegative, overflow produces positive infinity and NaN makes JA false. They are preserved and statically read, not erased from the denominator or synthetically declared covered. No behavior of the library fallback is proved by these cases.

The fixture's full instruction-address reachability does not imply exhaustive state, path, memory-alias or callback coverage. Mocks expose packet arguments and selected mutations but do not execute Reload/PostZoom/Eject/Start/Stop/base/helper internals. Return checks validate the modeled register/stack contract, not an actual CPU ABI run. The duration mock is consumed by FSTP; full x87 environment/depth, trap modes, MXCSR DAZ/FTZ and NaN payload behavior are not proved. Client wire/rendering, audio, scheduler timing, model files and end-to-end ammo remain outside scope.

This is refinement of one already counted REVIEW, with **zero new coverage credit**. It supports replacing the prior partial Frame summary with a complete local-body contract after the provenance correction; it does not establish a percentage of compiling or equivalent recovered source. Historical packets, original DLL, central catalog and game files were not edited by this peer; only this report was written.
