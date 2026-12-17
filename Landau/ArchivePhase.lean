import Landau.ActualPairPanels
import Landau.WeightedQuadratic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

namespace Landau.ArchivePhase

open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction
open AnalyticBridge ArchivePolar ArchiveProbes ActualPairPanels RealFourier WeightedQuadratic
open scoped ComplexConjugate
noncomputable section

/-- All frequencies use the original complex phase convention.
A ArchiveProbes.rotation or reflection changes the phase but never its norm. -/
theorem mode_exp (j : ℕ) (t : ℝ) :
    mode j t = Complex.exp (((j:ℂ)*(t:ℂ))*Complex.I) := by
  unfold mode
  rw [circleMap_zero]
  simp only [Complex.ofReal_one,one_mul]
  rw [← Complex.exp_nat_mul]
  congr 1
  ring

theorem mode_add (j : ℕ) (s t : ℝ) :
    mode j (s+t) = mode j s*mode j t := by
  rw [mode_exp,mode_exp,mode_exp,←Complex.exp_add]
  congr 1
  push_cast
  ring

theorem mode_neg (j : ℕ) (t : ℝ) :
    mode j (-t) = conj (mode j t) := by
  rw [mode_exp,mode_exp,←Complex.exp_conj]
  congr 1
  simp [map_mul]

theorem mode_period (j : ℕ) (t : ℝ) :
    mode j (t+2*Real.pi) = mode j t := by
  rw [mode_add]
  have h : mode j (2*Real.pi)=1 := by
    unfold mode
    rw [circleMap_zero]
    norm_num [Complex.ofReal_mul,Complex.exp_two_pi_mul_I]
  rw [h,mul_one]

theorem weight_add (j : ℕ) (v : ℂ) (s t : ℝ) :
    W j v (s+t) = W j (v*mode j s) t := by
  by_cases hj : j=0
  · simp [W,hj]
  · simp only [W,hj,ite_false,mode_add,mul_assoc]

theorem weight_reflect (j : ℕ) (v : ℂ) (s t : ℝ) :
    W j v (s-t) = W j (conj (v*mode j s)) t := by
  by_cases hj : j=0
  · simp [W,hj]
  · rw [sub_eq_add_neg,weight_add]
    simp only [W,hj,ite_false,mode_neg]
    congr 1
    have hh := Complex.conj_re ((v*mode j s)*conj (mode j t))
    rw [map_mul,Complex.conj_conj] at hh
    exact hh.symm

theorem weight_period (j : ℕ) (v : ℂ) :
    Function.Periodic (W j v) (2*Real.pi) := by
  intro t
  by_cases hj : j=0
  · simp [W,hj]
  · simp [W,hj,mode_period]

theorem shifted (e : ℝ → ℝ) (hp : Function.Periodic e (2*Real.pi))
    (l c : ℝ) (j : ℕ) (v : ℂ) :
    (∫ t in l..l+2*Real.pi, e (t-c)*W j v t) =
      ∫ t in (0:ℝ)..2*Real.pi, e t*W j (v*mode j c) t := by
  let f : ℝ → ℝ := fun t => e t*W j (v*mode j c) t
  have hf : Function.Periodic f (2*Real.pi) := by
    intro t
    change e (t+2*Real.pi)*W j (v*mode j c) (t+2*Real.pi) =
      e t*W j (v*mode j c) t
    rw [hp t,weight_period j (v*mode j c) t]
  calc
    _ = ∫ t in l..l+2*Real.pi, f (t-c) := by
      congr 1
      funext t
      dsimp [f]
      rw [←weight_add,show c+(t-c)=t by ring]
    _ = ∫ t in l-c..l+2*Real.pi-c, f t :=
      intervalIntegral.integral_comp_sub_right f c
    _ = _ := by
      have h := hf.intervalIntegral_add_eq (l-c) 0
      rw [show l-c+2*Real.pi=l+2*Real.pi-c by ring,zero_add] at h
      exact h

theorem reflected (e : ℝ → ℝ) (hp : Function.Periodic e (2*Real.pi))
    (l c : ℝ) (j : ℕ) (v : ℂ) :
    (∫ t in l..l+2*Real.pi, e (c-t)*W j v t) =
      ∫ t in (0:ℝ)..2*Real.pi, e t*W j (conj (v*mode j c)) t := by
  let f : ℝ → ℝ := fun t => e t*W j (conj (v*mode j c)) t
  have hf : Function.Periodic f (2*Real.pi) := by
    intro t
    change e (t+2*Real.pi)*W j (conj (v*mode j c)) (t+2*Real.pi) =
      e t*W j (conj (v*mode j c)) t
    rw [hp t,weight_period j (conj (v*mode j c)) t]
  calc
    _ = ∫ t in l..l+2*Real.pi, f (c-t) := by
      congr 1
      funext t
      dsimp [f]
      rw [←weight_reflect,show c-(c-t)=t by ring]
    _ = ∫ t in c-(l+2*Real.pi)..c-l, f t :=
      intervalIntegral.integral_comp_sub_left f c
    _ = _ := by
      have h := hf.intervalIntegral_add_eq (c-(l+2*Real.pi)) 0
      rw [show c-(l+2*Real.pi)+2*Real.pi=c-l by ring,zero_add] at h
      exact h

theorem star_polar (r t : ℝ) : star (polar r t) = polar r (-t) := by
  change conj (polar r t) = _
  apply Complex.ext
  · rw [Complex.conj_re,polar_re,polar_re,Real.cos_neg]
  · rw [Complex.conj_im,polar_im,polar_im,Real.sin_neg]
    ring

theorem archive_angle {z : PairData} (M : PairModel z) (r t : ℝ) :
    fromArchive M (polar r t) =
      if M.p.arg < 0 then polar r ((Real.pi+z.h)-t)
      else polar r (t-(Real.pi+z.h)) := by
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

def original {z : PairData} (M : PairModel z) (r K : ℝ) (t : ℝ) : ℝ :=
  SpectralEnergy.energy K (M.metric.rho (polar r t))

theorem original_period {z : PairData} (M : PairModel z) (r K : ℝ) :
    Function.Periodic (original M r K) (2*Real.pi) := by
  intro t
  unfold original
  rw [show t+2*Real.pi=2*Real.pi+t by ring,polar_period]

/-- Every checked cap on the actual original circle remains valid
in archive coordinates for all unit phases and any full period.
In particular, no extra analytic inequality is needed for reflection. -/
theorem archive_cap {z : PairData} (M : PairModel z) (r K T l : ℝ)
    (j : ℕ) (v : ℂ) (hv : ‖v‖ ≤ 1)
    (hcap : ∀ w : ℂ, ‖w‖ ≤ 1 →
      (∫ t in (0:ℝ)..2*Real.pi, original M r K t*W j w t) ≤ T) :
    (∫ t in l..l+2*Real.pi, observation M r K t*W j v t) ≤ T := by
  let c : ℝ := Real.pi+z.h
  have hper := original_period M r K
  by_cases h : M.p.arg < 0
  · have hh (t : ℝ) : observation M r K t = original M r K (c-t) := by
      unfold observation original
      rw [archive_angle,ite_eq_left h]
    simp_rw [hh]
    rw [reflected _ hper l c j v]
    apply hcap
    rwa [Complex.norm_conj,norm_mul,mode_norm,mul_one]
  · have hh (t : ℝ) : observation M r K t = original M r K (t-c) := by
      unfold observation original
      rw [archive_angle,ite_eq_right h]
    simp_rw [hh]
    rw [shifted _ hper l c j v]
    apply hcap
    rwa [norm_mul,mode_norm,mul_one]

/-- Convert the real cosine/sine maximizing phase to the complex
Fourier phase, using c-i*s (not c+i*s). -/
theorem real_phase (j : ℕ) (hj : 0 < j) (c s t : ℝ) :
    W j ((c:ℂ)-(s:ℂ)*Complex.I) t =
      TerminalPanels.phaseWeight (fun u => Real.cos ((j:ℝ)*u))
        (fun u => Real.sin ((j:ℝ)*u)) c s t := by
  have hmode : mode j t = Complex.exp ((((j:ℝ)*t:ℝ):ℂ)*Complex.I) := by
    rw [mode_exp]
    push_cast
    rfl
  have hre : (mode j t).re = Real.cos ((j:ℝ)*t) := by
    rw [hmode,Complex.exp_ofReal_mul_I_re]
  have him : (mode j t).im = Real.sin ((j:ℝ)*t) := by
    rw [hmode,Complex.exp_ofReal_mul_I_im]
  simp only [W,show j≠0 by omega,ite_false,TerminalPanels.phaseWeight,
    Complex.mul_re,Complex.mul_im,Complex.sub_re,Complex.sub_im,
    Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,
    mul_zero,sub_zero,add_zero,mul_one,hre,him]
  ring

theorem real_phase_norm (c s : ℝ) (h : c^2+s^2=1) :
    ‖(c:ℂ)-(s:ℂ)*Complex.I‖ ≤ 1 := by
  have hsq := Complex.sq_norm ((c:ℂ)-(s:ℂ)*Complex.I)
  simp [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im] at hsq
  nlinarith [norm_nonneg ((c:ℂ)-(s:ℂ)*Complex.I)]

end
end Landau.ArchivePhase
