import Landau.WeightedEnergyForm
import Landau.InverseLogEnergy

namespace Landau.InversePowerEnergy

open Set Metric MeasureTheory intervalIntegral QuadraticFourier
open scoped BigOperators
noncomputable section

/-- The kth inverse power has the same analytic radius as the inverse.
Here k = n+1, so the constant coefficient vanishes. -/
def power (g : ℂ → ℂ) (n : ℕ) : ℂ → ℂ :=
  fun w => g w ^ (n+1)

def modeTerm (g : ℂ → ℂ) (r M : ℝ) (j : ℕ) (v : ℂ) (n m : ℕ) : ℝ :=
  (1-((m:ℝ)+1)^2/M)*‖X (power g n) r (m+1)‖^2 +
  (1-((m:ℝ)+1)*((m:ℝ)+1+j)/M)*
    WeightedEnergyForm.crossTerm j v (X (power g n) r (m+1))
      (X (power g n) r (m+1+j))

/-- Align the already verified scalar energy summand with the
actual numerator for this same holomorphic inverse power. -/
theorem pointwise (g : ℂ → ℂ) (a r M : ℝ)
    (hM : 0 < M) (hg : DifferentiableOn ℂ g (ball 0 a))
    (z : ℂ) (hz : z ∈ ball 0 a) (n : ℕ) :
    EnergyIntegration.term (r^2/(4*M)) (‖g z‖^2) ‖deriv g z‖ n =
      (‖power g n z‖^2-r^2/M*‖deriv (power g n) z‖^2)/((n:ℝ)+1) := by
  have hd := (hg.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
  have he := EnergySeries.deriv_power_norm_sq g z (deriv g z) hd n
  unfold power EnergyIntegration.term
  rw [he,norm_pow]
  rw [show (‖g z‖^(n+1))^2 = (‖g z‖^2)^(n+1) by
    rw [← pow_mul,← pow_mul,Nat.mul_comm (n+1) 2]]
  have hn : (n:ℝ)+1 ≠ 0 := by positivity
  field_simp [hM.ne',hn]
  <;> ring

/-- Each power contributes precisely its Fourier numerator divided by
the power index. This uses the same phase in the scalar and Fourier
integrals; no double-series rearrangement is needed. -/
theorem power_integral (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M)
    (hg : DifferentiableOn ℂ g (ball 0 a)) (hg0 : g 0 = 0)
    (j : ℕ) (v : ℂ) (n : ℕ) :
    HasSum (fun m : ℕ => (2*Real.pi/((n:ℝ)+1))*modeTerm g r M j v n m)
      (∫ t in (0:ℝ)..2*Real.pi,
        EnergyIntegration.term (r^2/(4*M)) (‖g (circleMap 0 r t)‖^2)
          ‖deriv g (circleMap 0 r t)‖ n*WeightedQuadratic.W j v t) := by
  have hp : DifferentiableOn ℂ (power g n) (ball 0 a) := hg.pow (n+1)
  have hz : power g n 0 = 0 := by simp [power,hg0]
  have h := (WeightedEnergyForm.numerator (power g n) a r M hr hra hM hp hz j v).mul_left
    (1/((n:ℝ)+1))
  have hi : (∫ t in (0:ℝ)..2*Real.pi,
        EnergyIntegration.term (r^2/(4*M)) (‖g (circleMap 0 r t)‖^2)
          ‖deriv g (circleMap 0 r t)‖ n*WeightedQuadratic.W j v t) =
      (1/((n:ℝ)+1))*(∫ t in (0:ℝ)..2*Real.pi,
        (‖power g n (circleMap 0 r t)‖^2-r^2/M*
          ‖deriv (power g n) (circleMap 0 r t)‖^2)*WeightedQuadratic.W j v t) := by
    rw [← intervalIntegral.integral_const_mul]
    congr 1
    funext t
    rw [pointwise g a r M hM hg _ (closedBall_subset_ball hra
      (circleMap_mem_closedBall 0 hr.le t)) n]
    ring
  rw [hi]
  convert h using 1
  funext m
  unfold modeTerm
  ring

/-- Complete nested Fourier series for the actual integrated energy
minus its logarithmic and constant contributions. Summability of the
outer series comes directly from dominated convergence. -/
theorem nested (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (j : ℕ) (v : ℂ) :
    HasSum (fun n : ℕ => ∑' m : ℕ, (2*Real.pi/((n:ℝ)+1))*modeTerm g r M j v n m)
      (∫ t in (0:ℝ)..2*Real.pi,
        (SpectralEnergy.energy (r^2/(4*M))
          (2*‖deriv g (circleMap 0 r t)‖/(1-‖g (circleMap 0 r t)‖^2))-
          Real.log (2*‖deriv g (circleMap 0 r t)‖)-r^2/(4*M))*
          WeightedQuadratic.W j v t) := by
  have hW : Continuous (WeightedQuadratic.W j v) :=
    InverseLogEnergy.W_continuous j v
  have h := EnergyIntegration.actual_circle g a r (r^2/(4*M))
    (WeightedQuadratic.W j v) hr hra hg hm hn hW
  have he (n : ℕ) :
      (∑' m, (2*Real.pi/((n:ℝ)+1))*modeTerm g r M j v n m) =
      ∫ t in (0:ℝ)..2*Real.pi,
        EnergyIntegration.term (r^2/(4*M)) (‖g (circleMap 0 r t)‖^2)
          ‖deriv g (circleMap 0 r t)‖ n*WeightedQuadratic.W j v t :=
    (power_integral g a r M hr hra hM hg hg0 j v n).tsum_eq
  simpa only [he] using h

end
end Landau.InversePowerEnergy
