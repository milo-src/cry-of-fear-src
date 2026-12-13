# PASS288 A — independent peer review of CRCrazy

**PASS within the bounded static/fixture scope; no blocking discrepancies found.** Reviewer `/root/rifle_b_peer285` independently reviewed A after completing separate C authorship. Read all13 complete canonical C bodies and all610 native instructions, the full capture/fixture programs, report, contract and13 notes. Scope is2,262 native bytes. No target execution, game/resource changes, central edits or new REVIEW credit by this reviewer.

## Frozen inputs

| File | SHA256 |
|---|---|
| p288_a.md | `bd49551ce3a320d7297d34ae5c31f8d002eac79080ece16d08439e0eed7c80a2` |
| p288_a.json | `627e1f53f4febf43f8e6416a4ade45321591c9979934f1545008ee1d66896a9c` |
| p288_a_capture.py | `01dc0ded758cc12c2e2f784d4c5ab42f74e3af31fbd4fa2fdcbf8bea36f942aa` |
| p288_a_fixtures.py | `4bc03a376f51d3317a66aea548989c3c7963a0c19565b48279b8d9e895922467` |
| p288_a_fixtures.md | `5498acd2eb753bb4283f4e3307f2b440c9538e7f7d8e2aaa31f65e8f38e505a4` |
| p288_notes_a.json | `074420554aed16042377d079215b687fedf9308eec2a455060db6d3fe110a1b9` |

Identity support JSON SHA256 `2ff0497973987179e65680b45f5cad17fe1b8f1080b5560a09f0781e4be09eec` was independently checked as recorded in p288_peer_identity.md. The final A capture includes actual Spawn slot2c and the note correctly says Vslot2c; the earlier reported typo is absent from these frozen inputs.

## Independent evidence checks

Original server DLL SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641` confirmed before/after. Independently mapped the PE32 file sections; compared all13 canonical source hashes and range headers to exact entry/end boundaries; verified every native byte and per-body SHA. Fresh objdump with wide16-byte lines independently reproduces all610 captured instructions despite original narrow-line continuation formatting. All36 raw pins,19 support source hashes and embedded prerequisite REVIEW blocks match original bytes/current catalog. Every native RET cleanup is independently checked against the entry-specific ABI (8 for two range predicates/Killed,4 event,16 damage,0 other bodies).

Read-only replay of capture and fixtures used the unmodified frozen programs with all `Path.write_text` calls intercepted in memory. Capture JSON and fixture report are exactly byte-identical to frozen text; no author artifact was rewritten. Fixture rerun gives **718 cases,714 normal returns,4 expected native invalid accesses,31,446 decoded steps,604/610 instructions reached**. All13 entries reached. Faulting read20c at1006a2e1 and write4 at1006a316 are symbolic model faults for both factory/export; no low-memory access was performed.

## Body-level findings

Factory92B and export5B preserve existing private data, exact36c allocation, vptr/pev-only writes and both original NULL hazards. The wrapper neither calls Spawn nor initializes all fields. Alert82B uses two separate two-argument RNG calls, exact pointer-array selection and staged sound arguments; Ghidra's expanded RNG prototype is rejected correctly. Two5B false predicates RET8 and17B custom/default7 classifier preserve full DWORD behavior.

Event639B: all three melee branches use five arguments/RET20, damage conversion from the correct skill global and bits4 (different from Sawrunner1004h). Native low-byte flags28 gate only punch/velocity. Event1/2 right-basis minus/plus and event3 forward minus are exact. Actual code reloads target vtable and invokes Classify twice; first0 or second1 suppresses sound, so [1,0] must emit. Slice/slash pointer selection, real singleton RNG calls and fresh own edict are correct. Fallback is CALL base handler/RET4, not a tail dispatch.

IgnoreConditions98B preserves base EAX mask and ordered comparisons; NaN behavior and1a/1b strict-time update match native. Killed354B places latch before common/null.wav, unlike Sawrunner's chainsaw-stop-before-latch sequence. Counter widths, owner fallback, Touch7c clearing, virtual144 refresh, exact false ShouldGib and ordered health<-99 handling agree. Five unreachable gib-action instructions remain static-only.

Precache91B order is model,slice,slash,three alerts with deliberate delayed stack cleanup. Yaw52B preserves ST0→f32→signed truncation→float and fresh pev. Spawn331B uses virtual30 Precache and inherited13c init, not slot0; native EBX stack alignment and spilled128-bit zero scratch preserve state across callbacks. Signed scale/NEG32 wrap, only ordered±0 default-health write, view offsets and capability writes are documented as caller state before inherited init. Own368 is not initialized here.

Damage491B custom branch requires exact bits2, uses inflictor absolute-bounds center with float32 rounding, y²+x² thenz² norm, double sqrt/float narrowing, zero-vector fallback, original-damage force and double.3 scaling. It refreshes own velocity target after force while preserving direction; custom impulse precedes alive gating. Full-EAX alive plus BYTE waiting gate leads to actual inherited238 no-op, not an invented pain effect. Original pointers/bits and full base EAX are preserved. Negative-norm CRT call stays static-only.

## Supplemental peer witnesses

Five extra read-only cases,402 decoded steps, were run through the unchanged A interpreter after its independent prepare checks. They do not alter author718-case totals or claim additional primary coverage.

Three cases set force=-7.25, original damage17.5, initial velocity(1,2,3) and asymmetric inflictor bounds. Inputs `(origin; absmin; absmax)` were `(17,-9,31; -8,6,-2; 10,22,14)`, `(-3.5,9.25,4; -11,-2,7; 5,8,19)` and `(0,0,0; 8,-10,12; -4,18,2)`. Independent scalar float32 center/delta/squares/normalization and impulse oracle matched each output component and forwarded damage. This supplements author's zero-centered bounds cases and distinguishes all coordinate offsets.

Two cases used inflictorNULL with combined bits3/2002, alive EAX100h and waiting DWORD100h/101h. No geometry/force read occurred; BYTE100h-low0 called hook238, BYTE101h-low1 suppressed it. Base args/damage/full result and exactRET16/nonvolatile preservation matched. They verify full-width alive and low-byte waiting independently of author's boolean-only cases.

## Limits

Exactly six author instructions remain uncovered:1006a6cf/d1/d6/d7/d8 excluded by pinned original zero ShouldGib, and1006aacc CRT sqrt call unreachable from ordinary modeled squared norms. Faulting addresses count as reached, not completed. No fabricated dependency return or negative squared norm was used. Helpers/engine/resources/virtual callbacks are explicit mocks; selected returned values and mutation probes are synthetic. Scope-specific low-lane SSE and balanced x87 model is not a complete CPU, does not cover arbitrary MXCSR/x87 modes or signaling-NaN traps, and does not establish live scheduler, audio, physics, save/load, allocation failures or all inherited effects. Proposed names remain reconstructed labels. No required author changes remain.
