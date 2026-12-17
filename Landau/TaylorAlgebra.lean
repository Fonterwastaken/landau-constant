import Landau.CauchyCoefficients
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

namespace Landau.TaylorAlgebra

open Set Metric Filter
open scoped BigOperators Topology
noncomputable section

abbrev c := CauchyCoefficients.coefficient

theorem factorial_ne (n : ℕ) : (n.factorial : ℂ) ≠ 0 := by
  exact_mod_cast (Nat.factorial_ne_zero n)

theorem coefficient_zero (f : ℂ → ℂ) : c f 0 = f 0 := by
  simp [c,CauchyCoefficients.coefficient]

theorem coefficient_one (f : ℂ → ℂ) : c f 1 = deriv f 0 := by
  simp [c,CauchyCoefficients.coefficient,iteratedDeriv_succ]

/-- Every derivative is the shifted Taylor sequence, with the exact
integer factor. This is an identity of actual analytic coefficients. -/
theorem derivative (f : ℂ → ℂ) (n : ℕ) :
    c (deriv f) n = ((n:ℂ)+1)*c f (n+1) := by
  unfold c CauchyCoefficients.coefficient
  rw [← iteratedDeriv_succ',Nat.factorial_succ]
  push_cast
  field_simp [factorial_ne n, show ((n:ℂ)+1) ≠ 0 by exact_mod_cast (Nat.succ_ne_zero n)]

theorem congr {f g : ℂ → ℂ} (h : f =ᶠ[𝓝 0] g) (n : ℕ) :
    c f n = c g n := by
  unfold c CauchyCoefficients.coefficient
  rw [h.iteratedDeriv_eq n]

/-- Normalized Leibniz rule: factorials disappear, giving the exact
Cauchy convolution used by the finite rational majorant polynomials. -/
theorem product (f g : ℂ → ℂ) (n : ℕ)
    (hf : ContDiffAt ℂ n f 0) (hg : ContDiffAt ℂ n g 0) :
    c (f*g) n = ∑ i ∈ Finset.range (n+1), c f i * c g (n-i) := by
  unfold c CauchyCoefficients.coefficient
  rw [iteratedDeriv_mul hf hg,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i hi
  have hn : i ≤ n := by
    have hi' := Finset.mem_range.mp hi
    omega
  have h : (n.choose i : ℂ)*(i.factorial:ℂ)*((n-i).factorial:ℂ) =
      (n.factorial:ℂ) := by
    exact_mod_cast (Nat.choose_mul_factorial_mul_factorial hn)
  field_simp [factorial_ne n,factorial_ne i,factorial_ne (n-i)]
  linear_combination (iteratedDeriv i f 0 * iteratedDeriv (n-i) g 0) * h

/-- All coefficients represent the actual function on its full
holomorphic disk, not just a germ or a formal polynomial. -/
theorem series (f : ℂ → ℂ) (a : ℝ)
    (hf : DifferentiableOn ℂ f (ball 0 a)) (z : ℂ)
    (hz : z ∈ ball 0 a) :
    HasSum (fun n : ℕ => c f n*z^n) (f z) := by
  have h := Complex.hasSum_taylorSeries_on_ball hf hz
  convert h using 1
  funext n
  simp only [c,CauchyCoefficients.coefficient,sub_zero,smul_eq_mul,div_eq_mul_inv]
  ring

/-- Logarithmic derivative recurrence for the normalized covering
derivative A. The local identity A'=L' A suffices, so no artificial
assumption about the global extension outside the disk is necessary. -/
theorem log_recurrence (A L : ℂ → ℂ)
    (hA : AnalyticAt ℂ A 0) (hL : AnalyticAt ℂ (deriv L) 0)
    (he : deriv A =ᶠ[𝓝 0] (deriv L)*A) (n : ℕ) :
    ((n:ℂ)+1)*c A (n+1) =
      ∑ i ∈ Finset.range (n+1), ((i:ℂ)+1)*c L (i+1)*c A (n-i) := by
  rw [← derivative,congr he,product _ _ n hL.contDiffAt hA.contDiffAt]
  apply Finset.sum_congr rfl
  intro i _
  rw [derivative]

end
end Landau.TaylorAlgebra
