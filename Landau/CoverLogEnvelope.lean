import Landau.ArchivedAnalyticCaps
import Landau.CoverDensity
import Landau.CoverStationarity
import Landau.HolomorphicLog

namespace Landau.CoverLogEnvelope

open Set Metric CoverDensity
open scoped ComplexConjugate
noncomputable section

/-- Derive the actual logarithmic envelope and stationarity directly
from the same pointed cover and density representation. The ratio
normalization avoids any additional rotation assumption on F'(0). -/
theorem logarithm {U : Set ℂ} (C : Family U) {c : ℂ}
    (P : PointedCover U c) (hc : rho C c = 1)
    (hmin : ∀ w ∈ U, 1 ≤ rho C w) :
    ∃ L : ℂ → ℂ, ArchivedAnalyticCaps.Envelope L ∧ L 0 = 0 ∧
      deriv L 0 = 0 ∧
      ∀ z ∈ ball (0:ℂ) 1, Complex.exp (L z) = deriv P.F z/deriv P.F 0 := by
  have h0 : (0:ℂ) ∈ ball (0:ℂ) 1 := mem_ball_self (by norm_num)
  have hn0 := P.nonzero 0 h0
  have hnorm0 : ‖deriv P.F 0‖ = 2 := by
    have hh := representation C P 0 h0
    rw [P.zero,hc,norm_zero] at hh
    norm_num at hh
    exact hh
  let A : ℂ → ℂ := fun z => deriv P.F z/deriv P.F 0
  have hA : DifferentiableOn ℂ A (ball 0 1) :=
    (P.diff.deriv isOpen_ball).div_const _
  have hnA : ∀ z ∈ ball (0:ℂ) 1, A z ≠ 0 :=
    fun z hz => div_ne_zero (P.nonzero z hz) hn0
  have hA0 : A 0 = 1 := div_self hn0
  have hcap : ∀ z ∈ ball (0:ℂ) 1, (1-‖z‖^2)*‖A z‖ ≤ 1 := by
    intro z hz
    have hzn : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
    have hden : 0 < 1-‖z‖^2 := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hzn)
    have h1 := mul_le_mul_of_nonneg_right (hmin _ (P.maps hz)) (norm_nonneg (deriv P.F z))
    rw [one_mul,representation C P z hz] at h1
    have h2 := (le_div_iff₀ hden).mp h1
    change (1-‖z‖^2)*‖deriv P.F z/deriv P.F 0‖ ≤ 1
    rw [norm_div,hnorm0]
    nlinarith only [h2]
  let B : ℂ → ℂ := fun z => (2:ℂ)*A z
  have hB : DifferentiableOn ℂ B (ball 0 1) := hA.const_mul _
  have hB0 : B 0 = 2 := by simp [B,hA0]
  have hBcap : ∀ z : ℂ, ‖z‖ < 1 → (1-‖z‖^2)*‖B z‖ ≤ 2 := by
    intro z hz
    have hh := hcap z (by simpa [mem_ball,dist_zero_right] using hz)
    change (1-‖z‖^2)*‖(2:ℂ)*A z‖ ≤ 2
    rw [norm_mul,show ‖(2:ℂ)‖ = 2 by norm_num]
    nlinarith only [hh]
  have hB' := CoverStationarity.derivative_zero B (deriv B 0)
    (hB.differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt hB0 hBcap
  have hA' : deriv A 0 = 0 := by
    have hd := ((hA.differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt.const_mul (2:ℂ)).deriv
    change deriv B 0 = (2:ℂ)*deriv A 0 at hd
    rw [hB'] at hd
    exact (mul_eq_zero.mp hd.symm).resolve_left (by norm_num)
  obtain ⟨L,hL,hE,hLd⟩ := HolomorphicLog.exists_disk_log A hA hnA
  let T : ℂ → ℂ := fun z => L z-L 0
  have hT0 : T 0 = 0 := sub_self _
  have hTe : ∀ z ∈ ball (0:ℂ) 1, Complex.exp (T z) = A z := by
    intro z hz
    change Complex.exp (L z-L 0) = A z
    rw [Complex.exp_sub,hE z hz,hE 0 h0,hA0,div_one]
  have hT' : deriv T 0 = 0 := by
    change deriv (fun z => L z-L 0) 0 = 0
    rw [((hLd 0 h0).sub_const (L 0)).deriv,hA',zero_div]
  refine ⟨T,⟨hL.sub_const _,by simp [hT0],?_⟩,hT0,hT',hTe⟩
  intro z hz
  have hzn : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hden : 0 < 1-‖z‖^2 := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hzn)
  have ha : 0 < ‖A z‖ := norm_pos_iff.mpr (hnA z hz)
  have h1 : ‖A z‖ ≤ 1/(1-‖z‖^2) := (le_div_iff₀ hden).2
    (by simpa only [mul_comm] using hcap z hz)
  have hlog := Real.log_le_log ha h1
  rw [one_div,Real.log_inv] at hlog
  have he := congrArg norm (hTe z hz)
  rw [Complex.norm_exp] at he
  have hl := congrArg Real.log he
  rw [Real.log_exp] at hl
  rwa [hl]

/-- All three archived coefficient bounds now refer to one and the
same actual cover logarithm, rather than independently chosen functions. -/
theorem actual_caps {U : Set ℂ} (C : Family U) {c : ℂ}
    (P : PointedCover U c) (hc : rho C c = 1)
    (hmin : ∀ w ∈ U, 1 ≤ rho C w) :
    ∃ L : ℂ → ℂ, ArchivedAnalyticCaps.Envelope L ∧ L 0 = 0 ∧ deriv L 0 = 0 ∧
      (∀ z ∈ ball (0:ℂ) 1, Complex.exp (L z) = deriv P.F z/deriv P.F 0) ∧
      ‖CauchyCoefficients.coefficient L 3‖ < (↑(2893/1000 : ℚ) : ℝ) ∧
      ‖CauchyCoefficients.coefficient L 4‖ < (↑(3966/1000 : ℚ) : ℝ) ∧
      ‖CauchyCoefficients.coefficient L 5‖ < (↑(4721/1000 : ℚ) : ℝ) := by
  obtain ⟨L,hL,h0,hD,hE⟩ := logarithm C P hc hmin
  exact ⟨L,hL,h0,hD,hE,ArchivedAnalyticCaps.cap3 L hL,
    ArchivedAnalyticCaps.cap4 L hL,ArchivedAnalyticCaps.cap5 L hL⟩

end
end Landau.CoverLogEnvelope
