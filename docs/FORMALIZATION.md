# Formalization roadmap

The initial nine Lean theorem declarations address elementary inequalities, interval coverage, and Schur algebra. Until CI succeeds, they are uncompiled candidate proofs. No proof of Target is supplied.

Remaining obligations:
1. Bloch normalization and restriction to locally univalent maps.
2. Cauchy and Parseval tail estimates.
3. Schur analytic parameterization and multi-radius moment conditions.
4. Directional positivity implies winding number and disk containment.
5. Exact rounding and soundness of interval arithmetic.
6. Replayable full partition tree and proof that every terminal cell is impossible or certified.
7. Universal LowerBound (13 / 25), then investigation of the exact value.

A green Lean build verifies only its actual declarations. A numerical replay is not a kernel proof. A frontier with unresolved boxes cannot establish global coverage.
