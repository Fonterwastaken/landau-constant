import Landau.SpectralEnergy

namespace Landau
namespace EnergySeries

noncomputable section

open SpectralEnergy

/-- Scalar energy series at a point of the inverse lift. x is |g|²
and y is |g'|. The identity follows from convergent series, not a
formal rearrangement of infinitely many terms. -/
theorem density_energy_hasSum (K x y : ℝ)
    (hx : 0 ≤ x) (hx1 : x < 1) (hy : 0 < y) :
    HasSum (fun n : ℕ =>
      x^(n+1)/((n : ℝ)+1) - 4*K*y^2*((n : ℝ)+1)*x^n)
      (energy K (2*y/(1-x)) - Real.log (2*y) - K) := by
  have ha : |x| < 1 := by rwa [abs_of_nonneg hx]
  have hlog := Real.hasSum_pow_div_log_of_abs_lt_one ha
  have hgeo0 := hasSum_choose_mul_geometric_of_norm_lt_one (𝕜 := ℝ) 1
    (show ‖x‖ < 1 by simpa [Real.norm_eq_abs] using ha)
  have hgeo : HasSum (fun n : ℕ => ((n : ℝ)+1)*x^n) (1/(1-x)^2) := by
    simpa [Nat.choose_one_right, Nat.cast_add] using hgeo0
  have hm := hgeo.mul_left (4*K*y^2)
  have h := hlog.sub hm
  have hn : 1-x ≠ 0 := by linarith
  have hny : 2*y ≠ 0 := by positivity
  convert h using 1
  · funext n
    ring
  · unfold energy
    rw [Real.log_div hny hn]
    field_simp [hn]
    ring

/-- The derivative-power identity used in the analytic energy series. -/
theorem deriv_power_norm_sq (g : ℂ → ℂ) (z g' : ℂ)
    (hg : HasDerivAt g g' z) (n : ℕ) :
    ‖deriv (fun w : ℂ => g w ^ (n+1)) z‖^2 =
      ((n : ℝ)+1)^2 * (‖g z‖^2)^n * ‖g'‖^2 := by
  have hp := (hg.pow (n+1)).deriv
  change ‖deriv (g ^ (n+1)) z‖^2 = _
  rw [hp]
  simp only [Nat.succ_sub_one, norm_mul, norm_pow, Nat.cast_add,
    Nat.cast_one]
  rw [← Nat.cast_one (R := ℂ), ← Nat.cast_add, Complex.norm_natCast]
  push_cast
  have hpow : (‖g z‖^2)^n = (‖g z‖^n)^2 := by
    rw [← pow_mul, ← pow_mul, Nat.mul_comm 2 n]
  rw [hpow]
  ring

/-- Pointwise energy expansion in the actual derivative of every power
of the inverse lift. The density formula and derivative non-vanishing
come from the analytic covering construction. -/
theorem inverse_lift_energy (g : ℂ → ℂ) (z g' : ℂ) (K : ℝ)
    (hg : HasDerivAt g g' z) (hunit : ‖g z‖ < 1) (hnz : g' ≠ 0) :
    energy K (2*‖g'‖/(1-‖g z‖^2)) =
      Real.log (2*‖g'‖)+K+
        ∑' n : ℕ, (‖(g z)^(n+1)‖^2 -
          4*K*‖deriv (fun w : ℂ => g w^(n+1)) z‖^2)/((n : ℝ)+1) := by
  have hx : 0 ≤ ‖g z‖^2 := sq_nonneg _
  have hx1 : ‖g z‖^2 < 1 := by
    nlinarith [mul_pos (sub_pos.mpr hunit) (show 0 < 1+‖g z‖ by positivity)]
  have hy : 0 < ‖g'‖ := norm_pos_iff.mpr hnz
  have h := density_energy_hasSum K (‖g z‖^2) ‖g'‖ hx hx1 hy
  have hterm : ∀ n : ℕ,
      (‖(g z)^(n+1)‖^2 - 4*K*‖deriv (fun w : ℂ => g w^(n+1)) z‖^2)/((n : ℝ)+1)
      = (‖g z‖^2)^(n+1)/((n : ℝ)+1) - 4*K*‖g'‖^2*((n : ℝ)+1)*(‖g z‖^2)^n := by
    intro n
    rw [deriv_power_norm_sq g z g' hg n, norm_pow]
    rw [show (‖g z‖^(n+1))^2 = (‖g z‖^2)^(n+1) by
      rw [← pow_mul, ← pow_mul, Nat.mul_comm (n+1) 2]]
    have hn : (n : ℝ)+1 ≠ 0 := by positivity
    field_simp [hn]
  simp_rw [hterm]
  rw [h.tsum_eq]
  ring

end
end EnergySeries
end Landau
