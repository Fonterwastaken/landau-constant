import Landau.WeightedEnergyForm
import Landau.MixedTail

namespace Landau.FourierTailInputs

open Set Metric QuadraticFourier WeightedQuadratic WeightedEnergyForm
open scoped ComplexConjugate BigOperators
noncomputable section

/-- The diagonal Parseval identity supplies summability of squares,
without an additional Cauchy estimate or an assumed numerical tail. -/
theorem squares (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a)) :
    Summable (fun n => ‖X F r n‖^2) := by
  have h := (plain F a r hr hra hF).summable.mul_left ((2*Real.pi)⁻¹)
  convert h using 1
  funext n
  field_simp [Real.pi_ne_zero]

/-- Apply Parseval to the actual derivative and use its exact shifted
coefficients. The weighted square sequence is therefore summable. -/
theorem degree_squares (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a)) :
    Summable (fun n : ℕ => (((n:ℝ)+1)*‖X F r (n+1)‖)^2) := by
  have h := (squares (deriv F) a r hr hra (hF.deriv isOpen_ball)).mul_left (r^2)
  convert h using 1
  funext n
  rw [derivative_X F r hr n]
  have he : (((n:ℂ)+1)/(r:ℂ)) = ((((n:ℝ)+1)/r:ℝ):ℂ) := by push_cast
  rw [he,norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs]
  field_simp [hr.ne']

/-- Both summable square sequences are available after every positive
degree shift. This covers the starts of all inverse-power remainders. -/
theorem shifted (F : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (k : ℕ) (hk : 0 < k) :
    Summable (fun n : ℕ => ‖X F r (k+n)‖^2) ∧
    Summable (fun n : ℕ => (((k+n:ℕ):ℝ)*‖X F r (k+n)‖)^2) := by
  constructor
  · have h := (summable_nat_add_iff k).2 (squares F a r hr hra hF)
    simpa [Nat.add_comm] using h
  · have h := (summable_nat_add_iff (k-1)).2 (degree_squares F a r hr hra hF)
    convert h using 1
    funext n
    have he : n+(k-1)+1=k+n := by omega
    rw [he]
    have hc : ((k+n:ℕ):ℝ) = ((n+(k-1):ℕ):ℝ)+1 := by exact_mod_cast he.symm
    rw [hc]

/-- The exact signed projection used in the analytic energy obeys the
hypothesis of the verified Young edge transfer for every unit phase. -/
theorem projection (j : ℕ) (v x y : ℂ) (hv : ‖v‖ ≤ 1) :
    |crossTerm j v x y| ≤ ‖x‖*‖y‖ := by
  by_cases hj : j=0
  · simp [crossTerm,hj]
    positivity
  · simp only [crossTerm,hj,ite_false]
    calc
      _ ≤ ‖v*x*conj y‖ := Complex.abs_re_le_norm _
      _ = ‖v‖*(‖x‖*‖y‖) := by rw [norm_mul,norm_mul,Complex.norm_conj]; ring
      _ ≤ 1*(‖x‖*‖y‖) :=
        mul_le_mul_of_nonneg_right hv (mul_nonneg (norm_nonneg _) (norm_nonneg _))
      _ = _ := one_mul _

/-- Absolute diagonal domination by the two Parseval sequences. -/
theorem diagonal_summable (k : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hM : 0 < M) (h0 : Summable (fun n => (x n)^2))
    (h2 : Summable (fun n : ℕ => (((k+n:ℕ):ℝ)*x n)^2)) :
    Summable (TailSummation.diagonal k M x) := by
  have h := h0.add (h2.mul_left (1/M))
  apply h.of_norm_bounded
  intro n
  let a : ℝ := ((k+n:ℕ):ℝ)
  have hc : |1-a^2/M| ≤ 1+a^2/M := by
    have hp : 0 ≤ a^2/M := div_nonneg (sq_nonneg _) hM.le
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  rw [TailSummation.diagonal,Real.norm_eq_abs,abs_mul,abs_of_nonneg (sq_nonneg _)]
  change |1-a^2/M|*(x n)^2 ≤ (x n)^2+(1/M)*(a*x n)^2
  calc
    _ ≤ (1+a^2/M)*(x n)^2 := mul_le_mul_of_nonneg_right hc (sq_nonneg _)
    _ = _ := by ring

/-- The absolute mixed term is summable: apply Young once to the
unweighted factors and once to the degree-weighted factors. -/
theorem edge_summable (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hM : 0 < M) (hx : ∀ n, 0 ≤ x n)
    (hu : ∀ n, |u n| ≤ x n*x (n+j))
    (h0 : Summable (fun n => (x n)^2))
    (h2 : Summable (fun n : ℕ => (((k+n:ℕ):ℝ)*x n)^2)) :
    Summable (fun n => ‖TailSummation.edge k j M u n‖) := by
  have hs0 := (summable_nat_add_iff j).2 h0
  have hs2 := (summable_nat_add_iff j).2 h2
  have h := ((h0.add hs0).mul_left (1/2:ℝ)).add
    ((h2.add hs2).mul_left (1/(2*M)))
  apply h.of_norm_bounded
  intro n
  let a : ℝ := ((k+n:ℕ):ℝ)
  let b : ℝ := ((k+(n+j):ℕ):ℝ)
  have ha : 0 ≤ a := by dsimp [a]; positivity
  have hb : 0 ≤ b := by dsimp [b]; positivity
  have hprod : 0 ≤ a*b/M := div_nonneg (mul_nonneg ha hb) hM.le
  have hc : |1-a*b/M| ≤ 1+a*b/M :=
    abs_le.mpr ⟨by linarith,by linarith⟩
  have h1 : x n*x (n+j) ≤ ((x n)^2+(x (n+j))^2)/2 := by
    nlinarith [sq_nonneg (x n-x (n+j))]
  have h3 : (a*x n)*(b*x (n+j)) ≤ ((a*x n)^2+(b*x (n+j))^2)/2 := by
    nlinarith [sq_nonneg (a*x n-b*x (n+j))]
  have h4 := div_le_div_of_nonneg_right h3 hM.le
  rw [Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),TailSummation.edge,
    Real.norm_eq_abs,abs_mul]
  change |1-a*b/M|*|u n| ≤
    (1/2)*((x n)^2+(x (n+j))^2)+(1/(2*M))*((a*x n)^2+(b*x (n+j))^2)
  calc
    _ ≤ (1+a*b/M)*(x n*x (n+j)) :=
      mul_le_mul hc (hu n) (abs_nonneg _) (by linarith)
    _ = x n*x (n+j)+(a*x n)*(b*x (n+j))/M := by ring
    _ ≤ ((x n)^2+(x (n+j))^2)/2+
        (((a*x n)^2+(b*x (n+j))^2)/2)/M := add_le_add h1 h4
    _ = _ := by ring

end
end Landau.FourierTailInputs
