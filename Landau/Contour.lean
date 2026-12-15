import Mathlib

namespace Landau

/-- Translating the target center cannot improve the smaller of two
opposite scalar projections when their unshifted values agree. -/
theorem antipodal_min (a c : ℝ) : min (a - c) (a + c) ≤ a := by
  by_cases hc : 0 ≤ c
  · exact le_trans (min_le_left _ _) (sub_le_self _ hc)
  · exact le_trans (min_le_right _ _) (by linarith)

/-- A finite real-axis upper bound rules out this particular radial test,
not disk containment or a universal lower bound. -/
theorem antipodal_barrier (a c B R : ℝ) (ha : a ≤ B) (hBR : B < R) :
    ¬ (R < a - c ∧ R < a + c) := by
  intro h
  linarith [h.1, h.2]

/-- Every point of a straight edge stays in a closed projected halfspace
if both endpoints do. The analytic arc-error and winding bridges are open. -/
theorem edge_convex_projection (x y R t : ℝ) (hx : R ≤ x) (hy : R ≤ y)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    R ≤ (1 - t) * x + t * y := by
  have h₁ := mul_nonneg (sub_nonneg.mpr ht') (sub_nonneg.mpr hx)
  have h₂ := mul_nonneg ht (sub_nonneg.mpr hy)
  nlinarith

end Landau
