import Landau.Bridge

namespace Landau
open Set

/-- Boundary separation works for a general compact source domain.
The source need not be a disk or a concentric contour. -/
theorem disk_of_domain_seed (f : ℂ → ℂ) (K U : Set ℂ) (c : ℂ) (R : ℝ)
    (hK : IsCompact K) (hU : IsOpen U) (hconn : IsPreconnected U)
    (hsub : U ⊆ K) (hf : AnalyticOnNhd ℂ f K)
    (hnon : ∃ a ∈ U, ∃ b ∈ U, f a ≠ f b)
    (hseed : (Metric.ball c R ∩ (f '' U)).Nonempty)
    (hbd : ∀ a ∈ K, a ∉ U → R ≤ dist (f a) c) :
    Metric.ball c R ⊆ f '' U := by
  have ha : AnalyticOnNhd ℂ f U := hf.mono hsub
  have hopen : IsOpen (f '' U) := by
    rcases ha.is_constant_or_isOpen hconn with h | h
    · obtain ⟨w, hw⟩ := h
      obtain ⟨a, ha', b, hb', hab⟩ := hnon
      exact False.elim (hab ((hw a ha').trans (hw b hb').symm))
    · exact h _ (fun _ hx => hx) hU
  have hclosed : IsClosed (f '' K) :=
    (hK.image_of_continuousOn hf.continuousOn).isClosed
  have hdis : Disjoint (f '' U) (f '' K)ᶜ := by
    apply Set.disjoint_left.mpr
    intro w hw hn
    exact hn (Set.image_mono hsub hw)
  have hcover : Metric.ball c R ⊆ (f '' U) ∪ (f '' K)ᶜ := by
    intro w hw
    by_cases h : w ∈ f '' K
    · obtain ⟨a, ha', rfl⟩ := h
      have hau : a ∈ U := by
        by_contra hn
        exact (not_lt_of_ge (hbd a ha' hn)) (Metric.mem_ball.mp hw)
      exact Or.inl ⟨a, hau, rfl⟩
    · exact Or.inr h
  exact IsPreconnected.subset_left_of_subset_union hopen hclosed.isOpen_compl hdis hcover hseed
    (convex_ball c R).isPreconnected

end Landau
