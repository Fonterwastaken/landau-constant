import Landau.Boxes

namespace Landau

/-- Tangent halfspace of a nonnegative quadratic term. -/
theorem quadratic_tangent (q p x : ℝ) (hq : 0 ≤ q) :
    2 * q * p * x ≤ q * x ^ 2 + q * p ^ 2 := by
  have h := mul_nonneg hq (sq_nonneg (x - p))
  nlinarith [h]

/-- Necessary upper endpoint from a correlated linear inequality. -/
theorem linear_contract_upper (a x t B : ℝ) (ha : 0 < a)
    (h : a * x + t ≤ B) : x ≤ (B - t) / a := by
  apply (le_div_iff₀ ha).2
  linarith

/-- Necessary lower endpoint from a correlated linear inequality. -/
theorem linear_contract_lower (a x t B : ℝ) (ha : a < 0)
    (h : a * x + t ≤ B) : (B - t) / a ≤ x := by
  apply (div_le_iff_of_neg ha).2
  linarith

/-- Nonnegative dual weights combine valid upper constraints. -/
theorem weighted_budget {ι : Type*} (s : Finset ι) (a b w : ι → ℝ)
    (ha : ∀ i ∈ s, a i ≤ b i) (hw : ∀ i ∈ s, 0 ≤ w i) :
    ∑ i ∈ s, w i * a i ≤ ∑ i ∈ s, w i * b i := by
  exact Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (ha i hi) (hw i hi)

/-- A single valid upper constraint yields a rigorous lower support bound
for any nonnegative multiplier. Multiple constraints can be combined first. -/
theorem dual_support {ι : Type*} (s : Finset ι) (l u x w a : ι → ℝ)
    (m B : ℝ) (hm : 0 ≤ m)
    (ha : ∑ i ∈ s, a i * x i ≤ B)
    (hl : ∀ i ∈ s, l i ≤ x i) (hu : ∀ i ∈ s, x i ≤ u i) :
    (∑ i ∈ s, min (l i * (w i + m * a i)) (u i * (w i + m * a i))) - m * B ≤
      ∑ i ∈ s, w i * x i := by
  have hs := sum_support s l u x (fun i => w i + m * a i) hl hu
  have hb := mul_le_mul_of_nonneg_left ha hm
  have he : (∑ i ∈ s, x i * (w i + m * a i)) =
      (∑ i ∈ s, w i * x i) + m * (∑ i ∈ s, a i * x i) := by
    calc
      _ = ∑ i ∈ s, (w i * x i + m * (a i * x i)) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = _ := by simp only [Finset.sum_add_distrib, Finset.mul_sum]
  rw [he] at hs
  linarith

end Landau
