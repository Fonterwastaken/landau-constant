import Landau.CauchyCoefficients
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.TaylorSeries

namespace Landau
namespace FourierCauchy

open Set Metric MeasureTheory
open scoped Real
noncomputable section

/-- Cauchy's formula as a genuine angular Fourier moment of a
holomorphic function. This identity is valid for arbitrary degree,
not a finite approximation of the Taylor series. -/
theorem inverse_moment (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) (n : ℕ) :
    (∫ t in (0:ℝ)..2*Real.pi, F (circleMap 0 r t)/(circleMap 0 r t)^n) =
      (2*Real.pi:ℝ)*CauchyCoefficients.coefficient F n := by
  have hc := hF.circleIntegral_one_div_sub_center_pow_smul hr n
  unfold circleIntegral at hc
  simp only [deriv_circleMap,sub_zero,smul_eq_mul] at hc
  have he : (fun t : ℝ => circleMap 0 r t * Complex.I *
      (1 / circleMap 0 r t^(n+1)*F (circleMap 0 r t))) =
      fun t => Complex.I*(F (circleMap 0 r t)/(circleMap 0 r t)^n) := by
    funext t
    have hn : circleMap 0 r t ≠ 0 := by
      intro h
      have hh := norm_circleMap_zero r t
      rw [h,norm_zero,abs_of_pos hr] at hh
      linarith
    rw [pow_succ]
    field_simp [hn]
    ring
  rw [he,intervalIntegral.integral_const_mul] at hc
  have hn : (n.factorial:ℂ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  unfold CauchyCoefficients.coefficient
  apply mul_left_cancel₀ Complex.I_ne_zero
  push_cast
  calc
    _ = _ := hc
    _ = _ := by ring

/-- Holomorphic functions have no negative angular Fourier modes.
This is the complementary half of the coefficient extraction. -/
theorem direct_moment (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DiffContOnCl ℂ F (ball 0 r)) (n : ℕ) :
    (∫ t in (0:ℝ)..2*Real.pi, F (circleMap 0 r t)*(circleMap 0 r t)^(n+1)) = 0 := by
  let G : ℂ → ℂ := fun z => F z*z^n
  have hG : DiffContOnCl ℂ G (ball 0 r) :=
    ⟨hF.differentiableOn.mul (differentiable_id.pow n).differentiableOn,
      hF.continuousOn.mul (continuous_id.pow n).continuousOn⟩
  have hc := hG.circleIntegral_eq_zero hr.le
  unfold circleIntegral at hc
  simp only [deriv_circleMap,smul_eq_mul,G] at hc
  have he : (fun t : ℝ => circleMap 0 r t*Complex.I*
      (F (circleMap 0 r t)*circleMap 0 r t^n)) =
      fun t => Complex.I*(F (circleMap 0 r t)*circleMap 0 r t^(n+1)) := by
    funext t
    rw [pow_succ]
    ring
  rw [he,intervalIntegral.integral_const_mul] at hc
  exact (mul_eq_zero.mp hc).resolve_left Complex.I_ne_zero

end
end FourierCauchy
end Landau
