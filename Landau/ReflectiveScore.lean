import Landau.TerminalPanels

open scoped BigOperators

namespace Landau
namespace ReflectiveScore

open Set MeasureTheory intervalIntegral SpectralTerminal TerminalPanels

/-- Rational data for a lower step profile and the outward integrals
of 1, cosine and sine over that panel. The data are untrusted input. -/
structure Panel where
  v : ℚ
  w : ℚ
  cl : ℚ
  cu : ℚ
  sl : ℚ
  su : ℚ
  deriving Repr

structure Score (N : ℕ) where
  panels : Fin N → Panel
  root : ℚ
  cap : ℚ

def nonnegative {N : ℕ} (a : Score N) : Prop :=
  ∀ i : Fin N, 0 ≤ (a.panels i).v

def lo0 {N : ℕ} (a : Score N) : ℚ :=
  (List.ofFn (fun i : Fin N => (a.panels i).v * (a.panels i).w)).sum

def loc {N : ℕ} (a : Score N) : ℚ :=
  (List.ofFn (fun i : Fin N => (a.panels i).v * (a.panels i).cl)).sum

def hic {N : ℕ} (a : Score N) : ℚ :=
  (List.ofFn (fun i : Fin N => (a.panels i).v * (a.panels i).cu)).sum

def los {N : ℕ} (a : Score N) : ℚ :=
  (List.ofFn (fun i : Fin N => (a.panels i).v * (a.panels i).sl)).sum

def his {N : ℕ} (a : Score N) : ℚ :=
  (List.ofFn (fun i : Fin N => (a.panels i).v * (a.panels i).su)).sum

def amin (l u : ℚ) : ℚ := max 0 (max l (-u))

/-- The arithmetic checker uses exact rational operations. It tests
the squared root lower bound without evaluating a real square root. -/
def Accept {N : ℕ} (a : Score N) : Prop :=
  nonnegative a ∧ 0 ≤ a.root ∧
  a.root^2 ≤ amin (loc a) (hic a)^2 + amin (los a) (his a)^2 ∧
  a.cap < lo0 a + a.root

instance {N : ℕ} (a : Score N) : Decidable (Accept a) := by
  unfold Accept nonnegative
  infer_instance

def check {N : ℕ} (a : Score N) : Bool := decide (Accept a)

theorem check_spec {N : ℕ} (a : Score N) (h : check a = true) : Accept a :=
  of_decide_eq_true h

/-- Interpretation of an untrusted rational panel array. All comparisons
are with the actual integrals; in particular this is not a Boolean
'success' field exported by the Python solver. -/
def PanelBounds {N : ℕ} (a : Score N) (u : ℕ → ℝ)
    (C S : ℝ → ℝ) : Prop :=
  ∀ i : Fin N,
    ((a.panels i).w : ℝ) ≤ u (i.val+1)-u i.val ∧
    ((a.panels i).cl : ℝ) ≤ (∫ t in u i.val..u (i.val+1), C t) ∧
    (∫ t in u i.val..u (i.val+1), C t) ≤ ((a.panels i).cu : ℝ) ∧
    ((a.panels i).sl : ℝ) ≤ (∫ t in u i.val..u (i.val+1), S t) ∧
    (∫ t in u i.val..u (i.val+1), S t) ≤ ((a.panels i).su : ℝ)

/-- The four signed sums and unweighted sum in the checker are
sound for every vector of actual panel integrals satisfying the
individual outward enclosures. -/
theorem sum_bounds {N : ℕ} (a : Score N) (hn : nonnegative a)
    (w c s : Fin N → ℝ)
    (h : ∀ i, ((a.panels i).w : ℝ) ≤ w i ∧
      ((a.panels i).cl : ℝ) ≤ c i ∧ c i ≤ ((a.panels i).cu : ℝ) ∧
      ((a.panels i).sl : ℝ) ≤ s i ∧ s i ≤ ((a.panels i).su : ℝ)) :
    (lo0 a : ℝ) ≤ (∑ i, ((a.panels i).v : ℝ)*w i) ∧
    ((loc a : ℝ) ≤ (∑ i, ((a.panels i).v : ℝ)*c i)) ∧
    ((∑ i, ((a.panels i).v : ℝ)*c i) ≤ (hic a : ℝ)) ∧
    ((los a : ℝ) ≤ (∑ i, ((a.panels i).v : ℝ)*s i)) ∧
    ((∑ i, ((a.panels i).v : ℝ)*s i) ≤ (his a : ℝ)) := by
  have hp (i : Fin N) : 0 ≤ ((a.panels i).v : ℝ) := by exact_mod_cast hn i
  constructor
  · simp only [lo0, List.sum_ofFn]
    push_cast
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i).1 (hp i))
  refine ⟨?_,?_,?_,?_⟩
  · simp only [loc, List.sum_ofFn]
    push_cast
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i).2.1 (hp i))
  · simp only [hic, List.sum_ofFn]
    push_cast
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i).2.2.1 (hp i))
  · simp only [los, List.sum_ofFn]
    push_cast
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i).2.2.2.1 (hp i))
  · simp only [his, List.sum_ofFn]
    push_cast
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i).2.2.2.2 (hp i))

theorem rat_cast_max (x y : ℚ) : ((max x y : ℚ) : ℝ) = max (x:ℝ) (y:ℝ) := by
  rcases le_total x y with h | h
  · have h' : (x:ℝ) ≤ (y:ℝ) := by exact_mod_cast h
    rw [max_eq_right h,max_eq_right h']
  · have h' : (y:ℝ) ≤ (x:ℝ) := by exact_mod_cast h
    rw [max_eq_left h,max_eq_left h']

/-- The same proof works for arbitrary panel counts, caps and frequencies.
Only the rational checker is evaluated on individual certificates. -/
theorem arithmetic_sound {N : ℕ} (a : Score N) (hcheck : check a = true)
    (J X Y : ℝ)
    (hJ : (lo0 a : ℝ) ≤ J)
    (hX : (loc a : ℝ) ≤ X ∧ X ≤ (hic a : ℝ))
    (hY : (los a : ℝ) ≤ Y ∧ Y ≤ (his a : ℝ))
    (hcap : J + Real.sqrt (X^2+Y^2) ≤ (a.cap : ℝ)) : False := by
  obtain ⟨_,hr,hs,hcut⟩ := check_spec a hcheck
  have hr' : 0 ≤ (a.root : ℝ) := by exact_mod_cast hr
  have hcut' : (a.cap : ℝ) < (lo0 a : ℝ)+(a.root : ℝ) := by exact_mod_cast hcut
  have hs' : (a.root : ℝ)^2 ≤
      (absMinorant (loc a : ℝ) (hic a : ℝ))^2 +
      (absMinorant (los a : ℝ) (his a : ℝ))^2 := by
    have hh : (a.root : ℝ)^2 ≤
      ((amin (loc a) (hic a) : ℚ) : ℝ)^2 +
      ((amin (los a) (his a) : ℚ) : ℝ)^2 := by exact_mod_cast hs
    simpa [amin, absMinorant, rat_cast_max] using hh
  exact score_contradiction _ J _ _ _ _ _ _ X Y hJ hr' hX hY hs' hcap hcut'

/-- Extend finite panel values to natural indices, using zero off the grid. -/
noncomputable def vals {N : ℕ} (a : Score N) (k : ℕ) : ℝ :=
  if h : k < N then (a.panels ⟨k,h⟩).v else 0

theorem moment_fin {N : ℕ} (a : Score N) (u : ℕ → ℝ) (F : ℝ → ℝ) :
    moment N u (vals a) F =
      ∑ i : Fin N, ((a.panels i).v : ℝ)*(∫ t in u i.val..u (i.val+1), F t) := by
  unfold moment
  calc
    _ = ∑ i : Fin N, vals a i.val * (∫ t in u i.val..u (i.val+1), F t) :=
      (Fin.sum_univ_eq_sum_range (fun k : ℕ => vals a k * (∫ t in u k..u (k+1), F t)) N).symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      simp [vals,i.isLt]

/-- End-to-end score verification: a checked rational panel array,
outward trigonometric integrals and a pointwise lower profile yield a
contradiction to the uniform analytic energy bound. The numerical
data can be generated by an untrusted solver. -/
theorem panel_score_sound {N : ℕ} (a : Score N) (ha : check a = true)
    (u : ℕ → ℝ) (E C S : ℝ → ℝ)
    (hE : Continuous E) (hC : Continuous C) (hS : Continuous S)
    (htrig : ∀ t, (C t)^2+(S t)^2=1)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hminor : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), vals a k ≤ E t)
    (hb : PanelBounds a u C S)
    (hcap : ∀ c s : ℝ, c^2+s^2=1 →
      (∫ t in u 0..u N, E t*phaseWeight C S c s t) ≤ (a.cap : ℝ)) :
    False := by
  have hn := (check_spec a ha).1
  have hsum := sum_bounds a hn
    (fun i => u (i.val+1)-u i.val)
    (fun i => ∫ t in u i.val..u (i.val+1), C t)
    (fun i => ∫ t in u i.val..u (i.val+1), S t) hb
  have h0 := moment_fin a u (fun _ => 1)
  simp only [intervalIntegral.integral_const, smul_eq_mul, mul_one] at h0
  have hc := moment_fin a u C
  have hs := moment_fin a u S
  have h := panel_fourier_cap N u (vals a) E C S (a.cap : ℝ)
    hE hC hS htrig hu hminor hcap
  apply arithmetic_sound a ha (moment N u (vals a) (fun _ => 1))
    (moment N u (vals a) C) (moment N u (vals a) S)
  · rw [h0]
    exact hsum.1
  · rw [hc]
    exact ⟨hsum.2.1,hsum.2.2.1⟩
  · rw [hs]
    exact ⟨hsum.2.2.2.1,hsum.2.2.2.2⟩
  · exact h

/-- Also cover the unweighted channel and fixed-phase Hessian cuts.
The scalar weight is nonnegative, and w is its lower integral bound. -/
def AcceptWeighted {N : ℕ} (a : Score N) : Prop :=
  nonnegative a ∧ a.cap < lo0 a

instance {N : ℕ} (a : Score N) : Decidable (AcceptWeighted a) := by
  unfold AcceptWeighted nonnegative
  infer_instance

def checkWeighted {N : ℕ} (a : Score N) : Bool := decide (AcceptWeighted a)

theorem weighted_sound {N : ℕ} (a : Score N) (ha : checkWeighted a = true)
    (u : ℕ → ℝ) (E W : ℝ → ℝ) (hE : Continuous E) (hW : Continuous W)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hminor : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), vals a k ≤ E t)
    (hpos : ∀ t, 0 ≤ W t)
    (hpanel : ∀ i : Fin N, ((a.panels i).w : ℝ) ≤
      (∫ t in u i.val..u (i.val+1), W t))
    (hcap : (∫ t in u 0..u N, E t*W t) ≤ (a.cap : ℝ)) : False := by
  have hh : AcceptWeighted a := of_decide_eq_true ha
  obtain ⟨hn,hcut⟩ := hh
  have hsum : (lo0 a : ℝ) ≤ moment N u (vals a) W := by
    rw [moment_fin]
    simp only [lo0, List.sum_ofFn]
    push_cast
    apply Finset.sum_le_sum
    intro i _
    have hp : 0 ≤ ((a.panels i).v : ℝ) := by exact_mod_cast hn i
    exact mul_le_mul_of_nonneg_left (hpanel i) hp
  have h := panel_lower N u (vals a) E W hE hW hu hminor hpos
  have hcut' : (a.cap : ℝ) < (lo0 a : ℝ) := by exact_mod_cast hcut
  linarith

end ReflectiveScore
end Landau
