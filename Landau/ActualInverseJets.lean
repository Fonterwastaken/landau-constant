import Landau.CoverPhase
import Landau.SecondMoment

namespace Landau.ActualInverseJets

open Set Metric Filter TaylorAlgebra TaylorSubstitution CoherentCover
open scoped BigOperators Topology
noncomputable section

/-- All six covering coefficients follow from the logarithmic
differential equation. In particular there is no separate formal
exponential substituted in place of the analytic logarithm. -/
theorem covering_coefficients (F L : ℂ → ℂ)
    (hF : DifferentiableOn ℂ F (ball 0 1))
    (hL : DifferentiableOn ℂ L (ball 0 1))
    (hF1 : deriv F 0 = 2) (hL1 : deriv L 0 = 0)
    (he : ∀ z ∈ ball (0:ℂ) 1, deriv F z = 2*Complex.exp (L z)) :
    c F 1 = 2 ∧ c F 2 = 0 ∧ c F 3 = 2*c L 2/3 ∧
    c F 4 = c L 3/2 ∧ c F 5 = (c L 2)^2/5+2*c L 4/5 ∧
    c F 6 = (c L 2*c L 3+c L 5)/3 := by
  let A := deriv F
  have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  have hA := hF.deriv isOpen_ball
  have hAa : AnalyticAt ℂ A 0 :=
    hA.analyticAt (isOpen_ball.mem_nhds h0)
  have hLa : AnalyticAt ℂ (deriv L) 0 :=
    (hL.deriv isOpen_ball).analyticAt (isOpen_ball.mem_nhds h0)
  have hde : deriv A =ᶠ[𝓝 0] (deriv L)*A := by
    filter_upwards [isOpen_ball.mem_nhds h0] with z hz
    have hh : A =ᶠ[𝓝 z] (fun w => 2*Complex.exp (L w)) := by
      filter_upwards [isOpen_ball.mem_nhds hz] with w hw
      exact he w hw
    have hd := (((hL.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt.cexp).const_mul (2:ℂ)).deriv
    rw [hh.deriv_eq,hd]
    change 2*(Complex.exp (L z)*deriv L z) = deriv L z*deriv F z
    rw [he z hz]
    ring
  have a0 : c A 0 = 2 := by rw [coefficient_zero]; exact hF1
  have l1 : c L 1 = 0 := by rwa [coefficient_one]
  have a1 : c A 1 = 0 := by
    have h := log_recurrence A L hAa hLa hde 0
    norm_num [Finset.sum_range_succ,a0,l1] at h
    exact h
  have a2 : c A 2 = 2*c L 2 := by
    have h := log_recurrence A L hAa hLa hde 1
    norm_num [Finset.sum_range_succ,a0,a1,l1] at h
    linear_combination h/2
  have a3 : c A 3 = 2*c L 3 := by
    have h := log_recurrence A L hAa hLa hde 2
    norm_num [Finset.sum_range_succ,a0,a1,a2,l1] at h
    linear_combination h/3
  have a4 : c A 4 = (c L 2)^2+2*c L 4 := by
    have h := log_recurrence A L hAa hLa hde 3
    norm_num [Finset.sum_range_succ,a0,a1,a2,a3,l1] at h
    linear_combination h/4
  have a5 : c A 5 = 2*c L 2*c L 3+2*c L 5 := by
    have h := log_recurrence A L hAa hLa hde 4
    norm_num [Finset.sum_range_succ,a0,a1,a2,a3,a4,l1] at h
    linear_combination h/5
  have d1 := derivative F 1
  have d2 := derivative F 2
  have d3 := derivative F 3
  have d4 := derivative F 4
  have d5 := derivative F 5
  change c A 1 = _ at d1
  change c A 2 = _ at d2
  change c A 3 = _ at d3
  change c A 4 = _ at d4
  change c A 5 = _ at d5
  rw [a1] at d1
  rw [a2] at d2
  rw [a3] at d3
  rw [a4] at d4
  rw [a5] at d5
  norm_num at d1 d2 d3 d4 d5
  refine ⟨by rwa [coefficient_one],?_,?_,?_,?_,?_⟩
  · exact d1
  · linear_combination -d2/3
  · linear_combination -d3/4
  · linear_combination -d4/5
  · linear_combination -d5/6

/-- The actual local inverse inherits the coefficients of the
already kernel-checked formal inverse, with no Taylor assumptions. -/
theorem inverse_formula (F g L : ℂ → ℂ) (a : ℝ) (ha : 0 < a)
    (hF : DifferentiableOn ℂ F (ball 0 1))
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hL : DifferentiableOn ℂ L (ball 0 1))
    (hF0 : F 0 = 0) (hg0 : g 0 = 0)
    (hF1 : deriv F 0 = 2) (hL1 : deriv L 0 = 0)
    (he : ∀ z ∈ ball (0:ℂ) 1, deriv F z = 2*Complex.exp (L z))
    (hi : EqOn (F ∘ g) id (ball 0 a)) :
    c g 1 = 1/2 ∧ c g 2 = 0 ∧ 8*c g 3 = -c L 2/3 ∧
      16*c g 4 = -c L 3/4 ∧
      32*c g 5 = 7*(c L 2)^2/30-c L 4/5 ∧
      64*c g 6 = 5*c L 2*c L 3/12-c L 5/6 := by
  have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  have h0a : (0:ℂ) ∈ ball 0 a := mem_ball_self ha
  have hfA := hF.analyticAt (isOpen_ball.mem_nhds h0)
  have hgA := hg.analyticAt (isOpen_ball.mem_nhds h0a)
  have hInv : F ∘ g =ᶠ[𝓝 0] id := by
    filter_upwards [isOpen_ball.mem_nhds h0a] with w hw
    exact hi hw
  have hFd : HasDerivAt F (deriv F 0) (g 0) := by
    rw [hg0]
    exact (hF.differentiableAt (isOpen_ball.mem_nhds h0)).hasDerivAt
  have hprod := (hFd.comp 0
    (hg.differentiableAt (isOpen_ball.mem_nhds h0a)).hasDerivAt).deriv
  rw [hInv.deriv_eq,hF1,deriv_id] at hprod
  have hg1 : c g 1 = 1/2 := by
    rw [coefficient_one]
    linear_combination -hprod/2
  obtain ⟨f1,f2,f3,f4,f5,f6⟩ := covering_coefficients F L hF hL hF1 hL1 he
  have gzero : (jet g).constantCoeff = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,jet_coeff,coefficient_zero,hg0]
  have fzero : (jet F).constantCoeff = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,jet_coeff,coefficient_zero,hF0]
  have h := InverseJets.inverse_coefficients (jet F) (jet g)
    (c L 2) (c L 3) (c L 4) (c L 5) gzero (by simpa using hg1) fzero
    (by simpa using f1) (by simpa using f2) (by simpa using f3)
    (by simpa using f4) (by simpa using f5) (by simpa using f6)
    (inverse_subst F g hfA hgA hg0 hInv)
  exact ⟨hg1,by simpa using h⟩

/-- Sharp scalar majorants on the actual analytic inverse. -/
theorem majorants (g L : ℂ → ℂ)
    (h2 : ‖c L 2‖ ≤ 1) (h3 : ‖c L 3‖ ≤ 2893/1000)
    (h4 : ‖c L 4‖ ≤ 3966/1000) (h5 : ‖c L 5‖ ≤ 4721/1000)
    (h3g : 8*c g 3 = -c L 2/3)
    (h4g : 16*c g 4 = -c L 3/4)
    (h5g : 32*c g 5 = 7*(c L 2)^2/30-c L 4/5)
    (h6g : 64*c g 6 = 5*c L 2*c L 3/12-c L 5/6) :
    ‖c g 3‖ ≤ 1/24 ∧ ‖c g 4‖ ≤ 2893/64000 ∧
    ‖c g 5‖ ≤ (7/30+3966/5000)/32 ∧
    ‖c g 6‖ ≤ (5/12*(2893/1000)+4721/6000)/64 := by
  have a := congrArg norm h3g
  have b := congrArg norm h4g
  simp only [norm_mul,norm_div,norm_neg] at a b
  norm_num at a b
  have d := congrArg norm h5g
  have e := congrArg norm h6g
  have ds := norm_sub_le (7*(c L 2)^2/30) (c L 4/5)
  have es := norm_sub_le (5*c L 2*c L 3/12) (c L 5/6)
  simp only [norm_mul,norm_div,norm_pow] at ds es d e
  norm_num at ds es d e
  have hsq : ‖c L 2‖^2 ≤ 1 := by
    nlinarith [mul_nonneg (norm_nonneg (c L 2)) (sub_nonneg.mpr h2)]
  have hp : ‖c L 2‖*‖c L 3‖ ≤ 2893/1000 := by
    calc
      _ ≤ 1*‖c L 3‖ := mul_le_mul_of_nonneg_right h2 (norm_nonneg _)
      _ ≤ _ := by linarith
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

/-- End-to-end inverse coefficient majorants on the same density
that is used by every archived geometric witness. -/
theorem actual {U : Set ℂ} {M : AnalyticBridge.MetricData U}
    (G : GlobalData M) (a : ℝ) (ha : 0 < a)
    (hb : ball (0:ℂ) a ⊆ U) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 a) ∧
      MapsTo g (ball 0 a) (ball 0 1) ∧ g 0 = 0 ∧
      (∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball (0:ℂ) a, M.rho w = 2*‖deriv g w‖/(1-‖g w‖^2)) ∧
      c g 1 = 1/2 ∧ c g 2 = 0 ∧ ‖c g 3‖ ≤ 1/24 ∧
      ‖c g 4‖ ≤ 2893/64000 ∧ ‖c g 5‖ ≤ (7/30+3966/5000)/32 ∧
      ‖c g 6‖ ≤ (5/12*(2893/1000)+4721/6000)/64 := by
  obtain ⟨H,hH⟩ := CoverPhase.normalize G
  obtain ⟨L,hL,hL0,hL1,hE⟩ := CoverPhase.logarithm H hH
  obtain ⟨g,hg,hm,hg0,hi,_,hn,hrho⟩ := inverse_density H a ha hb
  obtain ⟨g1,g2,g3,g4,g5,g6⟩ := inverse_formula H.F g L a ha H.diff hg
    hL.1 H.zero hg0 hH hL1 hE hi
  have l2 := SecondMoment.quadratic_cap L hL hL0 hL1
  have l3 : ‖c L 3‖ ≤ 2893/1000 := by
    have h := (ArchivedAnalyticCaps.cap3 L hL).le
    norm_num at h ⊢
    exact h
  have l4 : ‖c L 4‖ ≤ 3966/1000 := by
    have h := (ArchivedAnalyticCaps.cap4 L hL).le
    norm_num at h ⊢
    exact h
  have l5 : ‖c L 5‖ ≤ 4721/1000 := by
    have h := (ArchivedAnalyticCaps.cap5 L hL).le
    norm_num at h ⊢
    exact h
  exact ⟨g,hg,hm,hg0,hn,hrho,g1,g2,majorants g L l2 l3 l4 l5 g3 g4 g5 g6⟩

end
end Landau.ActualInverseJets
