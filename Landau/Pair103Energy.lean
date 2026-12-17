import Landau.PowerMajorants
import Landau.Pair103Scalar
import Landau.FourierTailInputs
import Landau.InversePowerEnergy

namespace Landau.Pair103Energy

open Set Metric QuadraticFourier TaylorAlgebra WeightedEnergyForm
open scoped BigOperators
noncomputable section

def remCap (k : ℕ) : ℝ :=
  if k=0 then 14121462410430787557/11264000000000000000000
  else if k=1 then 95958140481312317937/358400000000000000000000
  else if k=2 then 63149152286511/4505600000000000000000
  else 0

/-- All positive remainder rows for the j=1 channel of the first
actual pair record. The high rows are removed by the proved analytic
summability/tail lemma; the remaining rows are checked in Pair103Scalar.
The power index k corresponds to g^(k+1), the remainder starts at
degree k+3. -/
theorem actual_tail (g : ℂ → ℂ) (a : ℝ)
    (ha : (9/10:ℝ) < a) (hg : DifferentiableOn ℂ g (ball 0 a))
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (k : ℕ) (v : ℂ) (hv : ‖v‖ ≤ 1) :
    (∑' n : ℕ, InversePowerEnergy.modeTerm g (9/10) 22 1 v k (n+(k+2))) ≤ remCap k := by
  let F := InversePowerEnergy.power g k
  let x := fun n : ℕ => ‖X F (9/10) (k+3+n)‖
  let u := fun n : ℕ => crossTerm 1 v (X F (9/10) (k+3+n)) (X F (9/10) (k+3+(n+1)))
  have hF : DifferentiableOn ℂ F (ball 0 a) := hg.pow (k+1)
  have hgA := hg.analyticAt (isOpen_ball.mem_nhds (mem_ball_self (show 0 < a by linarith)))
  have hbound (n : ℕ) (hn : k+3+n ≤ 6) :
      x n ≤ (9/10:ℝ)^(k+3+n)*PowerMajorants.majorant PowerMajorants.archiveP k (k+3+n) := by
    have hh := PowerMajorants.bound g hgA PowerMajorants.archiveP 6 hp k (k+3+n) hn
    change ‖c F (k+3+n)‖ ≤ _ at hh
    dsimp [x,X]
    rw [norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (by norm_num : (0:ℝ)<9/10)]
    exact mul_le_mul_of_nonneg_left hh (by positivity)
  have hproj (n : ℕ) : |u n| ≤ x n*x (n+1) :=
    FourierTailInputs.projection 1 v _ _ hv
  have htail := FourierTailInputs.actual_remainder F a (9/10) 22
    (by norm_num) ha hF (k+3) 1 (by omega) (by norm_num) (by norm_num) (by norm_num) v hv
  change (∑' n, (TailSummation.diagonal (k+3) 22 x n+TailSummation.edge (k+3) 1 22 u n)) ≤
    ∑ n ∈ Finset.range (7-(k+3)),
      (TailSummation.diagonal (k+3) 22 x n+MixedTail.low (k+3) 1 (TailSummation.edge (k+3) 1 22 u) n+
        MixedTail.high (k+3) 1 (TailSummation.leftTerm (k+3) 1 22 x) n) at htail
  have he (n : ℕ) : InversePowerEnergy.modeTerm g (9/10) 22 1 v k (n+(k+2)) =
      TailSummation.diagonal (k+3) 22 x n+TailSummation.edge (k+3) 1 22 u n := by
    have h1 : n+(k+2)+1=k+3+n := by omega
    have h2 : n+(k+2)+1+1=k+3+(n+1) := by omega
    unfold InversePowerEnergy.modeTerm TailSummation.diagonal TailSummation.edge
    dsimp [x,u,F]
    rw [h2,h1]
    push_cast
    ring
  simp_rw [he]
  apply htail.trans
  by_cases hk : k ≤ 3
  · interval_cases k
    · have b0 := hbound 0 (by omega)
      have b1 := hbound 1 (by omega)
      have b2 := hbound 2 (by omega)
      have b3 := hbound 3 (by omega)
      norm_num [PowerMajorants.majorant,PowerMajorants.archiveP,Finset.sum_range_succ] at b0 b1 b2 b3
      have h := Pair103Scalar.remainder1 (x 0) (x 1) (x 2) (x 3) (u 0) (u 1) (u 2)
        (norm_nonneg _) b0 (norm_nonneg _) b1 (norm_nonneg _) b2 (norm_nonneg _) b3 (hproj 0) (hproj 1) (hproj 2)
      norm_num [Finset.sum_range_succ,TailSummation.diagonal,TailSummation.edge,MixedTail.low,
        MixedTail.high,TailSummation.leftTerm,TailSummation.leftCoeff,remCap] at h ⊢
      linarith only [h]
    · have b0 := hbound 0 (by omega)
      have b1 := hbound 1 (by omega)
      have b2 := hbound 2 (by omega)
      norm_num [PowerMajorants.majorant,PowerMajorants.archiveP,Finset.sum_range_succ] at b0 b1 b2
      have h := Pair103Scalar.remainder2 (x 0) (x 1) (x 2) (u 0) (u 1)
        (norm_nonneg _) b0 (norm_nonneg _) b1 (norm_nonneg _) b2 (hproj 0) (hproj 1)
      norm_num [Finset.sum_range_succ,TailSummation.diagonal,TailSummation.edge,MixedTail.low,
        MixedTail.high,TailSummation.leftTerm,TailSummation.leftCoeff,remCap] at h ⊢
      linarith only [h]
    · have b0 := hbound 0 (by omega)
      have b1 := hbound 1 (by omega)
      norm_num [PowerMajorants.majorant,PowerMajorants.archiveP,Finset.sum_range_succ] at b0 b1
      have h := Pair103Scalar.remainder3 (x 0) (x 1) (u 0)
        (norm_nonneg _) b0 (norm_nonneg _) b1 (hproj 0)
      norm_num [Finset.sum_range_succ,TailSummation.diagonal,TailSummation.edge,MixedTail.low,
        MixedTail.high,TailSummation.leftTerm,TailSummation.leftCoeff,remCap] at h ⊢
      linarith only [h]
    · have b0 := hbound 0 (by omega)
      norm_num [PowerMajorants.majorant,PowerMajorants.archiveP,Finset.sum_range_succ] at b0
      have h := Pair103Scalar.remainder4 (x 0) 
        (norm_nonneg _) b0 
      norm_num [Finset.sum_range_succ,TailSummation.diagonal,TailSummation.edge,MixedTail.low,
        MixedTail.high,TailSummation.leftTerm,TailSummation.leftCoeff,remCap] at h ⊢
      linarith only [h]
  · have he0 : 7-(k+3)=0 := by omega
    rw [he0,Finset.sum_range_zero]
    have hk0 : k ≠ 0 := by omega
    have hk1 : k ≠ 1 := by omega
    have hk2 : k ≠ 2 := by omega
    simp [remCap,hk0,hk1,hk2]

end
end Landau.Pair103Energy
