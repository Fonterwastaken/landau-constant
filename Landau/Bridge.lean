import Landau.Statement

namespace Landau
open Set

/-- Boundary separation and one known image point are enough to fill a disk.
Unlike winding-number tests, this proof uses connectedness and the open mapping theorem. -/
theorem disk_of_boundary_seed (f : ℂ → ℂ) (z c : ℂ) (r R : ℝ)
    (hf : AnalyticOnNhd ℂ f (Metric.closedBall z r))
    (hnon : ∃ a ∈ Metric.ball z r, ∃ b ∈ Metric.ball z r, f a ≠ f b)
    (hseed : (Metric.ball c R ∩ (f '' Metric.ball z r)).Nonempty)
    (hbd : ∀ a ∈ Metric.sphere z r, R ≤ dist (f a) c) :
    Metric.ball c R ⊆ f '' Metric.ball z r := by
  have hsub : Metric.ball z r ⊆ Metric.closedBall z r := Metric.ball_subset_closedBall
  have ha : AnalyticOnNhd ℂ f (Metric.ball z r) := hf.mono hsub
  have hopen : IsOpen (f '' Metric.ball z r) := by
    rcases ha.is_constant_or_isOpen (convex_ball z r).isPreconnected with h | h
    · obtain ⟨w, hw⟩ := h
      obtain ⟨a, ha', b, hb', hab⟩ := hnon
      exact False.elim (hab ((hw a ha').trans (hw b hb').symm))
    · exact h _ (fun _ hx => hx) Metric.isOpen_ball
  have hclosed : IsClosed (f '' Metric.closedBall z r) :=
    ((isCompact_closedBall z r).image_of_continuousOn hf.continuousOn).isClosed
  have hdis : Disjoint (f '' Metric.ball z r) (f '' Metric.closedBall z r)ᶜ := by
    apply Set.disjoint_left.mpr
    intro w hw hn
    exact hn (Set.image_mono hsub hw)
  have hcover : Metric.ball c R ⊆ (f '' Metric.ball z r) ∪ (f '' Metric.closedBall z r)ᶜ := by
    intro w hw
    by_cases h : w ∈ f '' Metric.closedBall z r
    · obtain ⟨a, ha', rfl⟩ := h
      have hle := Metric.mem_closedBall.mp ha'
      have hlt : dist a z < r := by
        by_contra! hge
        have hs : a ∈ Metric.sphere z r := Metric.mem_sphere.mpr (le_antisymm hle hge)
        exact (not_lt_of_ge (hbd a hs)) (Metric.mem_ball.mp hw)
      exact Or.inl ⟨a, Metric.mem_ball.mpr hlt, rfl⟩
    · exact Or.inr h
  exact IsPreconnected.subset_left_of_subset_union hopen hclosed.isOpen_compl hdis hcover hseed
    (convex_ball c R).isPreconnected

/-- Unit-normal support inequalities imply Euclidean boundary clearance. -/
theorem disk_of_directional_seed (f : ℂ → ℂ) (z c : ℂ) (r R : ℝ)
    (hf : AnalyticOnNhd ℂ f (Metric.closedBall z r))
    (hnon : ∃ a ∈ Metric.ball z r, ∃ b ∈ Metric.ball z r, f a ≠ f b)
    (hseed : (Metric.ball c R ∩ (f '' Metric.ball z r)).Nonempty)
    (hproj : ∀ a ∈ Metric.sphere z r, ∃ v : ℂ, ‖v‖ = 1 ∧ R ≤ (v * (f a - c)).re) :
    Metric.ball c R ⊆ f '' Metric.ball z r := by
  apply disk_of_boundary_seed f z c r R hf hnon hseed
  intro a ha
  obtain ⟨v, hv, hp⟩ := hproj a ha
  calc
    R ≤ (v * (f a - c)).re := hp
    _ ≤ ‖v * (f a - c)‖ := Complex.re_le_norm _
    _ = dist (f a) c := by rw [norm_mul, hv, one_mul, dist_eq_norm]

/-- An admissible holomorphic map has an analytic restriction to every smaller closed disk. -/
theorem admissible_analyticOn_closedBall {f : ℂ → ℂ} (hf : Admissible f)
    {r : ℝ} (hr : r < 1) : AnalyticOnNhd ℂ f (Metric.closedBall 0 r) := by
  apply ((Complex.analyticOnNhd_iff_differentiableOn Metric.isOpen_ball).2 hf.1).mono
  intro z hz
  exact Metric.mem_ball.mpr (lt_of_le_of_lt (Metric.mem_closedBall.mp hz) hr)

/-- A proof tree must justify every leaf and every split or contraction. -/
inductive CoverProof {α : Type*} (A : Set α) (Good : α → Prop) : Set α → Prop
  | impossible (s : Set α) (h : ∀ x ∈ s, x ∉ A) : CoverProof A Good s
  | certified (s : Set α) (h : ∀ x ∈ s, x ∈ A → Good x) : CoverProof A Good s
  | split (s l r : Set α) (h : s ⊆ l ∪ r)
      (hl : CoverProof A Good l) (hr : CoverProof A Good r) : CoverProof A Good s
  | contract (s t : Set α) (h : ∀ x ∈ s, x ∈ A → x ∈ t)
      (ht : CoverProof A Good t) : CoverProof A Good s

theorem CoverProof.sound {α : Type*} {A : Set α} {Good : α → Prop} {s : Set α}
    (h : CoverProof A Good s) : ∀ x ∈ s, x ∈ A → Good x := by
  induction h with
  | impossible s h =>
    intro x hx ha
    exact False.elim (h x hx ha)
  | certified s h => exact h
  | split s l r h hl hr ihl ihr =>
    intro x hx ha
    rcases h hx with hx | hx
    · exact ihl x hx ha
    · exact ihr x hx ha
  | contract s t h ht ih =>
    intro x hx ha
    exact ih x (h x hx ha) ha

/-- The final transfer: all admissible maps must be covered, and Good must
actually imply a disk. Neither premise is assumed for the current frontier. -/
theorem lowerBound_of_cover {α : Type*} {A root : Set α} {Good : α → Prop}
    (r : ℝ) (project : (ℂ → ℂ) → α)
    (hroot : ∀ f, Admissible f → project f ∈ root)
    (hadm : ∀ f, Admissible f → project f ∈ A)
    (hlocal : ∀ f, Admissible f → Good (project f) →
      ∃ c : ℂ, Metric.ball c r ⊆ f '' Metric.ball (0 : ℂ) 1)
    (h : CoverProof A Good root) : LowerBound r := by
  intro f hf
  exact hlocal f hf (h.sound (project f) (hroot f hf) (hadm f hf))

end Landau
