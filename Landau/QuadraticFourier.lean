import Landau.RealFourier
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.MeasureTheory.Integral.DominatedConvergence

namespace Landau.QuadraticFourier

open Set Metric MeasureTheory intervalIntegral RealFourier
open scoped ComplexConjugate BigOperators
noncomputable section

def X (F : ℂ → ℂ) (r : ℝ) (n : ℕ) : ℂ :=
  (r:ℂ)^n*CauchyCoefficients.coefficient F n

/-- Absolute summability at every strictly interior observation
circle. The uniform geometric bound follows from a larger compact
circle by Cauchy's estimate, not from an assumed numerical tail. -/
theorem absolute (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a)) :
    Summable (fun n => ‖X F r n‖) := by
  let s := (a+r)/2
  have hrs : r < s := by dsimp [s]; linarith
  have hsa : s < a := by dsimp [s]; linarith
  have hs : 0 < s := hr.trans hrs
  have hsub : closedBall (0:ℂ) s ⊆ ball 0 a := closedBall_subset_ball hsa
  have hcont : ContinuousOn (fun z => ‖F z‖) (closedBall 0 s) :=
    (hF.continuousOn.mono hsub).norm
  have hne : (closedBall (0:ℂ) s).Nonempty :=
    ⟨0,mem_closedBall_self hs.le⟩
  obtain ⟨w,_,hw⟩ := (isCompact_closedBall (0:ℂ) s).exists_isMaxOn hne hcont
  let B := ‖F w‖
  have hcl : closure (ball (0:ℂ) s) ⊆ closedBall 0 s :=
    closure_minimal ball_subset_closedBall isClosed_closedBall
  have hdiff : DiffContOnCl ℂ F (ball 0 s) :=
    ⟨hF.mono (ball_subset_ball hsa.le),hF.continuousOn.mono (hcl.trans hsub)⟩
  have hB (z : ℂ) (hz : z ∈ sphere (0:ℂ) s) : ‖F z‖ ≤ B :=
    hw (sphere_subset_closedBall hz)
  have hq : ‖r/s‖ < 1 := by
    rw [Real.norm_eq_abs,abs_of_nonneg (div_nonneg hr.le hs.le)]
    exact (div_lt_one hs).2 hrs
  apply ((summable_geometric_of_norm_lt_one hq).mul_left B).of_norm_bounded
  intro n
  have h := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le n hs hdiff hB
  have hfn : 0 < (n.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos n
  have hcoef : ‖CauchyCoefficients.coefficient F n‖ ≤ B/s^n := by
    unfold CauchyCoefficients.coefficient
    rw [norm_div,Complex.norm_natCast]
    apply (div_le_iff₀ hfn).2
    exact h.trans_eq (by ring)
  rw [Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),X,norm_mul,norm_pow,
    Complex.norm_real,Real.norm_eq_abs,abs_of_pos hr]
  calc
    _ ≤ r^n*(B/s^n) := mul_le_mul_of_nonneg_left hcoef (pow_nonneg hr.le _)
    _ = B*(r^n/s^n) := by ring
    _ = B*(r/s)^n := congrArg (B * ·) (div_pow r s n).symm

theorem series (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a)) (t : ℝ) :
    HasSum (fun n => X F r n*mode n t) (F (circleMap 0 r t)) := by
  have hmem := closedBall_subset_ball hra (circleMap_mem_closedBall (0:ℂ) hr.le t)
  have h := Complex.hasSum_taylorSeries_on_ball hF hmem
  convert h using 1
  funext n
  rw [sub_zero,circle_pow]
  simp only [X,CauchyCoefficients.coefficient,smul_eq_mul,div_eq_mul_inv]
  ring

theorem mode_add (n j : ℕ) (t : ℝ) : mode (n+j) t = mode n t*mode j t := by
  simp [mode,pow_add]

theorem negative_moment (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (hF : DifferentiableOn ℂ F (closedBall 0 r)) (n : ℕ) :
    (∫ t in (0:ℝ)..2*Real.pi, F (circleMap 0 r t)*conj (mode n t)) =
      ((2*Real.pi:ℝ):ℂ)*X F r n := by
  cases n with
  | zero =>
    have h := FourierCauchy.inverse_moment F r hr hF 0
    simpa [mode,X] using h
  | succ n =>
    have h := (mode_moments F r hr hF (n+1) (by omega)).2
    rw [X]
    convert h using 1
    ring

/-- The j-th autocorrelation of a holomorphic function. Expand only
one factor, apply dominated convergence once, and evaluate the
other factor by the already checked Cauchy moment. This bypasses
a double Fourier sum and all rearrangement assumptions. -/
theorem correlation (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (j : ℕ) :
    HasSum (fun n => ((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r (n+j)))
      (∫ t in (0:ℝ)..2*Real.pi,
        F (circleMap 0 r t)*conj (F (circleMap 0 r t))*mode j t) := by
  let A := fun t => F (circleMap 0 r t)
  have hFc : DifferentiableOn ℂ F (closedBall 0 r) :=
    hF.mono (closedBall_subset_ball hra)
  have hA : Continuous A := circle_continuous F r hr hFc
  have hS := absolute F a r hr hra hF
  have hpi : (0:ℝ) ≤ 2*Real.pi := by positivity
  have hne : (Icc (0:ℝ) (2*Real.pi)).Nonempty := ⟨0,le_rfl,hpi⟩
  obtain ⟨w,_,hw⟩ := isCompact_Icc.exists_isMaxOn hne hA.norm.continuousOn
  let B := ‖A w‖
  let f : ℕ → ℝ → ℂ := fun n t => X F r n*mode (n+j) t*conj (A t)
  have hf (n : ℕ) : Continuous (f n) :=
    (continuous_const.mul (mode_continuous (n+j))).mul (Complex.continuous_conj.comp hA)
  have hsum : HasSum (fun n => ∫ t in (0:ℝ)..2*Real.pi, f n t)
      (∫ t in (0:ℝ)..2*Real.pi, A t*conj (A t)*mode j t) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence
      (μ := volume) (fun n _ => ‖X F r n‖*B) ?_ ?_ ?_ ?_ ?_
    · intro n
      exact (hf n).aestronglyMeasurable
    · intro n
      exact ae_of_all _ (fun t ht => by
        rw [uIoc_of_le hpi] at ht
        have htc : t ∈ Icc 0 (2*Real.pi) := ⟨ht.1.le,ht.2⟩
        dsimp only [f]
        rw [norm_mul,norm_mul,mode_norm,mul_one,Complex.norm_conj]
        exact mul_le_mul_of_nonneg_left (hw htc) (norm_nonneg _))
    · exact ae_of_all _ (fun _ _ => hS.mul_right B)
    · exact continuous_const.intervalIntegrable _ _
    · exact ae_of_all _ (fun t _ => by
        have h := (series F a r hr hra hF t).mul_right (conj (A t)*mode j t)
        convert h using 1
        · funext n
          dsimp only [f]
          rw [mode_add]
          ring
        · ring)
  have hterm (n : ℕ) : (∫ t in (0:ℝ)..2*Real.pi, f n t) =
      ((2*Real.pi:ℝ):ℂ)*X F r n*conj (X F r (n+j)) := by
    have he : f n = fun t => X F r n*conj (A t*conj (mode (n+j) t)) := by
      funext t
      dsimp only [f]
      rw [map_mul,Complex.conj_conj]
      ring
    rw [he,intervalIntegral.integral_const_mul]
    have hc : (∫ t in (0:ℝ)..2*Real.pi, conj (A t*conj (mode (n+j) t))) =
        conj (∫ t in (0:ℝ)..2*Real.pi, A t*conj (mode (n+j) t)) := by
      rw [intervalIntegral.integral_of_le hpi,intervalIntegral.integral_of_le hpi]
      exact integral_conj
    rw [hc]
    change X F r n*conj (∫ t in (0:ℝ)..2*Real.pi,
      F (circleMap 0 r t)*conj (mode (n+j) t)) = _
    rw [negative_moment F r hr hFc,map_mul,Complex.conj_ofReal]
    ring
  simpa only [hterm,A] using hsum

end
end Landau.QuadraticFourier
