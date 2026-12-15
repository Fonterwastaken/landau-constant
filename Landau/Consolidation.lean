import Landau.Domain

namespace Landau
open Set

/-- Exact arithmetic margin between the recorded R10 rational and the
public target. This statement does not assert that R10 is a Landau bound. -/
theorem r10_rational_slack :
    (5153 / 10000 : ℝ) <
      135082879847074993075447 / 262144000000000000000000 := by
  norm_num

/-- A positive margin permits compact shrinking without losing the target. -/
theorem exists_shrink_for_strict_target {C R : ℝ} (hC : 0 < C) (h : C < R) :
    ∃ s : ℝ, 0 < s ∧ s < 1 ∧ C < s * R := by
  have hR : 0 < R := lt_trans hC h
  have hq : C / R < 1 := (div_lt_iff₀ hR).2 (by simpa using h)
  obtain ⟨s, hs, hs'⟩ := exists_between hq
  exact ⟨s, lt_trans (div_pos hC hR) hs, hs', (div_lt_iff₀ hR).1 hs⟩

/-- One step of the conditional turning-budget argument. A clearance
below the target forces the next budget when the current test passes. -/
theorem budget_step {clearance base budget excess target : ℝ}
    (hbase : base + excess ≤ clearance)
    (hstage : target ≤ base + budget)
    (hfail : clearance < target) : excess < budget := by
  linarith

/-- A projected lower bound on every point outside a region proves disk
containment. For Landau (rather than inverse Bloch) no gluing of inverse
branches is needed once inclusion in the image is established. -/
theorem disk_subset_of_projected_complement (S : Set ℂ) (c : ℂ) (R : ℝ)
    (h : ∀ z ∉ S, ∃ v : ℂ, ‖v‖ = 1 ∧ R ≤ (v * (z - c)).re) :
    Metric.ball c R ⊆ S := by
  intro z hz
  by_contra hn
  obtain ⟨v, hv, hp⟩ := h z hn
  have hd : R ≤ dist z c := calc
    R ≤ (v * (z - c)).re := hp
    _ ≤ ‖v * (z - c)‖ := Complex.re_le_norm _
    _ = dist z c := by rw [norm_mul, hv, one_mul, dist_eq_norm]
  exact (not_lt_of_ge hd) (Metric.mem_ball.mp hz)

end Landau
