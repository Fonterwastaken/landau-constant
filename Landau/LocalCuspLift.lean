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
    have he := mul_nonneg (sub_nonneg.mpr h) (add_nonneg (norm_nonneg (v-(A:ℂ))) (norm_nonneg (v+(A:ℂ))))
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
  · funext x
    change (W x-(A:ℂ))/(W x+(A:ℂ)) = _
    rfl
  · ring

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
  · rfl
  · field_simp [hn,sub_ne_zero.mpr hz]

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
  rw [mul_inv_rev, div_eq_mul_inv, mul_comm]

/-- Cusp comparison without any curvature or Laplacian premise. -/
theorem compare_cusp_local (U : Set ℂ) (rho : ℂ → ℝ) (p : ℂ)
    (hU : IsOpen U) (hp : p ∉ U)
    (hmin : ∀ w ∈ U, 1 ≤ rho w) (hcont : ContinuousOn rho U)
    (hboundary : ∀ z ∈ closure U, z ∉ U → ∀ C : ℝ,
      ∀ᶠ w in 𝓝 z, w ∈ U → C < rho w)
    (D : ℝ) (hD : 1 < D)
    (hlog : ∀ w ∈ U, ‖w-p‖ < 1 →
      (‖w-p‖*Real.log (D/‖w-p‖))⁻¹ ≤ rho w)
    (hlifts : ∀ z ∈ U, LocalMetricComparison.ChartAt rho z) :
    ∀ w ∈ U, (H ‖w-p‖)⁻¹ ≤ rho w := by
  let V := U ∩ ball p 1
  have hV : IsOpen V := hU.inter isOpen_ball
  have hB : Bornology.IsBounded V := isBounded_ball.subset inter_subset_right
  have hr : ∀ z ∈ V, 0 < rho z := fun z hz => by linarith [hmin z hz.1]
  have hs : ∀ z ∈ V, 0 < sigma p z := by
    intro z hz
    have hn : z ≠ p := fun he => hp (he ▸ hz.1)
    exact inv_pos.mpr (cusp_pos _ (norm_pos_iff.mpr (sub_ne_zero.mpr hn))
      (by have hh := mem_ball.mp hz.2; rw [dist_eq_norm] at hh; exact hh.le))
  have hf : ContinuousOn (fun z => Real.log (rho z / sigma p z)) V := by
    intro z hz
    have hn : z ≠ p := fun he => hp (he ▸ hz.1)
    have hc := (hcont z hz.1).continuousAt (hU.mem_nhds hz.1)
    have hsig : ContinuousAt (sigma p) z :=
      (distanceCusp_continuousAt p z hn).inv₀ (by
        have h := hs z hz
        exact fun he => by simp [sigma,he] at h)
    have hpos : 0 < rho z / sigma p z := div_pos (hr z hz) (hs z hz)
    exact ((Real.continuousAt_log hpos.ne').comp_of_eq (hc.div hsig (hs z hz).ne') rfl).continuousWithinAt
  have hbd : ∀ C : ℝ, C < 0 → ∀ z ∈ closure V, z ∉ V →
      ∀ᶠ w in 𝓝 z, w ∈ V → C < Real.log (rho w / sigma p w) := by
    intro C hC z hz hzV
    by_cases hzp : z = p
    · subst z
      exact puncture_boundary U rho p hp D hD hlog C hC
    have hzU : z ∈ closure U := closure_mono inter_subset_left hz
    have hzball : z ∈ closedBall p 1 :=
      closure_minimal (inter_subset_right.trans ball_subset_closedBall) isClosed_closedBall hz
    have hzd : 0 < ‖z-p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hzp)
    have hzd1 : ‖z-p‖ ≤ 1 := by simpa [mem_closedBall,dist_eq_norm] using hzball
    have hcz : 0 < distanceCusp p z := cusp_pos _ hzd hzd1
    have hcd := distanceCusp_continuousAt p z hzp
    by_cases hzU' : z ∈ U
    · have hnot : z ∉ ball p 1 := fun hh => hzV ⟨hzU',hh⟩
      have hge : 1 ≤ ‖z-p‖ := by
        by_contra! h
        exact hnot (by simpa [mem_ball,dist_eq_norm] using h)
      have he : distanceCusp p z = 1 := by
        have hh : ‖z-p‖ = 1 := le_antisymm hzd1 hge
        simp [distanceCusp,cusp,hh]
      have hR : 0 < rho z*distanceCusp p z := by rw [he,mul_one]; linarith [hmin z hzU']
      have hfc : ContinuousAt (fun w => Real.log (rho w*distanceCusp p w)) z :=
        (Real.continuousAt_log hR.ne').comp_of_eq
          (((hcont z hzU').continuousAt (hU.mem_nhds hzU')).mul hcd) rfl
      have hC' : C < Real.log (rho z*distanceCusp p z) := by
        rw [he,mul_one]
        exact hC.trans_le (Real.log_nonneg (hmin z hzU'))
      filter_upwards [hfc.eventually (Ioi_mem_nhds hC')] with w hw _
      simpa only [sigma,div_inv_eq_mul] using hw
    · let A := distanceCusp p z/2
      have hA : 0 < A := by dsimp [A]; linarith
      have hAc : A < distanceCusp p z := by dsimp [A]; linarith
      filter_upwards [hcd.eventually (Ioi_mem_nhds hAc),
        hboundary z hzU hzU' A⁻¹] with w hw hwr hwV
      have h1 := mul_lt_mul_of_pos_right (hwr hwV.1) hA
      rw [inv_mul_cancel₀ hA.ne'] at h1
      have h2 := mul_le_mul_of_nonneg_left (show A ≤ distanceCusp p w from hw.le)
        (show 0 ≤ rho w by linarith [hmin w hwV.1])
      have h3 : 1 ≤ rho w / sigma p w := by
        simp only [sigma,div_inv_eq_mul]
        exact h1.le.trans h2
      exact hC.trans_le (Real.log_nonneg h3)
  have hcharts : ∀ z ∈ V, LocalMetricComparison.ChartAt rho z ∧
      LocalMetricComparison.ChartAt (sigma p) z := by
    intro z hz
    refine ⟨hlifts z hz.1,?_⟩
    exact local_cusp p z (fun he => hp (he ▸ hz.1)) (by simpa [mem_ball,dist_eq_norm] using hz.2)
  have h := LocalMetricComparison.compare V rho (sigma p) hV hB hr hs hf hbd hcharts
  intro w hw
  by_cases hd : ‖w-p‖ < 1
  · have hh : w ∈ V := ⟨hw,by simpa [mem_ball,dist_eq_norm] using hd⟩
    simpa [H,hd,sigma,distanceCusp] using h w hh
  · simpa [H,hd] using hmin w hw

end
end LocalCuspLift
end Landau
