import Landau.FourierCauchy
import Landau.FourierPositive

namespace Landau
namespace RealFourier

open Set Metric MeasureTheory intervalIntegral
open scoped ComplexConjugate
noncomputable section

def mode (n : ℕ) (t : ℝ) : ℂ := circleMap 0 1 t ^ n

theorem mode_norm (n : ℕ) (t : ℝ) : ‖mode n t‖ = 1 := by
  simp [mode,norm_pow]

theorem mode_continuous (n : ℕ) : Continuous (mode n) := by
  unfold mode circleMap
  fun_prop

theorem circle_continuous (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) :
    Continuous (fun t => F (circleMap 0 r t)) := by
  apply hF.continuousOn.comp_continuous
  · unfold circleMap
    fun_prop
  · intro t
    exact circleMap_mem_closedBall 0 hr.le t

theorem circle_pow (r t : ℝ) (n : ℕ) :
    circleMap 0 r t ^ n = (r:ℂ)^n * mode n t := by
  simp [mode,circleMap_zero,mul_pow]

theorem mode_mul_conj (n : ℕ) (t : ℝ) : mode n t * conj (mode n t) = 1 := by
  rw [Complex.mul_conj',mode_norm]
  norm_num

theorem mode_moments (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) (n : ℕ) (hn : 0 < n) :
    (∫ t in (0:ℝ)..2*Real.pi, F (circleMap 0 r t)*mode n t) = 0 ∧
    (∫ t in (0:ℝ)..2*Real.pi, F (circleMap 0 r t)*conj (mode n t)) =
      (2*Real.pi:ℝ)*(r:ℂ)^n*CauchyCoefficients.coefficient F n := by
  have hr' : (r:ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hn' : (r:ℂ)^n ≠ 0 := pow_ne_zero _ hr'
  have hcl : closure (ball (0:ℂ) r) ⊆ closedBall 0 r :=
    closure_minimal ball_subset_closedBall isClosed_closedBall
  have hf' : DiffContOnCl ℂ F (ball 0 r) :=
    ⟨hF.mono ball_subset_closedBall,hF.continuousOn.mono hcl⟩
  have hdir := FourierCauchy.direct_moment F r hr hf' (n-1)
  have he : n-1+1 = n := by omega
  rw [he] at hdir
  have hinv := FourierCauchy.inverse_moment F r hr hF n
  constructor
  · have hh : (fun t => F (circleMap 0 r t)*circleMap 0 r t^n) =
        fun t => (r:ℂ)^n*(F (circleMap 0 r t)*mode n t) := by
      funext t
      rw [circle_pow]
      ring
    rw [hh,intervalIntegral.integral_const_mul] at hdir
    exact (mul_eq_zero.mp hdir).resolve_left hn'
  · have hh : (fun t => F (circleMap 0 r t)*conj (mode n t)) =
        fun t => (r:ℂ)^n*(F (circleMap 0 r t)/circleMap 0 r t^n) := by
      funext t
      rw [circle_pow]
      have hmode : mode n t ≠ 0 := by
        intro h
        have h' := mode_norm n t
        rw [h,norm_zero] at h'
        norm_num at h'
      have he : conj (mode n t) = (mode n t)⁻¹ := by
        calc
          conj (mode n t) =
              (mode n t * (mode n t)⁻¹) * conj (mode n t) := by
            rw [mul_inv_cancel₀ hmode,one_mul]
          _ = (mode n t * conj (mode n t)) * (mode n t)⁻¹ := by ring
          _ = _ := by rw [mode_mul_conj,one_mul]
      rw [he,div_eq_mul_inv,mul_inv_rev]
      field_simp [hn']
      <;> ring
    rw [hh,intervalIntegral.integral_const_mul,hinv]
    ring

/-- Real-part Fourier coefficient of the actual holomorphic function
for an arbitrary complex phase. This extracts magnitude bounds
without assuming a rotation of the original domain. -/
theorem real_moment (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) (n : ℕ) (hn : 0 < n)
    (v : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, (F (circleMap 0 r t)).re*(v*mode n t).re) =
      Real.pi*r^n*(conj v*CauchyCoefficients.coefficient F n).re := by
  let A : ℝ → ℂ := fun t => F (circleMap 0 r t)
  let B : ℝ → ℂ := fun t => v*mode n t
  let C : ℝ → ℂ := fun t => A t*B t
  let D : ℝ → ℂ := fun t => A t*conj (B t)
  have hA : Continuous A := circle_continuous F r hr hF
  have hB : Continuous B := continuous_const.mul (mode_continuous n)
  have hC : Continuous C := hA.mul hB
  have hD : Continuous D := hA.mul (Complex.continuous_conj.comp hB)
  obtain ⟨hp,hm⟩ := mode_moments F r hr hF n hn
  have hC0 : (∫ t in (0:ℝ)..2*Real.pi, C t) = 0 := by
    have he : C = fun t => v*(F (circleMap 0 r t)*mode n t) := by
      funext t
      unfold C A B
      ring
    rw [he,intervalIntegral.integral_const_mul,hp,mul_zero]
  have hD0 : (∫ t in (0:ℝ)..2*Real.pi, D t) =
      conj v*((2*Real.pi:ℝ)*(r:ℂ)^n*CauchyCoefficients.coefficient F n) := by
    have he : D = fun t => conj v*(F (circleMap 0 r t)*conj (mode n t)) := by
      funext t
      unfold D A B
      rw [map_mul]
      ring
    rw [he,intervalIntegral.integral_const_mul,hm]
  have hreC : (∫ t in (0:ℝ)..2*Real.pi, (C t).re) = 0 := by
    have h := intervalIntegral_re (μ := volume) (hC.intervalIntegrable 0 (2*Real.pi))
    simpa [RCLike.re_eq_complex_re,hC0] using h
  have hreD : (∫ t in (0:ℝ)..2*Real.pi, (D t).re) =
      2*Real.pi*r^n*(conj v*CauchyCoefficients.coefficient F n).re := by
    have h := intervalIntegral_re (μ := volume) (hD.intervalIntegrable 0 (2*Real.pi))
    rw [hD0] at h
    rw [show conj v*((2*Real.pi:ℝ)*(r:ℂ)^n*CauchyCoefficients.coefficient F n) =
      ((2*Real.pi*r^n:ℝ):ℂ)*(conj v*CauchyCoefficients.coefficient F n) by push_cast; ring] at h
    simpa only [RCLike.re_eq_complex_re,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero] using h
  have he : (fun t => 2*((A t).re*(B t).re)) =
      fun t => (C t).re+(D t).re := by
    funext t
    simp only [C,D,Complex.mul_re,Complex.conj_re,Complex.conj_im]
    ring
  have hh := congrArg (fun G : ℝ → ℝ => ∫ t in (0:ℝ)..2*Real.pi, G t) he
  have hcI : IntervalIntegrable (fun t => (C t).re) volume 0 (2*Real.pi) := (Complex.continuous_re.comp hC).intervalIntegrable _ _
  have hdI : IntervalIntegrable (fun t => (D t).re) volume 0 (2*Real.pi) := (Complex.continuous_re.comp hD).intervalIntegrable _ _
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_add hcI hdI,hreC,hreD,zero_add] at hh
  change (∫ t in (0:ℝ)..2*Real.pi, (A t).re*(B t).re) = _
  linarith

theorem mean (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) :
    (∫ t in (0:ℝ)..2*Real.pi, (F (circleMap 0 r t)).re) =
      2*Real.pi*(F 0).re := by
  have hc := FourierCauchy.inverse_moment F r hr hF 0
  simp [CauchyCoefficients.coefficient] at hc
  have h := intervalIntegral_re (μ := volume) ((circle_continuous F r hr hF).intervalIntegrable 0 (2*Real.pi))
  rw [hc] at h
  simpa [RCLike.re_eq_complex_re,Complex.mul_re] using h

/-- Fourier positivity supplies a bound for the actual coefficient
magnitude at every positive integer degree. -/
theorem coefficient_cap (F : ℂ → ℂ) (r B : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r))
    (hzero : (F 0).re = 0)
    (hbound : ∀ t : ℝ, (F (circleMap 0 r t)).re ≤ B)
    (n : ℕ) (hn : 0 < n) :
    r^n*‖CauchyCoefficients.coefficient F n‖ ≤ 2*B := by
  let c := CauchyCoefficients.coefficient F n
  have hB : 0 ≤ B := by
    have h := FourierPositive.weighted_integral_cap
      (fun t => (F (circleMap 0 r t)).re) (fun _ => 1) 0 (2*Real.pi) B
      (by positivity) (Complex.continuous_re.comp (circle_continuous F r hr hF)) continuous_const
      (fun t _ => hbound t) (fun _ _ => zero_le_one)
    rw [show (fun t => (F (circleMap 0 r t)).re * (1:ℝ)) =
      (fun t => (F (circleMap 0 r t)).re) from funext (fun t => mul_one _),
      mean F r hr hF,hzero,mul_zero,intervalIntegral.integral_const] at h
    simp [smul_eq_mul] at h
    exact nonneg_of_mul_nonneg_left h (by positivity)
  by_cases hc : c = 0
  · change r^n*‖c‖ ≤ _
    rw [hc,norm_zero,mul_zero]
    positivity
  let v : ℂ := c / (‖c‖:ℂ)
  have hcn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  have hv : ‖v‖ = 1 := by
    simp [v,Complex.norm_real,hcn.ne']
  let W : ℝ → ℝ := fun t => (v*mode n t).re
  have hV : Continuous (fun t => v*mode n t) := continuous_const.mul (mode_continuous n)
  have hW : Continuous W := Complex.continuous_re.comp hV
  have hW0 : (∫ t in (0:ℝ)..2*Real.pi, W t) = 0 := by
    have hp := (mode_moments (fun _ => (1:ℂ)) 1 zero_lt_one
      (differentiableOn_const 1) n hn).1
    simp only [one_mul] at hp
    have hh := intervalIntegral_re (μ := volume) (hV.intervalIntegrable 0 (2*Real.pi))
    rw [intervalIntegral.integral_const_mul,hp,mul_zero] at hh
    simpa [W,RCLike.re_eq_complex_re] using hh
  have hR : (conj v*c).re = ‖c‖ := by
    unfold v
    rw [map_div₀ (starRingEnd ℂ),Complex.conj_ofReal,div_mul_eq_mul_div,Complex.conj_mul']
    have hh : ((‖c‖:ℝ):ℂ) ≠ 0 := by exact_mod_cast hcn.ne'
    have he : ((‖c‖:ℝ):ℂ)^2/((‖c‖:ℝ):ℂ) = (‖c‖:ℂ) := by
      field_simp [hh]
    rw [he,Complex.ofReal_re]
  have h := FourierPositive.zero_mean_weight_cap
    (fun t => (F (circleMap 0 r t)).re) W 0 (2*Real.pi) B (by positivity)
    (Complex.continuous_re.comp (circle_continuous F r hr hF)) hW (fun t _ => hbound t)
    (fun t _ => by
      calc
        |W t| ≤ ‖v*mode n t‖ := Complex.abs_re_le_norm _
        _ = 1 := by rw [norm_mul,hv,mode_norm,mul_one])
    (by rw [mean F r hr hF,hzero,mul_zero]) hW0
  change |∫ t in (0:ℝ)..2*Real.pi, (F (circleMap 0 r t)).re*(v*mode n t).re| ≤ _ at h
  rw [real_moment F r hr hF n hn v] at h
  change |Real.pi*r^n*(conj v*c).re| ≤ _ at h
  rw [hR,abs_of_nonneg (by positivity)] at h
  change r^n*‖c‖ ≤ _
  apply (mul_le_mul_iff_right₀ Real.pi_pos).mp
  nlinarith only [h]

end
end RealFourier
end Landau
