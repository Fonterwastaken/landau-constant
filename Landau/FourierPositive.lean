import Landau.MomentLogBounds

namespace Landau
namespace FourierPositive

open MeasureTheory Set intervalIntegral

/-- Positivity of an arbitrary weight converts a real-part envelope
into a weighted moment inequality; this is the analytic inequality
used with the nonnegative rank-one trigonometric polynomials. -/
theorem weighted_integral_cap (F W : ℝ → ℝ) (a b B : ℝ)
    (hab : a ≤ b) (hF : Continuous F) (hW : Continuous W)
    (hbound : ∀ t ∈ Icc a b, F t ≤ B)
    (hpos : ∀ t ∈ Icc a b, 0 ≤ W t) :
    (∫ t in a..b, F t * W t) ≤ B * (∫ t in a..b, W t) := by
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_mono_on hab
    ((hF.mul hW).intervalIntegrable a b) ((continuous_const.mul hW).intervalIntegrable a b)
  intro t ht
  exact mul_le_mul_of_nonneg_right (hbound t ht) (hpos t ht)

/-- A zero-mean real part with a constant upper envelope has Fourier
moments bounded even without a lower envelope. This is the reason
the coarse coefficient cap uses twice the log envelope. -/
theorem zero_mean_weight_cap (F W : ℝ → ℝ) (a b B : ℝ)
    (hab : a ≤ b) (hF : Continuous F) (hW : Continuous W)
    (hbound : ∀ t ∈ Icc a b, F t ≤ B)
    (hweight : ∀ t ∈ Icc a b, |W t| ≤ 1)
    (hF0 : (∫ t in a..b, F t) = 0)
    (hW0 : (∫ t in a..b, W t) = 0) :
    |∫ t in a..b, F t * W t| ≤ (b-a)*B := by
  let G : ℝ → ℝ := fun t => B-F t
  have hG : Continuous G := continuous_const.sub hF
  have hG0 : (∫ t in a..b, G t) = (b-a)*B := by
    unfold G
    rw [intervalIntegral.integral_sub (continuous_const.intervalIntegrable a b) (hF.intervalIntegrable a b),
      intervalIntegral.integral_const, hF0]
    simp [smul_eq_mul]
  have hEq : (∫ t in a..b, G t * W t) = -(∫ t in a..b, F t * W t) := by
    simp only [G, sub_mul]
    have hBW : Continuous (fun t => B * W t) := continuous_const.mul hW
    have hFW : Continuous (fun t => F t * W t) := hF.mul hW
    rw [intervalIntegral.integral_sub (hBW.intervalIntegrable a b)
      (hFW.intervalIntegrable a b), intervalIntegral.integral_const_mul, hW0]
    ring
  calc
    |∫ t in a..b, F t * W t| = |∫ t in a..b, G t * W t| := by
      rw [hEq, abs_neg]
    _ ≤ ∫ t in a..b, |G t * W t| := intervalIntegral.abs_integral_le_integral_abs hab
    _ ≤ ∫ t in a..b, G t := by
      apply intervalIntegral.integral_mono_on hab ((hG.mul hW).abs.intervalIntegrable a b) (hG.intervalIntegrable a b)
      intro t ht
      have hg0 : 0 ≤ G t := sub_nonneg.mpr (hbound t ht)
      change |G t * W t| ≤ G t
      rw [abs_mul, abs_of_nonneg hg0]
      exact (mul_le_mul_of_nonneg_left (hweight t ht) hg0).trans_eq (mul_one _)
    _ = _ := hG0

/-- Exact arithmetic discharges the coarse cap for all degrees through
80 once the usual Fourier inequality is established. -/
theorem coarse_cap22 (n : ℕ) (hn : n ≤ 80) (x : ℝ)
    (hx : (99/100 : ℝ)^n * |x| ≤ 2*(-Real.log (1-(99/100 : ℝ)^2))) :
    |x| < 22 := by
  have hlog : -Real.log (1-(99/100 : ℝ)^2) ≤ 3917043/1000000 := by
    have he : (990/1000 : ℝ) = 99/100 := by norm_num
    simpa only [he] using MomentLogBounds.neglog_990
  have hpow : (99/100 : ℝ)^80 ≤ (99/100 : ℝ)^n := by
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hn
    rw [hk,pow_add]
    clear hk
    have hp : (99/100 : ℝ)^k ≤ 1 := by
      induction k with
      | zero => norm_num
      | succ k ih =>
        rw [pow_succ]
        calc
          _ ≤ 1*(99/100 : ℝ) := mul_le_mul_of_nonneg_right ih (by norm_num)
          _ ≤ 1 := by norm_num
    exact (mul_le_mul_of_nonneg_left hp (by positivity)).trans_eq (mul_one _)
  have hpos : 0 < (99/100 : ℝ)^80 := by positivity
  have hstrict : 2*(3917043/1000000 : ℝ) < 22*(99/100 : ℝ)^80 := by norm_num
  have hmul := mul_le_mul_of_nonneg_right hpow (abs_nonneg x)
  by_contra! h
  have hmul' := mul_le_mul_of_nonneg_left h hpos.le
  linarith

end FourierPositive
end Landau
