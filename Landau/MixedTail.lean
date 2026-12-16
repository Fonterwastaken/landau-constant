import Landau.TailSummation

namespace Landau.MixedTail

open TailSummation
open scoped BigOperators
noncomputable section

/-- Only edges whose upper endpoint has degree at least seven are
absorbed. Edges between two low modes remain intact. -/
def high (k j : ℕ) (f : ℕ → ℝ) (n : ℕ) : ℝ :=
  if 7 ≤ k+n+j then f n else 0

def low (k j : ℕ) (f : ℕ → ℝ) (n : ℕ) : ℝ :=
  if 7 ≤ k+n+j then 0 else f n

theorem high_summable (k j : ℕ) (f : ℕ → ℝ)
    (hf : Summable (fun n => ‖f n‖)) : Summable (high k j f) :=
  hf.of_norm_bounded (fun n => by unfold high; split_ifs <;> simp)

theorem low_summable (k j : ℕ) (f : ℕ → ℝ)
    (hf : Summable (fun n => ‖f n‖)) : Summable (low k j f) :=
  hf.of_norm_bounded (fun n => by unfold low; split_ifs <;> simp)

theorem split_edge (k j : ℕ) (f : ℕ → ℝ) (n : ℕ) :
    low k j f n + high k j f n = f n := by
  unfold low high
  split_ifs <;> simp

theorem row_nonpositive_at (k j : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28) (n : ℕ) (hk : 7 ≤ k+n) :
    diagonal k M x n+leftTerm k j M x n+
      backward j (rightTerm k j M x) n ≤ 0 := by
  let a : ℝ := ((k+n:ℕ):ℝ)
  let b : ℝ := j
  have ha : 7 ≤ a := by
    dsimp [a]
    exact_mod_cast hk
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


/-- Correct high-edge Young transfer including the mixed low-high
boundary: the smaller endpoint can be as low as four. -/
theorem high_edge (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28)
    (hx : ∀ n, 0 ≤ x n) (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (n : ℕ) :
    high k j (edge k j M u) n ≤
      high k j (leftTerm k j M x) n+high k j (rightTerm k j M x) n := by
  by_cases hn : 7 ≤ k+n+j
  · simp only [high,hn,ite_true]
    let a : ℝ := ((k+n:ℕ):ℝ)
    let b : ℝ := ((k+n+j:ℕ):ℝ)
    have ha : 4 ≤ a := by
      dsimp [a]
      exact_mod_cast (show 4 ≤ k+n by omega)
    have hb : 7 ≤ b := by
      dsimp [b]
      exact_mod_cast hn
    have hab : M ≤ a*b := by
      have hh' : (28:ℝ) ≤ a*b := by
        have hprod := mul_le_mul ha hb (by norm_num : (0:ℝ) ≤ 7) (by linarith : 0 ≤ a)
        nlinarith only [hprod]
      exact hM28.trans hh'
    have h := HessianTail.tail_edge a b M (x n) (x (n+j)) (u n)
      (by linarith) (by linarith) hM (hx n) (hx _) (hu n) hab
    unfold edge leftTerm rightTerm leftCoeff rightCoeff
    dsimp [a,b] at h
    convert h using 1
    ring
  · simp [high,hn]

def row (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ) (n : ℕ) : ℝ :=
  diagonal k M x n + low k j (edge k j M u) n +
    high k j (leftTerm k j M x) n +
    backward j (high k j (rightTerm k j M x)) n

theorem row_high_nonpositive (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28)
    (n : ℕ) (hn : 7 ≤ k+n) : row k j M x u n ≤ 0 := by
  have hn' : 7 ≤ k+n+j := by omega
  have hb : backward j (high k j (rightTerm k j M x)) n =
      backward j (rightTerm k j M x) n := by
    by_cases h : j ≤ n
    · simp [backward,high,h,show k+(n-j)+j=k+n by omega,hn]
    · simp [backward,h]
  unfold row
  rw [hb]
  simp only [low,high,hn',ite_true,add_zero]
  exact row_nonpositive_at k j M x hj hM hM28 n hn

theorem row_low (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ) (n : ℕ)
    (hn : k+n < 7) :
    row k j M x u n = diagonal k M x n + low k j (edge k j M u) n +
      high k j (leftTerm k j M x) n := by
  have hb : backward j (high k j (rightTerm k j M x)) n = 0 := by
    by_cases h : j ≤ n
    · simp [backward,high,h,show k+(n-j)+j=k+n by omega,not_le.mpr hn]
    · simp [backward,h]
  simp [row,hb]

/-- Full R40 reduction to the finite low-mode sum, with no omission
of cross edges. The right-end contributions of mixed edges are
absorbed by nonpositive high rows; left-end contributions remain.
The actual analytic series must supply absolute summability. -/
theorem finite_remainder (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28)
    (hx : ∀ n, 0 ≤ x n) (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (hD : Summable (diagonal k M x))
    (hE : Summable (fun n => ‖edge k j M u n‖))
    (hL : Summable (fun n => ‖leftTerm k j M x n‖))
    (hR : Summable (fun n => ‖rightTerm k j M x n‖)) :
    (∑' n, (diagonal k M x n+edge k j M u n)) ≤
      ∑ n ∈ Finset.range (7-k),
        (diagonal k M x n+low k j (edge k j M u) n+
          high k j (leftTerm k j M x) n) := by
  let D := diagonal k M x
  let E := edge k j M u
  let L := high k j (leftTerm k j M x)
  let R := high k j (rightTerm k j M x)
  let EL := low k j E
  let EH := high k j E
  have hEL : Summable EL := low_summable _ _ _ hE
  have hEH : Summable EH := high_summable _ _ _ hE
  have hL' : Summable L := high_summable _ _ _ hL
  have hR' : Summable R := high_summable _ _ _ hR
  have h0 := reallocate j (fun n => D n+EL n) EH L R
    (hD.add hEL) hEH hL' hR' (high_edge k j M x u hj hM hM28 hx hu)
  have he : (fun n => (D n+EL n)+EH n) = (fun n => D n+E n) := by
    funext n
    rw [add_assoc]
    exact congrArg (D n + ·) (split_edge k j E n)
  rw [he] at h0
  change (∑' n, (D n+E n)) ≤ (∑' n, row k j M x u n) at h0
  have hS : Summable (row k j M x u) :=
    ((hD.add hEL).add hL').add (backward_summable j R hR')
  have hshift := (summable_nat_add_iff (7-k)).2 hS
  have htail : (∑' n, row k j M x u (n+(7-k))) ≤ 0 := by
    have hzero : Summable (fun _ : ℕ => (0:ℝ)) := summable_zero
    have h := hshift.tsum_le_tsum (fun n => row_high_nonpositive k j M x u
      hj hM hM28 (n+(7-k)) (by omega)) hzero
    simpa using h
  have hsplit := hS.sum_add_tsum_nat_add (7-k)
  have hsum : (∑ n ∈ Finset.range (7-k), row k j M x u n) =
      ∑ n ∈ Finset.range (7-k),
        (diagonal k M x n+low k j (edge k j M u) n+
          high k j (leftTerm k j M x) n) := by
    apply Finset.sum_congr rfl
    intro n hn
    exact row_low k j M x u n (by have := Finset.mem_range.mp hn; omega)
  rw [hsum] at hsplit
  change (∑' n, (D n+E n)) ≤ _
  linarith only [h0,hsplit,htail]

end
end Landau.MixedTail
