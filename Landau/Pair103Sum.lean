import Landau.Pair103Energy
import Landau.LeadingEnergy

namespace Landau.Pair103Sum

open Set Metric QuadraticFourier TaylorAlgebra WeightedEnergyForm
open scoped BigOperators
noncomputable section

def lead (k : ℕ) : ℝ := (1-((k:ℝ)+1)^2/22)*(81/400)^(k+1)

/-- Separate the leading monomial from the actual Fourier series.
All lower degrees and the immediately following degree vanish. This
is why the j=1 channel needs no leading cross term. -/
theorem power_sum (g : ℂ → ℂ) (a : ℝ)
    (ha : (9/10:ℝ) < a) (hg : DifferentiableOn ℂ g (ball 0 a))
    (hg0 : g 0 = 0) (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (k : ℕ) (v : ℂ) (hv : ‖v‖ ≤ 1) :
    (∑' m : ℕ, InversePowerEnergy.modeTerm g (9/10) 22 1 v k m) ≤
      lead k+Pair103Energy.remCap k := by
  let f := InversePowerEnergy.modeTerm g (9/10) 22 1 v k
  let F := InversePowerEnergy.power g k
  have ha0 : 0 < a := by linarith
  have hgA := hg.analyticAt (isOpen_ball.mem_nhds (mem_ball_self ha0))
  have g0 : c g 0 = 0 := by rwa [coefficient_zero]
  have hscaled := (InversePowerEnergy.power_integral g a (9/10) 22
    (by norm_num) ha (by norm_num) hg hg0 1 v k).summable
  have hden : (k:ℝ)+1 ≠ 0 := by positivity
  have hf : Summable f := by
    have h := hscaled.mul_left ((2*Real.pi/((k:ℝ)+1))⁻¹)
    convert h using 1
    funext m
    dsimp [f]
    field_simp [Real.pi_ne_zero,hden]
  have hz (n : ℕ) (hn : n < k+1) : X F (9/10) n = 0 := by
    have h := PowerMajorants.below g hgA g0 k n hn
    change c F n = 0 at h
    unfold X
    rw [h,mul_zero]
  obtain ⟨hl,hn⟩ := PowerMajorants.leading g hgA g0 hg1 hg2 k
  change c F (k+1) = _ at hl
  change c F (k+2) = 0 at hn
  have hX : X F (9/10) (k+1) = (9/20:ℂ)^(k+1) := by
    unfold X
    rw [hl,←mul_pow]
    norm_num
  have hX0 : X F (9/10) (k+2) = 0 := by
    unfold X
    rw [hn,mul_zero]
  have hzero (n : ℕ) (hn : n < k) : f n = 0 := by
    have hx := hz (n+1) (by omega)
    simp [f,F,InversePowerEnergy.modeTerm,show X (InversePowerEnergy.power g k) (9/10) (n+1) = 0 from hx,crossTerm]
  have hnext : f (k+1) = 0 := by
    change (1-((k+1:ℕ):ℝ+1)^2/22)*‖X F (9/10) (k+2)‖^2 +
      (1-((k+1:ℕ):ℝ+1)*((k+1:ℕ):ℝ+1+1)/22)*
        crossTerm 1 v (X F (9/10) (k+2)) (X F (9/10) (k+2+1)) = 0
    simp [hX0,crossTerm]
  have hlead : f k = lead k := by
    change (1-((k:ℝ)+1)^2/22)*‖X F (9/10) (k+1)‖^2 +
      (1-((k:ℝ)+1)*((k:ℝ)+1+1)/22)*
        crossTerm 1 v (X F (9/10) (k+1)) (X F (9/10) (k+2)) = _
    rw [hX,hX0]
    simp only [crossTerm,map_zero,mul_zero,Complex.zero_re,add_zero,norm_pow]
    have hc : ‖(9/20:ℂ)‖ = 9/20 := by
      norm_num [norm_div]
    rw [hc,←pow_mul, Nat.mul_comm (k+1) 2,pow_mul]
    norm_num [lead]
  have hpre0 : (∑ n ∈ Finset.range k, f n) = 0 := by
    apply Finset.sum_eq_zero
    intro n hn
    exact hzero n (Finset.mem_range.mp hn)
  have hpre : (∑ n ∈ Finset.range (k+2), f n) = lead k := by
    rw [Finset.sum_range_succ,Finset.sum_range_succ,hpre0,hlead,hnext,zero_add,add_zero]
  have hsplit := hf.sum_add_tsum_nat_add (k+2)
  rw [hpre] at hsplit
  have htail := Pair103Energy.actual_tail g a ha hg hp k v hv
  change (∑' n, f (n+(k+2))) ≤ _ at htail
  change (∑' n, f n) ≤ _
  linarith only [hsplit,htail]

/-- Every remainder after the first three is nonpositive. -/
theorem rem_summable : Summable (fun k : ℕ => Pair103Energy.remCap k/((k:ℝ)+1)) := by
  apply (summable_nat_add_iff 3).mp
  have he : (fun k : ℕ => Pair103Energy.remCap (k+3)/(((k+3:ℕ):ℝ)+1)) = fun _ => 0 := by
    funext k
    simp [Pair103Energy.remCap,show k+3≠0 by omega,show k+3≠1 by omega,show k+3≠2 by omega]
  rw [he]
  exact summable_zero

/-- Exact evaluation of the finite remainder majorant. -/
theorem rem_total :
    (∑' k : ℕ, Pair103Energy.remCap k/((k:ℝ)+1)) =
      Pair103Energy.remCap 0 + Pair103Energy.remCap 1/2 + Pair103Energy.remCap 2/3 := by
  have h := rem_summable.sum_add_tsum_nat_add 3
  have he : (fun k : ℕ => Pair103Energy.remCap (k+3)/(((k+3:ℕ):ℝ)+1)) = fun _ => 0 := by
    funext k
    simp [Pair103Energy.remCap,show k+3≠0 by omega,show k+3≠1 by omega,show k+3≠2 by omega]
  rw [he,tsum_zero,add_zero] at h
  norm_num [Finset.sum_range_succ] at h
  linarith only [h]

end
end Landau.Pair103Sum
