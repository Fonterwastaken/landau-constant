import Landau.RealFourier
import Landau.ArchivedMoments

namespace Landau.RankOneMoments

open Set Metric MeasureTheory intervalIntegral
open scoped BigOperators ComplexConjugate
noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def energy (v : ℕ → ℝ) : ℝ := ∑ k ∈ Finset.range 17, (v k)^2
def corr (v : ℕ → ℝ) (j : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (17-j), v k * v (k+j)

/-- The real scalar product of two unit-circle powers is the
real part of their difference frequency. -/
theorem power_dot (z : ℂ) (hz : z * conj z = 1) (k l : ℕ) :
    (z^k).re*(z^l).re+(z^k).im*(z^l).im =
      (z^(k-l+(l-k))).re := by
  have hp (a : ℕ) : z^a * conj (z^a) = 1 := by
    rw [map_pow,←mul_pow,hz,one_pow]
  have hle (a b : ℕ) (h : b ≤ a) :
      (z^a).re*(z^b).re+(z^a).im*(z^b).im = (z^(a-b)).re := by
    calc
      _ = (z^a * conj (z^b)).re := by simp [Complex.mul_re]
      _ = (z^(a-b+b) * conj (z^b)).re := by rw [Nat.sub_add_cancel h]
      _ = _ := by rw [pow_add,mul_assoc,hp,mul_one]
  rcases le_total l k with h | h
  · rw [Nat.sub_eq_zero_of_le h,add_zero]
    exact hle k l h
  · rw [Nat.sub_eq_zero_of_le h,zero_add]
    rw [mul_comm (z^k).re (z^l).re,mul_comm (z^k).im (z^l).im]
    exact hle l k h

/-- Exact autocorrelation expansion of the nonnegative rank-one
trigonometric polynomial, including the factor of two on each edge. -/
theorem rank_one_nonneg (v : ℕ → ℝ) (z : ℂ) (hz : z * conj z = 1) :
    0 ≤ energy v + 2 * ∑ j ∈ Finset.range 16, corr v (j+1) * (z^(j+1)).re := by
  let A : ℝ := ∑ k ∈ Finset.range 17, v k*(z^k).re
  let D : ℝ := ∑ k ∈ Finset.range 17, v k*(z^k).im
  have hsq : A^2+D^2 =
      ∑ k ∈ Finset.range 17, ∑ l ∈ Finset.range 17,
        (v k*v l)*((z^k).re*(z^l).re+(z^k).im*(z^l).im) := by
    unfold A D
    simp only [pow_two,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k _
    apply Finset.sum_congr rfl
    intro l _
    ring
  simp_rw [power_dot z hz] at hsq
  have he : (∑ k ∈ Finset.range 17, ∑ l ∈ Finset.range 17,
        (v k*v l)*(z^(k-l+(l-k))).re) =
      energy v + 2 * ∑ j ∈ Finset.range 16, corr v (j+1) * (z^(j+1)).re := by
    norm_num [energy,corr,Finset.sum_range_succ,Complex.one_re] <;> ring
  rw [←he,←hsq]
  positivity

def channel (n j : ℕ) (p : ℂ) (t : ℝ) : ℝ :=
  (p^(j+1)*RealFourier.mode (n*(j+1)) t).re

def weight (n : ℕ) (v : ℕ → ℝ) (p : ℂ) (t : ℝ) : ℝ :=
  energy v + 2 * ∑ j ∈ Finset.range 16, corr v (j+1)*channel n j p t

theorem weight_nonneg (n : ℕ) (v : ℕ → ℝ) (p : ℂ)
    (hp : ‖p‖ = 1) (t : ℝ) : 0 ≤ weight n v p t := by
  let z := p*RealFourier.mode n t
  have hnorm : ‖z‖ = 1 := by
    simp [z,norm_mul,hp,RealFourier.mode_norm]
  have hz : z * conj z = 1 := by
    rw [Complex.mul_conj',hnorm]
    norm_num
  have he (j : ℕ) : (z^(j+1)).re = channel n j p t := by
    simp [z,channel,RealFourier.mode,mul_pow,pow_mul]
  simpa only [weight,he] using rank_one_nonneg v z hz

theorem continuous_range_sum (f : ℕ → ℝ → ℝ) (hf : ∀ j, Continuous (f j))
    (N : ℕ) : Continuous (fun t => ∑ j ∈ Finset.range N, f j t) := by
  induction N with
  | zero => simp
  | succ N ih =>
    simpa only [Finset.sum_range_succ] using ih.add (hf N)

theorem integral_range_sum (f : ℕ → ℝ → ℝ) (hf : ∀ j, Continuous (f j))
    (N : ℕ) (a b : ℝ) :
    (∫ t in a..b, ∑ j ∈ Finset.range N, f j t) =
      ∑ j ∈ Finset.range N, ∫ t in a..b, f j t := by
  induction N with
  | zero => simp
  | succ N ih =>
    simp only [Finset.sum_range_succ]
    rw [intervalIntegral.integral_add
      ((continuous_range_sum f hf N).intervalIntegrable a b)
      ((hf N).intervalIntegrable a b),ih]

theorem channel_continuous (n j : ℕ) (p : ℂ) : Continuous (channel n j p) :=
  Complex.continuous_re.comp (continuous_const.mul (RealFourier.mode_continuous _))

theorem channel_mean_zero (n j : ℕ) (hn : 0 < n) (p : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, channel n j p t) = 0 := by
  have hpos : 0 < n*(j+1) := Nat.mul_pos hn (Nat.succ_pos j)
  have hc := (RealFourier.mode_moments (fun _ => (1:ℂ)) 1 zero_lt_one
    (differentiableOn_const 1) (n*(j+1)) hpos).1
  simp only [one_mul] at hc
  have hcont : Continuous (fun t => p^(j+1)*RealFourier.mode (n*(j+1)) t) :=
    continuous_const.mul (RealFourier.mode_continuous _)
  have h := intervalIntegral_re (μ := volume) (hcont.intervalIntegrable 0 (2*Real.pi))
  rw [intervalIntegral.integral_const_mul,hc,mul_zero] at h
  simpa [channel,RCLike.re_eq_complex_re] using h

/-- All sixteen nonconstant moments of an arbitrary real rank-one row
follow from actual Cauchy moments and pointwise analytic positivity.
The phase is arbitrary of norm one, so no domain rotation is needed. -/
theorem rank_one_row (F : ℂ → ℂ) (r B : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) (hzero : (F 0).re = 0)
    (hbound : ∀ t : ℝ, (F (circleMap 0 r t)).re ≤ B)
    (n : ℕ) (hn : 0 < n) (v : ℕ → ℝ) (p : ℂ) (hp : ‖p‖ = 1) :
    (∑ j ∈ Finset.range 16, corr v (j+1) * r^(n*(j+1)) *
      (conj (p^(j+1))*CauchyCoefficients.coefficient F (n*(j+1))).re)
        ≤ B*energy v := by
  let X : ℝ → ℝ := fun t => (F (circleMap 0 r t)).re
  let U : ℕ → ℝ → ℝ := fun j t => corr v (j+1)*channel n j p t
  let W := weight n v p
  have hX : Continuous X := Complex.continuous_re.comp (RealFourier.circle_continuous F r hr hF)
  have hU (j : ℕ) : Continuous (U j) := continuous_const.mul (channel_continuous n j p)
  have hsum := continuous_range_sum U hU 16
  have hW : Continuous W := continuous_const.add (continuous_const.mul hsum)
  have hX0 : (∫ t in (0:ℝ)..2*Real.pi, X t) = 0 := by
    change (∫ t in (0:ℝ)..2*Real.pi, (F (circleMap 0 r t)).re) = 0
    rw [RealFourier.mean F r hr hF,hzero,mul_zero]
  have hU0 (j : ℕ) : (∫ t in (0:ℝ)..2*Real.pi, U j t) = 0 := by
    unfold U
    rw [intervalIntegral.integral_const_mul,channel_mean_zero n j hn p,mul_zero]
  have hW0 : (∫ t in (0:ℝ)..2*Real.pi, W t) = 2*Real.pi*energy v := by
    change (∫ t in (0:ℝ)..2*Real.pi, energy v+2*∑ j ∈ Finset.range 16, U j t) = _
    have hconst : Continuous (fun _ : ℝ => energy v) := continuous_const
    have h2 : Continuous (fun t => 2*∑ j ∈ Finset.range 16, U j t) :=
      continuous_const.mul hsum
    rw [intervalIntegral.integral_add (hconst.intervalIntegrable _ _)
      (h2.intervalIntegrable _ _),intervalIntegral.integral_const_mul,
      integral_range_sum U hU 16 0 (2*Real.pi)]
    simp [hU0,intervalIntegral.integral_const,smul_eq_mul]
  have hXU (j : ℕ) : Continuous (fun t => X t*U j t) := hX.mul (hU j)
  have hmoment (j : ℕ) :
      (∫ t in (0:ℝ)..2*Real.pi, X t*U j t) =
        Real.pi*(corr v (j+1)*r^(n*(j+1))*
          (conj (p^(j+1))*CauchyCoefficients.coefficient F (n*(j+1))).re) := by
    have he : (fun t => X t*U j t) =
        fun t => corr v (j+1)*(X t*channel n j p t) := by
      funext t
      unfold U
      ring
    rw [he,intervalIntegral.integral_const_mul]
    change corr v (j+1)*(∫ t in (0:ℝ)..2*Real.pi,
      (F (circleMap 0 r t)).re*(p^(j+1)*RealFourier.mode (n*(j+1)) t).re) = _
    rw [RealFourier.real_moment F r hr hF _ (Nat.mul_pos hn (Nat.succ_pos j)) (p^(j+1))]
    ring
  have hXW : (∫ t in (0:ℝ)..2*Real.pi, X t*W t) =
      2*Real.pi*(∑ j ∈ Finset.range 16, corr v (j+1)*r^(n*(j+1))*
        (conj (p^(j+1))*CauchyCoefficients.coefficient F (n*(j+1))).re) := by
    have he : (fun t => X t*W t) =
        fun t => energy v*X t+2*∑ j ∈ Finset.range 16, X t*U j t := by
      funext t
      change X t*(energy v+2*∑ j ∈ Finset.range 16, U j t) = _
      rw [←Finset.mul_sum]
      ring
    have h1 : Continuous (fun t => energy v*X t) := continuous_const.mul hX
    have h2 : Continuous (fun t => 2*∑ j ∈ Finset.range 16, X t*U j t) :=
      continuous_const.mul (continuous_range_sum _ hXU 16)
    rw [he,intervalIntegral.integral_add (h1.intervalIntegrable _ _)
      (h2.intervalIntegrable _ _),intervalIntegral.integral_const_mul,
      hX0,mul_zero,zero_add,intervalIntegral.integral_const_mul,
      integral_range_sum _ hXU 16 0 (2*Real.pi)]
    simp_rw [hmoment]
    rw [←Finset.mul_sum]
    ring
  have hcap := FourierPositive.weighted_integral_cap X W 0 (2*Real.pi) B
    (by positivity) hX hW (fun t _ => hbound t)
    (fun t _ => weight_nonneg n v p hp t)
  rw [hXW,hW0] at hcap
  apply (mul_le_mul_iff_right₀ (show 0 < 2*Real.pi by positivity)).mp
  nlinarith only [hcap]

/-- The actual R90 residual cap for positive Fourier modes through
degree eighty, obtained from the logarithmic envelope at radius .99. -/
theorem coarse22 (F : ℂ → ℂ)
    (hF : DifferentiableOn ℂ F (closedBall 0 (99/100)))
    (hzero : (F 0).re = 0)
    (hbound : ∀ t : ℝ, (F (circleMap 0 (99/100) t)).re ≤
      -Real.log (1-(99/100 : ℝ)^2))
    (n : ℕ) (hn : 0 < n) (hn80 : n ≤ 80) :
    ‖CauchyCoefficients.coefficient F n‖ < 22 := by
  have h := RealFourier.coefficient_cap F (99/100) _ (by norm_num) hF hzero hbound n hn
  have h' := FourierPositive.coarse_cap22 n hn80 ‖CauchyCoefficients.coefficient F n‖
    (by simpa only [abs_of_nonneg (norm_nonneg _)] using h)
  simpa only [abs_of_nonneg (norm_nonneg _)] using h'

end
end Landau.RankOneMoments
