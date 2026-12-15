import Landau.Solver

namespace Landau

/-- A common finite turning-prefix certificate. The budgets may be chosen
independently for each sector; no assumption of monotone stage values. -/
theorem turning_prefix_sound (n : ℕ) (a b : ℕ → ℝ) (J R H : ℝ)
    (hJ : 0 ≤ J) (h0 : a 0 + J ≤ R)
    (hstep : ∀ i < n, J ≤ b i → a (i+1) + J ≤ R)
    (hprefix : ∀ i < n, H ≤ a i + b i)
    (hlast : H ≤ a n) : H ≤ R := by
  by_contra! hbad
  have hvalid : ∀ i ≤ n, a i + J ≤ R := by
    intro i
    induction i with
    | zero => intro _; exact h0
    | succ i ih =>
      intro hi
      have hlt : i < n := by omega
      have hv := ih (Nat.le_of_lt hlt)
      have hb := hprefix i hlt
      have hjb : J ≤ b i := by linarith
      exact hstep i hlt hjb
  have hv := hvalid n le_rfl
  linarith

end Landau
