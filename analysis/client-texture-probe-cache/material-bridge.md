# PASS256 independent material attachment bridge

Static audit of already-reviewed 10069410, not a new function or restored-source count. No original DLL execution. Complete original PE span [10069410,1006962d): 541 bytes / 144 objdump rows including byte-continuations, independently byte-matched. Original client SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360.

Evidence: analysis/client-texture-probe-cache/known-material-attach.asm; decompiled/client/captures/graphics-lighting-core/002-pseudocode.c; PASS255 detail mapping and owner lookup contracts; PASS254 actual owner constructor/destructor contracts. Historical graphics docs read, not edited.

## Entry, eligibility, iteration

Cdecl(void), plain RET; meaningful EAX result not established. Calls 1006a420 detail parser first and ignores its result. Then GetEntityByIndex(0), dereferences entity+B94 WITHOUT entity-null check; NULL model exits without begin/end log or sort. Nonnull model logs beginning and captures model+174 texture-pointer array. Signed model+170 count <=0 skips loop but still emits finished log and calls 1006a6f0 sorting.

Each texture pointer is dereferenced without null check. Eligible iff texture DWORD+20 ==0, name byte0 !=0, and byte0 is neither '+' nor '-'. No other prefix/width/sentinel/owner check. These exclusions do not themselves prove why +20 is nonzero. Skipped textures retain previous fields; no stale-state clearing. The texture-pointer array address is saved once, but each current array slot is reread repeatedly across external callbacks; loop count model+170 is reread each iteration. EDI index increments signed comparison. This is not a transactional snapshot of pointers or count.

## Exact attachment sequence

For each eligible texture, local detailID/meta30/meta34 are individually zeroed, then 1006a030(textureName,&detailID,&meta30,&meta34). Its boolean return is ignored. The lookup is before 10069ef0 material-owner lookup, so even owner hits incur mapping/cache lookup and refresh detail values.

10069ef0 exact-name first match searches global104e114c nodes, next+28. On owner hit, normal/gloss/high-gloss fields are left unchanged and no auxiliary-map loads occur. On owner miss, allocate2Ch, call known10069250(this,name) only if nonnull, then emit 'Loaded texture data for %s\n' BEFORE any bump-map loader. Constructor publishes the owner into global104e114c before loading or initializing its payload. The log therefore does not prove resource success. Allocation NULL sets owner=0 but is not handled safely: logging/formatting/first loader still execute, then the native write [owner+10] faults in an ordinary process. Allocation exceptions/unwinding are external, not proven NULL behavior of the real allocator.

Miss-only resource order:

| Owner offset | Load and dependency |
|---|---|
| +10 | 10069630('gfx/bumpmaps/%s.tga',2,0), store returned DWORD |
| +18 | 10069630('gfx/bumpmaps/%s_gloss.tga',1,0), always attempted even if normal=0 |
| +1c | If current owner+10 nonzero, load 'gfx/bumpmaps/%s_glosshi.tga',1,0; else write0 |

Loader normal+10 is reread AFTER gloss load for high-gloss gate; loader callbacks could affect it. High gloss requires normal, not ordinary gloss. Every format uses unbounded sprintf into stack256. Actual name pointer is reread from saved array slot per call. Handles are stored regardless of zero, with no error recovery or local retry loop.

Final writes for BOTH hit and miss, in this order:

| Source | Destination | Role/evidence |
|---|---|---|
| local detailID (PASS255 loader output2) | owner+14 | Detail texture ID, may be0 |
| local meta30 (output3) | owner+20 | Raw entry+30, originally atoi token3 |
| local meta34 (output4) | owner+24 | Raw entry+34, originally atoi token4 |
| owner pointer | texture+2c | Material record attachment |
| FFFFFD66 | texture+24 | -666 sentinel, written AFTER owner pointer |

The metadata are not dimensions obtained from the TGA loader. The older semantic label 'detail UV scales' is supported by consumers, not by PASS255 copy alone: saved shader-pass-inputs/005-pseudocode.c 100627e0 passes owner+20/+24 to 100630e0(unit1,...); shader-pass-routing/001-pseudocode.c 10061b40 passes the same fields for unit2 and binds owner+14 as detail texture. Keep raw integer storage provenance separate from downstream scale interpretation. No extra conversion/clamping here.

PASS255 failure consequences: no mapping yields all three local zeros; mapped missing TGA yields ID0 while preserving configured integer metadata. Both overwrite existing owner+14/+20/+24. A material cache hit therefore does not preserve previous detail mapping on parser/mapping failure. Failed normal/gloss loads in an existing owner are not retried by this function: reuse bypasses resource loads entirely. Duplicate world names can share one owner and have their detail fields refreshed more than once. Both owner head lifetime and mapping parser lifecycle are external to this body.

After the loop logs completion and calls known1006a6f0 sorter, independent of how many eligible textures or successful images. Existing sorter contract uses detailID from attached material with sentinel-666, otherwise0; this is not sorting by metadata+20/+24.

## Existing documentation precision and remaining gaps

- lighting.md and surface-flag-producers.md correctly state normal/gloss/high-gloss association, normal gate and sentinel writes. No contradictory resource mapping found.
- shader-pass-contracts.md calls 100621d0 the material 'lookup helper'. Distinguish the existing texture-attached getter 100621d0 from THIS builder's name/list lookup10069ef0. Do not silently substitute their ABI or traversal.
- Existing summaries omit hit refresh ordering, allocation-NULL dereference, success-log-before-load, parser-return ignored, loop live-count and early-model exit. This note supplies those boundaries; no historical doc rewrites required.
- Constructor10069250 unbounded name copy is not bounded by material name16; later payload writes may overwrite NUL/trailing bytes for malformed long names. This function validates only first byte and texture+20.
- No local cvar/hardware readiness guard, GL deletion, cache eviction, sentinel clearing, output-pointer validation or entity-null guard. Caller guarantees must be separately established; do not invent them here.
- Parent separately audits already-reviewed parser1006a420 boundaries and new probe/cache. Do not count those existing functions again. This audit adds no native execution fixture; complete native control flow and all resource literals were byte-checked directly.

## Follow-up: 100630e0 closes metadata interpretation

Parent found no earlier REVIEW for100630e0 and captures it as a new primary. Its complete native span [100630e0,10063148) is104bytes/28instructions. Cdecl(unit,signedScaleX,signedScaleY), plain RET. Calls glActiveTextureARB((unit+84C0h) mod2^32), glMatrixMode(TEXTURE1702h), glLoadIdentity(), then, only when BOTH raw integer scales are nonzero, glScalef(float32(signed32 X),float32(signed32 Y),1.0f). Conversion is actual CVTDQ2PS, not reinterpretation of float bits. Calls glMatrixMode(MODELVIEW1700h) at end. No unit/capability/cvar limits, previous matrix preservation, active-unit restoration or error check. If X zero, Y is not even read; if either zero, identity remains. Negative values are allowed. Nonzero signed int cannot round to float0; INT_MAX rounds to2147483648 at default rounding, INT_MIN exactly to-2147483648. Alternate MXCSR rounding not modeled.

This completes the documented integer-metadata -> float texture-matrix scale chain, rather than suggesting TGA dimensions. First parameter is unit index, not already GL_TEXTUREi enum. Unit addition wraps32bits without validation. Scale arguments are loaded after LoadIdentity, so callback mutations to stack inputs are visible. Meaningful return not established; final MatrixMode callback EAX is retained.

Actual instructions tested by analysis/client-texture-probe-cache/scale_verify.py:1159cases/29337steps; OpenGL explicit stdcall mocks, no DLL or driver execution. glActiveTextureARB slot independently checked against analysis/graphics/gl-optional-dispatch-map.json and graphics-gl-capabilities/001-pseudocode.c: manager101be5f8+16c=101be764, literal resolution through wglGetProcAddress101be758, source hash a5ccade827fe2c64395e658d026878f882403cd894312753ac5c34ad6cd9cac2 matches retained map.
