# PASS286 root review

Root read complete canonical C and native Frame10066540 (569 instructions),
Primary10067260 (364), Reload100678b0 (161), and getter100f5da0 (12-byte body).
Root reviewed all three author audits, independently checked Primary PE/dependency
pins and replayed its592 cases; other independent peers are review-b.md/review-c.md.
The latter found a real historical provenance error, corrected in correction.json
and the getter section of contract.md. This is not a silent historical rewrite.

Scope: three full local-method refinements plus one descriptor correction. Four
already-reviewed records; zero new credit. The retained old descriptions are
explicitly historical. Root verified original/portable parsed audit equality
except declared relocated dependency paths and A fixture provenance. Portable
captures use a fixed historical REVIEW snapshot so later catalog changes do not
silently replace the original support claims. SHA originals are in peer reports.

Fixture coverage1092/1094 of the three methods is deliberately not called total:
two CRT sqrt fallback call instructions are static-only. All external helpers
are mocked. No original DLL execution, game modification or compiling-source
equivalence claim. The contract separates actual local transitions from outer
engine/client/model effects and future reconstruction work.
