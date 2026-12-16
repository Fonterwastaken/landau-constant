import Landau.LocalMetricComparison
import Landau.CuspComparison
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

namespace Landau
namespace LocalCuspLift

open Set Filter Metric CuspComparison SpectralTerminal
open scoped Topology

noncomputable section

/-- Cayley transform normalized at a positive real number A. -/
def cayley (A : ℝ) (v : ℂ) : ℂ := (v-(A:ℂ))/(v+(A:ℂ))

theorem cayley_density (A : ℝ) (v v' : ℂ) (hA : 0 < A) (hv : 0 < v.re) :
    ‖cayley A v‖ < 1 ∧
    2*‖(2*(A:ℂ)*v')/(v+(A:ℂ))^2‖/(1-‖cayley A v‖^2) = ‖v'‖/v.re := by
  have hn : v+(A:ℂ) ≠ 0 := by
    intro he
    have hh := congrArg Complex.re he
    simp at hh
    linarith
  have hp : 0 < ‖v+(A:ℂ)‖ := norm_pos_iff.mpr hn
  have hs : ‖v+(A:ℂ)‖^2-‖v-(A:ℂ)‖^2 = 4*A*v.re := by
    rw [Complex.sq_norm,Complex.sq_norm]
    simp [Complex.normSq_apply]
    ring
  have hlt : ‖v-(A:ℂ)‖ < ‖v+(A:ℂ)‖ := by
    by_contra! h
    have he := mul_nonneg (sub_nonneg.mpr h) (add_nonneg (norm_nonneg _) (norm_nonneg _))
    nlinarith [mul_pos (show 0 < 4*A by positivity) hv]
  constructor
  · rw [cayley,norm_div]
    exact (div_lt_one hp).2 hlt
  · have hden : 1-‖cayley A v‖^2 = 4*A*v.re/‖v+(A:ℂ)‖^2 := by
      rw [cayley,norm_div,div_pow]
      field_simp [hp.ne']
      linarith only [hs]
    rw [hden,norm_div,norm_pow,norm_mul,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hA]
    norm_num
    field_simp [hp.ne',hA.ne',hv.ne']
    ring

theorem cayley_derivative (W : ℂ → ℂ) (A : ℝ) (w d : ℂ)
    (hW : HasDerivAt W d w) (hn : W w+(A:ℂ) ≠ 0) :
    HasDerivAt (fun z => cayley A (W z))
      (2*(A:ℂ)*d/(W w+(A:ℂ))^2) w := by
  have h := (hW.sub_const (A:ℂ)).div (hW.add_const (A:ℂ)) hn
  convert h using 1
  ring

/-- Local logarithm uses a quotient near 1, so it works at every
nonzero w-p, including points on the principal branch cut. -/
def rightMap (p z w : ℂ) : ℂ :=
  (1-Real.log ‖z-p‖ : ℝ) - Complex.log ((w-p)/(z-p))

theorem rightMap_re (p z w : ℂ) (hz : z ≠ p) (hw : w ≠ p) :
    (rightMap p z w).re = 1-Real.log ‖w-p‖ := by
  simp only [rightMap,Complex.sub_re,Complex.ofReal_re,Complex.log_re,norm_div]
  rw [Real.log_div (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hw))
    (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hz))]
  ring

theorem rightMap_at_center (p z : ℂ) (hz : z ≠ p) :
    rightMap p z z = ((1-Real.log ‖z-p‖ : ℝ):ℂ) := by
  simp [rightMap,sub_ne_zero.mpr hz]

theorem rightMap_derivative (p z w : ℂ) (hz : z ≠ p)
    (hw : (w-p)/(z-p) ∈ Complex.slitPlane) :
    HasDerivAt (rightMap p z) (-(w-p)⁻¹) w := by
  have h := ((hasDerivAt_id w).sub_const p).div_const (z-p)
  have hh := (Complex.hasDerivAt_log hw).comp w h
  have hn : w-p ≠ 0 := by
    intro he
    exact Complex.slitPlane_ne_zero hw (by simp [he])
  convert hh.const_sub (((1-Real.log ‖z-p‖ : ℝ):ℂ)) using 1
  simp only [Function.comp_def,one_div,neg_inj]
  field_simp [hn,sub_ne_zero.mpr hz]

/-- At every point strictly inside the punctured unit disk, the
comparison cusp is locally a pullback of the disk metric by a
genuine holomorphic function vanishing at that point. -/
theorem local_cusp (p z : ℂ) (hz : z ≠ p) (hz1 : ‖z-p‖ < 1) :
    ∃ h : ℂ → ℂ, h z = 0 ∧
      (∀ᶠ w in 𝓝 z, DifferentiableAt ℂ h w ∧ ‖h w‖ < 1 ∧
        deriv h w ≠ 0 ∧ sigma p w = 2*‖deriv h w‖/(1-‖h w‖^2)) := by
  let A := 1-Real.log ‖z-p‖
  have hA : 0 < A := by dsimp [A]; linarith [Real.log_neg (norm_pos_iff.mpr (sub_ne_zero.mpr hz)) hz1]
  let W := rightMap p z
  let h : ℂ → ℂ := fun w => cayley A (W w)
  have hWz : W z = (A:ℂ) := rightMap_at_center p z hz
  have h0 : h z = 0 := by simp [h,cayley,hWz]
  refine ⟨h,h0,?_⟩
  have hq : Continuous (fun w : ℂ => (w-p)/(z-p)) := by fun_prop
  have hslit : (z-p)/(z-p) ∈ Complex.slitPlane := by
    rw [div_self (sub_ne_zero.mpr hz)]
    simp [Complex.slitPlane]
  have hs : ∀ᶠ w in 𝓝 z, (w-p)/(z-p) ∈ Complex.slitPlane :=
    hq.continuousAt.eventually (Complex.isOpen_slitPlane.mem_nhds hslit)
  have hc : Continuous (fun w : ℂ => ‖w-p‖) := by fun_prop
  have hlt : ∀ᶠ w in 𝓝 z, ‖w-p‖ < 1 :=
    hc.continuousAt.eventually (Iio_mem_nhds hz1)
  filter_upwards [hs,hlt] with w hw hw1
  have hwn : w ≠ p := by
    intro he
    exact Complex.slitPlane_ne_zero hw (by simp [he])
  have hd : 0 < ‖w-p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hwn)
  have hRe : 0 < (W w).re := by
    change 0 < (rightMap p z w).re
    rw [rightMap_re p z w hz hwn]
    linarith [Real.log_neg hd hw1]
  have hden : W w+(A:ℂ) ≠ 0 := by
    intro he
    have hh := congrArg Complex.re he
    simp at hh
    linarith
  have hD := cayley_derivative W A w (-(w-p)⁻¹) (rightMap_derivative p z w hz hw) hden
  have hD' : HasDerivAt h (2*(A:ℂ)*(-(w-p)⁻¹)/(W w+(A:ℂ))^2) w := hD
  have haC : (A:ℂ) ≠ 0 := by exact_mod_cast hA.ne'
  have hn : deriv h w ≠ 0 := by
    rw [hD'.deriv]
    exact div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) haC)
      (neg_ne_zero.mpr (inv_ne_zero (sub_ne_zero.mpr hwn)))) (pow_ne_zero _ hden)
  obtain ⟨hmap,hmetric⟩ := cayley_density A (W w) (-(w-p)⁻¹) hA hRe
  refine ⟨hD'.differentiableAt,hmap,hn,?_⟩
  rw [hD'.deriv]
  change sigma p w = 2*‖2*(A:ℂ)*(-(w-p)⁻¹)/(W w+(A:ℂ))^2‖/(1-‖cayley A (W w)‖^2)
  rw [hmetric]
  change (distanceCusp p w)⁻¹ = ‖-(w-p)⁻¹‖/(rightMap p z w).re
  rw [rightMap_re p z w hz hwn,norm_neg,norm_inv]
  unfold distanceCusp cusp
  ring

end
end LocalCuspLift
end Landau
