import Landau.HolomorphicLog
import Landau.LocalCuspLift

namespace Landau
namespace PunctureEstimate

open Set Metric

/-- Schwarz–Pick on the right half-plane, derived using the
normalized Cayley transform already checked in LocalCuspLift. -/
theorem right_half_plane (W : ℂ → ℂ) (z : ℂ)
    (hW : DifferentiableOn ℂ W (ball 0 1))
    (hpos : ∀ w ∈ ball (0:ℂ) 1, 0 < (W w).re)
    (hz : z ∈ ball (0:ℂ) 1) :
    ‖deriv W z‖*(1-‖z‖^2) ≤ 2*(W z).re := by
  let A := (W z).re
  let V : ℂ → ℂ := fun w => W w-((W z).im:ℂ)*Complex.I
  let G : ℂ → ℂ := fun w => LocalCuspLift.cayley A (V w)
  have hA : 0 < A := hpos z hz
  have hVre : ∀ w : ℂ, (V w).re = (W w).re := by
    intro w
    simp [V,Complex.mul_re]
  have hVd : ∀ w ∈ ball (0:ℂ) 1, HasDerivAt V (deriv W w) w := by
    intro w hw
    exact (hW.differentiableAt (isOpen_ball.mem_nhds hw)).hasDerivAt.sub_const _
  have hden : ∀ w ∈ ball (0:ℂ) 1, V w+(A:ℂ) ≠ 0 := by
    intro w hw he
    have hh := congrArg Complex.re he
    simp only [Complex.add_re,Complex.ofReal_re,Complex.zero_re,hVre] at hh
    linarith [hpos w hw]
  have hGd : ∀ w ∈ ball (0:ℂ) 1,
      HasDerivAt G (2*(A:ℂ)*deriv W w/(V w+(A:ℂ))^2) w := by
    intro w hw
    exact LocalCuspLift.cayley_derivative V A w _ (hVd w hw) (hden w hw)
  have hmetric : ∀ w ∈ ball (0:ℂ) 1,
      ‖G w‖ < 1 ∧ 2*‖deriv G w‖/(1-‖G w‖^2) = ‖deriv W w‖/(W w).re := by
    intro w hw
    have h := LocalCuspLift.cayley_density A (V w) (deriv W w) hA
      (by rw [hVre]; exact hpos w hw)
    change ‖G w‖ < 1 ∧ 2*‖deriv G w‖/(1-‖G w‖^2) = ‖deriv W w‖/(W w).re
    rw [(hGd w hw).deriv,← hVre w]
    exact h
  have hg : DifferentiableOn ℂ G (ball 0 1) :=
    fun w hw => (hGd w hw).differentiableAt.differentiableWithinAt
  have hm : MapsTo G (ball 0 1) (ball 0 1) := by
    intro w hw
    simpa [mem_ball,dist_zero_right] using (hmetric w hw).1
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hsp := DiskSchwarzPick.derivative_bound G z hg hm hz1
  have hp : 0 < 1-‖G z‖^2 := sub_pos.mpr
    (DiskSchwarzPick.norm_sq_lt_one _ (hmetric z hz).1)
  have hh : (2*‖deriv G z‖/(1-‖G z‖^2))*(1-‖z‖^2) ≤ 2 := by
    rw [div_mul_eq_mul_div]
    exact (div_le_iff₀ hp).2 (by nlinarith only [hsp])
  rw [(hmetric z hz).2,div_mul_eq_mul_div] at hh
  exact (div_le_iff₀ (hpos z hz)).1 hh

/-- A concrete analytic estimate for any holomorphic map of the disk
omitting p. When F is a universal covering this is exactly the
logarithmic cusp lower bound for its hyperbolic density. -/
theorem omitted_point (F : ℂ → ℂ) (p z : ℂ) (D : ℝ)
    (hD : 0 < D) (hF : DifferentiableOn ℂ F (ball 0 1))
    (hn : ∀ w ∈ ball (0:ℂ) 1, F w ≠ p)
    (hb : ∀ w ∈ ball (0:ℂ) 1, ‖F w-p‖ < D)
    (hz : z ∈ ball (0:ℂ) 1) :
    ‖deriv F z‖*(1-‖z‖^2) ≤
      2*‖F z-p‖*Real.log (D/‖F z-p‖) := by
  obtain ⟨W,hW,hRe,hpos,hDer⟩ := HolomorphicLog.positive_log F p D hD hF hn hb
  have h := right_half_plane W z hW hpos hz
  rw [(hDer z hz).deriv,norm_neg,norm_div,hRe z hz,div_mul_eq_mul_div] at h
  have hh := (div_le_iff₀ (norm_pos_iff.mpr (sub_ne_zero.mpr (hn z hz)))).mp h
  nlinarith only [hh]

theorem density_lower (F : ℂ → ℂ) (rho : ℂ → ℝ) (p z : ℂ) (D : ℝ)
    (hD : 0 < D) (hF : DifferentiableOn ℂ F (ball 0 1))
    (hn : ∀ w ∈ ball (0:ℂ) 1, F w ≠ p)
    (hb : ∀ w ∈ ball (0:ℂ) 1, ‖F w-p‖ < D)
    (hz : z ∈ ball (0:ℂ) 1) (hr : 0 < rho (F z))
    (hmetric : rho (F z)*‖deriv F z‖ = 2/(1-‖z‖^2)) :
    (‖F z-p‖*Real.log (D/‖F z-p‖))⁻¹ ≤ rho (F z) := by
  have h := omitted_point F p z D hD hF hn hb hz
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz1)
  have h2 := (eq_div_iff hp.ne').mp hmetric
  have h3 := mul_le_mul_of_nonneg_left h hr.le
  have h4 : 1 ≤ rho (F z)*(‖F z-p‖*Real.log (D/‖F z-p‖)) := by
    nlinarith only [h2,h3]
  have hd : 0 < ‖F z-p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hn z hz))
  have hl : 0 < Real.log (D/‖F z-p‖) :=
    Real.log_pos ((lt_div_iff₀ hd).2 (by simpa using hb z hz))
  rw [← one_div]
  exact (div_le_iff₀ (mul_pos hd hl)).2 h4

end PunctureEstimate
end Landau
