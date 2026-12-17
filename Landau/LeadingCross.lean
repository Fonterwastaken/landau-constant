import Landau.PowerMajorants
import Landau.LeadingEnergy
import Landau.WeightedEnergyForm

namespace Landau.LeadingCross

open Set Metric QuadraticFourier TaylorAlgebra WeightedEnergyForm
open scoped BigOperators ComplexConjugate
noncomputable section

/-- At gaps two and three, exactly one factor of the inverse power
can contribute a nonleading term, because c(g,2)=0. This identity
is for the true Taylor coefficient, not a truncated polynomial. -/
theorem gap (g : ℂ → ℂ) (hg : AnalyticAt ℂ g 0)
    (hg0 : c g 0 = 0) (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (j : ℕ) (hj : 2 ≤ j) (hj3 : j ≤ 3) (k : ℕ) :
    c (PowerMajorants.power g k) (k+1+j) =
      ((k:ℂ)+1)*(1/2:ℂ)^k*c g (j+1) := by
  induction k with
  | zero =>
    rw [PowerMajorants.power_zero]
    simpa [Nat.add_comm]
  | succ k ih =>
    obtain ⟨hl,hn⟩ := PowerMajorants.leading g hg hg0 hg1 hg2 k
    rw [PowerMajorants.power_step g hg]
    let N := k+1+1+j
    let s : Finset ℕ := {1,j+1}
    let f : ℕ → ℂ := fun i => c g i*c (PowerMajorants.power g k) (N-i)
    have hsub : s ⊆ Finset.range (N+1) := by
      intro i hi
      simp only [s,Finset.mem_insert,Finset.mem_singleton] at hi
      rcases hi with rfl | rfl <;> apply Finset.mem_range.mpr <;> dsimp [N] <;> omega
    have hz (i : ℕ) (_hi : i ∈ Finset.range (N+1)) (hnot : i ∉ s) : f i=0 := by
      have h1 : i ≠ 1 := by intro h; apply hnot; simp [s,h]
      have hJ : i ≠ j+1 := by intro h; apply hnot; simp [s,h]
      by_cases h0 : i=0
      · simp [f,h0,hg0]
      by_cases h2 : i=2
      · simp [f,h2,hg2]
      by_cases h3 : i=3
      · have hj' : j=3 := by omega
        have hidx : N-i=k+2 := by dsimp [N]; omega
        simp [f,hidx,hn]
      · have hlt : N-i<k+1 := by dsimp [N]; omega
        simp [f,PowerMajorants.below g hg hg0 k _ hlt]
    have hsum : (∑ i ∈ Finset.range (N+1), f i) = ∑ i ∈ s, f i :=
      (Finset.sum_subset hsub hz).symm
    change (∑ i ∈ Finset.range (N+1), f i) =
      (((k+1:ℕ):ℂ)+1)*(1/2:ℂ)^(k+1)*c g (j+1)
    rw [hsum]
    have hjne : 1 ≠ j+1 := by omega
    simp only [s,Finset.sum_insert,Finset.mem_singleton,hjne,not_false_eq_true,
      Finset.sum_singleton,f]
    rw [show N-1=k+1+j by dsimp [N]; omega,
      show N-(j+1)=k+1 by dsimp [N]; omega,hg1,ih,hl]
    push_cast
    rw [pow_succ]
    ring

/-- Exact signed leading cross term. Its sum is the rational function
LeadingEnergy.S, multiplied by the actual phase projection. -/
theorem series (x r M : ℝ) (j : ℕ) (p : ℝ)
    (hx : 0 ≤ x) (hx1 : x < 1) (hM : 0 < M) :
    HasSum (fun n : ℕ =>
      2*r^j*p*(1-((n:ℝ)+1)*((n:ℝ)+1+j)/M)*x^(n+1))
      (2*r^j*p*LeadingEnergy.S x M j) := by
  have h := (LeadingEnergy.cross x M j hx hx1 hM).mul_left (2*r^j*p)
  convert h using 1
  funext n
  ring

end
end Landau.LeadingCross
