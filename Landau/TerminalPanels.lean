import Landau.SpectralTerminal

open scoped BigOperators

namespace Landau
namespace TerminalPanels

open MeasureTheory Set intervalIntegral

noncomputable section

/-- The panel integral used by the integer Fourier score. Unlike the
Python implementation, this is a real integral, not a stored flag. -/
def moment (N : ℕ) (u v : ℕ → ℝ) (W : ℝ → ℝ) : ℝ :=
  ∑ k ∈ Finset.range N, v k * (∫ t in u k..u (k+1), W t)

def phaseWeight (C S : ℝ → ℝ) (c s : ℝ) (t : ℝ) : ℝ :=
  1+c*C t+s*S t

theorem phase_nonneg (C S : ℝ → ℝ) (c s t : ℝ)
    (hcs : c^2+s^2=1) (htrig : (C t)^2+(S t)^2=1) :
    0 ≤ phaseWeight C S c s t := by
  have hi : (c*C t+s*S t)^2+(c*S t-s*C t)^2=1 := by
    calc
      _ = (c^2+s^2)*((C t)^2+(S t)^2) := by ring
      _ = 1 := by rw [hcs,htrig,one_mul]
  unfold phaseWeight
  by_contra! h
  have hp := mul_pos (show 0 < -(c*C t+s*S t)-1 by linarith)
    (show 0 < -(c*C t+s*S t)+1 by linarith)
  nlinarith [sq_nonneg (c*S t-s*C t)]

/-- Integrating the stepwise lower profile against any nonnegative
weight gives a lower bound for the actual analytic energy integral. -/
theorem panel_lower (N : ℕ) (u v : ℕ → ℝ) (E W : ℝ → ℝ)
    (hE : Continuous E) (hW : Continuous W)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hminor : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), v k ≤ E t)
    (hpos : ∀ t, 0 ≤ W t) :
    moment N u v W ≤ ∫ t in u 0..u N, E t*W t := by
  unfold moment
  have hEW : Continuous (fun t => E t*W t) := hE.mul hW
  calc
    _ ≤ ∑ k ∈ Finset.range N, ∫ t in u k..u (k+1), E t*W t := by
      apply Finset.sum_le_sum
      intro k hk
      have hk' := Finset.mem_range.mp hk
      rw [← intervalIntegral.integral_const_mul]
      have hvW : Continuous (fun t => v k * W t) := continuous_const.mul hW
      apply intervalIntegral.integral_mono_on (hu k hk')
        (hvW.intervalIntegrable _ _) (hEW.intervalIntegrable _ _)
      intro t ht
      exact mul_le_mul_of_nonneg_right (hminor k hk' t ht) (hpos t)
    _ = _ := intervalIntegral.sum_integral_adjacent_intervals
      (fun k _ => hEW.intervalIntegrable (u k) (u (k+1)))

/-- The real, cosine and sine moments of the same step lower profile
combine linearly for every Fourier phase. -/
theorem moment_phase (N : ℕ) (u v : ℕ → ℝ) (C S : ℝ → ℝ)
    (hC : Continuous C) (hS : Continuous S) (c s : ℝ) :
    moment N u v (phaseWeight C S c s) =
      moment N u v (fun _ => 1) + c*moment N u v C + s*moment N u v S := by
  have h1 : Continuous (fun _ : ℝ => (1 : ℝ)) := continuous_const
  have hc : Continuous (fun t => c*C t) := continuous_const.mul hC
  have hs : Continuous (fun t => s*S t) := continuous_const.mul hS
  have h1c : Continuous (fun t => 1+c*C t) := h1.add hc
  unfold moment
  calc
    _ = ∑ k ∈ Finset.range N,
      (v k*(∫ t in u k..u (k+1), (1 : ℝ)) +
        c*(v k*(∫ t in u k..u (k+1), C t)) +
        s*(v k*(∫ t in u k..u (k+1), S t))) := by
      apply Finset.sum_congr rfl
      intro k _
      unfold phaseWeight
      rw [intervalIntegral.integral_add (h1c.intervalIntegrable _ _)
        (hs.intervalIntegrable _ _),
        intervalIntegral.integral_add (h1.intervalIntegrable _ _)
        (hc.intervalIntegrable _ _),
        intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
      ring
    _ = _ := by simp only [Finset.sum_add_distrib,Finset.mul_sum]

/-- A maximizing phase exists even when both Fourier moments vanish. -/
theorem maximizing_phase (X Y : ℝ) :
    ∃ c s : ℝ, c^2+s^2=1 ∧ c*X+s*Y=Real.sqrt (X^2+Y^2) := by
  have hxy : 0 ≤ X^2+Y^2 := by positivity
  by_cases h0 : X^2+Y^2=0
  · have hx : X=0 := by nlinarith [sq_nonneg Y]
    have hy : Y=0 := by nlinarith [sq_nonneg X]
    exact ⟨1,0,by norm_num,by simp [hx,hy]⟩
  · let r := Real.sqrt (X^2+Y^2)
    have hr : 0 < r := Real.sqrt_pos.2 (lt_of_le_of_ne hxy (Ne.symm h0))
    have hr2 : r^2=X^2+Y^2 := Real.sq_sqrt hxy
    refine ⟨X/r,Y/r,?_,?_⟩
    · field_simp [hr.ne']
      nlinarith
    · change X/r*X+Y/r*Y=r
      field_simp [hr.ne']
      nlinarith

/-- The exact nonlinear Fourier score of a step lower envelope is
bounded by the uniform analytic energy cap. This proves the missing
phase maximization behind score(), not the numerical construction
of the table entries or of the analytic cap. -/
theorem panel_fourier_cap (N : ℕ) (u v : ℕ → ℝ) (E C S : ℝ → ℝ)
    (T : ℝ) (hE : Continuous E) (hC : Continuous C) (hS : Continuous S)
    (htrig : ∀ t, (C t)^2+(S t)^2=1)
    (hu : ∀ k < N, u k ≤ u (k+1))
    (hminor : ∀ k < N, ∀ t ∈ Icc (u k) (u (k+1)), v k ≤ E t)
    (hcap : ∀ c s : ℝ, c^2+s^2=1 →
      (∫ t in u 0..u N, E t*phaseWeight C S c s t) ≤ T) :
    moment N u v (fun _ => 1) +
      Real.sqrt ((moment N u v C)^2+(moment N u v S)^2) ≤ T := by
  obtain ⟨c,s,hcs,hmax⟩ := maximizing_phase (moment N u v C) (moment N u v S)
  have hW : Continuous (phaseWeight C S c s) :=
    (continuous_const.add (continuous_const.mul hC)).add (continuous_const.mul hS)
  have hpos : ∀ t, 0 ≤ phaseWeight C S c s t :=
    fun t => phase_nonneg C S c s t hcs (htrig t)
  have h := le_trans (panel_lower N u v E _ hE hW hu hminor hpos) (hcap c s hcs)
  rw [moment_phase N u v C S hC hS c s] at h
  linarith

end
end TerminalPanels
end Landau
