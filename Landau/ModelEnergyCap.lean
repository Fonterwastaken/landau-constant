import Landau.ArchiveEnergyCap
import Landau.ActualPairPanels

namespace Landau.ModelEnergyCap

open Set Metric MeasureTheory intervalIntegral TaylorAlgebra AnalyticBridge CoherentCover
open scoped BigOperators
noncomputable section

/-- A frozen ordinary cap is an inequality for every genuine analytic
inverse with the established coefficient majorants and every unit phase. -/
def OrdinaryCap (r M : ℝ) (j : ℕ) (C : ℝ) : Prop :=
  ∀ (g : ℂ → ℂ) (a : ℝ),
    r < a →
    DifferentiableOn ℂ g (ball 0 a) →
    MapsTo g (ball 0 a) (ball 0 1) → g 0 = 0 →
    (∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0) →
    c g 1 = 1/2 → c g 2 = 0 →
    (∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i) →
    ∀ v : ℂ, ‖v‖ ≤ 1 → Continuous (ArchiveEnergyCap.energy g r M) →
      (∫ t in (0:ℝ)..2*Real.pi,
        ArchiveEnergyCap.energy g r M t*WeightedQuadratic.W j v t) ≤ C

def metricEnergy {U : Set ℂ} (D : MetricData U) (r M t : ℝ) : ℝ :=
  SpectralEnergy.energy (r^2/(4*M)) (D.rho (circleMap 0 r t))

/-- The actual density of the same global covering supplies the
analytic inverse, its exact jets, and the required continuity.
No independent metric or inverse is introduced at a terminal. -/
theorem actual_circle {U : Set ℂ} {D : MetricData U} (G : GlobalData D)
    (r M : ℝ) (hr : 0 < r) (hr1 : r < 1)
    (j : ℕ) (C : ℝ) (hc : OrdinaryCap r M j C)
    (v : ℂ) (hv : ‖v‖ ≤ 1) :
    (∫ t in (0:ℝ)..2*Real.pi, metricEnergy D r M t*WeightedQuadratic.W j v t) ≤ C := by
  have hU := AnalyticBridge.unit_ball D
  obtain ⟨g,hg,hm,hg0,hn,hrho,g1,g2,g3,g4,g5,g6⟩ :=
    ActualInverseJets.actual G 1 (by norm_num) hU
  have hp := PowerMajorants.archiveP_bound g hg0 g1 g2 g3 g4 g5 g6
  have hmem (t : ℝ) : circleMap (0:ℂ) r t ∈ ball 0 1 :=
    closedBall_subset_ball hr1 (circleMap_mem_closedBall 0 hr.le t)
  have hcirc : Continuous (fun t : ℝ => circleMap (0:ℂ) r t) := by
    unfold circleMap
    fun_prop
  have hρ : Continuous (fun t => D.rho (circleMap 0 r t)) :=
    continuousOn_univ.mp (D.continuous.comp hcirc.continuousOn
      (fun t _ => hU (hmem t)))
  have hne (t : ℝ) : D.rho (circleMap 0 r t) ≠ 0 :=
    ne_of_gt (lt_of_lt_of_le zero_lt_one (D.minimum _ (hU (hmem t))))
  have he : Continuous (metricEnergy D r M) := by
    change Continuous (fun t => Real.log (D.rho (circleMap 0 r t))-
      r^2/(4*M)*((D.rho (circleMap 0 r t))^2-1))
    exact (hρ.log hne).sub (continuous_const.mul ((hρ.pow 2).sub continuous_const))
  have hform : metricEnergy D r M = ArchiveEnergyCap.energy g r M := by
    funext t
    unfold metricEnergy ArchiveEnergyCap.energy
    rw [hrho _ (hmem t)]
  have he' : Continuous (ArchiveEnergyCap.energy g r M) := hform ▸ he
  rw [hform]
  exact hc g 1 hr1 hg hm hg0 hn g1 g2 hp v hv he'

end
end Landau.ModelEnergyCap
