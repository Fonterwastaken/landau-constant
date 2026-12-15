import Mathlib

namespace Landau

/-- After a Cauchy-Schwarz estimate, subtract already spent energy.
The analytic Parseval/Cauchy-Schwarz application is a separate obligation. -/
theorem residual_tail_sq (spent energy total factor tail : ℝ)
    (hfactor : 0 ≤ factor) (hbudget : spent + energy ≤ total)
    (hcs : tail ^ 2 ≤ factor * energy) :
    tail ^ 2 ≤ factor * (total - spent) := by
  apply le_trans hcs
  apply mul_le_mul_of_nonneg_left _ hfactor
  linarith

/-- Scalar AM-GM step in the rank-one block-PSD certificate.
The Hilbert-space operator-norm bound is a separate analytic obligation. -/
theorem rankone_budget (C a b z : ℝ) (hC : 0 ≤ C)
    (hz : z ≤ C * (a * b)) :
    z ≤ C * (a ^ 2 + b ^ 2) / 2 := by
  have h : a * b ≤ (a ^ 2 + b ^ 2) / 2 := by
    nlinarith [sq_nonneg (a - b)]
  calc
    z ≤ C * (a * b) := hz
    _ ≤ C * ((a ^ 2 + b ^ 2) / 2) := mul_le_mul_of_nonneg_left h hC
    _ = C * (a ^ 2 + b ^ 2) / 2 := by ring

end Landau
