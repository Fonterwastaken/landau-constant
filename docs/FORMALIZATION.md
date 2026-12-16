# Formalization ledger — C57b / 263/500

The target is the **supremal** radius statement `Landau.SupLowerBound (263 / 500 : ℝ)`,
not the older attained-radius Target in Statement.lean. See
[PROOF_0526.md](../research/PROOF_0526.md) for the mathematical argument,
[SUBMISSION_0526.md](SUBMISSION_0526.md) for the release dossier.

## Verified receipts

| Component | Evidence | Scope |
| --- | --- | --- |
| Complete numerical archive | [R47](https://github.com/Fonterwastaken/landau-constant/actions/runs/49780405982), [R81](../research/R81_AUDIT.md) | 21 strata; exact numerical replay, not Lean soundness |
| Closed rectangle covers | [R83](https://github.com/Fonterwastaken/landau-constant/actions/runs/49789273991) | Actual archive coordinates, all 21 slabs; no terminal semantics |
| Scalar root reduction and moment duality | [49790734536](https://github.com/Fonterwastaken/landau-constant/actions/runs/49790734536) | Supporting conditional lemmas |
| Uniformization dependency | [R84](https://github.com/Fonterwastaken/landau-constant/actions/runs/49791401074) | External theorem and toolchain compatibility, not integration |
| Clipped cusp energy | [R85](https://github.com/Fonterwastaken/landau-constant/actions/runs/49810048224) | Six theorem dependencies standard; endpoint minimum, positivity and monotonicity |
| Cusp distance and Fourier score | R86, SpectralTerminal.lean | Candidate; initial CI failed on warning-as-error diagnostics; corrected code needs a green build |
| Outward profile composition | R87, SpectralProfile.lean | Candidate; not yet counted as verified |

## Remaining dependencies of the final theorem

- A. Build the covering disk and local inverse for a bounded plane domain using
  the pinned uniformization dependency; transport Schwarz--Pick and curvature
  normalization. Prove density blow-up, minimum and cusp comparison. The
  R84 independent build does not prove these transfers.
- B. Derive the inverse Taylor and Fourier moment bounds and weighted energy
  identity from the actual analytic hypotheses. Integrate exact moment caps,
  tail absorption, and directional Hessian inequalities. The scalar supporting
  lemmas do not yet provide the analytic origin of the bounds.
- C. Certify the rounding operations and trigonometric/log/cusp tables, then
  verify the numerical terminal records and the full conditional witness
  quantifier tree in Lean. R83 proves covers, not exclusions. R86/R87 address
  the shared scalar score and profile rules but not yet all their inputs.
- D. For each of the 21 archived slabs link every actual terminal exclusion to
  the real configuration, compose with geometric coverage, then prove the
  global contradiction and limit transfer.

Release condition: `bash scripts/check_final_0526.sh` must succeed at the
actual final commit. The final theorem must be unconditional and have the
exact type, with only standard permitted axioms. A green ordinary build
does not satisfy this condition. No new external submission until then.
