import Landau.Pair103Sum
import Landau.ActualPair103Bridge
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

namespace Landau.Pair103Completion

open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction
open AnalyticBridge ArchiveProbes ArchivePolar TaylorAlgebra
open scoped ComplexConjugate
noncomputable section

def phase (c : ℝ) : ℂ := Complex.exp ((c:ℂ)*Complex.I)

theorem phase_norm (c : ℝ) : ‖phase c‖ = 1 := by
  exact Complex.norm_exp_ofReal_mul_I c

theorem weight_phase (c t : ℝ) :
    WeightedQuadratic.W 1 (phase c) t = 1+Real.cos (t+c) := by
  have he : phase c*RealFourier.mode 1 t = Complex.exp (((t+c:ℝ):ℂ)*Complex.I) := by
    simp only [phase,RealFourier.mode,pow_one,circleMap_zero,Complex.ofReal_one,one_mul,
      Complex.ofReal_add,add_mul,Complex.exp_add]
    ring
  simp [WeightedQuadratic.W,he,Complex.exp_ofReal_mul_I_re]

theorem period_weighted (e : ℝ → ℝ) (hp : Function.Periodic e (2*Real.pi)) (c : ℝ) :
    Function.Periodic (fun t => e t*(1+Real.cos (t+c))) (2*Real.pi) := by
  intro t
  change e (t+2*Real.pi)*(1+Real.cos (t+2*Real.pi+c)) = _
  rw [hp t,show t+2*Real.pi+c=t+c+2*Real.pi by ring,Real.cos_add_two_pi]

/-- Every orientation-preserving archive coordinate change preserves
the integral, with the corresponding phase on the original circle. -/
theorem shifted (e : ℝ → ℝ) (hp : Function.Periodic e (2*Real.pi)) (c : ℝ) :
    (∫ t in -Real.pi..Real.pi, e (t-c)*(1+Real.cos t)) =
      ∫ t in (0:ℝ)..2*Real.pi, e t*WeightedQuadratic.W 1 (phase c) t := by
  let f : ℝ → ℝ := fun t => e t*(1+Real.cos (t+c))
  calc
    _ = ∫ t in -Real.pi..Real.pi, f (t-c) := by
      congr 1
      funext t
      simp [f]
    _ = ∫ t in -Real.pi-c..Real.pi-c, f t := intervalIntegral.integral_comp_sub_right f c
    _ = ∫ t in (0:ℝ)..2*Real.pi, f t := by
      have h := (period_weighted e hp c).intervalIntegral_add_eq (-Real.pi-c) 0
      rw [show -Real.pi-c+2*Real.pi=Real.pi-c by ring,zero_add] at h
      exact h
    _ = _ := by
      congr 1
      funext t
      simp [f,weight_phase]

/-- Orientation reversal is a genuine change of variables, not a
holomorphic substitution of a conjugated inverse. -/
theorem reflected (e : ℝ → ℝ) (hp : Function.Periodic e (2*Real.pi)) (c : ℝ) :
    (∫ t in -Real.pi..Real.pi, e (c-t)*(1+Real.cos t)) =
      ∫ t in (0:ℝ)..2*Real.pi, e t*WeightedQuadratic.W 1 (phase (-c)) t := by
  let f : ℝ → ℝ := fun t => e t*(1+Real.cos (t+(-c)))
  calc
    _ = ∫ t in -Real.pi..Real.pi, f (c-t) := by
      congr 1
      funext t
      dsimp [f]
      rw [show c-t+(-c)=-t by ring,Real.cos_neg]
    _ = ∫ t in c-Real.pi..c-(-Real.pi), f t := intervalIntegral.integral_comp_sub_left f c
    _ = ∫ t in (0:ℝ)..2*Real.pi, f t := by
      have h := (period_weighted e hp (-c)).intervalIntegral_add_eq (c-Real.pi) 0
      rw [show c-Real.pi+2*Real.pi=c-(-Real.pi) by ring,zero_add] at h
      exact h
    _ = _ := by
      congr 1
      funext t
      simp [f,weight_phase]

theorem star_polar (b t : ℝ) : star (polar b t) = polar b (-t) := by
  change conj (polar b t) = _
  apply Complex.ext
  · rw [Complex.conj_re,polar_re,polar_re,Real.cos_neg]
  · rw [Complex.conj_im,polar_im,polar_im,Real.sin_neg]
    ring

theorem archive_angle {z : PairData} (M : PairModel z) (r t : ℝ) :
    fromArchive M (polar r (t-Real.pi/2)) =
      if M.p.arg < 0 then polar r ((Real.pi+z.h+Real.pi/2)-t)
      else polar r (t-(Real.pi+z.h+Real.pi/2)) := by
  have hrot : star (ArchiveProbes.rotation z) = Complex.exp (((-(Real.pi+z.h):ℝ):ℂ)*Complex.I) := by
    calc
      _ = star (polar 1 (Real.pi+z.h)) := by simp [ArchiveProbes.rotation,polar]
      _ = polar 1 (-(Real.pi+z.h)) := star_polar _ _
      _ = _ := by simp [polar]
  unfold fromArchive
  rw [hrot,rotate_polar]
  split_ifs
  · rw [star_polar]
    congr 1
    ring
  · congr 1
    ring

theorem polar_eq_circle (r t : ℝ) : polar r t = circleMap 0 r t := by
  rw [circleMap_zero]
  rfl

/-- All analytic inputs of the first ordinary terminal come from the
same coherent global covering. No independent metric or inverse is
substituted. The result remains a candidate until kernel verification. -/
theorem actual_cap {z : PairData} (M : PairModel z) (G : CoherentCover.GlobalData M.metric) :
    (∫ t in -Real.pi..Real.pi, SpectralEnergy.energy PairTerminal103.K
      (PairTerminal103.actualRho M t)*(1+Real.cos t)) ≤ 7/5 := by
  have hU := AnalyticBridge.unit_ball M.metric
  obtain ⟨g,hg,hm,hg0,hn,hrho,g1,g2,g3,g4,g5,g6⟩ :=
    ActualInverseJets.actual G 1 (by norm_num) hU
  have hp := PowerMajorants.archiveP_bound g hg0 g1 g2 g3 g4 g5 g6
  let r : ℝ := PairTerminal103.r
  let K : ℝ := PairTerminal103.K
  let e : ℝ → ℝ := fun t => SpectralEnergy.energy K (M.metric.rho (polar r t))
  have hr : r = 9/10 := rfl
  have hK : K = (9/10)^2/(4*22) := by norm_num [K,PairTerminal103.K]
  have hmem (t : ℝ) : polar r t ∈ ball (0:ℂ) 1 := by
    rw [mem_ball,dist_zero_right,polar_norm r t (by rw [hr]; norm_num),hr]
    norm_num
  have hpol : Continuous (fun t => polar r t) := by unfold polar; fun_prop
  have hρ : Continuous (fun t => M.metric.rho (polar r t)) :=
    continuousOn_univ.mp (M.metric.continuous.comp hpol.continuousOn
      (fun t _ => hU (hmem t)))
  have hne (t : ℝ) : M.metric.rho (polar r t) ≠ 0 :=
    ne_of_gt (lt_of_lt_of_le zero_lt_one (M.metric.minimum _ (hU (hmem t))))
  have he : Continuous e := by
    change Continuous (fun t => Real.log (M.metric.rho (polar r t))-
      K*((M.metric.rho (polar r t))^2-1))
    exact (hρ.log hne).sub (continuous_const.mul ((hρ.pow 2).sub continuous_const))
  have hform (t : ℝ) : e t = SpectralEnergy.energy ((9/10)^2/(4*22))
      (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2)) := by
    dsimp [e]
    rw [hK,hrho _ (hmem t),polar_eq_circle,hr]
  have hCont : Continuous (fun t => SpectralEnergy.energy ((9/10)^2/(4*22))
      (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2))) := by
    have hh : (fun t => SpectralEnergy.energy ((9/10)^2/(4*22))
      (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2))) = e :=
      funext (fun t => (hform t).symm)
    rw [hh]
    exact he
  have hcap (v : ℂ) (hv : ‖v‖ ≤ 1) :
      (∫ t in (0:ℝ)..2*Real.pi, e t*WeightedQuadratic.W 1 v t) < 7/5 := by
    simp_rw [hform]
    exact Pair103Sum.integral_cap g 1 (by norm_num) hg hm hg0 hn g1 g2 hp v hv hCont
  have hper : Function.Periodic e (2*Real.pi) := by
    intro t
    change SpectralEnergy.energy K (M.metric.rho (polar r (t+2*Real.pi))) = e t
    rw [show t+2*Real.pi=2*Real.pi+t by ring,polar_period]
    rfl
  let c : ℝ := Real.pi+z.h+Real.pi/2
  by_cases h : M.p.arg < 0
  · have hh (t : ℝ) : SpectralEnergy.energy PairTerminal103.K (PairTerminal103.actualRho M t) =
        e (c-t) := by
      unfold PairTerminal103.actualRho
      rw [archive_angle,ite_eq_left h]
      rfl
    simp_rw [hh]
    rw [reflected e hper c]
    exact (hcap (phase (-c)) (phase_norm _).le).le
  · have hh (t : ℝ) : SpectralEnergy.energy PairTerminal103.K (PairTerminal103.actualRho M t) =
        e (t-c) := by
      unfold PairTerminal103.actualRho
      rw [archive_angle,ite_eq_right h]
      rfl
    simp_rw [hh]
    rw [shifted e hper c]
    exact (hcap (phase c) (phase_norm _).le).le

/-- First genuine archived pair rectangle, with no energy-cap premise.
This declaration must not be reported as a verified result unless
all of its dependencies and the axiom audit pass on one commit. -/
theorem actual_exclusion {z : PairData} (M : PairModel z) (G : CoherentCover.GlobalData M.metric)
    (hs : z.InSlab 0) (hb : z.InRect PairTerminal103.record) : False :=
  PairTerminal103.actual_record_exclusion M hs hb (actual_cap M G)

end
end Landau.Pair103Completion
