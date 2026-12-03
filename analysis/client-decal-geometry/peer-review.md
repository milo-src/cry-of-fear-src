# PASS253 independent static peer review — 100579c0 clipper

Original client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360.
No target execution, no resources/common files changed. Full native body [100579c0,10057cb9) and teardown [10069eb0,10069eeb) independently mapped against original PE: 820 bytes / 254 objdump byte rows, all contiguous bytes matched. Read REA analysis/local/client-decal253/001-pseudocode.c after it appeared. Native governs discrepancies.

## ABI and distance pass

100579c0 is cdecl, nine DWORD arguments: input vec3 pointer, signed vertex count, normal XYZ BY VALUE, plane-point XYZ BY VALUE, output vec3 pointer. Return is EAX count, despite REA void. Plain RET, caller cleans36 bytes. Count<=0 returns0 without input/output dereferences. For positive count, output pointer is loaded but only dereferenced after a positive pivot exists.

Distances are scalar SSE float operations: dx=x-px; dy=y-py; dz=z-pz; tx=dx*nx; ty=dy*ny; tz=dz*nz; d=(ty+tx)+tz. SUBSS/MULSS/ADDSS stages retain hardware rounding/exception policy; no normalization or epsilon. Distance scratch [ebp-104h .. ebp-8] has64 DWORDs. No explicit count<=64 check: index64 writes security cookie at [ebp-4]. This is not a safe arbitrary-length clipper.

COMISS d,0 / CMOVA selects the LAST strictly positive distance in input-index order. Zero (both signs), negatives and unordered do not become pivot. COMISS NaN behavior described here assumes masked invalid; signaling/unmasked behavior can trap. If no pivot, return0: in particular an all-on-plane polygon is rejected, not retained.

## Exact normal-flow algorithm

Let next(i) be i+1, replaced by0 only if equal to n; prev(i)=i-1 except i==0 -> n-1. Let append copy all three original coordinate DWORDs, preserving raw bits.

1. Append input[pivot]; countOut=1; i=next(pivot).
2. If i==pivot, return countOut (one-vertex positive input).
3. While i!=pivot AND d[i] is strictly ordered-positive, append input[i], increment countOut, advance i.
4. If i==pivot, return countOut. All-positive polygons are cyclically rotated, starting at their last input vertex.
5. At first nonpositive/unordered vertex:
   - If d[i] is strictly ordered-negative, call10058d20(input[prev(i)],input[i],&normal,&planePoint,&stackTemp), then append stackTemp.
   - Otherwise (zero or NaN), append input[i] unchanged.
   Increment countOut, then i=next(i).
6. Skip consecutive strictly ordered-negative vertices, advancing i. There is no explicit pivot/end guard in this loop, but a positive pivot guarantees termination for normal nonaliasing valid scratch inputs. Zero and NaN stop this skip.
7. If current d[i] is strictly ordered-positive AND previous d[prev(i)] is strictly ordered-negative, call helper(prev,current,normal,point,temp), append temp and increment countOut.
8. Copy EVERY remaining input vertex from current i until pivot, incrementing countOut after each. No distance classification occurs in this tail.
9. Return EAX=countOut after security-cookie check. Both helper call return values are ignored; temp3 is unconditionally copied. Whether helper always writes all3 components is its separate contract.

This is a single-outside-run algorithm, not a general Sutherland-Hodgman implementation. A zero/NaN may terminate the negative-run skip while later vertices remain negative; tail copies them anyway. Multiple disconnected negative runs are not independently clipped.

Tail copy arithmetic is odd but correct append arithmetic: initial EDX=out+12*countOut+8; each iteration adds12 before stores at EDX-20/-16/-12. Thus first stores land at out[countOut]. Native INC EDI at10057c68 counts tail copies even though decompiled void-return C discards this useful count.

## Concrete static path examples (signs only, no claim of executing native DLL)

- [+,+,+]: pivot2, output vertices2,0,1; return3.
- [0,0,0], [-,0,-], [NaN,0,-]: no positive pivot -> return0, no output writes.
- [+]: return1 with original vertex.
- [+,0]: return2, copies positive then zero; no intersections.
- [+,-]: return3: positive, helper(positive,negative), helper(negative,positive). The two finite geometric intersections can coincide; no duplicate suppression in this function.
- [+,-,0,-,+]: pivot4; copies4,0; intersects0->1; skip immediately stops at2(0); tail copies2 and3 including negative vertex3. This distinguishes the native algorithm from generic half-space clipping.
- [+,NaN,-]: pivot0; copy0 andNaN1, skipnegative2, helper(2,0), return3. NaN vertex itself is retained as boundary, not interpolated.

For valid bounded nonaliasing inputs, output can grow to n+1 due to two intersections replacing one negative vertex. No output-capacity argument/check exists. n64 can therefore require output65 independently of the64-distance scratch.

Input/output aliasing is not established safe: distances are computed before output writes, but later coordinate reads and helper inputs still address the input array. Pivot rotation can overwrite unread input coordinates. Do not promise in-place equivalence.

## Dependency inventory

10058d20: searched existing FUNCTION_CATALOG and analysis contract/notes; no FUNCTION/REVIEW/previous contract found. New dependency, not a reviewed helper to silently substitute. It receives five pointers; normal/point refer to this function stack arguments, output temporary is [ebp-11c].

10069eb0: reads head104e1148 first; if nonnull calls10069290(this), then release100b42a4(head,28h). Next reads head104e114c; if nonnull calls100692b0(this), then release(head,2Ch). Own body does not null either global head, delete GL textures, or reset ID counters. Do not infer indirect callees have no writes until their bodies are reviewed. Search analysis existing notes/contracts for head addresses and destructor names produced no prior role evidence. Adjacent10069ef0 visibly uses104e114c linked entries with name+0 and next+28, but that is support only, not a newly reviewed whole function or semantic owner name.


## Executable static verifier completed

`analysis/local/p253_clip_verify.py` is standalone; no original target loading/execution. It derives instruction maps from contiguous ASM rows, verifies all bytes against original PE SHA, independently decodes direct branches/calls, then interprets actual clipper, intersection10058d20, and known10094770(VectorMA) scalar instructions. Only cookie checker is an explicit mock that asserts ECX and preserves EAX. Functions can be imported without running fixtures; exported run_clip_tests() returns a report. Module initialization does read/verify source evidence. Interface also exports VM, ins, nextpc, e, value, bits, signed, f32, MASK. Native instruction support evolved from252VM as copied source, without importing/executing the prior verifier.

Tested both local-cache mode and `--asm-dir analysis/client-decal-geometry` with the portable packet's primaryASM and known-vector-ma.asm. Both PASS:1046 bytes,312 byte rows,17 branches,20 manually specified clip cases,120 independent conventional convex-edge oracle cases,1364 exhaustive short sign topologies,8 direct intersection cases;359265 interpreted native-subset steps. Sign-only sweep checks bounds/pivot/invariants, not full-output equivalence by itself; explicit/manual and convex-oracle cases establish stronger output checks.

Intersection10058d20 full native [10058d20,10058df4): cdecl5pointers(start,end,normal,point,out). It stores delta=end-start, denominator=(dx*nx+dy*ny)+dz*nz with scalarfloat rounding. Ordered denominator==0 writes exactly three positive-zero DWORDs and returns withoutVectorMA. Else numerator=((pointY-startY)*ny+(pointX-startX)*nx)+(pointZ-startZ)*nz, t=numerator/denominator, calls actual10094770(start,t,&delta,out). No clamp to[0,1], no finite/epsilon check. Unordered denominator enters division path under maskedFP and propagatesNaN. Separate direct-helper cases cover parallel/zero normal, unclampedt, bothnormal signs andNaN. This closes earlier uncertainty about temp writes on normal return: both native helper branches write all3output floats. The underlying valid-pointer/masked-FP conditions still matter.

Known VectorMA fixture/native execution is support only, not a new REVIEW count. No unsafe count65 input test was executed; its unchecked scratch overwrite follows the verifiedstore address expression. Output65 case with valid64 input was tested. Defaultrounding/maskedFP model does not claim NaN payload preservation, unmasked exceptions, arbitrary corrupted memory, runtime pixels, or in-place aliasing safety.
