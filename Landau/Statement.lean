import Mathlib

namespace Landau

/-- The normalized holomorphic class on the open unit disk. -/
def Admissible (f : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ f (Metric.ball (0 : ℂ) 1) ∧ deriv f 0 = 1

/-- A universal lower-bound statement, not an asserted theorem. -/
def LowerBound (r : ℝ) : Prop :=
  ∀ f : ℂ → ℂ, Admissible f →
    ∃ c : ℂ, Metric.ball c r ⊆ f '' Metric.ball (0 : ℂ) 1

/-- The first research target. No proof is supplied or assumed. -/
def Target : Prop := LowerBound (13 / 25)

theorem lowerBound_mono {r s : ℝ} (h : r ≤ s) (hs : LowerBound s) :
    LowerBound r := by
  intro f hf
  obtain ⟨c, hc⟩ := hs f hf
  refine ⟨c, ?_⟩
  intro x hx
  apply hc
  exact Metric.mem_ball.mpr (lt_of_lt_of_le (Metric.mem_ball.mp hx) h)

end Landau
