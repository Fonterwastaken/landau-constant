import Mathlib

namespace Landau

/-- Metric margin used by the contour perturbation certificate.
This does not establish a winding number or invoke Rouché's theorem. -/
theorem perturbation_margin {α : Type*} [MetricSpace α]
    (p f c w : α) (R E : ℝ)
    (hclear : R + E < dist p c) (herr : dist p f ≤ E)
    (htarget : dist w c < R) : 0 < dist f w := by
  have h₁ := dist_triangle p f c
  have h₂ := dist_triangle f w c
  linarith

/-- Error budget for the R1-to-R2 local argument. Inputs are conditional:
this lemma does not certify the contour clearance itself. -/
theorem r2_margin (d e : ℝ) (hd : (544093 / 1000000 : ℝ) ≤ d)
    (he : e < (24093 / 1000000 : ℝ)) : (13 / 25 : ℝ) + e < d := by
  linarith

/-- Finite-sum majorant for the linear part of an interval certificate. -/
theorem sum_majorant {ι : Type*} (s : Finset ι) (x b : ι → ℝ)
    (h : ∀ i ∈ s, x i ≤ b i) : ∑ i ∈ s, x i ≤ ∑ i ∈ s, b i := by
  exact Finset.sum_le_sum h

end Landau
