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
