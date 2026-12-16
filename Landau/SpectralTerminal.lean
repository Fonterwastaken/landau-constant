import Landau.SpectralEnergy
import Landau.SpectralReduction

namespace Landau
namespace SpectralTerminal

noncomputable section

/-- The unclipped cusp distance function on the interval (0,1]. -/
def cusp (t : ℝ) : ℝ := t * (1 - Real.log t)

theorem cusp_pos (t : ℝ) (ht : 0 < t) (h1 : t ≤ 1) :
    0 < cusp t := by
  have hl : Real.log t ≤ 0 := by
    simpa using Real.log_le_log ht h1
  unfold cusp
  exact mul_pos ht (by linarith)

theorem cusp_le_one (t : ℝ) (ht : 0 < t) :
    cusp t ≤ 1 := by
  have h := SpectralMoment.log_lower_tangent t ht
  have h' := mul_le_mul_of_nonneg_left h ht.le
  have hi : t * t⁻¹ = 1 := mul_inv_cancel₀ (ne_of_gt ht)
  unfold cusp
  rw [mul_sub, hi] at h'
  nlinarith

/-- Monotonicity of the cusp on (0,1], proved without a differentiation
library or any floating-point estimate. -/
theorem cusp_mono (x y : ℝ) (hx : 0 < x)
    (hxy : x ≤ y) (hy : y ≤ 1) :
    cusp x ≤ cusp y := by
  have hy0 : 0 < y := lt_of_lt_of_le hx hxy
  have hlog := Real.log_le_sub_one_of_pos (div_pos hy0 hx)
  rw [Real.log_div (ne_of_gt hy0) (ne_of_gt hx)] at hlog
  have hmul := mul_le_mul_of_nonneg_left hlog hx.le
  have hdiv : x * (y / x - 1) = y - x := by
    field_simp [ne_of_gt hx] <;> ring
  rw [hdiv] at hmul
  have hly : Real.log y ≤ 0 := by
    simpa using Real.log_le_log hy0 hy
  have hp := mul_nonneg (sub_nonneg.mpr hxy) (neg_nonneg.mpr hly)
  unfold cusp
  nlinarith

/-- Monotonicity of the full distance function H, including the join
at 1. Its value for distance >= 1 is exactly 1. -/
def H (t : ℝ) : ℝ := if t < 1 then cusp t else 1

theorem H_pos (t : ℝ) (ht : 0 < t) : 0 < H t := by
  unfold H
  split
  next h => exact cusp_pos t ht h.le
  next _ => norm_num

theorem H_le_one (t : ℝ) (ht : 0 < t) : H t ≤ 1 := by
  unfold H
  split
  next _ => exact cusp_le_one t ht
  next _ => norm_num

theorem H_mono (x y : ℝ) (hx : 0 < x) (hxy : x ≤ y) :
    H x ≤ H y := by
  unfold H
  by_cases hy : y < 1
  · have hx1 : x < 1 := lt_of_le_of_lt hxy hy
    simp only [if_pos hx1, if_pos hy]
    exact cusp_mono x y hx hxy hy.le
  · rw [if_neg hy]
    split
    next _ => exact cusp_le_one x hx
    next _ => norm_num

/-- The exact absolute-value minorant used in score() for the real
and imaginary Fourier sums. -/
def absMinorant (lo hi : ℝ) : ℝ := max 0 (max lo (-hi))

theorem absMinorant_nonneg (lo hi : ℝ) :
    0 ≤ absMinorant lo hi := le_max_left _ _

theorem absMinorant_sound (lo hi x : ℝ)
    (hl : lo ≤ x) (hh : x ≤ hi) : absMinorant lo hi ≤ |x| := by
  unfold absMinorant
  exact max_le (abs_nonneg _) (max_le
    (le_trans hl (le_abs_self x)) (le_trans (neg_le_neg hh) (neg_le_abs x)))

/-- An outward square-root lower bound is sound using only an exact
squared comparison. This avoids trusting an implementation of isqrt. -/
theorem norm_minorant (a b s x y : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : 0 ≤ s)
    (hax : a ≤ |x|) (hby : b ≤ |y|)
    (hss : s^2 ≤ a^2 + b^2) :
    s ≤ Real.sqrt (x^2 + y^2) := by
  have hx : a^2 ≤ x^2 := by
    have h := mul_nonneg (sub_nonneg.mpr hax)
      (show 0 ≤ |x| + a by linarith [abs_nonneg x])
    have he : |x|^2 = x^2 := sq_abs x
    nlinarith
  have hy : b^2 ≤ y^2 := by
    have h := mul_nonneg (sub_nonneg.mpr hby)
      (show 0 ≤ |y| + b by linarith [abs_nonneg y])
    have he : |y|^2 = y^2 := sq_abs y
    nlinarith
  have hz : 0 ≤ x^2+y^2 := by positivity
  have hr := Real.sq_sqrt hz
  have hr0 := Real.sqrt_nonneg (x^2+y^2)
  by_contra! h
  have hp := mul_pos (sub_pos.mpr h)
    (show 0 < s + Real.sqrt (x^2+y^2) by linarith)
  nlinarith

/-- The numerical terminal test contradicts the mathematical Fourier
cap. The analytic origin of the cap and of the interval endpoints
must still be verified separately. -/
theorem score_contradiction (L J T s xl xu yl yu x y : ℝ)
    (hL : L ≤ J) (hs : 0 ≤ s)
    (hx : xl ≤ x ∧ x ≤ xu) (hy : yl ≤ y ∧ y ≤ yu)
    (hroot : s^2 ≤ (absMinorant xl xu)^2 + (absMinorant yl yu)^2)
    (hcap : J + Real.sqrt (x^2+y^2) ≤ T) (hcut : T < L+s) :
    False := by
  have h := norm_minorant (absMinorant xl xu) (absMinorant yl yu) s x y
    (absMinorant_nonneg _ _) (absMinorant_nonneg _ _) hs
    (absMinorant_sound xl xu x hx.1 hx.2)
    (absMinorant_sound yl yu y hy.1 hy.2) hroot
  linarith

/-- Finite union of possible witness families: if every admissible
member is impossible, the family is empty. The proof does not rely
on a numerical success flag. -/
theorem witness_family_exclusion {α : Type*} (P : α → Prop)
    (A B : Set α) (hcover : ∀ a, P a → a ∈ A ∪ B)
    (ha : ∀ a ∈ A, ¬ P a) (hb : ∀ a ∈ B, ¬ P a) :
    ¬ ∃ a, P a := by
  rintro ⟨a, hp⟩
  rcases hcover a hp with h | h
  · exact ha a h hp
  · exact hb a h hp

end
end SpectralTerminal
end Landau
