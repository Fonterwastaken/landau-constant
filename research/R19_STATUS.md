# R19 — global batch refinement
R18 baseline 0.515400044368913, conditional on the upstream analytic proof.
R19 evaluates all 307 roots below .516 using the previously verified R18
method, with target .516, budget two direct evaluations, no new splits.
8 disjoint shards by root ID modulo 8, each exact scalar replay; final
aggregation checks every ID exactly once and preserves every inherited
bound. No assumption of reaching the target. Archived R18 input and
replay hashes pinned; R14 and upstream inputs pinned by R18.
Aggregate trusts the successful shard replay reports from the same
workflow, not a second independent implementation of analytic helpers.

## Optimized common prefixes
For each bin and corner e, let A_s(e) denote the exact radial bound at stage s, before the next turning budget. A valid finite-prefix envelope at stage s is H_s(e)=min(DEN,A_s(e), min_{i<s}(A_i(e)+budget_{i+1})). This is the same scalar envelope already replayed by R14, with a freely selected common stopping prefix per bin. Given a common forward normal, the clearance for each s is the minimum over the eight corners. We may choose s maximizing this minimum independently for each bin. Do not select different s per corner: the trilinear interpolation argument would not justify that. The pilot evaluates all prefixes and alternates stage, normal, center choices; final witness is replayed with R14 scalar radial(stops=...). Fixed-stop comparator uses same root, seed, profiles and target .518, with normal/center optimization. This is a local pilot on the 16 worst R18 roots, not a global result until composed and replayed over a complete cover.
