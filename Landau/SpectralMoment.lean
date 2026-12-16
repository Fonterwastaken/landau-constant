import Landau.Statement

open scoped BigOperators

namespace Landau
namespace SpectralMoment

/-- A rational upper root chain bounds a logarithm without relying on
a floating logarithm or a Taylor-series implementation. -/
theorem log_upper_step (x y b : ℝ) (hx : 0 < x) (hy : 0 < y)
    (hxy : x ≤ y*y) (hb : Real.log y ≤ b) :
    Real.log x ≤ 2*b := by
  have h := Real.log_le_log hx hxy
  rw [Real.log_mul (ne_of_gt hy) (ne_of_gt hy)] at h
  linarith

theorem log_lower_step (x y b : ℝ) (hy : 0 < y)
    (hxy : y*y ≤ x) (hb : b ≤ Real.log y) :
    2*b ≤ Real.log x := by
  have h := Real.log_le_log (mul_pos hy hy) hxy
  rw [Real.log_mul (ne_of_gt hy) (ne_of_gt hy)] at h
  linarith

theorem log_lower_tangent (x : ℝ) (hx : 0 < x) :
    1 - x⁻¹ ≤ Real.log x := by
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hx)
  rw [Real.log_inv] at h
  linarith

/-- Nonnegative linear combinations of moment inequalities, with
an explicit absolute residual bound. The analytic origin of the input
moment inequalities is a separate premise, not assumed as an axiom. -/
theorem linear_certificate {ι κ : Type*} [Fintype ι] [Fintype κ]
    (A : ι → κ → ℝ) (w b : ι → ℝ) (e x : κ → ℝ) (B : ℝ)
    (hw : ∀ i, 0 ≤ w i)
    (ha : ∀ i, ∑ j, A i j * x j ≤ b i)
    (hx : ∀ j, |x j| ≤ B) :
    (∑ j, e j * x j) ≤
      (∑ i, w i * b i) + B * ∑ j, |e j - ∑ i, w i * A i j| := by
  let c : κ → ℝ := fun j => ∑ i, w i * A i j
  have hmix : (∑ j, c j * x j) = ∑ i, w i * ∑ j, A i j * x j := by
    simp only [c, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    ring
  have hbase : (∑ j, c j * x j) ≤ ∑ i, w i * b i := by
    rw [hmix]
    apply Finset.sum_le_sum
    intro i hi
    exact mul_le_mul_of_nonneg_left (ha i) (hw i)
  have hres : (∑ j, (e j - c j) * x j) ≤ B * ∑ j, |e j - c j| := by
    calc
      (∑ j, (e j - c j) * x j) ≤ ∑ j, |e j - c j| * B := by
        apply Finset.sum_le_sum
        intro j hj
        calc
          (e j - c j) * x j ≤ |(e j - c j) * x j| := le_abs_self _
          _ = |e j - c j| * |x j| := abs_mul _ _
          _ ≤ |e j - c j| * B := mul_le_mul_of_nonneg_left (hx j) (abs_nonneg _)
      _ = B * ∑ j, |e j - c j| := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        ring
  simp only [sub_mul, Finset.sum_sub_distrib] at hres
  change (∑ j, e j * x j) ≤ (∑ i, w i*b i) + B*∑ j, |e j-c j|
  linarith

end SpectralMoment
end Landau
