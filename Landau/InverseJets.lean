import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib

namespace Landau
namespace InverseJets

open PowerSeries
open scoped BigOperators
set_option linter.unusedSimpArgs false

/-- Substitution by a zero-constant series has a finite triangular
coefficient formula. This uses actual formal series composition. -/
theorem subst_coeff_range (F G : ℂ⟦X⟧) (hG : G.constantCoeff = 0) (n : ℕ) :
    coeff n (F.subst G) =
      ∑ k ∈ Finset.range (n+1), coeff k F * coeff n (G^k) := by
  rw [coeff_subst' (HasSubst.of_constantCoeff_zero hG)]
  simp only [smul_eq_mul]
  apply finsum_eq_sum_of_support_subset
  intro k hk
  apply Finset.mem_coe.mpr
  apply Finset.mem_range.mpr
  by_contra! h
  have hnk : n < k := by omega
  have ho : (n : ℕ∞) < (G^k).order :=
    (ENat.natCast_lt_natCast.mpr hnk).trans_le (le_order_pow_of_constantCoeff_eq_zero k hG)
  have hz : coeff n (G^k) = 0 := coeff_of_lt_order n ho
  exact hk (by simp [hz])

/-- Actual formal inverse coefficient identities through order six.
The coefficients of F are the integrated coefficients of exp(log F'/2).
The analytic bridge must identify the Taylor series with these formal
series; the inversion itself is checked here, not taken as an axiom. -/
theorem inverse_coefficients (F G : ℂ⟦X⟧) (l2 l3 l4 l5 : ℂ)
    (hG0 : G.constantCoeff = 0) (hG1 : coeff 1 G = 1/2)
    (hF0 : F.constantCoeff = 0) (hF1 : coeff 1 F = 2)
    (hF2 : coeff 2 F = 0) (hF3 : coeff 3 F = 2*l2/3)
    (hF4 : coeff 4 F = l3/2)
    (hF5 : coeff 5 F = l2^2/5+2*l4/5)
    (hF6 : coeff 6 F = (l2*l3+l5)/3)
    (hInv : F.subst G = X) :
    coeff 2 G = 0 ∧
    8*coeff 3 G = -l2/3 ∧
    16*coeff 4 G = -l3/4 ∧
    32*coeff 5 G = 7*l2^2/30-l4/5 ∧
    64*coeff 6 G = 5*l2*l3/12-l5/6 := by
  have g0 : coeff 0 G = 0 := by simpa using hG0
  have f0 : coeff 0 F = 0 := by simpa using hF0
  have p2_0 : coeff 0 (G^2) = 0 :=
    coeff_of_lt_order 0 ((by norm_num : (0 : ℕ∞) < 2).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 2 hG0))
  have p2_1 : coeff 1 (G^2) = 0 :=
    coeff_of_lt_order 1 ((by norm_num : (1 : ℕ∞) < 2).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 2 hG0))
  have p2_2 : coeff 2 (G^2) = coeff 1 G * coeff 1 G := by
    rw [show G^2 = G*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (2 : ℕ) = {(0,2),(1,1),(2,0)} by decide]
    norm_num [g0]
    all_goals ring
  have p2_3 : coeff 3 (G^2) = 2 * coeff 1 G * coeff 2 G := by
    rw [show G^2 = G*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (3 : ℕ) = {(0,3),(1,2),(2,1),(3,0)} by decide]
    norm_num [g0]
    all_goals ring
  have p2_4 : coeff 4 (G^2) = 2 * coeff 1 G * coeff 3 G + coeff 2 G * coeff 2 G := by
    rw [show G^2 = G*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (4 : ℕ) = {(0,4),(1,3),(2,2),(3,1),(4,0)} by decide]
    norm_num [g0]
    all_goals ring
  have p2_5 : coeff 5 (G^2) = 2 * coeff 1 G * coeff 4 G + 2 * coeff 2 G * coeff 3 G := by
    rw [show G^2 = G*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (5 : ℕ) = {(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)} by decide]
    norm_num [g0]
    all_goals ring
  have p2_6 : coeff 6 (G^2) = 2 * coeff 1 G * coeff 5 G + 2 * coeff 2 G * coeff 4 G + coeff 3 G * coeff 3 G := by
    rw [show G^2 = G*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (6 : ℕ) = {(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} by decide]
    norm_num [g0]
    all_goals ring
  have p3_0 : coeff 0 (G^3) = 0 :=
    coeff_of_lt_order 0 ((by norm_num : (0 : ℕ∞) < 3).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 3 hG0))
  have p3_1 : coeff 1 (G^3) = 0 :=
    coeff_of_lt_order 1 ((by norm_num : (1 : ℕ∞) < 3).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 3 hG0))
  have p3_2 : coeff 2 (G^3) = 0 :=
    coeff_of_lt_order 2 ((by norm_num : (2 : ℕ∞) < 3).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 3 hG0))
  have p3_3 : coeff 3 (G^3) = coeff 1 G * coeff 1 G * coeff 1 G := by
    rw [show G^3 = G^2*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (3 : ℕ) = {(0,3),(1,2),(2,1),(3,0)} by decide]
    norm_num [g0, p2_0, p2_1, p2_2, p2_3]
    all_goals ring
  have p3_4 : coeff 4 (G^3) = 3 * coeff 1 G * coeff 1 G * coeff 2 G := by
    rw [show G^3 = G^2*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (4 : ℕ) = {(0,4),(1,3),(2,2),(3,1),(4,0)} by decide]
    norm_num [g0, p2_0, p2_1, p2_2, p2_3, p2_4]
    all_goals ring
  have p3_5 : coeff 5 (G^3) = 3 * coeff 1 G * coeff 1 G * coeff 3 G + 3 * coeff 1 G * coeff 2 G * coeff 2 G := by
    rw [show G^3 = G^2*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (5 : ℕ) = {(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)} by decide]
    norm_num [g0, p2_0, p2_1, p2_2, p2_3, p2_4, p2_5]
    all_goals ring
  have p3_6 : coeff 6 (G^3) = 3 * coeff 1 G * coeff 1 G * coeff 4 G + 6 * coeff 1 G * coeff 2 G * coeff 3 G + coeff 2 G * coeff 2 G * coeff 2 G := by
    rw [show G^3 = G^2*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (6 : ℕ) = {(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} by decide]
    norm_num [g0, p2_0, p2_1, p2_2, p2_3, p2_4, p2_5, p2_6]
    all_goals ring
  have p4_0 : coeff 0 (G^4) = 0 :=
    coeff_of_lt_order 0 ((by norm_num : (0 : ℕ∞) < 4).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 4 hG0))
  have p4_1 : coeff 1 (G^4) = 0 :=
    coeff_of_lt_order 1 ((by norm_num : (1 : ℕ∞) < 4).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 4 hG0))
  have p4_2 : coeff 2 (G^4) = 0 :=
    coeff_of_lt_order 2 ((by norm_num : (2 : ℕ∞) < 4).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 4 hG0))
  have p4_3 : coeff 3 (G^4) = 0 :=
    coeff_of_lt_order 3 ((by norm_num : (3 : ℕ∞) < 4).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 4 hG0))
  have p4_4 : coeff 4 (G^4) = coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G := by
    rw [show G^4 = G^3*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (4 : ℕ) = {(0,4),(1,3),(2,2),(3,1),(4,0)} by decide]
    norm_num [g0, p3_0, p3_1, p3_2, p3_3, p3_4]
    all_goals ring
  have p4_5 : coeff 5 (G^4) = 4 * coeff 1 G * coeff 1 G * coeff 1 G * coeff 2 G := by
    rw [show G^4 = G^3*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (5 : ℕ) = {(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)} by decide]
    norm_num [g0, p3_0, p3_1, p3_2, p3_3, p3_4, p3_5]
    all_goals ring
  have p4_6 : coeff 6 (G^4) = 4 * coeff 1 G * coeff 1 G * coeff 1 G * coeff 3 G + 6 * coeff 1 G * coeff 1 G * coeff 2 G * coeff 2 G := by
    rw [show G^4 = G^3*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (6 : ℕ) = {(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} by decide]
    norm_num [g0, p3_0, p3_1, p3_2, p3_3, p3_4, p3_5, p3_6]
    all_goals ring
  have p5_0 : coeff 0 (G^5) = 0 :=
    coeff_of_lt_order 0 ((by norm_num : (0 : ℕ∞) < 5).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 5 hG0))
  have p5_1 : coeff 1 (G^5) = 0 :=
    coeff_of_lt_order 1 ((by norm_num : (1 : ℕ∞) < 5).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 5 hG0))
  have p5_2 : coeff 2 (G^5) = 0 :=
    coeff_of_lt_order 2 ((by norm_num : (2 : ℕ∞) < 5).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 5 hG0))
  have p5_3 : coeff 3 (G^5) = 0 :=
    coeff_of_lt_order 3 ((by norm_num : (3 : ℕ∞) < 5).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 5 hG0))
  have p5_4 : coeff 4 (G^5) = 0 :=
    coeff_of_lt_order 4 ((by norm_num : (4 : ℕ∞) < 5).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 5 hG0))
  have p5_5 : coeff 5 (G^5) = coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G := by
    rw [show G^5 = G^4*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (5 : ℕ) = {(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)} by decide]
    norm_num [g0, p4_0, p4_1, p4_2, p4_3, p4_4, p4_5]
    all_goals ring
  have p5_6 : coeff 6 (G^5) = 5 * coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G * coeff 2 G := by
    rw [show G^5 = G^4*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (6 : ℕ) = {(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} by decide]
    norm_num [g0, p4_0, p4_1, p4_2, p4_3, p4_4, p4_5, p4_6]
    all_goals ring
  have p6_0 : coeff 0 (G^6) = 0 :=
    coeff_of_lt_order 0 ((by norm_num : (0 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_1 : coeff 1 (G^6) = 0 :=
    coeff_of_lt_order 1 ((by norm_num : (1 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_2 : coeff 2 (G^6) = 0 :=
    coeff_of_lt_order 2 ((by norm_num : (2 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_3 : coeff 3 (G^6) = 0 :=
    coeff_of_lt_order 3 ((by norm_num : (3 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_4 : coeff 4 (G^6) = 0 :=
    coeff_of_lt_order 4 ((by norm_num : (4 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_5 : coeff 5 (G^6) = 0 :=
    coeff_of_lt_order 5 ((by norm_num : (5 : ℕ∞) < 6).trans_le
      (le_order_pow_of_constantCoeff_eq_zero 6 hG0))
  have p6_6 : coeff 6 (G^6) = coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G * coeff 1 G := by
    rw [show G^6 = G^5*G by ring, coeff_mul, show Finset.HasAntidiagonal.antidiagonal (6 : ℕ) = {(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} by decide]
    norm_num [g0, p5_0, p5_1, p5_2, p5_3, p5_4, p5_5, p5_6]
    all_goals ring
  have hX2 : coeff 2 (X : ℂ⟦X⟧) = 0 := by simp [PowerSeries.coeff_X]
  have hX3 : coeff 3 (X : ℂ⟦X⟧) = 0 := by simp [PowerSeries.coeff_X]
  have hX4 : coeff 4 (X : ℂ⟦X⟧) = 0 := by simp [PowerSeries.coeff_X]
  have hX5 : coeff 5 (X : ℂ⟦X⟧) = 0 := by simp [PowerSeries.coeff_X]
  have hX6 : coeff 6 (X : ℂ⟦X⟧) = 0 := by simp [PowerSeries.coeff_X]
  have e2 := subst_coeff_range F G hG0 2
  rw [hInv, hX2] at e2
  norm_num [Finset.sum_range_succ, f0, hF1, hF2, hF3, hF4, hF5, hF6, hG1, p2_2] at e2
  have c2 : coeff 2 G = 0 := by
    linear_combination -e2/2
  have e3 := subst_coeff_range F G hG0 3
  rw [hInv, hX3] at e3
  norm_num [Finset.sum_range_succ, f0, hF1, hF2, hF3, hF4, hF5, hF6, hG1, p2_3, p3_3] at e3
  have c3 : coeff 3 G = -l2/24 := by
    simp [c2] at e3
    linear_combination -e3/2
  have e4 := subst_coeff_range F G hG0 4
  rw [hInv, hX4] at e4
  norm_num [Finset.sum_range_succ, f0, hF1, hF2, hF3, hF4, hF5, hF6, hG1, p2_4, p3_4, p4_4] at e4
  have c4 : coeff 4 G = -l3/64 := by
    simp [c2, c3] at e4
    linear_combination -e4/2
  have e5 := subst_coeff_range F G hG0 5
  rw [hInv, hX5] at e5
  norm_num [Finset.sum_range_succ, f0, hF1, hF2, hF3, hF4, hF5, hF6, hG1, p2_5, p3_5, p4_5, p5_5] at e5
  have c5 : coeff 5 G = (7*l2^2-6*l4)/960 := by
    simp [c2, c3, c4] at e5
    linear_combination -e5/2
  have e6 := subst_coeff_range F G hG0 6
  rw [hInv, hX6] at e6
  norm_num [Finset.sum_range_succ, f0, hF1, hF2, hF3, hF4, hF5, hF6, hG1, p2_6, p3_6, p4_6, p5_6, p6_6] at e6
  have c6 : coeff 6 G = (5*l2*l3-2*l5)/768 := by
    simp [c2, c3, c4, c5] at e6
    linear_combination -e6/2
  refine ⟨c2, ?_, ?_, ?_, ?_⟩
  · rw [c3]; ring
  · rw [c4]; ring
  · rw [c5]; ring
  · rw [c6]; ring
end InverseJets
end Landau
