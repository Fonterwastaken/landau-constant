import Landau.ReflectiveScore

namespace Landau.HalfScores

open Set MeasureTheory intervalIntegral ReflectiveScore TerminalPanels
noncomputable section

/-- Lower score on one half of a circle. Unlike a full-circle Fourier
score, this needs only the actual nonnegative weight and lower
integral of that weight on each panel. -/
theorem lower_score {N : ℕ} (a : Score N) (hn : nonnegative a)
    (u : ℕ → ℝ) (E W : ℝ → ℝ) (hE : Continuous E) (hW : Continuous W)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hminor : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), vals a k ≤ E t)
    (hpos : ∀ t, 0 ≤ W t)
    (hpanel : ∀ i : Fin N, ((a.panels i).w:ℝ) ≤
      (∫ t in u i.val..u (i.val+1), W t)) :
    (lo0 a:ℝ) ≤ ∫ t in u 0..u N, E t*W t := by
  have hsum : (lo0 a:ℝ) ≤ moment N u (vals a) W := by
    rw [moment_fin]
    simp only [lo0,List.sum_ofFn]
    push_cast
    apply Finset.sum_le_sum
    intro i _
    have hp : 0 ≤ ((a.panels i).v:ℝ) := by exact_mod_cast hn i
    exact mul_le_mul_of_nonneg_left (hpanel i) hp
  exact hsum.trans (panel_lower N u (vals a) E W hE hW hu hminor hpos)

def Accept {N P : ℕ} (a : Score N) (b : Score P) (cap : ℚ) : Prop :=
  nonnegative a ∧ nonnegative b ∧ cap < lo0 a+lo0 b

instance {N P : ℕ} (a : Score N) (b : Score P) (cap : ℚ) :
    Decidable (Accept a b cap) := by
  unfold Accept nonnegative
  infer_instance

def check {N P : ℕ} (a : Score N) (b : Score P) (cap : ℚ) : Bool :=
  decide (Accept a b cap)

/-- Two different complete witness-family lower profiles on disjoint
adjacent halves may be combined. Both compare to the SAME actual
energy and SAME phase, avoiding an illicit independent phase maximum. -/
theorem sound {N P : ℕ} (a : Score N) (b : Score P) (cap : ℚ)
    (hc : check a b cap = true) (u v : ℕ → ℝ) (E W : ℝ → ℝ)
    (hE : Continuous E) (hW : Continuous W)
    (hjoin : u N = v 0)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hv : ∀ k < P, v k ≤ v (k+1))
    (ha : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), vals a k ≤ E t)
    (hb : ∀ k < P, ∀ t ∈ Icc (v k) (v (k+1)), vals b k ≤ E t)
    (hpos : ∀ t, 0 ≤ W t)
    (hpa : ∀ i : Fin N, ((a.panels i).w:ℝ) ≤
      (∫ t in u i.val..u (i.val+1), W t))
    (hpb : ∀ i : Fin P, ((b.panels i).w:ℝ) ≤
      (∫ t in v i.val..v (i.val+1), W t))
    (hcap : (∫ t in u 0..v P, E t*W t) ≤ (cap:ℝ)) : False := by
  obtain ⟨hna,hnb,hcut⟩ : Accept a b cap := of_decide_eq_true hc
  have hcut' : (cap:ℝ) < (lo0 a:ℝ)+(lo0 b:ℝ) := by exact_mod_cast hcut
  have h1 := lower_score a hna u E W hE hW hu ha hpos hpa
  have h2 := lower_score b hnb v E W hE hW hv hb hpos hpb
  rw [←hjoin] at h2
  have hEW : Continuous (fun t => E t*W t) := hE.mul hW
  have hj := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    (hEW.intervalIntegrable (u 0) (u N)) (hEW.intervalIntegrable (u N) (v P))
  linarith

end
end Landau.HalfScores
