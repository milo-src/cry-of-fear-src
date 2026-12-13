# PASS289 C independent peer review

Result: **PASS**

Reviewer: `/root/rifle_b_peer285`. Scope: the two CSewerboss persistence wrappers and the explicitly bounded supporting timer/serializer claims. No author file was edited. This report grants no central REVIEW credit and does not claim restored game source or runtime equivalence.

## Frozen artifacts

| Artifact | SHA256 |
|---|---|
| c_capture.py | `59ce91cda5a079bd343376e37669941ff1a91d406510cc741f7b95b81a5bdc24` |
| c_support.json | `06c860d410226d86d5f79c12672da4ce939faab359964647308941acd19e61f4` |
| c_contract.md | `9db1996aca674e5477b0445a50cccee0aad79967654c67a1ad9bf262d7d794f1` |
| c_notes.json | `36601440400decd44cc65643fe6516e65deb9a97982fd2b5aa79f7c0b44b10d7` |
| c_fixtures.py | `655eb870d1b11fa8212903b4025830d9570b6a9c8e93172499e1543fa9e22fba` |
| c_fixtures.json | `a7c6ceaa9d1098a1e5cd625bb5bd1202ae4d14e2678cd5e582b88ced013a42b6` |

Original read-only DLL SHA256: `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`.

## Independent evidence and read coverage

Read both complete canonical C bodies and every native instruction: Restore `1006c710` (49 bytes, 20 instructions), Save `1006c750` (95 bytes, 40 instructions), totaling 144 bytes and 60 instructions. Read the capture implementation, complete fixture implementation/oracle, result JSON, contract and both notes. The prior decompiler's void signatures were not used as evidence for EAX behavior.

Inspected full native support bodies `100c19a0`, `100c1ec0`, `10117010`, `1011adc0`, `1011b3c0`, `10116c50`, `1006c560`, `1006c940`, with their canonical C cross-checks. Timer producer/consumer were also independently audited in group B. Serializer inspection included initialization, control-flow and exits, not just the type15 arithmetic instructions. Historical serializer contract is a bounded dependency rather than a new complete serializer audit.

A separate verifier parsed DOS/PE32 headers and raw section mappings directly, without importing the author capture. It compared all ten ranges (2,604 bytes; 849 decoded instructions) to original mapped bytes and SHA256, checked canonical source hashes and declared end boundaries, and independently ran objdump to compare every instruction/address and contiguous byte coverage. All seven raw pins and five dependency hashes matched. Descriptor stride, signed WORD count, flags, name/block strings, double2.5, type15 dispatch pointers and generic size4 were verified against mapped PE bytes.

Additionally read complete `10116420` canonical C and 42-byte native body directly from the DLL: the all-zero predicate examines raw bytes and returns1 only when no nonzero byte is encountered (also for nonpositive signed length). This corroborates positive-zero omission and negative-zero inclusion before time conversion.

## Semantic checks

- Both wrappers use ECX=this, one context DWORD and RET4. Exact zero base return skips the derived call; any other DWORD proceeds. Full derived EAX passes through. No rollback or local pointer validation is present.
- Restore reloads caller context after the parent callback, then calls ReadFields with the fixed CSewerboss block, descriptor10212c28 and count1. Save instead retains its pre-parent EDI context while freshly reading pev, globals and owner-name inputs. Owner-label arithmetic wraps at32 bits; it is distinct from the fixed block name.
- Parent Restore can alter inherited state even when its own final reader result is zero. The documentation correctly avoids treating a derived early return as transaction rollback.
- Descriptor10212c28 binds type15 to `m_flElectrocuteTime` at M36c, count1, flags0. Writer uses a scratch float and SUBSS against save-data time550; it does not change object storage. The decoder snapshots restore base time and uses ADDSS. Both roundings matter.
- Matching ReadFields clears this flags0 field before reading entries, including overlay mode. A missing timer remains zero. Token mismatch reaches rewind4 and returns0 before the clear. Generic all-zero omission occurs before type15 dispatch. Generic writer ordinary EAX1 and reader ordinary EAX1 are not integrity guarantees.
- Producer1006c940 stores `f32(f64(now)+2.5)` following optional pain work, rather than integer conversion. Consumer1006c560 expires on ordered strict greater-than; equality/unordered do not expire. Wrapper restoration itself does not invent skin/yaw synchronization.

No substantive contradiction or unsupported completion claim was found. All two notes agree with these scoped contracts.

## Replay and preservation

Ran `c_capture.py` and `c_fixtures.py` as separate Python subprocesses with `-B -X utf8`, collecting stdout in memory. Fresh capture JSON exactly matched frozen c_support.json; fixture JSON exactly matched frozen c_fixtures.json.

Wrapper replay: **256 cases, 5,120 decoded steps, all60 instructions**, no missing instructions. Independent fixture assertions cover exact/full DWORD return gates, name-selection branches and ADD32 wrapping, context/pev/global callback mutation, volatile clobbers, stack cleanup, preserved registers and adjacent-field sentinels. Synthetic callback mutation is correctly labeled an ABI probe, not actual parent behavior.

Prior time-writer replay: **144 cases, 4,032 decoded steps, all34 instructions**. Signed counts−1/0/1/2, absent/present data, positive/negative zero, finite/nonfinite inputs and multiple base times are checked using a separately calculated float32 subtraction oracle. Header and payload callbacks are explicit mocks. The source values remain unchanged.

Before/after outer snapshots of SHA256, size and nanosecond mtime were identical for22 distinct paths: six frozen author artifacts, original DLL, ten canonical sources and five dependencies. Replay wrote no author reports or source files.

## Limits

Only decoded-instruction models ran. The DLL/game were never loaded or executed. Base/read/write wrappers and buffer operations are explicit mocks; no actual file IO, token/framing round trip, engine state, save-container compatibility or full inheritance simulation was tested. Decoder addition and field omission/clear are statically checked, not counted as fixture execution. Python float32 modeling does not establish arbitrary MXCSR/x87, signaling-NaN or exceptional-mode equivalence. Prior support bodies earn no additional recovery credit. This peer review is finite and limited to C's frozen package.
