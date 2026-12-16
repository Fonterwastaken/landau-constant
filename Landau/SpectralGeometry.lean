import Landau.Statement

open scoped BigOperators

namespace Landau

/-- The supremal-radius interpretation used in C57b. Unlike LowerBound,
this does not require the supremum to be attained by a particular disk. -/
def SupLowerBound (r : ℝ) : Prop :=
  ∀ t : ℝ, t < r → LowerBound t

theorem supLowerBound_of_lowerBound {r : ℝ} (h : LowerBound r) :
    SupLowerBound r := by
  intro t ht
  exact lowerBound_mono (le_of_lt ht) h

theorem lowerBound_lt_of_supLowerBound {r t : ℝ}
    (h : SupLowerBound r) (ht : t < r) : LowerBound t :=
  h t ht

/-- Algebraic nearest-pair cap after the geometric opposite-probe lemma.
The cosine lower bound 191/200 follows from cos(.3) ≥ 1-(.3)^2/2. -/
theorem spectral_pair_cap (m d R c : ℝ) (hd : 0 ≤ d)
    (hc : (191 / 200 : ℝ) ≤ c)
    (h : c * (m + d - R) ≤ R - m + d) :
    m ≤ R + (231 / 10000 : ℝ) * d := by
  by_contra! hn
  have hx : 0 ≤ m + d - R := by linarith
  have hm := mul_nonneg (sub_nonneg.mpr hc) hx
  nlinarith

theorem spectral_radial_extent (A m d R : ℝ)
    (ha : A + d ≤ m) (hm : m ≤ R + (231 / 10000 : ℝ) * d) :
    d ≤ (R - A) / (1 - (231 / 10000 : ℝ)) := by
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 1 - 231 / 10000)).2
  linarith

/-- The scalar disk-root upper bound, given the nonnegative radicand. -/
theorem spectral_probe_root (u p v R : ℝ)
    (h : (u - p)^2 + v^2 ≤ R^2) :
    u ≤ p + Real.sqrt (R^2 - v^2) := by
  have hz : 0 ≤ R^2 - v^2 := by nlinarith [sq_nonneg (u - p)]
  have hs := Real.sq_sqrt hz
  have hsn := Real.sqrt_nonneg (R^2 - v^2)
  by_contra! hn
  have hpos : 0 < (u - p - Real.sqrt (R^2 - v^2)) *
      (u - p + Real.sqrt (R^2 - v^2)) := by
    apply mul_pos <;> linarith
  nlinarith

/-- Pointwise maxima of valid lower envelopes remain lower envelopes. -/
theorem spectral_max_minorant {a b v : ℝ} (ha : a ≤ v) (hb : b ≤ v) :
    max a b ≤ v :=
  max_le ha hb

/-- A nonnegative weighted sum preserves a finite lower envelope. -/
theorem spectral_weighted_minorant {ι : Type*} (s : Finset ι)
    (w a b : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hab : ∀ i ∈ s, a i ≤ b i) :
    (∑ i ∈ s, w i * a i) ≤ ∑ i ∈ s, w i * b i := by
  apply Finset.sum_le_sum
  intro i hi
  exact mul_le_mul_of_nonneg_left (hab i hi) (hw i hi)


/-- Expansion underlying the sharper opposite-cone disk inequality. -/
theorem spectral_sharp_pair_identity (m d R c : ℝ) :
    (m - d)^2 + 2*c*(m-d)*(m+d-R) + (m+d-R)^2 - R^2 =
      2*((1+c)*m*(m-R) - (1-c)*d*(R-d)) := by
  ring

/-- Sharp pair product bound implies the linearized upper bound for m. -/
theorem spectral_sharp_pair_linearize (m d R k : ℝ)
    (hR : 0 < R) (h : m*(m-R) ≤ k*d*(R-d)) :
    m ≤ R + k*d*(R-d)/R := by
  have hp : R*(m-R) ≤ k*d*(R-d) := by
    nlinarith [sq_nonneg (m-R)]
  have hq : m-R ≤ k*d*(R-d)/R :=
    (le_div_iff₀ hR).2 (by nlinarith [hp])
  linarith

/-- Exact row-sum identity for the R40 weighted Young tail. -/
theorem spectral_weighted_tail_identity (n j M : ℝ)
    (hM : 0 < M) (hj : 0 ≤ j) (hn : j < n) :
    1 - n^2/M + (n*(n+j)/M-1)*n/(2*(n+j)) +
      (n*(n-j)/M-1)*n/(2*(n-j)) =
        -(j^2)/((n+j)*(n-j)) := by
  have hp : 0 < n+j := by linarith
  have hm : 0 < n-j := by linarith
  field_simp [ne_of_gt hM, ne_of_gt hp, ne_of_gt hm] <;> ring

/-- Consequently the full tail row is nonpositive. -/
theorem spectral_weighted_tail_nonpos (n j M : ℝ)
    (hM : 0 < M) (hj : 0 ≤ j) (hn : j < n) :
    1 - n^2/M + (n*(n+j)/M-1)*n/(2*(n+j)) +
      (n*(n-j)/M-1)*n/(2*(n-j)) ≤ 0 := by
  rw [spectral_weighted_tail_identity n j M hM hj hn]
  have hp : 0 < n+j := by linarith
  have hm : 0 < n-j := by linarith
  exact div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (sq_nonneg j))
    (le_of_lt (mul_pos hp hm))

/-- The second probe may depend on the first witness, but not on its own
witness. Complete exclusion of every conditional second-witness family
contradicts the existence of compatible witnesses. -/
theorem spectral_conditional_probe {α β γ : Type*}
    (P : α → Prop) (Q : β → γ → Prop) (C : α → β → γ → Prop)
    (hfirst : ∃ a, P a) (hsecond : ∀ b, ∃ c, Q b c)
    (hexcl : ∀ a, P a → ∃ b, ∀ c, Q b c → C a b c)
    (hcompat : ∀ a b c, P a → Q b c → ¬ C a b c) : False := by
  obtain ⟨a, ha⟩ := hfirst
  obtain ⟨b, hb⟩ := hexcl a ha
  obtain ⟨c, hc⟩ := hsecond b
  exact hcompat a b c ha hc (hb c hc)

end Landau
