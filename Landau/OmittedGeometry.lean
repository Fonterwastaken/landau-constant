import Landau.OppositeProbe

namespace Landau
namespace OmittedGeometry

open Set SpectralReduction OppositeProbe

/-- Absence of a radius-R disk is exactly the existence of an omitted
witness in every open radius-R disk. -/
theorem witness_of_no_disk (U : Set ℂ) (R : ℝ)
    (h : ¬ ∃ y : ℂ, Metric.ball y R ⊆ U) :
    ∀ y : ℂ, ∃ z ∈ Uᶜ, dist z y < R := by
  intro y
  by_contra! hn
  apply h
  refine ⟨y, ?_⟩
  intro z hz
  by_contra hzu
  exact (not_lt_of_ge (hn z hzu)) (Metric.mem_ball.mp hz)

/-- Minimum radius on a nonempty closed omitted set, using a compact
truncation. There is no boundedness requirement on the omitted set. -/
theorem exists_nearest (S : Set ℂ) (hS : IsClosed S) (hne : S.Nonempty) :
    ∃ q ∈ S, ∀ z ∈ S, ‖q‖ ≤ ‖z‖ := by
  obtain ⟨p,hp⟩ := hne
  let K := S ∩ Metric.closedBall (0 : ℂ) ‖p‖
  have hc : IsCompact K := (isCompact_closedBall (0 : ℂ) ‖p‖).inter_left hS
  have hpK : p ∈ K := ⟨hp, by simp [Metric.mem_closedBall, dist_zero_right]⟩
  obtain ⟨q,hq,hmin⟩ := hc.exists_isMinOn ⟨p,hpK⟩ continuous_norm.continuousOn
  refine ⟨q,hq.1,?_⟩
  intro z hz
  by_cases hb : ‖z‖ ≤ ‖p‖
  · exact hmin ⟨hz, by simpa [Metric.mem_closedBall, dist_zero_right] using hb⟩
  · have hqp : ‖q‖ ≤ ‖p‖ := by simpa [Metric.mem_closedBall, dist_zero_right] using hq.2
    exact le_trans hqp (le_of_lt (lt_of_not_ge hb))

/-- The polar cosine is represented without choosing an argument branch.
Coordinates are taken after rotating the nearest point to the positive
real ray. -/
noncomputable def cosine (z : ℂ) : ℝ := z.re / ‖z‖

theorem cosine_bounds (z : ℂ) (hz : 0 < ‖z‖) :
    -1 ≤ cosine z ∧ cosine z ≤ 1 := by
  have h := abs_le.mp (Complex.abs_re_le_norm z)
  unfold cosine
  constructor
  · apply (le_div_iff₀ hz).2
    linarith [h.1]
  · apply (div_le_iff₀ hz).2
    linarith [h.2]

theorem norm_add_real_sq (z : ℂ) (t : ℝ) :
    ‖z + (t : ℂ)‖^2 = ‖z‖^2+2*t*z.re+t^2 := by
  rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq]
  simp only [Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, add_zero]
  ring

/-- Derive the scalar opposite-probe witness predicate directly from
a domain with no radius-R disk and a nearest-radius lower bound. -/
theorem polar_witness (U : Set ℂ) (R a : ℝ) (hR : 0 < R)
    (ha : 0 < a) (hmin : ∀ z ∈ Uᶜ, a ≤ ‖z‖)
    (hno : ¬ ∃ y : ℂ, Metric.ball y R ⊆ U) :
    ∀ t : ℝ, 0 ≤ t → ∃ z ∈ Uᶜ, Witness R a t ‖z‖ (cosine z) := by
  intro t _ht
  obtain ⟨z,hz,hd⟩ := witness_of_no_disk U R hno (-(t : ℂ))
  have hn := hmin z hz
  have hn0 := lt_of_lt_of_le ha hn
  have hc := cosine_bounds z hn0
  have hd' : ‖z+(t : ℂ)‖ < R := by simpa [dist_eq_norm, sub_neg_eq_add] using hd
  have hsq : ‖z+(t : ℂ)‖^2 < R^2 := by
    have hh := mul_pos (sub_pos.mpr hd') (show 0 < R+‖z+(t : ℂ)‖ by positivity)
    nlinarith
  rw [norm_add_real_sq] at hsq
  have he : ‖z‖*cosine z = z.re := by
    unfold cosine
    field_simp [ne_of_gt hn0]
  refine ⟨z,hz,hn,hc.1,hc.2,?_⟩
  nlinarith [congrArg (fun x : ℝ => 2*t*x) he]

/-- The closed outside-cone subset has a point of minimum radius.
Its nonemptiness follows from the actual opposite probe. -/
theorem exists_outside_nearest (U : Set ℂ) (R a c : ℝ)
    (hU : IsOpen U) (hR : 0 < R) (ha : 0 < a) (haR : a ≤ R)
    (hc : 0 < c) (hc1 : c ≤ 1) (hmin : ∀ z ∈ Uᶜ, a ≤ ‖z‖)
    (hno : ¬ ∃ y : ℂ, Metric.ball y R ⊆ U) :
    ∃ p ∈ Uᶜ, p.re ≤ c*‖p‖ ∧
      ∀ z ∈ Uᶜ, z.re ≤ c*‖z‖ → ‖p‖ ≤ ‖z‖ := by
  let S := Uᶜ ∩ {z : ℂ | z.re ≤ c*‖z‖}
  have hS : IsClosed S :=
    hU.isClosed_compl.inter (isClosed_le Complex.continuous_re (continuous_const.mul continuous_norm))
  let t := (R-a)/c
  obtain ⟨ht,hclear⟩ := linear_clear R a c ha.le haR hc hc1
  obtain ⟨z,hz,hw⟩ := polar_witness U R a hR ha hmin hno t ht
  have huc := witness_outside R a t ‖z‖ (cosine z) c ha.le ht hc.le hw hclear
  have hn := lt_of_lt_of_le ha (hmin z hz)
  have hzcone : z.re ≤ c*‖z‖ := by
    exact le_of_lt ((div_lt_iff₀ hn).mp huc)
  obtain ⟨p,hp,hpmin⟩ := exists_nearest S hS ⟨z,hz,hzcone⟩
  exact ⟨p,hp.1,hp.2,fun z hz hzc => hpmin z ⟨hz,hzc⟩⟩

/-- Actual normalized omitted sets imply both pair caps. The nearest
outside-cone point p is chosen by compactness, not by an extra premise. -/
theorem actual_pair_caps (U : Set ℂ) (a c : ℝ)
    (hU : IsOpen U) (ha : 1 ≤ a) (haR : a ≤ radius)
    (hc : (191/200 : ℝ) ≤ c) (hc1 : c ≤ 1)
    (hmin : ∀ z ∈ Uᶜ, a ≤ ‖z‖)
    (hno : ¬ ∃ y : ℂ, Metric.ball y radius ⊆ U) :
    ∃ p ∈ Uᶜ, p.re ≤ c*‖p‖ ∧
      let m := (a+‖p‖)/2
      let d := (‖p‖-a)/2
      0 ≤ d ∧ a = m-d ∧ m ≤ radius+kappa*d ∧
        m ≤ radius+kappa*d*(1-d/radius) := by
  have ha0 : 0 < a := by linarith
  have hc0 : 0 < c := by linarith
  have hR : 0 < radius := by norm_num [radius]
  obtain ⟨p,hp,hpc,hpm⟩ :=
    exists_outside_nearest U radius a c hU hR ha0 haR hc0 hc1 hmin hno
  let m := (a+‖p‖)/2
  let d := (‖p‖-a)/2
  have hpa := hmin p hp
  have hd : 0 ≤ d := by dsimp [d]; linarith
  have ham : a = m-d := by dsimp [m,d]; ring
  let P : ℝ → ℝ → Prop := fun b u =>
    ∃ z ∈ Uᶜ, b = ‖z‖ ∧ u = cosine z
  have hprobe : ∀ t : ℝ, 0 ≤ t →
      ∃ b u : ℝ, P b u ∧ Witness radius a t b u := by
    intro t ht
    obtain ⟨z,hz,hw⟩ := polar_witness U radius a hR ha0 hmin hno t ht
    exact ⟨‖z‖,cosine z,⟨z,hz,rfl,rfl⟩,hw⟩
  have houtside : ∀ t b u : ℝ, P b u →
      Witness radius a t b u → u < c → m+d ≤ b := by
    intro t b u hP _hw huc
    obtain ⟨z,hz,rfl,rfl⟩ := hP
    have hz0 := lt_of_lt_of_le ha0 (hmin z hz)
    have hzcone : z.re ≤ c*‖z‖ := le_of_lt ((div_lt_iff₀ hz0).mp huc)
    have hh := hpm z hz hzcone
    dsimp [m,d]
    linarith
  exact ⟨p,hp,hpc,hd,ham,linear_pair a m d c P ha haR ham hd hc hc1 hprobe houtside,
    sharp_pair a m d c P ha haR ham hd hc hc1 hprobe houtside⟩

end OmittedGeometry
end Landau
