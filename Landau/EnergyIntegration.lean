import Landau.RealFourier
import Landau.EnergySeries
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.Order.Compact

namespace Landau.EnergyIntegration

open Set Metric MeasureTheory intervalIntegral
open scoped BigOperators
noncomputable section

def term (K x y : ℝ) (n : ℕ) : ℝ :=
  x^(n+1)/((n:ℝ)+1)-4*K*y^2*((n:ℝ)+1)*x^n

def majorant (K q Y B : ℝ) (n : ℕ) : ℝ :=
  B*(q^n+4*|K| *Y^2*((n:ℝ)+1)*q^n)

theorem majorant_summable (K q Y B : ℝ) (hq : 0 ≤ q) (hq1 : q < 1) :
    Summable (majorant K q Y B) := by
  have hn : ‖q‖ < 1 := by rwa [Real.norm_eq_abs,abs_of_nonneg hq]
  have hgeo := summable_geometric_of_norm_lt_one hn
  have hlin : Summable (fun n : ℕ => ((n:ℝ)+1)*q^n) := by
    simpa [Nat.choose_one_right,Nat.cast_add] using
      (hasSum_choose_mul_geometric_of_norm_lt_one (𝕜 := ℝ) 1 hn).summable
  have h := (hgeo.add (hlin.mul_left (4*|K| *Y^2))).mul_left B
  convert h using 1
  funext n
  unfold majorant
  ring

/-- A single summable numerical majorant controls every observation
angle and every term, with no truncation of the analytic energy. -/
theorem term_bound (K x y w q Y B : ℝ) (n : ℕ)
    (hx : 0 ≤ x) (hxq : x ≤ q) (hq : q < 1)
    (hy : 0 ≤ y) (hyY : y ≤ Y) (hw : |w| ≤ B) :
    ‖term K x y n*w‖ ≤ majorant K q Y B n := by
  have hq0 : 0 ≤ q := hx.trans hxq
  have hY : 0 ≤ Y := hy.trans hyY
  have hN : 1 ≤ (n:ℝ)+1 := by
    have hn : 0 ≤ (n:ℝ) := by positivity
    linarith
  have hN0 : 0 < (n:ℝ)+1 := by positivity
  have hpow : x^n ≤ q^n := pow_le_pow_left₀ hx hxq n
  have hxp : x^(n+1) ≤ x^n := by
    rw [pow_succ]
    exact mul_le_of_le_one_right (pow_nonneg hx _) (hxq.trans hq.le)
  have h1 : x^(n+1)/((n:ℝ)+1) ≤ q^n := by
    apply (div_le_iff₀ hN0).2
    exact hxp.trans (hpow.trans (by
      calc
        q^n = q^n*1 := by ring
        _ ≤ q^n*((n:ℝ)+1) := mul_le_mul_of_nonneg_left hN (pow_nonneg hq0 _)))
  have hy2 : y^2 ≤ Y^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hyY) (add_nonneg hy hY)]
  have h2 : |4*K*y^2*((n:ℝ)+1)*x^n| ≤ 4*|K| *Y^2*((n:ℝ)+1)*q^n := by
    rw [abs_mul,abs_mul,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤4),
      abs_of_nonneg (sq_nonneg y),abs_of_nonneg hN0.le,abs_of_nonneg (pow_nonneg hx _)]
    gcongr
  have ht : |term K x y n| ≤ q^n+4*|K| *Y^2*((n:ℝ)+1)*q^n := by
    unfold term
    have hh := abs_sub_le (x^(n+1)/((n:ℝ)+1)) 0 (4*K*y^2*((n:ℝ)+1)*x^n)
    rw [sub_zero,zero_sub,abs_neg,abs_of_nonneg (div_nonneg (pow_nonneg hx _) hN0.le)] at hh
    exact hh.trans (add_le_add h1 h2)
  rw [Real.norm_eq_abs,abs_mul]
  unfold majorant
  calc
    _ ≤ (q^n+4*|K| *Y^2*((n:ℝ)+1)*q^n)*B :=
      mul_le_mul ht hw (abs_nonneg _) (by positivity)
    _ = _ := mul_comm _ _

/-- The actual weighted integral of the infinite inverse-lift energy
series is the sum of its weighted integrals. All hypotheses are
compact-circle bounds and continuity, not an assumed interchange. -/
theorem scalar_integrated (K a b q Y B : ℝ) (x y W : ℝ → ℝ)
    (hab : a ≤ b) (hq : 0 ≤ q) (hq1 : q < 1)
    (hx : Continuous x) (hy : Continuous y) (hW : Continuous W)
    (hxb : ∀ t ∈ Icc a b, 0 ≤ x t ∧ x t ≤ q)
    (hyb : ∀ t ∈ Icc a b, 0 < y t ∧ y t ≤ Y)
    (hwb : ∀ t ∈ Icc a b, |W t| ≤ B) :
    HasSum (fun n : ℕ => ∫ t in a..b, term K (x t) (y t) n*W t)
      (∫ t in a..b, (SpectralEnergy.energy K (2*y t/(1-x t))-
        Real.log (2*y t)-K)*W t) := by
  let S := majorant K q Y B
  have hS : Summable S := majorant_summable K q Y B hq hq1
  have hF (n : ℕ) : Continuous (fun t => term K (x t) (y t) n*W t) := by
    unfold term
    fun_prop
  refine intervalIntegral.hasSum_integral_of_dominated_convergence
    (μ := volume) (fun n _ => S n) ?_ ?_ ?_ ?_ ?_
  · intro n
    exact (hF n).aestronglyMeasurable
  · intro n
    exact ae_of_all _ (fun t ht => by
      rw [uIoc_of_le hab] at ht
      have htc : t ∈ Icc a b := ⟨ht.1.le,ht.2⟩
      exact term_bound K (x t) (y t) (W t) q Y B n
        (hxb t htc).1 (hxb t htc).2 hq1 (hyb t htc).1.le (hyb t htc).2 (hwb t htc))
  · exact ae_of_all _ (fun _ _ => hS)
  · exact continuous_const.intervalIntegrable _ _
  · exact ae_of_all _ (fun t ht => by
      rw [uIoc_of_le hab] at ht
      have htc : t ∈ Icc a b := ⟨ht.1.le,ht.2⟩
      have h := EnergySeries.density_energy_hasSum K (x t) (y t)
        (hxb t htc).1 ((hxb t htc).2.trans_lt hq1) (hyb t htc).1
      exact h.mul_right (W t))

/-- The uniform bounds in scalar_integrated follow automatically
from holomorphicity and the genuine local inverse mapping to the
unit disk. In particular compactness gives q strictly less than 1. -/
theorem actual_circle (g : ℂ → ℂ) (a r K : ℝ) (W : ℝ → ℝ)
    (hr : 0 < r) (hra : r < a)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1))
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hW : Continuous W) :
    HasSum (fun n : ℕ => ∫ t in (0:ℝ)..2*Real.pi,
      term K (‖g (circleMap 0 r t)‖^2) ‖deriv g (circleMap 0 r t)‖ n*W t)
      (∫ t in (0:ℝ)..2*Real.pi,
        (SpectralEnergy.energy K
          (2*‖deriv g (circleMap 0 r t)‖/(1-‖g (circleMap 0 r t)‖^2))-
          Real.log (2*‖deriv g (circleMap 0 r t)‖)-K)*W t) := by
  let x : ℝ → ℝ := fun t => ‖g (circleMap 0 r t)‖^2
  let y : ℝ → ℝ := fun t => ‖deriv g (circleMap 0 r t)‖
  have hsub : closedBall (0:ℂ) r ⊆ ball 0 a := closedBall_subset_ball hra
  have hx : Continuous x := (RealFourier.circle_continuous g r hr (hg.mono hsub)).norm.pow 2
  have hy : Continuous y :=
    (RealFourier.circle_continuous (deriv g) r hr ((hg.deriv isOpen_ball).mono hsub)).norm
  have hmem (t : ℝ) : circleMap 0 r t ∈ ball (0:ℂ) a :=
    hsub (circleMap_mem_closedBall 0 hr.le t)
  have hunit (t : ℝ) : ‖g (circleMap 0 r t)‖ < 1 := by
    simpa [mem_ball,dist_zero_right] using hm (hmem t)
  have hxp (t : ℝ) : x t < 1 :=
    DiskSchwarzPick.norm_sq_lt_one _ (hunit t)
  have hyp (t : ℝ) : 0 < y t := norm_pos_iff.mpr (hn _ (hmem t))
  have hAB : (0:ℝ) ≤ 2*Real.pi := by positivity
  have hne : (Icc (0:ℝ) (2*Real.pi)).Nonempty := ⟨0,le_refl _,hAB⟩
  obtain ⟨tq,_htq,hq⟩ := isCompact_Icc.exists_isMaxOn hne hx.continuousOn
  obtain ⟨ty,_hty,hY⟩ := isCompact_Icc.exists_isMaxOn hne hy.continuousOn
  obtain ⟨tw,_htw,hB⟩ := isCompact_Icc.exists_isMaxOn hne hW.abs.continuousOn
  exact scalar_integrated K 0 (2*Real.pi) (x tq) (y ty) |W tw| x y W hAB
    (sq_nonneg _) (hxp tq) hx hy hW
    (fun t ht => ⟨sq_nonneg _,hq ht⟩) (fun t ht => ⟨hyp t,hY ht⟩)
    (fun t ht => hB ht)

end
end Landau.EnergyIntegration
