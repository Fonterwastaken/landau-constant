import Landau.HessianTail
import Landau.ReflectiveScore

namespace Landau.PositiveYoung

open scoped BigOperators
noncomputable section

/-- Symmetric nonnegative off-diagonal weights can be allocated to
the diagonal using arbitrary positive rationally certifiable weights.
No maximizer, Hessian nonsingularity or optimizer status is needed. -/
theorem quadratic_bound {ι : Type*} [Fintype ι]
    (d x b v : ι → ℝ) (A : ι → ι → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hb : ∀ i, x i ≤ b i)
    (hv : ∀ i, 0 < v i)
    (hA : ∀ i j, 0 ≤ A i j)
    (hs : ∀ i j, A i j = A j i) :
    (∑ i, d i * (x i)^2) + (∑ i, ∑ j, A i j * x i * x j) ≤
      ∑ i, max (d i + ∑ j, A i j * (v j / v i)) 0 * (b i)^2 := by
  let L : ι → ι → ℝ := fun i j => A i j * (v j / v i) * (x i)^2
  have hedge (i j : ι) : A i j * x i * x j ≤ (L i j + L j i)/2 := by
    have h := mul_le_mul_of_nonneg_left
      (HessianTail.weighted_young (v j) (v i) (x i) (x j) (hv j) (hv i))
      (hA i j)
    dsimp [L]
    rw [← hs i j]
    linarith only [h]
  have hsum : (∑ i, ∑ j, A i j * x i * x j) ≤
      ∑ i, ∑ j, (L i j + L j i)/2 := by
    apply Finset.sum_le_sum
    intro i _
    exact Finset.sum_le_sum (fun j _ => hedge i j)
  have hswap : (∑ i, ∑ j, L j i) = ∑ i, ∑ j, L i j := Finset.sum_comm
  have he : (∑ i, ∑ j, (L i j + L j i)/2) = ∑ i, ∑ j, L i j := by
    calc
      _ = ∑ i, (∑ j, (L i j + L j i))/2 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.sum_div]
      _ = (∑ i, ∑ j, (L i j + L j i))/2 := by rw [Finset.sum_div]
      _ = _ := by
        simp only [Finset.sum_add_distrib]
        rw [hswap]
        ring
  rw [he] at hsum
  calc
    _ ≤ (∑ i, d i * (x i)^2) + (∑ i, ∑ j, L i j) :=
      add_le_add (le_refl _) hsum
    _ = ∑ i, (d i + ∑ j, A i j * (v j / v i)) * (x i)^2 := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i _
      dsimp [L]
      rw [add_mul, Finset.sum_mul]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro i _
      let D := d i + ∑ j, A i j * (v j / v i)
      change D * (x i)^2 ≤ max D 0 * (b i)^2
      by_cases h : 0 ≤ D
      · rw [max_eq_left h]
        apply mul_le_mul_of_nonneg_left _ h
        nlinarith [mul_nonneg (sub_nonneg.mpr (hb i))
          (show 0 ≤ b i + x i by linarith [hx i,hb i])]
      · rw [max_eq_right (le_of_not_ge h),zero_mul]
        exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h) (sq_nonneg _)

/-- The finite rational checker is deliberately independent of the
search method that produced its positive weights. A is the off-diagonal
matrix (zero on the diagonal); d contains the signed diagonal. -/
structure Certificate (N : ℕ) where
  d : Fin N → ℚ
  A : Fin N → Fin N → ℚ
  b : Fin N → ℚ
  v : Fin N → ℚ
  cap : ℚ

def row {N : ℕ} (a : Certificate N) (i : Fin N) : ℚ :=
  a.d i + ∑ j, a.A i j * (a.v j / a.v i)

def upper {N : ℕ} (a : Certificate N) : ℚ :=
  ∑ i, max (row a i) 0 * (a.b i)^2

def Good {N : ℕ} (a : Certificate N) : Prop :=
  (∀ i, 0 ≤ a.b i ∧ 0 < a.v i) ∧
  (∀ i j, 0 ≤ a.A i j ∧ a.A i j = a.A j i) ∧
  upper a ≤ a.cap

instance {N : ℕ} (a : Certificate N) : Decidable (Good a) := by
  unfold Good
  infer_instance

def check {N : ℕ} (a : Certificate N) : Bool := decide (Good a)

/-- Checked rational weights give a real quadratic majorant for all
vectors in the entire real box, not only sampled vectors. -/
theorem check_sound {N : ℕ} (a : Certificate N) (h : check a = true)
    (x : Fin N → ℝ) (hx : ∀ i, 0 ≤ x i)
    (hb : ∀ i, x i ≤ (a.b i : ℝ)) :
    (∑ i, (a.d i : ℝ) * (x i)^2) +
      (∑ i, ∑ j, (a.A i j : ℝ) * x i * x j) ≤ (a.cap : ℝ) := by
  obtain ⟨hv,hA,hcap⟩ : Good a := of_decide_eq_true h
  have hvR (i : Fin N) : 0 < (a.v i : ℝ) := by exact_mod_cast (hv i).2
  have hAR (i j : Fin N) : 0 ≤ (a.A i j : ℝ) := by exact_mod_cast (hA i j).1
  have hsR (i j : Fin N) : (a.A i j : ℝ) = (a.A j i : ℝ) := by
    exact_mod_cast (hA i j).2
  have hbnd := quadratic_bound (fun i => (a.d i : ℝ)) x
    (fun i => (a.b i : ℝ)) (fun i => (a.v i : ℝ)) (fun i j => (a.A i j : ℝ))
    hx hb hvR hAR hsR
  have hrow (i : Fin N) : (row a i : ℝ) =
      (a.d i : ℝ) + ∑ j, (a.A i j : ℝ) * ((a.v j : ℝ)/(a.v i : ℝ)) := by
    unfold row
    push_cast
    rfl
  have he : (upper a : ℝ) =
      ∑ i, max ((a.d i : ℝ) + ∑ j, (a.A i j : ℝ) * ((a.v j : ℝ)/(a.v i : ℝ))) 0 *
        (a.b i : ℝ)^2 := by
    unfold upper
    push_cast
    simp only [hrow]
  rw [← he] at hbnd
  exact hbnd.trans (by exact_mod_cast hcap)

end
end Landau.PositiveYoung
