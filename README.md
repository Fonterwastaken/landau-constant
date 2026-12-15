# C57b — Landau constant research

Computational and formal research on the Landau constant (C57b) using Lean 4.

**Open research. No new universal lower bound, exact solution or peer-reviewed novelty is claimed.** The target is LowerBound (13 / 25), not a theorem.

## Research checkpoint R5

The historical computational run reports 166,426 unresolved coefficient boxes and 7,490 directional certificates for individual subboxes. The remaining ambient coordinate-box volume is 31.6942%. These figures are not proof completion or the measure of admissible functions. The saved frontier is not a complete replayable proof tree.

## Formal verification

Lean 4 and Mathlib are pinned. Run lake update, lake exe cache get, lake build Landau, and lake env lean scripts/Audit.lean. The initial nine declarations cover elementary interval, perturbation and algebraic facts, not the analytic reductions or global Landau bound. The first CI build has not yet been verified.

Historical scripts and checkpoint data are separate from the formal proof. See docs/FORMALIZATION.md for proof obligations. No license for third-party materials is asserted.
