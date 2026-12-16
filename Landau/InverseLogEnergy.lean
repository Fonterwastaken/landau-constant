import Landau.TaylorAlgebra
import Landau.HolomorphicLog
import Landau.RealFourier

namespace Landau.InverseLogEnergy

open Set Metric Filter TaylorAlgebra RealFourier MeasureTheory intervalIntegral
open scoped BigOperators Topology ComplexConjugate
noncomputable section

/-- The nonvanishing analytic inverse derivative admits a logarithm
on the entire inverse disk, with exact coefficients in degrees one,
two and three. No principal logarithm branch cut is assumed. -/
theorem logarithm (g : ℂ → ℂ) (a : ℝ) (ha : 0 < a)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L (ball 0 a) ∧ (L 0).re = 0 ∧
      (∀ w ∈ ball (0:ℂ) a, (L w).re = Real.log (2*‖deriv g w‖)) ∧
      c L 1 = 0 ∧ c L 2 = 6*c g 3 ∧ c L 3 = 8*c g 4 := by
  let A : ℂ → ℂ := fun w => 2*deriv g w
  have h0 : (0:ℂ) ∈ ball 0 a := mem_ball_self ha
  have hA : DifferentiableOn ℂ A (ball 0 a) := (hg.deriv isOpen_ball).const_mul _
  have hnA : ∀ w ∈ ball (0:ℂ) a, A w ≠ 0 :=
    fun w hw => mul_ne_zero (by norm_num) (hn w hw)
  have ha0 : A 0 = 1 := by
    change 2*deriv g 0 = 1
    rw [←coefficient_one,hg1]
    norm_num
  have : ContractibleSpace (ball (0:ℂ) a) := Metric.contractibleSpace_ball ha
  obtain ⟨L,hL,hE,hD⟩ := HolomorphicLog.exists_log A _ isOpen_ball
    (show IsSimplyConnected (ball (0:ℂ) a) from
      (inferInstance : SimplyConnectedSpace (ball (0:ℂ) a))) hA hnA
  have hre (w : ℂ) (hw : w ∈ ball (0:ℂ) a) :
      (L w).re = Real.log (2*‖deriv g w‖) := by
    have h := congrArg norm (hE w hw)
    rw [Complex.norm_exp] at h
    change Real.exp (L w).re = ‖(2:ℂ)*deriv g w‖ at h
    rw [norm_mul,show ‖(2:ℂ)‖ = 2 by norm_num] at h
    have hh := congrArg Real.log h
    rwa [Real.log_exp] at hh
  have hL0 : (L 0).re = 0 := by
    have h := hre 0 h0
    rw [←coefficient_one,hg1] at h
    norm_num at h
    exact h
  have hAa := hA.analyticAt (isOpen_ball.mem_nhds h0)
  have hLa := (hL.deriv isOpen_ball).analyticAt (isOpen_ball.mem_nhds h0)
  have he : deriv A =ᶠ[𝓝 0] (deriv L)*A := by
    filter_upwards [isOpen_ball.mem_nhds h0] with w hw
    have hh := (hD w hw).deriv
    change deriv A w = deriv L w*A w
    rw [hh]
    field_simp [hnA w hw]
  have hcoef (n : ℕ) : c A n = 2*((n:ℂ)+1)*c g (n+1) := by
    unfold c CauchyCoefficients.coefficient
    change iteratedDeriv n (fun w => 2*deriv g w) 0 / _ = _
    rw [iteratedDeriv_const_mul_field]
    change 2*iteratedDeriv n (deriv g) 0 / (n.factorial:ℂ) = _
    have h := TaylorAlgebra.derivative g n
    unfold c CauchyCoefficients.coefficient at h
    linear_combination 2*h
  have a0 : c A 0 = 1 := by rw [coefficient_zero,ha0]
  have a1 : c A 1 = 0 := by rw [hcoef,hg2]; norm_num
  have l1 : c L 1 = 0 := by
    have h := log_recurrence A L hAa hLa he 0
    norm_num [Finset.sum_range_succ,a0,a1] at h
    exact h.symm
  have a2 : c A 2 = 6*c g 3 := by rw [hcoef]; norm_num
  have a3 : c A 3 = 8*c g 4 := by rw [hcoef]; norm_num
  have l2 : c L 2 = 6*c g 3 := by
    have h := log_recurrence A L hAa hLa he 1
    norm_num [Finset.sum_range_succ,a0,a1,a2,l1] at h
    linear_combination -h/2
  have l3 : c L 3 = 8*c g 4 := by
    have h := log_recurrence A L hAa hLa he 2
    norm_num [Finset.sum_range_succ,a0,a1,a2,a3,l1,l2] at h
    linear_combination -h/3
  exact ⟨L,hL,hL0,hre,l1,l2,l3⟩

def W (j : ℕ) (v : ℂ) (t : ℝ) : ℝ :=
  if j = 0 then 1 else 1+(v*mode j t).re

theorem W_continuous (j : ℕ) (v : ℂ) : Continuous (W j v) := by
  unfold W
  split_ifs
  · exact continuous_const
  · exact continuous_const.add (Complex.continuous_re.comp
      (continuous_const.mul (mode_continuous _)))

theorem W_nonnegative (j : ℕ) (v : ℂ) (hv : ‖v‖ ≤ 1) (t : ℝ) :
    0 ≤ W j v t := by
  unfold W
  split_ifs
  · norm_num
  · have hh := Complex.abs_re_le_norm (v*mode j t)
    rw [norm_mul,mode_norm,mul_one] at hh
    linarith [(abs_le.mp (hh.trans hv)).1]

/-- Exact signed contribution of the logarithmic derivative, for
the same phase as the quadratic energy. This is the signed term
used by the directional Hessian improvement, not its absolute bound. -/
theorem signed_moments (g : ℂ → ℂ) (a r : ℝ) (hr : 0 < r) (hra : r < a)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0) (v : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, Real.log (2*‖deriv g (circleMap 0 r t)‖)*W 0 v t) = 0 ∧
    (∫ t in (0:ℝ)..2*Real.pi, Real.log (2*‖deriv g (circleMap 0 r t)‖)*W 1 v t) = 0 ∧
    (∫ t in (0:ℝ)..2*Real.pi, Real.log (2*‖deriv g (circleMap 0 r t)‖)*W 2 v t) =
      2*Real.pi*(3*r^2*(conj v*c g 3).re) ∧
    (∫ t in (0:ℝ)..2*Real.pi, Real.log (2*‖deriv g (circleMap 0 r t)‖)*W 3 v t) =
      2*Real.pi*(4*r^3*(conj v*c g 4).re) := by
  obtain ⟨L,hL,hL0,hre,l1,l2,l3⟩ := logarithm g a (hr.trans hra) hg hn hg1 hg2
  have hLc := hL.mono (closedBall_subset_ball hra)
  have hR : (fun t => Real.log (2*‖deriv g (circleMap 0 r t)‖)) =
      fun t => (L (circleMap 0 r t)).re := by
    funext t
    exact (hre _ (closedBall_subset_ball hra (circleMap_mem_closedBall 0 hr.le t))).symm
  have hmean := mean L r hr hLc
  rw [hL0,mul_zero] at hmean
  have hC : Continuous (fun t => (L (circleMap 0 r t)).re) :=
    Complex.continuous_re.comp (circle_continuous L r hr hLc)
  have hj (j : ℕ) (hj : 0 < j) :
      (∫ t in (0:ℝ)..2*Real.pi, (L (circleMap 0 r t)).re*W j v t) =
        Real.pi*r^j*(conj v*c L j).re := by
    simp only [W,show j ≠ 0 by omega,ite_false,mul_add,mul_one]
    have hW : Continuous (fun t => (v*mode j t).re) :=
      Complex.continuous_re.comp (continuous_const.mul (mode_continuous j))
    have hI : IntervalIntegrable (fun t => (L (circleMap 0 r t)).re*(v*mode j t).re)
        volume 0 (2*Real.pi) := (hC.mul hW).intervalIntegrable _ _
    rw [intervalIntegral.integral_add (hC.intervalIntegrable _ _) hI,hmean,zero_add]
    exact real_moment L r hr hLc j hj v
  have h0 : (∫ t in (0:ℝ)..2*Real.pi, (L (circleMap 0 r t)).re*W 0 v t) = 0 := by
    simpa [W] using hmean
  have h1 := hj 1 (by norm_num)
  have h2 := hj 2 (by norm_num)
  have h3 := hj 3 (by norm_num)
  rw [l1,mul_zero,Complex.zero_re,mul_zero] at h1
  rw [l2] at h2
  rw [l3] at h3
  simp_rw [show ∀ t, Real.log (2*‖deriv g (circleMap 0 r t)‖) = (L (circleMap 0 r t)).re from congrFun hR]
  refine ⟨h0,h1,?_,?_⟩
  · rw [h2,show conj v*(6*c g 3) = (6:ℂ)*(conj v*c g 3) by ring]
    simp [Complex.mul_re]
    ring
  · rw [h3,show conj v*(8*c g 4) = (8:ℂ)*(conj v*c g 4) by ring]
    simp [Complex.mul_re]
    ring

end
end Landau.InverseLogEnergy
