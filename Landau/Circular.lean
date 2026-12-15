import Landau.Consolidation

namespace Landau

/-- Conservative circular intersection used by the source-angle verifier:
an index belonging to any of three adjacent translated anchor intervals
cannot be discarded by the two endpoint tests. -/
theorem circular_window_keep {l h a b k n : ℤ}
    (hn : 0 ≤ n) (hl : l ≤ k) (hh : k ≤ h)
    (hmem : (a - n ≤ k ∧ k ≤ b - n) ∨
      (a ≤ k ∧ k ≤ b) ∨ (a + n ≤ k ∧ k ≤ b + n)) :
    (if b - n < l then max l a else l) ≤ k ∧
      k ≤ (if h < a + n then min h b else h) := by
  rcases hmem with hmem | hmem | hmem <;>
    rcases hmem with ⟨ha, hb⟩ <;>
    split_ifs <;> (try simp only [max_le_iff, le_min_iff]) <;> omega

/-- With the current interval inside a half turn and the widened anchor
inside one turn, shifts by two or more full turns cannot intersect. -/
theorem circular_window_three_shifts {j k a b n q : ℤ}
    (hn : 0 < n)
    (hkl : 2*j-n ≤ 2*k) (hkh : 2*k ≤ 2*j+n)
    (hal : j-n ≤ a) (hbh : b ≤ j+n)
    (ha : a+q*n ≤ k) (hb : k ≤ b+q*n) :
    -1 ≤ q ∧ q ≤ 1 := by
  constructor
  · by_contra! hc
    have hq : q ≤ -2 := by omega
    have hm := mul_le_mul_of_nonneg_right hq hn.le
    linarith
  · by_contra! hc
    have hq : 2 ≤ q := by omega
    have hm := mul_le_mul_of_nonneg_right hq hn.le
    linarith

end Landau
