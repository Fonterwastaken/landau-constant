import Landau.HessianTail

namespace Landau
namespace QuadraticBox

open scoped BigOperators
noncomputable section

def form {n : ℕ} (C : Fin n → Fin n → ℝ) (x : Fin n → ℝ) : ℝ :=
  ∑ i, ∑ j, C i j*x i*x j

def row {n : ℕ} (C : Fin n → Fin n → ℝ) (w : Fin n → ℝ) (i : Fin n) : ℝ :=
  ∑ j, C i j*(w j/w i)

/-- A positive rational diagonal scaling certifies an upper bound
for a symmetric quadratic form with nonnegative off-diagonal entries.
The optimizer is not trusted and no maximizer existence is needed. -/
theorem weighted_box {n : ℕ} (C : Fin n → Fin n → ℝ)
    (x b w : Fin n → ℝ) (hs : ∀ i j, C i j = C j i)
    (hc : ∀ i j, i ≠ j → 0 ≤ C i j)
    (hw : ∀ i, 0 < w i) (hx : ∀ i, 0 ≤ x i) (hb : ∀ i, x i ≤ b i) :
    form C x ≤ ∑ i, max 0 (row C w i)*(b i)^2 := by
  have hp (i j : Fin n) :
      2*(C i j*x i*x j) ≤
        C i j*(w j/w i)*(x i)^2 + C j i*(w i/w j)*(x j)^2 := by
    by_cases h : i = j
    · subst j
      rw [div_self (hw i).ne']
      ring_nf
      exact le_rfl
    · have hY := HessianTail.weighted_young (w j) (w i) (x i) (x j) (hw j) (hw i)
      have hh := mul_le_mul_of_nonneg_left hY (hc i j h)
      rw [← hs i j]
      nlinarith only [hh]
  have hswap :
      (∑ i : Fin n, ∑ j : Fin n, C j i*(w i/w j)*(x j)^2) =
      ∑ i : Fin n, ∑ j : Fin n, C i j*(w j/w i)*(x i)^2 := by
    exact Finset.sum_comm
  have hr :
      (∑ i : Fin n, ∑ j : Fin n, C i j*(w j/w i)*(x i)^2) =
      ∑ i : Fin n, row C w i*(x i)^2 := by
    apply Finset.sum_congr rfl
    intro i _
    unfold row
    rw [Finset.sum_mul]
  have h2 : 2*form C x ≤ 2*(∑ i, row C w i*(x i)^2) := calc
    _ = ∑ i : Fin n, ∑ j : Fin n, 2*(C i j*x i*x j) := by
      simp only [form,Finset.mul_sum]
    _ ≤ ∑ i : Fin n, ∑ j : Fin n,
        (C i j*(w j/w i)*(x i)^2 + C j i*(w i/w j)*(x j)^2) :=
      Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hp i j))
    _ = _ := by
      simp only [Finset.sum_add_distrib]
      rw [hswap,hr]
      ring
  apply (show form C x ≤ ∑ i, row C w i*(x i)^2 by linarith only [h2]).trans
  apply Finset.sum_le_sum
  intro i _
  have hx2 : (x i)^2 ≤ (b i)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr (hb i))
      (add_nonneg (le_trans (hx i) (hb i)) (hx i))]
  exact (mul_le_mul_of_nonneg_right (le_max_right 0 (row C w i)) (sq_nonneg _)).trans
    (mul_le_mul_of_nonneg_left hx2 (le_max_left 0 (row C w i)))

end

/-- The certificate contains the exact matrix and box and arbitrary
positive Young weights; the independent checker computes its bound. -/
structure Block (n : ℕ) where
  C : Fin n → Fin n → ℚ
  b : Fin n → ℚ
  w : Fin n → ℚ
  cap : ℚ

def active {n : ℕ} (B : Block n) (i j : Fin n) : ℚ :=
  if B.b i = 0 ∨ B.b j = 0 then 0 else B.C i j

def qrow {n : ℕ} (B : Block n) (i : Fin n) : ℚ :=
  ∑ j, active B i j*(B.w j/B.w i)

def qbound {n : ℕ} (B : Block n) : ℚ :=
  ∑ i, max 0 (qrow B i)*(B.b i)^2

abbrev Check {n : ℕ} (B : Block n) : Prop :=
  (∀ i j, B.C i j = B.C j i) ∧
  (∀ i j, i ≠ j → 0 ≤ B.C i j) ∧
  (∀ i, 0 < B.w i) ∧ qbound B ≤ B.cap

/-- A zero upper bound forces the actual coordinate to be zero.
This justifies dropping edges incident to such coordinates. -/
theorem checked {n : ℕ} (B : Block n) (h : Check B)
    (x : Fin n → ℝ) (hx : ∀ i, 0 ≤ x i) (hb : ∀ i, x i ≤ (B.b i : ℝ)) :
    form (fun i j => (B.C i j : ℝ)) x ≤ (B.cap : ℝ) := by
  let D : Fin n → Fin n → ℝ := fun i j => (active B i j : ℝ)
  have he : form (fun i j => (B.C i j : ℝ)) x = form D x := by
    unfold form
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    dsimp [D]
    unfold active
    split_ifs with hh
    · rcases hh with hi|hj
      · have hz : x i = 0 := by
          have hh' := hb i
          rw [hi,Rat.cast_zero] at hh'
          linarith [hx i]
        simp [hz]
      · have hz : x j = 0 := by
          have hh' := hb j
          rw [hj,Rat.cast_zero] at hh'
          linarith [hx j]
        simp [hz]
    · rfl
  have hs : ∀ i j, D i j = D j i := by
    intro i j
    dsimp [D,active]
    by_cases hi : B.b i = 0
    · simp [hi]
    · by_cases hj : B.b j = 0
      · simp [hj]
      · simp [hi,hj,h.1 i j]
  have hc : ∀ i j, i ≠ j → 0 ≤ D i j := by
    intro i j hij
    dsimp [D,active]
    split_ifs
    · norm_num
    · exact_mod_cast h.2.1 i j hij
  have hw : ∀ i, (0:ℝ) < (B.w i : ℝ) := by
    intro i
    exact_mod_cast h.2.2.1 i
  have hreal := weighted_box D x (fun i => (B.b i : ℝ))
    (fun i => (B.w i : ℝ)) hs hc hw hx hb
  have hr (i : Fin n) : row D (fun i => (B.w i : ℝ)) i = (qrow B i : ℝ) := by
    unfold row qrow D
    push_cast
    rfl
  have hcast : (qbound B : ℝ) ≤ (B.cap : ℝ) := by exact_mod_cast h.2.2.2
  rw [he]
  apply hreal.trans
  rw [← show (qbound B : ℝ) =
      ∑ i, max 0 (row D (fun i => (B.w i : ℝ)) i)*(B.b i : ℝ)^2 by
    unfold qbound
    push_cast
    apply Finset.sum_congr rfl
    intro i _
    rw [hr]]
  exact hcast

/-- The actual R40 inverse coefficient majorants (not exported
arbitrary matrix entries). -/
def majorant : ℕ → ℚ
  | 1 => 1/2
  | 3 => 1/24
  | 4 => 2893/64000
  | 5 => (7/30+3966/5000)/32
  | 6 => (5/12*(2893/1000)+4721/6000)/64
  | _ => 0

def powCoeff : ℕ → ℕ → ℚ
  | 0, n => if n = 0 then 1 else 0
  | k+1, n => ∑ i ∈ Finset.range (n+1), majorant i*powCoeff k (n-i)

def edge (M n m : ℕ) : ℚ :=
  |1-(n:ℚ)*(m:ℚ)/M|/2

def actualMatrix (k j M : ℕ) (i l : Fin (5-k)) : ℚ :=
  let n := k+2+i.val
  let m := k+2+l.val
  if i = l then
    1-(n:ℚ)^2/M +
      (if j ≠ 0 ∧ 6 < n+j then edge M n (n+j)*(n:ℚ)/(n+j) else 0)
  else if j ≠ 0 ∧ max n m-min n m = j then edge M n m else 0

def actualBox (r : ℚ) (k : ℕ) (i : Fin (5-k)) : ℚ :=
  r^(k+2+i.val)*powCoeff k (k+2+i.val)

/-- Only weights and an upper cap are proposed by Python. The
matrix and majorants are computed in Lean from the true channel. -/
def actualBlock (r : ℚ) (M k j : ℕ)
    (w : Fin (5-k) → ℚ) (cap : ℚ) : Block (5-k) :=
  ⟨actualMatrix k j M,actualBox r k,w,cap⟩

/-- Structural checks proved once, independently of any proposed
weights or cap. Only the small rational numerical inequalities
remain per certificate. -/
theorem actual_symm (k j M : ℕ) (i l : Fin (5-k)) :
    actualMatrix k j M i l = actualMatrix k j M l i := by
  by_cases h : i = l
  · subst l
    rfl
  · have h' : l ≠ i := Ne.symm h
    simp [actualMatrix,h,h',max_comm,min_comm,edge,mul_comm,mul_left_comm,mul_assoc]

theorem actual_offdiag (k j M : ℕ) (i l : Fin (5-k)) (h : i ≠ l) :
    0 ≤ actualMatrix k j M i l := by
  simp only [actualMatrix,h,ite_false]
  split_ifs
  · unfold edge
    positivity
  · norm_num

theorem check_actualBlock (r : ℚ) (M k j : ℕ)
    (w : Fin (5-k) → ℚ) (cap : ℚ)
    (hw : ∀ i, 0 < w i) (hc : qbound (actualBlock r M k j w cap) ≤ cap) :
    Check (actualBlock r M k j w cap) :=
  ⟨actual_symm k j M,actual_offdiag k j M,hw,hc⟩

end QuadraticBox
end Landau
