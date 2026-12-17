import Landau.QuadraticFourier
import Landau.TaylorAlgebra
import Landau.EnergyIntegration
import Mathlib.Topology.Algebra.InfiniteSum.Module

namespace Landau.WeightedQuadratic

open Set Metric MeasureTheory intervalIntegral RealFourier QuadraticFourier
open scoped ComplexConjugate BigOperators
noncomputable section

def W (j : ℕ) (v : ℂ) (t : ℝ) : ℝ :=
  if j = 0 then 1 else 1+(v*mode j t).re

/-- Apply the continuous real-part map to the complex correlation.
The phase is kept exactly, rather than maximized independently of
the logarithmic term. -/
theorem signed (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (j : ℕ) (v : ℂ) :
    HasSum (fun n => (v*(((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r (n+j)))).re)
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*(v*mode j t).re) := by
  let A := fun t => F (circleMap 0 r t)
  let B := fun t => v*(A t*conj (A t)*mode j t)
  have hc : Continuous A :=
    circle_continuous F r hr (hF.mono (closedBall_subset_ball hra))
  have hB : Continuous B := continuous_const.mul
    ((hc.mul (Complex.continuous_conj.comp hc)).mul (mode_continuous j))
  have h := (correlation F a r hr hra hF j).mul_left v
  rw [← intervalIntegral.integral_const_mul] at h
  have hh := h.mapL Complex.reCLM
  change HasSum (fun n => (v*(((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r (n+j)))).re)
    ((∫ t in (0:ℝ)..2*Real.pi, B t).re) at hh
  have hI : (∫ t in (0:ℝ)..2*Real.pi, (B t).re) =
      (∫ t in (0:ℝ)..2*Real.pi, B t).re := by
    simpa only [RCLike.re_eq_complex_re] using
      (intervalIntegral_re (μ := volume) (hB.intervalIntegrable 0 (2*Real.pi)))
  rw [← hI] at hh
  have he (t : ℝ) : (B t).re = ‖A t‖^2*(v*mode j t).re := by
    unfold B
    rw [Complex.mul_conj']
    rw [show v*(((‖A t‖:ℝ):ℂ)^2*mode j t) =
      ((‖A t‖:ℝ):ℂ)^2*(v*mode j t) by ring,← Complex.ofReal_pow]
    simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
  simpa only [he,A] using hh

theorem plain (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a)) :
    HasSum (fun n => 2*Real.pi*‖X F r n‖^2)
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2) := by
  have h := signed F a r hr hra hF 0 1
  simp only [Nat.add_zero,one_mul,mode,pow_zero,Complex.one_re,mul_one] at h
  convert h using 1
  funext n
  rw [show ((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r n) =
    ((2*Real.pi:ℝ):ℂ)*(X F r n*conj (X F r n)) by ring,
    Complex.mul_conj',← Complex.ofReal_pow]
  simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]

/-- Exact weighted Parseval for the holomorphic function itself.
The signed edge uses precisely the same v as W. -/
theorem weighted (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (j : ℕ) (v : ℂ) :
    HasSum (fun n => 2*Real.pi*(‖X F r n‖^2+
      if j=0 then 0 else (v*X F r n*conj (X F r (n+j))).re))
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*W j v t) := by
  by_cases hj : j=0
  · subst j
    simpa [W] using plain F a r hr hra hF
  have h := (plain F a r hr hra hF).add (signed F a r hr hra hF j v)
  have hc := (circle_continuous F r hr (hF.mono (closedBall_subset_ball hra))).norm.pow 2
  have hv : Continuous (fun t => (v*mode j t).re) :=
    Complex.continuous_re.comp (continuous_const.mul (mode_continuous j))
  have hi : (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*W j v t) =
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2) +
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*(v*mode j t).re) := by
    calc
      _ = ∫ t in (0:ℝ)..2*Real.pi, (‖F (circleMap 0 r t)‖^2 +
          ‖F (circleMap 0 r t)‖^2*(v*mode j t).re) := by
        congr 1
        funext t
        simp only [W,hj,ite_false]
        ring
      _ = _ := intervalIntegral.integral_add (hc.intervalIntegrable _ _)
        ((hc.mul hv).intervalIntegrable _ _)
  rw [hi]
  convert h using 1
  · funext n
    simp only [hj,ite_false]
    rw [show v*(((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r (n+j))) =
      ((2*Real.pi:ℝ):ℂ)*(v*X F r n*conj (X F r (n+j))) by ring]
    simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
    ring
  
/-- The derivative introduces the exact n/r factor in the
scaled Taylor coefficients. This supplies the n(n+j)/M part
of the energy form after reindexing. -/
theorem derivative_X (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r) (n : ℕ) :
    X (deriv F) r n = (((n:ℂ)+1)/(r:ℂ))*X F r (n+1) := by
  have hr' : (r:ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  unfold X
  change (r:ℂ)^n * TaylorAlgebra.c (deriv F) n =
    (((n:ℂ)+1)/(r:ℂ))*((r:ℂ)^(n+1)*TaylorAlgebra.c F (n+1))
  rw [TaylorAlgebra.derivative,pow_succ]
  field_simp [hr']

end
end Landau.WeightedQuadratic
