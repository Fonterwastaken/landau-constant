import Landau.SpectralMoment

namespace Landau
namespace SpectralEnergy

noncomputable section

/-- The exact scalar energy used in PROOF_0526, section 2. -/
def energy (K x : ℝ) : ℝ := Real.log x - K * (x^2 - 1)

/-- Two rational tangent bounds for the log difference. No derivative,
interval approximation, or numerical assumption is used. -/
theorem log_square_bounds (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    (y^2 - x^2) / y^2 ≤ 2 * (Real.log y - Real.log x) ∧
    2 * (Real.log y - Real.log x) ≤ (y^2 - x^2) / x^2 := by
  have hx2 : 0 < x^2 := by positivity
  have hy2 : 0 < y^2 := by positivity
  have hxl : Real.log (x^2) = 2 * Real.log x := by
    rw [pow_two, Real.log_mul (ne_of_gt hx) (ne_of_gt hx)]
    ring
  have hyl : Real.log (y^2) = 2 * Real.log y := by
    rw [pow_two, Real.log_mul (ne_of_gt hy) (ne_of_gt hy)]
    ring
  have h1 := Real.log_le_sub_one_of_pos (div_pos hx2 hy2)
  have h2 := Real.log_le_sub_one_of_pos (div_pos hy2 hx2)
  rw [Real.log_div (ne_of_gt hx2) (ne_of_gt hy2), hxl, hyl] at h1
  rw [Real.log_div (ne_of_gt hy2) (ne_of_gt hx2), hyl, hxl] at h2
  rw [sub_div, div_self (ne_of_gt hy2), sub_div, div_self (ne_of_gt hx2)]
  constructor <;> linarith

/-- Below the maximum, the energy increases. The threshold is expressed
without square roots: 2 K y² ≤ 1. -/
theorem energy_increasing (K x y : ℝ) (hx : 0 < x) (hxy : x ≤ y)
    (ht : 2*K*y^2 ≤ 1) : energy K x ≤ energy K y := by
  have hy : 0 < y := lt_of_lt_of_le hx hxy
  have hy2 : 0 < y^2 := by positivity
  have hd : 0 ≤ y^2 - x^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hxy) (show 0 ≤ y+x by linarith)]
  have hm : 2*K*(y^2-x^2) ≤ (y^2-x^2)/y^2 := by
    apply (le_div_iff₀ hy2).2
    nlinarith [mul_nonneg (sub_nonneg.mpr ht) hd]
  have hl := (log_square_bounds x y hx hy).1
  unfold energy
  linarith

/-- Above the maximum, the energy decreases. -/
theorem energy_decreasing (K x y : ℝ) (hx : 0 < x) (hxy : x ≤ y)
    (ht : 1 ≤ 2*K*x^2) : energy K y ≤ energy K x := by
  have hy : 0 < y := lt_of_lt_of_le hx hxy
  have hx2 : 0 < x^2 := by positivity
  have hd : 0 ≤ y^2 - x^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hxy) (show 0 ≤ y+x by linarith)]
  have hm : (y^2-x^2)/x^2 ≤ 2*K*(y^2-x^2) := by
    apply (div_le_iff₀ hx2).2
    nlinarith [mul_nonneg (sub_nonneg.mpr ht) hd]
  have hl := (log_square_bounds x y hx hy).2
  unfold energy
  linarith

/-- On any positive closed interval the minimum energy is at an endpoint.
This is the analytic reason the clipped cusp profile is safe. -/
theorem energy_endpoint_min (K a b x : ℝ) (ha : 0 < a)
    (hax : a ≤ x) (hxb : x ≤ b) :
    min (energy K a) (energy K b) ≤ energy K x := by
  by_cases ht : 2*K*x^2 ≤ 1
  · exact le_trans (min_le_left _ _) (energy_increasing K a x ha hax ht)
  · exact le_trans (min_le_right _ _)
      (energy_decreasing K x b (lt_of_lt_of_le ha hax) hxb (le_of_lt (lt_of_not_ge ht)))

/-- Given the certified range of the density and the two scalar cap
conditions, the actual clipped lower profile is nonnegative and lies
below the density energy. The density range itself is a separate
analytic obligation, as are the outward rational cap checks. -/
theorem clipped_cusp_sound (K a b rho : ℝ) (ha : 1 ≤ a)
    (har : a ≤ rho) (hrb : rho ≤ b) (ht : 2*K*a^2 ≤ 1)
    (hb : 0 ≤ energy K b) :
    0 ≤ min (energy K a) (energy K b) ∧
      min (energy K a) (energy K b) ≤ energy K rho := by
  have h1 : energy K 1 = 0 := by simp [energy]
  have h2 := energy_increasing K 1 a (by norm_num) ha ht
  rw [h1] at h2
  exact ⟨le_min h2 hb, energy_endpoint_min K a b rho (by linarith) har hrb⟩

/-- Pointwise monotonicity of the clipped profile as its lower density
endpoint increases in the increasing-energy regime. -/
theorem clipped_cusp_mono (K a a' b : ℝ) (ha : 0 < a)
    (haa : a ≤ a') (ht : 2*K*a'^2 ≤ 1) :
    min (energy K a) (energy K b) ≤ min (energy K a') (energy K b) := by
  exact le_min (le_trans (min_le_left _ _) (energy_increasing K a a' ha haa ht))
    (min_le_right _ _)

end
end SpectralEnergy
end Landau
