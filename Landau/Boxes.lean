import Mathlib

namespace Landau

/-- Exact coverage of a closed interval by its two children. -/
theorem split_interval (l m u : ℝ) :
    Set.Icc l u ⊆ Set.Icc l m ∪ Set.Icc m u := by
  intro x hx
  rcases le_total x m with h | h
  · exact Or.inl ⟨hx.1, h⟩
  · exact Or.inr ⟨h, hx.2⟩

/-- Lower support-function estimate for a rectangular coefficient cell. -/
theorem interval_support (l u x w : ℝ) (hl : l ≤ x) (hu : x ≤ u) :
    min (l * w) (u * w) ≤ x * w := by
  by_cases hw : 0 ≤ w
  · exact le_trans (min_le_left _ _) (mul_le_mul_of_nonneg_right hl hw)
  · exact le_trans (min_le_right _ _) (mul_le_mul_of_nonpos_right hu (le_of_not_ge hw))

/-- A verified lower bound on each term implies the bound on their sum. -/
theorem sum_support {ι : Type*} (s : Finset ι) (l u x w : ι → ℝ)
    (hl : ∀ i ∈ s, l i ≤ x i) (hu : ∀ i ∈ s, x i ≤ u i) :
    ∑ i ∈ s, min (l i * w i) (u i * w i) ≤ ∑ i ∈ s, x i * w i := by
  exact Finset.sum_le_sum fun i hi => interval_support _ _ _ _ (hl i hi) (hu i hi)

end Landau
