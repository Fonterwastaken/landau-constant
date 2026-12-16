import Landau.HessianTail
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Topology.Algebra.InfiniteSum.Order

namespace Landau.TailSummation

open scoped BigOperators
noncomputable section

/-- Shift the right-hand contribution of each edge to its endpoint.
The zero prefix is essential: a missing backward edge contributes
zero, not an additional positive quantity. -/
def backward (j : ℕ) (R : ℕ → ℝ) (n : ℕ) : ℝ :=
  if j ≤ n then R (n-j) else 0

theorem backward_shift (j : ℕ) (R : ℕ → ℝ) (n : ℕ) :
    backward j R (n+j) = R n := by
  simp [backward]

theorem backward_summable (j : ℕ) (R : ℕ → ℝ) (hR : Summable R) :
    Summable (backward j R) := by
  apply (summable_nat_add_iff j).mp
  simpa only [backward_shift] using hR

theorem backward_tsum (j : ℕ) (R : ℕ → ℝ) (hR : Summable R) :
    (∑' n, backward j R n) = ∑' n, R n := by
  have h := (backward_summable j R hR).sum_add_tsum_nat_add j
  have hzero : (∑ n ∈ Finset.range j, backward j R n) = 0 := by
    apply Finset.sum_eq_zero
    intro n hn
    simp [backward,not_le.mpr (Finset.mem_range.mp hn)]
  rw [hzero,zero_add] at h
  simp only [backward_shift] at h
  exact h.symm

/-- General infinite edge accounting. All of the right-hand weights
are transferred once, with no truncation error or discarded boundary
term. It applies to arbitrary low-mode coefficients as well. -/
theorem reallocate (j : ℕ) (D E L R : ℕ → ℝ)
    (hD : Summable D) (hE : Summable E) (hL : Summable L) (hR : Summable R)
    (hedge : ∀ n, E n ≤ L n+R n) :
    (∑' n, (D n+E n)) ≤ (∑' n, (D n+L n+backward j R n)) := by
  have hb := backward_summable j R hR
  have he := hE.tsum_le_tsum hedge (hL.add hR)
  rw [hL.tsum_add hR] at he
  rw [hD.tsum_add hE,(hD.add hL).tsum_add hb,hD.tsum_add hL,backward_tsum j R hR]
  linarith

/-- Scalar weights on the two ends of the R40 edge. The first
index is k+n, and the second is k+n+j. -/
def leftCoeff (k j : ℕ) (M : ℝ) (n : ℕ) : ℝ :=
  (((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M-1) *
    ((k+n:ℕ):ℝ)/(2*((k+n+j:ℕ):ℝ))

def rightCoeff (k j : ℕ) (M : ℝ) (n : ℕ) : ℝ :=
  (((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M-1) *
    ((k+n+j:ℕ):ℝ)/(2*((k+n:ℕ):ℝ))

def diagonal (k : ℕ) (M : ℝ) (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  (1-((k+n:ℕ):ℝ)^2/M)*(x n)^2

def leftTerm (k j : ℕ) (M : ℝ) (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  leftCoeff k j M n*(x n)^2

def rightTerm (k j : ℕ) (M : ℝ) (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  rightCoeff k j M n*(x (n+j))^2

def edge (k j : ℕ) (M : ℝ) (u : ℕ → ℝ) (n : ℕ) : ℝ :=
  (1-((k+n:ℕ):ℝ)*((k+n+j:ℕ):ℝ)/M)*u n

/-- Each complete or incomplete row in a tail starting at degree
at least seven is nonpositive. This is the actual infinite indexing
version of the scalar R101 inequality. -/
theorem row_nonpositive (k j : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hk : 7 ≤ k) (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28) (n : ℕ) :
    diagonal k M x n+leftTerm k j M x n+
      backward j (rightTerm k j M x) n ≤ 0 := by
  let a : ℝ := ((k+n:ℕ):ℝ)
  let b : ℝ := j
  have ha : 7 ≤ a := by
    dsimp [a]
    exact_mod_cast (show 7 ≤ k+n by omega)
  have hb : 0 ≤ b := by dsimp [b]; positivity
  have hb3 : b ≤ 3 := by
    dsimp [b]
    exact_mod_cast hj
  obtain ⟨hl,hr,hrow⟩ := HessianTail.tail_row a b M ha hb hb3 hM hM28
  have hback : 0 ≤ (a*(a-b)/M-1)*a/(2*(a-b)) := by
    have h₁ : 0 ≤ a*(a-b)/M-1 := by
      have hh : 1 ≤ a*(a-b)/M := (le_div_iff₀ hM).2 (by simpa using hl)
      linarith
    have h₂ : 0 ≤ a := by linarith
    have h₃ : 0 ≤ 2*(a-b) := by linarith
    exact div_nonneg (mul_nonneg h₁ h₂) h₃
  have hsum : ((k+n+j:ℕ):ℝ) = a+b := by
    dsimp [a,b]
    push_cast
    ring
  have hfull := mul_nonpos_of_nonpos_of_nonneg hrow (sq_nonneg (x n))
  by_cases hn : j ≤ n
  · have he : n-j+j=n := Nat.sub_add_cancel hn
    have hc : ((k+(n-j):ℕ):ℝ) = a-b := by
      dsimp [a,b]
      rw [Nat.cast_add, Nat.cast_sub hn, Nat.cast_add]
      ring
    simp only [backward,hn,ite_true,rightTerm,rightCoeff,leftTerm,leftCoeff,diagonal,
      show k+(n-j)+j=k+n by omega,he,hc,hsum]
    change (1-a^2/M)*(x n)^2+
      ((a*(a+b)/M-1)*a/(2*(a+b)))*(x n)^2+
      (((a-b)*a/M-1)*a/(2*(a-b)))*(x n)^2 ≤ 0
    rw [mul_comm (a-b) a]
    rw [←add_mul,←add_mul]
    exact hfull
  · have hpartial : 1-a^2/M+(a*(a+b)/M-1)*a/(2*(a+b)) ≤ 0 := by
      linarith only [hrow,hback]
    have h := mul_nonpos_of_nonpos_of_nonneg hpartial (sq_nonneg (x n))
    simp only [backward,hn,ite_false,add_zero,diagonal,leftTerm,leftCoeff,hsum]
    change (1-a^2/M)*(x n)^2+
      ((a*(a+b)/M-1)*a/(2*(a+b)))*(x n)^2 ≤ 0
    rw [←add_mul]
    exact h

/-- Every summable Fourier tail beginning at degree >= 7 has
nonpositive total weighted energy, for every phase and every
frequency 1..3. The projection u is bounded by the magnitudes
of the actual two Fourier coefficients. -/
theorem tail_nonpositive (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hk : 7 ≤ k) (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28)
    (hx : ∀ n, 0 ≤ x n) (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (hD : Summable (diagonal k M x)) (hE : Summable (edge k j M u))
    (hL : Summable (leftTerm k j M x)) (hR : Summable (rightTerm k j M x)) :
    (∑' n, (diagonal k M x n+edge k j M u n)) ≤ 0 := by
  have hed (n : ℕ) : edge k j M u n ≤ leftTerm k j M x n+rightTerm k j M x n := by
    let a : ℝ := ((k+n:ℕ):ℝ)
    let b : ℝ := ((k+n+j:ℕ):ℝ)
    have ha : 7 ≤ a := by
      dsimp [a]
      exact_mod_cast (show 7 ≤ k+n by omega)
    have hb : a ≤ b := by
      dsimp [a,b]
      exact_mod_cast (show k+n ≤ k+n+j by omega)
    have hab : M ≤ a*b := by
      have hb7 : 7 ≤ b := ha.trans hb
      have hh := mul_le_mul ha hb7 (by norm_num : (0:ℝ) ≤ 7) (by linarith : 0 ≤ a)
      nlinarith only [hh,hM28]
    have h := HessianTail.tail_edge a b M (x n) (x (n+j)) (u n)
      (by linarith) (by linarith) hM (hx n) (hx _) (hu n) hab
    unfold edge leftTerm rightTerm leftCoeff rightCoeff
    dsimp [a,b] at h
    convert h using 1 <;> ring
  have h := reallocate j _ _ _ _ hD hE hL hR hed
  apply h.trans
  have hs := ((hD.add hL).add (backward_summable j _ hR))
  have hz : Summable (fun _ : ℕ => (0:ℝ)) := summable_zero
  have hh := hs.tsum_le_tsum (row_nonpositive k j M x hk hj hM hM28) hz
  simpa using hh

end
end Landau.TailSummation
