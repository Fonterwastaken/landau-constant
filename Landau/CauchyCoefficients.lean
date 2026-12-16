import Landau.AnalyticBridge
import Mathlib.Analysis.Complex.Liouville

namespace Landau
namespace CauchyCoefficients

open Set Metric Filter
open scoped Topology

/-- Taylor coefficient defined from the actual iterated derivative. -/
noncomputable def coefficient (g : ℂ → ℂ) (n : ℕ) : ℂ :=
  iteratedDeriv n g 0 / (n.factorial : ℂ)

/-- Cauchy's estimate on an arbitrary strictly smaller observation
circle inside the unit disk. -/
theorem derivative_bound_at_radius (g : ℂ → ℂ)
    (hg : DifferentiableOn ℂ g (ball 0 1))
    (hmap : MapsTo g (ball 0 1) (ball 0 1))
    (n : ℕ) (r : ℝ) (hr : 0 < r) (hr1 : r < 1) :
    ‖iteratedDeriv n g 0‖ ≤ (n.factorial : ℝ)/r^n := by
  have hcl : closure (ball (0:ℂ) r) ⊆ ball 0 1 :=
    (closure_minimal ball_subset_closedBall isClosed_closedBall).trans
      (closedBall_subset_ball hr1)
  have hdiff : DiffContOnCl ℂ g (ball 0 r) :=
    ⟨hg.mono (ball_subset_ball hr1.le),hg.continuousOn.mono hcl⟩
  have hb : ∀ w ∈ sphere (0:ℂ) r, ‖g w‖ ≤ 1 := by
    intro w hw
    have hw' : w ∈ ball (0:ℂ) 1 := by
      rw [mem_ball,mem_sphere.mp hw]
      exact hr1
    have h := hmap hw'
    exact (show ‖g w‖ < 1 by simpa [mem_ball,dist_zero_right] using h).le
  simpa using Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le n hr hdiff hb

/-- Let the circle radius approach one from below. This proves the
actual uniform bound on all inverse-lift Taylor coefficients, not
just the first six coefficients and not a finite numerical check. -/
theorem derivative_bound (g : ℂ → ℂ)
    (hg : DifferentiableOn ℂ g (ball 0 1))
    (hmap : MapsTo g (ball 0 1) (ball 0 1)) (n : ℕ) :
    ‖iteratedDeriv n g 0‖ ≤ (n.factorial : ℝ) := by
  have hc : ContinuousAt (fun r : ℝ => (n.factorial:ℝ)/r^n) 1 :=
    continuousAt_const.div (continuousAt_id.pow n) (by simp)
  have hlim : Tendsto (fun r : ℝ => (n.factorial:ℝ)/r^n)
      (𝓝[<] (1:ℝ)) (𝓝 (n.factorial:ℝ)) := by
    simpa using hc.tendsto.mono_left nhdsWithin_le_nhds
  apply le_of_tendsto hlim
  have hpos : ∀ᶠ r : ℝ in 𝓝[<] 1, 0 < r :=
    nhdsWithin_le_nhds (Ioi_mem_nhds (by norm_num : (0:ℝ)<1))
  have hlt : ∀ᶠ r : ℝ in 𝓝[<] 1, r < 1 := self_mem_nhdsWithin
  filter_upwards [hpos,hlt] with r hr hr1
  exact derivative_bound_at_radius g hg hmap n r hr hr1

theorem coefficient_bound (g : ℂ → ℂ)
    (hg : DifferentiableOn ℂ g (ball 0 1))
    (hmap : MapsTo g (ball 0 1) (ball 0 1)) (n : ℕ) :
    ‖coefficient g n‖ ≤ 1 := by
  unfold coefficient
  rw [norm_div,Complex.norm_natCast]
  exact (div_le_iff₀ (by exact_mod_cast Nat.factorial_pos n)).2
    (by simpa using derivative_bound g hg hmap n)

/-- Apply the bound to the SAME local inverse as in the actual pair
model, so all higher Taylor coefficients are controlled together. -/
theorem pair_inverse_tail {z : SpectralAssembly.PairData} (M : AnalyticBridge.PairModel z) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 z.a) ∧
      MapsTo g (ball 0 z.a) (ball 0 1) ∧ g 0 = 0 ∧
      ‖deriv g 0‖ = 1/2 ∧
      (∀ w ∈ ball (0 : ℂ) z.a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball (0 : ℂ) z.a,
        M.metric.rho w = 2*‖deriv g w‖/(1-‖g w‖^2)) ∧
      ∀ n : ℕ, ‖coefficient g n‖ ≤ 1 := by
  obtain ⟨g,hg,hmap,hg0,hg1,hnz,hrho⟩ := AnalyticBridge.nearest_lift M
  refine ⟨g,hg,hmap,hg0,hg1,hnz,hrho,?_⟩
  intro n
  exact coefficient_bound g (hg.mono (ball_subset_ball M.geometry.1))
    (fun w hw => hmap (ball_subset_ball M.geometry.1 hw)) n

end CauchyCoefficients
end Landau
