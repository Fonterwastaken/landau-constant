import Landau.PlaneMetric
import Landau.CoherentCover
import Landau.ArchivedAnalyticCaps

namespace Landau
namespace ReleaseReduction

/-- All global covering hypotheses are discharged. The remaining
terminal obligation is explicit and must not be mistaken for the final result. -/
theorem conditional_0526 (h : CoherentCover.TerminalObligation) :
    SupLowerBound (263/500 : ℝ) :=
  CoherentCover.lower_bound PlaneMetric.familyConstruction h

/-- Actual coefficient caps on the logarithm of the SAME global covering
retained by the counterexample reduction. -/
theorem log_caps {z : SpectralAssembly.PairData} (M : AnalyticBridge.PairModel z)
    (G : CoherentCover.GlobalData M.metric) :
    ∃ L : ℂ → ℂ, ArchivedAnalyticCaps.Envelope L ∧
      (∀ w ∈ Metric.ball (0:ℂ) 1, Complex.exp (L w) = deriv G.F w/deriv G.F 0) ∧
      ‖CauchyCoefficients.coefficient L 3‖ < (↑(2893/1000 : ℚ) : ℝ) ∧
      ‖CauchyCoefficients.coefficient L 4‖ < (↑(3966/1000 : ℚ) : ℝ) ∧
      ‖CauchyCoefficients.coefficient L 5‖ < (↑(4721/1000 : ℚ) : ℝ) := by
  obtain ⟨L,hL,h0,hE,hbound⟩ := CoherentCover.log_derivative G
  have h : ArchivedAnalyticCaps.Envelope L := ⟨hL,h0,hbound⟩
  exact ⟨L,h,hE,ArchivedAnalyticCaps.cap3 L h,
    ArchivedAnalyticCaps.cap4 L h,ArchivedAnalyticCaps.cap5 L h⟩

end ReleaseReduction
end Landau
