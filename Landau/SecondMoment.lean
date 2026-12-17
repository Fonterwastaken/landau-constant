import Landau.TaylorSubstitution
import Landau.ArchivedAnalyticCaps
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace Landau.SecondMoment

open Set Metric Filter TaylorAlgebra
open scoped Topology
noncomputable section

/-- The factor 1, rather than the coarse Fourier factor 2, comes
from evaluating the first nonzero quadratic term along its maximizing
ray. The normalized logarithmic envelope controls that ray. -/
theorem quadratic_cap (L : ℂ → ℂ) (h : ArchivedAnalyticCaps.Envelope L)
    (h0 : L 0 = 0) (h1 : deriv L 0 = 0) :
    ‖c L 2‖ ≤ 1 := by
  have hz0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  have ha : AnalyticAt ℂ L 0 :=
    h.1.analyticAt (isOpen_ball.mem_nhds hz0)
  obtain ⟨R,hR,he⟩ := ha.exists_eq_sum_add_pow_mul 3
  have hpoly (z : ℂ) : L z = c L 2*z^2+z^3*R z := by
    rw [he z]
    simp only [Finset.sum_range_succ,Finset.sum_range_zero,zero_add,
      smul_eq_mul,iteratedDeriv_zero,iteratedDeriv_succ, Nat.factorial_zero,
      Nat.factorial_one,Nat.cast_one,pow_zero,div_one,pow_one,h0,mul_zero,
      add_zero,h1]
    unfold c CauchyCoefficients.coefficient
    norm_num [iteratedDeriv_succ]
    ring
  let a := c L 2
  let v : ℂ := Complex.exp (((-a.arg/2:ℝ):ℂ)*Complex.I)
  have hv : ‖v‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have hva : a*v^2 = (‖a‖:ℂ) := by
    have hh := Complex.norm_mul_exp_arg_mul_I a
    calc
      a*v^2 = ((‖a‖:ℂ)*Complex.exp ((a.arg:ℂ)*Complex.I))*v^2 := by rw [hh]
      _ = (‖a‖:ℂ) := by
        dsimp [v]
        rw [pow_two]
        calc
          _ = (‖a‖:ℂ)*Complex.exp ((a.arg:ℂ)*Complex.I+
            (((-a.arg/2:ℝ):ℂ)*Complex.I)+(((-a.arg/2:ℝ):ℂ)*Complex.I)) := by
              rw [Complex.exp_add,Complex.exp_add]
              ring
          _ = _ := by
            rw [show (a.arg:ℂ)*Complex.I+
              (((-a.arg/2:ℝ):ℂ)*Complex.I)+(((-a.arg/2:ℝ):ℂ)*Complex.I)=0 by push_cast; ring]
            simp
  let B : ℝ → ℝ := fun t => (v^3*R ((t:ℂ)*v)).re
  have hB : ContinuousAt B 0 := by
    have hc : ContinuousAt (fun t : ℝ => (t:ℂ)*v) 0 :=
      Complex.continuous_ofReal.continuousAt.mul continuousAt_const
    have hr : ContinuousAt R ((fun t : ℝ => (t:ℂ)*v) 0) := by
      simpa using hR.continuousAt
    have hcomp : ContinuousAt (fun t : ℝ => R ((t:ℂ)*v)) 0 :=
      ContinuousAt.comp (f := fun t : ℝ => (t:ℂ)*v) hr hc
    exact Complex.continuous_re.continuousAt.comp
      (continuousAt_const.mul hcomp)
  have hbound : ∀ t : ℝ, 0 < t → t < 1 →
      ‖a‖+t*B t ≤ 1/(1-t^2) := by
    intro t ht ht1
    have hnorm : ‖(t:ℂ)*v‖ = t := by
      rw [norm_mul,hv,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_of_pos ht]
    have hm : (t:ℂ)*v ∈ ball (0:ℂ) 1 := by
      rw [mem_ball,dist_zero_right,hnorm]
      exact ht1
    have hcap := h.2.2 _ hm
    rw [hnorm,hpoly] at hcap
    have he' : (a*((t:ℂ)*v)^2+((t:ℂ)*v)^3*R ((t:ℂ)*v)).re =
        t^2*(‖a‖+t*B t) := by
      rw [show a*((t:ℂ)*v)^2 = (t:ℂ)^2*(a*v^2) by ring,hva]
      rw [show ((t:ℂ)*v)^3*R ((t:ℂ)*v) =
        (t:ℂ)^3*(v^3*R ((t:ℂ)*v)) by ring]
      rw [Complex.add_re,← Complex.ofReal_pow,← Complex.ofReal_pow]
      simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,B]
      ring
    change (a*((t:ℂ)*v)^2+((t:ℂ)*v)^3*R ((t:ℂ)*v)).re ≤ _ at hcap
    rw [he'] at hcap
    have hd : 0 < 1-t^2 := by nlinarith
    have hl := Real.log_le_sub_one_of_pos (inv_pos.mpr hd)
    rw [Real.log_inv] at hl
    have hfrac : (1-t^2)⁻¹-1 = t^2*(1/(1-t^2)) := by
      field_simp [hd.ne']
      ring
    rw [hfrac] at hl
    exact (mul_le_mul_iff_left₀ (sq_pos_of_pos ht)).mp (by simpa only [mul_comm] using hcap.trans hl)
  have hlim1 : Tendsto (fun t : ℝ => ‖a‖+t*B t) (𝓝[>] 0) (𝓝 ‖a‖) := by
    have hc : ContinuousAt (fun t : ℝ => ‖a‖+t*B t) 0 :=
      continuousAt_const.add (continuousAt_id.mul hB)
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  have hlim2 : Tendsto (fun t : ℝ => 1/(1-t^2)) (𝓝[>] 0) (𝓝 (1:ℝ)) := by
    have hc : ContinuousAt (fun t : ℝ => 1/(1-t^2)) 0 := by fun_prop (disch := norm_num)
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  apply le_of_tendsto_of_tendsto hlim1 hlim2
  filter_upwards [self_mem_nhdsWithin,
    nhdsWithin_le_nhds (Iio_mem_nhds (show (0:ℝ)<1 by norm_num))] with t ht ht1
  exact hbound t ht ht1

end
end Landau.SecondMoment
