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
  have he : (((n:ℂ)+1)/(r:ℂ)) = ((((n:ℝ)+1)/r:ℝ):ℂ) := by
    push_cast
    rfl
  rw [he,norm_mul,Complex.norm_real,Real.norm_eq_abs,pow_two,abs_of_nonneg (show 0 ≤ ((n:ℝ)+1)/r by positivity)]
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
  · simpa [crossTerm,hj] using mul_nonneg (norm_nonneg x) (norm_nonneg y)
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
  rw [TailSummation.diagonal,Real.norm_eq_abs,abs_mul,abs_of_nonneg (sq_nonneg (x n))]
  change |1-a^2/M| * (x n)^2 ≤ (x n)^2+(1/M)*(a*x n)^2
  calc
    _ ≤ (1+a^2/M)*(x n)^2 := mul_le_mul_of_nonneg_right hc (sq_nonneg _)
    _ = _ := by ring

/-- The absolute mixed term is summable: apply Young once to the
unweighted factors and once to the degree-weighted factors. -/
theorem edge_summable (k j : ℕ) (M : ℝ) (x u : ℕ → ℝ)
    (hM : 0 < M) (_hx : ∀ n, 0 ≤ x n)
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
  rw [show k+n+j=k+(n+j) by omega]
  change |1-a*b/M| * |u n| ≤
    (1/2)*((x n)^2+(x (n+j))^2)+(1/(2*M))*((a*x n)^2+(b*x (n+j))^2)
  calc
    _ ≤ (1+a*b/M)*(x n*x (n+j)) :=
      mul_le_mul hc (hu n) (abs_nonneg _) (by linarith)
    _ = x n*x (n+j)+(a*x n)*(b*x (n+j))/M := by ring
    _ ≤ ((x n)^2+(x (n+j))^2)/2+
        (((a*x n)^2+(b*x (n+j))^2)/2)/M := add_le_add h1 h4
    _ = _ := by ring

/-- Left endpoint of the high-edge Young transfer is controlled by
the unweighted and degree-weighted squares of that very endpoint. -/
theorem left_summable (k j : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hk : 0 < k) (hM : 0 < M) (h0 : Summable (fun n => (x n)^2))
    (h2 : Summable (fun n : ℕ => (((k+n:ℕ):ℝ)*x n)^2)) :
    Summable (fun n => ‖TailSummation.leftTerm k j M x n‖) := by
  have h := (h0.mul_left (1/2:ℝ)).add (h2.mul_left (1/(2*M)))
  apply h.of_norm_bounded
  intro n
  let a : ℝ := ((k+n:ℕ):ℝ)
  let b : ℝ := ((k+n+j:ℕ):ℝ)
  have ha : 0 < a := by
    dsimp [a]
    exact_mod_cast (show 0 < k+n by omega)
  have hab : a ≤ b := by
    dsimp [a,b]
    exact_mod_cast (show k+n ≤ k+n+j by omega)
  have hb : 0 < b := ha.trans_le hab
  have hp : 0 ≤ a*b/M := div_nonneg (mul_nonneg ha.le hb.le) hM.le
  have hc : |a*b/M-1| ≤ 1+a*b/M := abs_le.mpr ⟨by linarith,by linarith⟩
  have hsmall : a/(2*b) ≤ 1/2 := (div_le_iff₀ (by positivity)).2 (by linarith)
  rw [Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),TailSummation.leftTerm,
    TailSummation.leftCoeff,Real.norm_eq_abs]
  change |(a*b/M-1)*a/(2*b)*(x n)^2| ≤
    (1/2)*(x n)^2+(1/(2*M))*(a*x n)^2
  rw [abs_mul ((a*b/M-1)*a/(2*b)) ((x n)^2),abs_of_nonneg (sq_nonneg (x n)),
    abs_div,abs_mul (a*b/M-1) a,abs_of_nonneg ha.le,
    abs_of_nonneg (by positivity : 0 ≤ 2*b)]
  calc
    _ ≤ (1+a*b/M)*a/(2*b)*(x n)^2 := by
      exact mul_le_mul_of_nonneg_right
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hc ha.le) (by positivity))
        (sq_nonneg _)
    _ = (a/(2*b)+a^2/(2*M))*(x n)^2 := by
      field_simp [hM.ne',hb.ne'] <;> ring
    _ ≤ (1/2+a^2/(2*M))*(x n)^2 :=
      mul_le_mul_of_nonneg_right (by linarith only [hsmall]) (sq_nonneg _)
    _ = _ := by ring

/-- Right endpoint of the high-edge transfer. Positive starting
degree is essential; the factor b/a is bounded by b² for a,b>=1. -/
theorem right_summable (k j : ℕ) (M : ℝ) (x : ℕ → ℝ)
    (hk : 0 < k) (hM : 0 < M)
    (h2 : Summable (fun n : ℕ => (((k+n:ℕ):ℝ)*x n)^2)) :
    Summable (fun n => ‖TailSummation.rightTerm k j M x n‖) := by
  have hs := (summable_nat_add_iff j).2 h2
  have h := hs.mul_left (1/2+1/(2*M))
  apply h.of_norm_bounded
  intro n
  let a : ℝ := ((k+n:ℕ):ℝ)
  let b : ℝ := ((k+n+j:ℕ):ℝ)
  have ha : 1 ≤ a := by
    dsimp [a]
    exact_mod_cast (show 1 ≤ k+n by omega)
  have hab : a ≤ b := by
    dsimp [a,b]
    exact_mod_cast (show k+n ≤ k+n+j by omega)
  have hb : 1 ≤ b := ha.trans hab
  have ha0 : 0 < a := by linarith
  have hb0 : 0 < b := by linarith
  have hp : 0 ≤ a*b/M := div_nonneg (mul_nonneg ha0.le hb0.le) hM.le
  have hc : |a*b/M-1| ≤ 1+a*b/M := abs_le.mpr ⟨by linarith,by linarith⟩
  have hsmall : b/(2*a) ≤ b^2/2 := by
    calc
      _ ≤ b/2 := (div_le_iff₀ (by positivity)).2 (by
        nlinarith [mul_nonneg (sub_nonneg.mpr ha) hb0.le])
      _ ≤ _ := by nlinarith [mul_nonneg (sub_nonneg.mpr hb) hb0.le]
  rw [Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),TailSummation.rightTerm,
    TailSummation.rightCoeff,Real.norm_eq_abs]
  rw [show k+(n+j)=k+n+j by omega]
  change |(a*b/M-1)*b/(2*a)*(x (n+j))^2| ≤
    (1/2+1/(2*M))*(b*x (n+j))^2
  rw [abs_mul ((a*b/M-1)*b/(2*a)) ((x (n+j))^2),abs_of_nonneg (sq_nonneg (x (n+j))),
    abs_div,abs_mul (a*b/M-1) b,abs_of_nonneg hb0.le,
    abs_of_nonneg (by positivity : 0 ≤ 2*a)]
  calc
    _ ≤ (1+a*b/M)*b/(2*a)*(x (n+j))^2 := by
      exact mul_le_mul_of_nonneg_right
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hc hb0.le) (by positivity))
        (sq_nonneg _)
    _ = (b/(2*a)+b^2/(2*M))*(x (n+j))^2 := by
      field_simp [hM.ne',ha0.ne'] <;> ring
    _ ≤ (b^2/2+b^2/(2*M))*(x (n+j))^2 :=
      mul_le_mul_of_nonneg_right (by linarith only [hsmall]) (sq_nonneg _)
    _ = _ := by ring

/-- Instantiate all four summability hypotheses in R133 with the
actual Fourier coefficients. No unproved tail premise remains in
this reduction to the finite low-mode sum. -/
theorem actual_remainder (F : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hF : DifferentiableOn ℂ F (ball 0 a))
    (k j : ℕ) (hk : 0 < k) (hj : j ≤ 3) (hM : 0 < M) (hM28 : M ≤ 28)
    (v : ℂ) (hv : ‖v‖ ≤ 1) :
    let x := fun n => ‖X F r (k+n)‖
    let u := fun n => crossTerm j v (X F r (k+n)) (X F r (k+(n+j)))
    (∑' n, (TailSummation.diagonal k M x n+TailSummation.edge k j M u n)) ≤
      ∑ n ∈ Finset.range (7-k),
        (TailSummation.diagonal k M x n+MixedTail.low k j (TailSummation.edge k j M u) n+
          MixedTail.high k j (TailSummation.leftTerm k j M x) n) := by
  let x := fun n => ‖X F r (k+n)‖
  let u := fun n => crossTerm j v (X F r (k+n)) (X F r (k+(n+j)))
  obtain ⟨h0,h2⟩ := shifted F a r hr hra hF k hk
  have hx : ∀ n, 0 ≤ x n := fun n => norm_nonneg _
  have hu : ∀ n, |u n| ≤ x n*x (n+j) :=
    fun n => projection j v _ _ hv
  exact MixedTail.finite_remainder k j M x u hj hM hM28 hx hu
    (diagonal_summable k M x hM h0 h2)
    (edge_summable k j M x u hM hx hu h0 h2)
    (left_summable k j M x hk hM h0 h2)
    (right_summable k j M x hk hM h2)

end
end Landau.FourierTailInputs
