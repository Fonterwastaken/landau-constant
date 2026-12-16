import Landau.TrigReflection

namespace Landau.ArchiveGrid

noncomputable section

/-- Only the cosine is stored by the original numerical archive.
The sine is obtained from the same table by a quarter-turn. -/
def CheckCos (q lo hi : ℚ) : Prop :=
  |q| ≤ 1/2 ∧ lo ≤ TrigReflection.cosQ (TrigReflection.piQ*q)-TrigReflection.eps ∧
  TrigReflection.cosQ (TrigReflection.piQ*q)+TrigReflection.eps ≤ hi

theorem cosine (q lo hi : ℚ) (h : CheckCos q lo hi) :
    (lo:ℝ) ≤ Real.cos (Real.pi*(q:ℝ)) ∧
      Real.cos (Real.pi*(q:ℝ)) ≤ (hi:ℝ) := by
  have he := (TrigReflection.grid_error q h.1).1
  have hl : (lo:ℝ) ≤ (TrigReflection.cosQ (TrigReflection.piQ*q):ℝ)-
      (TrigReflection.eps:ℝ) := by exact_mod_cast h.2.1
  have hu : (TrigReflection.cosQ (TrigReflection.piQ*q):ℝ)+
      (TrigReflection.eps:ℝ) ≤ (hi:ℝ) := by exact_mod_cast h.2.2
  rw [abs_le] at he
  exact ⟨by linarith,by linarith⟩

/-- Reduce every signed endpoint to a first-quadrant cosine.
The integer period shift, reflection, and optional half-turn are
exact; no approximate angle or trigonometric oracle is used. -/
theorem cosine_shift (a q : ℚ) (m : ℤ) (reflect flip : Bool)
    (he : a = (if reflect then -q else q)+2*(m:ℚ)+(if flip then 1 else 0))
    (lo hi : ℝ)
    (h : lo ≤ Real.cos (Real.pi*(q:ℝ)) ∧ Real.cos (Real.pi*(q:ℝ)) ≤ hi) :
    (if flip then -hi else lo) ≤ Real.cos (Real.pi*(a:ℝ)) ∧
      Real.cos (Real.pi*(a:ℝ)) ≤ (if flip then -lo else hi) := by
  cases reflect <;> cases flip
  · have hr : Real.pi*(a:ℝ) = Real.pi*(q:ℝ)+(m:ℝ)*(2*Real.pi) := by
      rw [he]; norm_num; push_cast; ring
    simp only [Bool.false_eq_true,ite_false,hr,Real.cos_add_int_mul_two_pi]
    exact h
  · have hr : Real.pi*(a:ℝ) = Real.pi*(q:ℝ)+Real.pi+(m:ℝ)*(2*Real.pi) := by
      rw [he]; norm_num; push_cast; ring
    simp only [ite_true,hr,Real.cos_add_int_mul_two_pi,Real.cos_add_pi]
    exact ⟨by linarith [h.2],by linarith [h.1]⟩
  · have hr : Real.pi*(a:ℝ) = -(Real.pi*(q:ℝ))+(m:ℝ)*(2*Real.pi) := by
      rw [he]; norm_num; push_cast; ring
    simp only [Bool.false_eq_true,ite_false,hr,Real.cos_add_int_mul_two_pi,Real.cos_neg]
    exact h
  · have hr : Real.pi*(a:ℝ) = -(Real.pi*(q:ℝ))+Real.pi+(m:ℝ)*(2*Real.pi) := by
      rw [he]; norm_num; push_cast; ring
    simp only [ite_true,hr,Real.cos_add_int_mul_two_pi,Real.cos_add_pi,Real.cos_neg]
    exact ⟨by linarith [h.2],by linarith [h.1]⟩

end
end Landau.ArchiveGrid
