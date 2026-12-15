import Mathlib

namespace Landau

/-- Algebraic identity in the Schur recursion (the analytic hypotheses
and complex modulus estimates still need separate formal proofs). -/
theorem schur_identity (A d β γ U B : ℂ)
    (hB : B = d * β) (hU : U = d * (γ - A * β ^ 2)) :
    d * U + A * B ^ 2 = d ^ 2 * γ := by
  rw [hB, hU]
  ring

/-- Nonnegative scalar budget in the Schur inequality. -/
theorem schur_budget_nonneg (d βsq : ℝ) (hβ : βsq ≤ 1) :
    0 ≤ d ^ 2 * (1 - βsq) := by
  exact mul_nonneg (sq_nonneg d) (sub_nonneg.mpr hβ)

end Landau
