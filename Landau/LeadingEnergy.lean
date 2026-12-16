import Landau.EnergySeries

namespace Landau.LeadingEnergy

noncomputable section

/-- Exact first three shifted geometric moments. The square moment
is obtained by subtracting the first moment from twice the binomial
moment, avoiding termwise differentiation of infinite series. -/
theorem moments (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => x^(n+1)) (x/(1-x)) ∧
    HasSum (fun n : ℕ => ((n:ℝ)+1)*x^(n+1)) (x/(1-x)^2) ∧
    HasSum (fun n : ℕ => ((n:ℝ)+1)^2*x^(n+1)) (x*(1+x)/(1-x)^3) := by
  have hn : ‖x‖ < 1 := by rwa [Real.norm_eq_abs,abs_of_nonneg hx]
  have h0 := (hasSum_geometric_of_norm_lt_one hn).mul_left x
  have h1 := (hasSum_choose_mul_geometric_of_norm_lt_one (𝕜 := ℝ) 1 hn).mul_left x
  have h2 := (hasSum_choose_mul_geometric_of_norm_lt_one (𝕜 := ℝ) 2 hn).mul_left (2*x)
  have he0 : HasSum (fun n : ℕ => x^(n+1)) (x/(1-x)) := by
    convert h0 using 1
    · funext n
      rw [pow_succ]
      ring
    · ring
  have he1 : HasSum (fun n : ℕ => ((n:ℝ)+1)*x^(n+1)) (x/(1-x)^2) := by
    convert h1 using 1
    · funext n
      rw [Nat.choose_one_right,Nat.cast_add,Nat.cast_one,pow_succ]
      ring
    · ring
  have he2 := h2.sub he1
  refine ⟨he0,he1,?_⟩
  convert he2 using 1
  · funext n
    have hnat := Nat.choose_mul_factorial_mul_factorial (n := n+2) (k := 2) (by omega)
    rw [show n+2-2=n by omega,Nat.factorial_succ (n+1),Nat.factorial_succ n] at hnat
    have hnat' : (n+2).choose 2 * 2 * n.factorial = (n+2)*(n+1)*n.factorial := by
      calc
        _ = (n+1+1)*((n+1)*n.factorial) := by simpa only [Nat.factorial_succ,Nat.factorial_zero,Nat.mul_one] using hnat
        _ = _ := by ring
    have hc : (n+2).choose 2 * 2 = (n+2)*(n+1) :=
      Nat.eq_of_mul_eq_mul_right (Nat.factorial_pos n) hnat'
    have hc' : ((n+2).choose 2:ℝ)*2 = ((n:ℝ)+2)*((n:ℝ)+1) := by
      exact_mod_cast hc
    rw [pow_succ]
    linear_combination -(x^n*x)*hc'
  · field_simp [show 1-x ≠ 0 by linarith]
    ring

/-- The diagonal of the leading monomial of each inverse power,
summed over every power and with the constant K included. -/
theorem diagonal (x M : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) (hM : 0 < M) :
    HasSum (fun n : ℕ => (1-((n:ℝ)+1)^2/M)*x^(n+1)/((n:ℝ)+1))
      (-Real.log (1-x)-x/(M*(1-x)^2)) := by
  have hlog := Real.hasSum_pow_div_log_of_abs_lt_one
    (show |x| < 1 by rwa [abs_of_nonneg hx])
  have h1 := (moments x hx hx1).2.1
  have h := hlog.sub (h1.mul_left (1/M))
  convert h using 1
  · funext n
    have hn : (n:ℝ)+1 ≠ 0 := by positivity
    field_simp [hn,hM.ne']
  · field_simp [hM.ne',show 1-x ≠ 0 by linarith]

def S (x M : ℝ) (j : ℕ) : ℝ :=
  x/(1-x)-(x*(1+x)/(1-x)^3+(j:ℝ)*x/(1-x)^2)/M

/-- The signed leading cross term for j=2,3 in PROOF_0526.
The coefficient multiplying the phase projection is exact for all
0<=x<1, with no numerical approximation to the infinite sum. -/
theorem cross (x M : ℝ) (j : ℕ) (hx : 0 ≤ x) (hx1 : x < 1) (hM : 0 < M) :
    HasSum (fun n : ℕ => (1-((n:ℝ)+1)*((n:ℝ)+1+j)/M)*x^(n+1))
      (S x M j) := by
  obtain ⟨h0,h1,h2⟩ := moments x hx hx1
  have h := h0.sub ((h2.add (h1.mul_left (j:ℝ))).mul_left (1/M))
  convert h using 1
  · funext n
    field_simp [hM.ne']
  · unfold S
    ring

theorem leading_total (x M : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) (hM : 0 < M) :
    x/M+(∑' n : ℕ, (1-((n:ℝ)+1)^2/M)*x^(n+1)/((n:ℝ)+1)) =
      -Real.log (1-x)-x/M*((1-x)⁻¹^2-1) := by
  rw [(diagonal x M hx hx1 hM).tsum_eq]
  field_simp [hM.ne',show 1-x ≠ 0 by linarith]
  ring

end
end Landau.LeadingEnergy
