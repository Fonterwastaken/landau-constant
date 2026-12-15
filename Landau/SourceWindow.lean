import Landau.Turning

namespace Landau

/-- Exact angular bin arithmetic for half-open bins, with closed interval
bounds on the displacement. In particular a boundary tie is not lost. -/
theorem half_open_bin_shift {x y : ℝ} {i j l h : ℤ}
    (hx0 : (i : ℝ) ≤ x) (hx1 : x < (i : ℝ) + 1)
    (hy0 : (l : ℝ) ≤ y) (hy1 : y ≤ (h : ℝ))
    (hz0 : (j : ℝ) ≤ x + y) (hz1 : x + y < (j : ℝ) + 1) :
    l ≤ j - i ∧ j - i ≤ h := by
  constructor
  · by_contra! hbad
    have hh : j + 1 ≤ i + l := by omega
    have hh' : (j : ℝ) + 1 ≤ (i : ℝ) + (l : ℝ) := by exact_mod_cast hh
    linarith
  · by_contra! hbad
    have hh : i + h + 1 ≤ j := by omega
    have hh' : (i : ℝ) + (h : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast hh
    linarith

/-- Algebraic part of the Liouville residual correction. Differential
and boundary obligations must still be supplied for an actual function. -/
theorem liouville_residual_correct {A eps w v lapw lapv : ℝ}
    (hA : 0 ≤ A) (hv : v ≤ w)
    (hres : A * Real.exp (2*w) - eps ≤ lapw)
    (hlap : lapv = lapw + eps) :
    A * Real.exp (2*v) ≤ lapv := by
  have he : Real.exp (2*v) ≤ Real.exp (2*w) :=
    Real.exp_le_exp.mpr (by linarith)
  have hm := mul_le_mul_of_nonneg_left he hA
  linarith

end Landau
