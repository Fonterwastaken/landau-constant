import Landau.WeightedQuadratic
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

namespace Landau.WeightedEnergyForm

open Set Metric MeasureTheory intervalIntegral QuadraticFourier WeightedQuadratic RealFourier
open scoped ComplexConjugate BigOperators
noncomputable section

def crossTerm (j : ℕ) (v x y : ℂ) : ℝ :=
  if j = 0 then 0 else (v*x*conj y).re

def Q (F : ℂ → ℂ) (r : ℝ) (j : ℕ) (v : ℂ) (n : ℕ) : ℝ :=
  ‖X F r n‖^2 + crossTerm j v (X F r n) (X F r (n+j))

/-- The constant coefficient vanishes for an inverse power. Removing
it aligns the function and derivative series without losing any term. -/
theorem weighted_succ (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (h0 : F 0 = 0) (j : ℕ) (v : ℂ) :
    HasSum (fun n => 2*Real.pi*Q F r j v (n+1))
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*W j v t) := by
  let f : ℕ → ℝ := fun n => 2*Real.pi*Q F r j v n
  have h : HasSum f _ := weighted F a r hr hra hF j v
  have hX : X F r 0 = 0 := by
    simp [X,CauchyCoefficients.coefficient,h0]
  have hz : f 0 = 0 := by
    simp [f,Q,crossTerm,hX]
  have hs : Summable (fun n => f (n+1)) :=
    (summable_nat_add_iff 1).2 h.summable
  have he := h.summable.sum_add_tsum_nat_add 1
  rw [Finset.sum_range_one,hz,zero_add,h.tsum_eq] at he
  rw [← he]
  exact hs.hasSum

/-- The exact real signed cross term scales by the product of the
two real multipliers, including the unweighted channel j=0. -/
theorem cross_scale (j : ℕ) (v x y : ℂ) (p q : ℝ) :
    crossTerm j v ((p:ℂ)*x) ((q:ℂ)*y) =
      p*q*crossTerm j v x y := by
  by_cases hj : j=0
  · simp [crossTerm,hj]
  · simp only [crossTerm,hj,ite_false,map_mul,Complex.conj_ofReal]
    rw [show v*((p:ℂ)*x)*((q:ℂ)*conj y) =
        ((p:ℂ)*(q:ℂ))*(v*x*conj y) by ring, ← Complex.ofReal_mul]
    simp only [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]

/-- Every derivative coefficient has the correct degree multiplier;
the phase and sign are retained exactly in the cross term. -/
theorem derivative_Q (F : ℂ → ℂ) (r : ℝ) (hr : 0 < r)
    (j : ℕ) (v : ℂ) (n : ℕ) :
    Q (deriv F) r j v n =
      (((n:ℝ)+1)/r)^2*‖X F r (n+1)‖^2 +
      (((n:ℝ)+1)/r)*(((n:ℝ)+1+j)/r)*
        crossTerm j v (X F r (n+1)) (X F r (n+1+j)) := by
  have he : n+j+1=n+1+j := by omega
  unfold Q
  rw [derivative_X F r hr n,derivative_X F r hr (n+j),he]
  have h1 : (((n:ℂ)+1)/(r:ℂ)) = ((((n:ℝ)+1)/r:ℝ):ℂ) := by
    push_cast
    rfl
  have h2 : ((((n+j:ℕ):ℂ)+1)/(r:ℂ)) = ((((n:ℝ)+1+j)/r:ℝ):ℂ) := by
    push_cast
    ring
  rw [h1,h2,cross_scale,norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs] <;> ring

/-- Exact weighted quadratic numerator in the energy expansion,
with all modes aligned and no positivity or truncation assumption. -/
theorem numerator (F : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M)
    (hF : DifferentiableOn ℂ F (ball 0 a)) (h0 : F 0 = 0)
    (j : ℕ) (v : ℂ) :
    HasSum (fun n : ℕ => 2*Real.pi*((1-((n:ℝ)+1)^2/M)*‖X F r (n+1)‖^2 +
      (1-((n:ℝ)+1)*((n:ℝ)+1+j)/M)*
        crossTerm j v (X F r (n+1)) (X F r (n+1+j))))
      (∫ t in (0:ℝ)..2*Real.pi,
        (‖F (circleMap 0 r t)‖^2-r^2/M*‖deriv F (circleMap 0 r t)‖^2)*W j v t) := by
  have hD := hF.deriv isOpen_ball
  have hp := weighted_succ F a r hr hra hF h0 j v
  have hd : HasSum (fun n => 2*Real.pi*Q (deriv F) r j v n)
      (∫ t in (0:ℝ)..2*Real.pi, ‖deriv F (circleMap 0 r t)‖^2*W j v t) :=
    weighted (deriv F) a r hr hra hD j v
  have hW : Continuous (W j v) := by
    change Continuous (fun t => if j = 0 then (1:ℝ) else 1+(v*mode j t).re)
    by_cases hj : j=0
    · simp only [hj,ite_true]
      exact continuous_const
    · simp only [hj,ite_false]
      exact continuous_const.add (Complex.continuous_re.comp
        (continuous_const.mul (mode_continuous j)))
  have hc := (circle_continuous F r hr (hF.mono (closedBall_subset_ball hra))).norm.pow 2
  have hcD := (circle_continuous (deriv F) r hr (hD.mono (closedBall_subset_ball hra))).norm.pow 2
  have h := hp.sub (hd.mul_left (r^2/M))
  have hi : (∫ t in (0:ℝ)..2*Real.pi,
        (‖F (circleMap 0 r t)‖^2-r^2/M*‖deriv F (circleMap 0 r t)‖^2)*W j v t) =
      (∫ t in (0:ℝ)..2*Real.pi, ‖F (circleMap 0 r t)‖^2*W j v t) -
      r^2/M*(∫ t in (0:ℝ)..2*Real.pi, ‖deriv F (circleMap 0 r t)‖^2*W j v t) := by
    calc
      _ = ∫ t in (0:ℝ)..2*Real.pi, (‖F (circleMap 0 r t)‖^2*W j v t -
          r^2/M*(‖deriv F (circleMap 0 r t)‖^2*W j v t)) := by
        congr 1
        funext t
        ring
      _ = _ := by
        have ha : Continuous (fun t => ‖F (circleMap 0 r t)‖^2*W j v t) := hc.mul hW
        have hb : Continuous (fun t => r^2/M*(‖deriv F (circleMap 0 r t)‖^2*W j v t)) :=
          continuous_const.mul (hcD.mul hW)
        rw [intervalIntegral.integral_sub (ha.intervalIntegrable _ _) (hb.intervalIntegrable _ _),
          intervalIntegral.integral_const_mul]
  rw [hi]
  convert h using 1
  funext n
  rw [derivative_Q F r hr]
  simp only [Q]
  field_simp [hr.ne',hM.ne']
  ring

end
end Landau.WeightedEnergyForm
