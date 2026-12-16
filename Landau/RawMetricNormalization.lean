import Landau.AnalyticBridge
import Landau.MetricComparison

namespace Landau
namespace RawMetricNormalization

open Set Metric Filter SpectralTerminal
open scoped Topology

noncomputable section

/-- Unnormalized curvature-minus-one density with its disk lifting and
Schwarz contraction properties. Boundary divergence is stated explicitly;
the universal-cover development must supply these data for plane domains. -/
structure RawMetric (U : Set ℂ) where
  rho : ℂ → ℝ
  positive : ∀ w ∈ U, 0 < rho w
  continuous : ContinuousOn rho U
  boundary : ∀ z ∈ closure U, z ∉ U → ∀ C : ℝ,
    ∀ᶠ w in 𝓝 z, w ∈ U → C < rho w
  contract : ∀ F : ℂ → ℂ, DifferentiableOn ℂ F (ball 0 1) →
    MapsTo F (ball 0 1) U → rho (F 0) * ‖deriv F 0‖ ≤ 2
  lifts : ∀ (c : ℂ) (a : ℝ), 0 < a → ball c a ⊆ U →
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball c a) ∧
      MapsTo g (ball c a) (ball 0 1) ∧ g c = 0 ∧
      (∀ w ∈ ball c a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball c a, rho w = 2*‖deriv g w‖/(1-‖g w‖^2))

/-- The upper bound on the minimum follows from the actual shrunk
admissible function, not an assumed numerical bound on tau. -/
theorem minimum_upper (f : ℂ → ℂ) (hf : Admissible f) (s : ℝ)
    (hs : 0 < s) (hs1 : s < 1)
    (M : RawMetric (f '' ball (0:ℂ) s)) (c : ℂ)
    (hmin : ∀ w ∈ f '' ball (0:ℂ) s, M.rho c ≤ M.rho w) :
    M.rho c ≤ 2/s := by
  let F : ℂ → ℂ := fun z => f ((s:ℂ)*z)
  have hmem : ∀ z ∈ ball (0:ℂ) 1, (s:ℂ)*z ∈ ball (0:ℂ) s := by
    intro z hz
    rw [mem_ball,dist_zero_right,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hs]
    have hz' : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
    nlinarith [mul_lt_mul_of_pos_left hz' hs]
  have hFd : DifferentiableOn ℂ F (ball 0 1) := by
    intro z hz
    have hh := hf.1.differentiableAt
      (isOpen_ball.mem_nhds (ball_subset_ball hs1.le (hmem z hz)))
    exact (hh.comp z ((hasDerivAt_id z).const_mul (s:ℂ)).differentiableAt).differentiableWithinAt
  have hFm : MapsTo F (ball 0 1) (f '' ball (0:ℂ) s) :=
    fun z hz => ⟨(s:ℂ)*z,hmem z hz,rfl⟩
  have hF0 : F 0 = f 0 := by simp [F]
  have hdf : HasDerivAt f 1 0 := by
    rw [← hf.2]
    exact (hf.1.differentiableAt (isOpen_ball.mem_nhds (mem_ball_self (by norm_num : (0:ℝ)<1)))).hasDerivAt
  have hdf' : HasDerivAt f 1 ((s:ℂ)*0) := by simpa using hdf
  have hdF : HasDerivAt F (s:ℂ) 0 := by
    simpa [F,Function.comp_def] using hdf'.comp 0 ((hasDerivAt_id (0:ℂ)).const_mul (s:ℂ))
  have hh := M.contract F hFd hFm
  rw [hF0,hdF.deriv,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hs] at hh
  have hc := hmin (f 0) ⟨0,mem_ball_self hs,rfl⟩
  exact (le_div_iff₀ hs).2 ((mul_le_mul_of_nonneg_right hc hs.le).trans hh)

/-- Actual minimum exists and satisfies the required positive upper bound. -/
theorem attained_minimum (f : ℂ → ℂ) (hf : Admissible f) (s : ℝ)
    (hs : 0 < s) (hs1 : s < 1) (M : RawMetric (f '' ball (0:ℂ) s)) :
    ∃ c ∈ f '' ball (0:ℂ) s, 0 < M.rho c ∧ M.rho c ≤ 2/s ∧
      ∀ w ∈ f '' ball (0:ℂ) s, M.rho c ≤ M.rho w := by
  obtain ⟨ho,hconn,hb⟩ := DomainNormalization.shrunk_image f hf s hs hs1
  obtain ⟨c,hc,hm⟩ := MetricComparison.minimum_attained _ M.rho ho hb hconn.nonempty M.continuous M.boundary
  exact ⟨c,hc,M.positive c hc,minimum_upper f hf s hs hs1 M c hm,hm⟩

/-- The scaled density at a minimum. This defines the actual density
rather than postulating a new normalized metric. -/
def scaledRho {U : Set ℂ} (M : RawMetric U) (c : ℂ) (tau : ℝ) (w : ℂ) : ℝ :=
  M.rho (c+w/(tau:ℂ))/tau

/-- Scale every local lift and every density value with the same tau.
Only the cusp comparison remains a premise at this point. -/
def normalizeMetric {U : Set ℂ} (M : RawMetric U) (c : ℂ)
    (hc : c ∈ U) (htau : 0 < M.rho c)
    (hmin : ∀ w ∈ U, M.rho c ≤ M.rho w)
    (hcusp : ∀ w ∈ DomainNormalization.normalize U c (M.rho c),
      ∀ p ∈ (DomainNormalization.normalize U c (M.rho c))ᶜ,
        (H ‖w-p‖)⁻¹ ≤ scaledRho M c (M.rho c) w) :
    AnalyticBridge.MetricData (DomainNormalization.normalize U c (M.rho c)) where
  rho := scaledRho M c (M.rho c)
  continuous := by
    unfold scaledRho
    have hf : Continuous (fun w : ℂ => c+w/(M.rho c:ℂ)) := by fun_prop
    have hm : MapsTo (fun w : ℂ => c+w/(M.rho c:ℂ)) (DomainNormalization.normalize U c (M.rho c)) U := fun _ hw => hw
    exact (M.continuous.comp hf.continuousOn hm).div continuousOn_const (fun _ _ => htau.ne')
  zero_mem := by simpa [DomainNormalization.normalize] using hc
  at_zero := by simp [scaledRho,htau.ne']
  minimum w hw := (le_div_iff₀ htau).2 (by simpa using hmin _ hw)
  cusp := hcusp
  lifts a ha haU := by
    let tau := M.rho c
    have htc : (tau:ℂ) ≠ 0 := by exact_mod_cast htau.ne'
    have hball : ball c (a/tau) ⊆ U := by
      intro w hw
      let z := (tau:ℂ)*(w-c)
      have hz : z ∈ ball (0:ℂ) a := by
        rw [mem_ball,dist_zero_right,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos htau,← dist_eq_norm]
        have hh := (lt_div_iff₀ htau).mp (mem_ball.mp hw)
        simpa [mul_comm] using hh
      have hh := haU hz
      change c+z/(tau:ℂ) ∈ U at hh
      have he : c+z/(tau:ℂ)=w := by dsimp [z]; field_simp [htc]; ring
      rwa [he] at hh
    obtain ⟨g,hg,hmap,hg0,hnz,hrho⟩ := M.lifts c (a/tau) (div_pos ha htau) hball
    let G : ℂ → ℂ := fun w => g (c+w/(tau:ℂ))
    have hmem : ∀ w ∈ ball (0:ℂ) a, c+w/(tau:ℂ) ∈ ball c (a/tau) := by
      intro w hw
      rw [mem_ball,dist_eq_norm,add_sub_cancel_left,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos htau]
      apply (div_lt_div_iff_of_pos_right htau).2
      simpa [mem_ball,dist_zero_right] using hw
    have hD : ∀ w ∈ ball (0:ℂ) a,
        HasDerivAt G (deriv g (c+w/(tau:ℂ))/(tau:ℂ)) w := by
      intro w hw
      have hl : HasDerivAt (fun z : ℂ => c+z/(tau:ℂ)) (1/(tau:ℂ)) w := by
        simpa using ((hasDerivAt_id w).div_const (tau:ℂ)).const_add c
      simpa [G,Function.comp_def,div_eq_mul_inv] using
        (hg.differentiableAt (isOpen_ball.mem_nhds (hmem w hw))).hasDerivAt.comp w hl
    refine ⟨G,fun w hw => (hD w hw).differentiableAt.differentiableWithinAt,
      fun w hw => hmap (hmem w hw),by simp [G,hg0],?_,?_⟩
    · intro w hw
      rw [(hD w hw).deriv]
      exact div_ne_zero (hnz _ (hmem w hw)) htc
    · intro w hw
      rw [(hD w hw).deriv,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos htau]
      unfold scaledRho
      rw [hrho _ (hmem w hw)]
      dsimp [G,tau]
      ring

end
end RawMetricNormalization
end Landau
