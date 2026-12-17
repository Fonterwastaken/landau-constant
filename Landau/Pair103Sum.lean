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
    change (9/10:ℂ)^n*c F n = 0
    rw [h,mul_zero]
  obtain ⟨hl,hn⟩ := PowerMajorants.leading g hgA g0 hg1 hg2 k
  change c F (k+1) = _ at hl
  change c F (k+2) = 0 at hn
  have hX : X F (9/10) (k+1) = (9/20:ℂ)^(k+1) := by
    change (9/10:ℂ)^(k+1)*c F (k+1) = (9/20:ℂ)^(k+1)
    rw [hl,←mul_pow]
    norm_num
  have hX0 : X F (9/10) (k+2) = 0 := by
    change (9/10:ℂ)^(k+2)*c F (k+2) = 0
    rw [hn,mul_zero]
  have hzero (n : ℕ) (hn : n < k) : f n = 0 := by
    have hx := hz (n+1) (by omega)
    simp [f,InversePowerEnergy.modeTerm,show X (InversePowerEnergy.power g k) (9/10) (n+1) = 0 from hx,crossTerm]
  have hnext : f (k+1) = 0 := by
    change (1-(((k+1:ℕ):ℝ)+1)^2/22)*‖X F (9/10) (k+2)‖^2 +
      (1-(((k+1:ℕ):ℝ)+1)*(((k+1:ℕ):ℝ)+1+1)/22)*
        crossTerm 1 v (X F (9/10) (k+2)) (X F (9/10) (k+2+1)) = 0
    simp [hX0,crossTerm]
  have hlead : f k = lead k := by
    change (1-((k:ℝ)+1)^2/22)*‖X F (9/10) (k+1)‖^2 +
      (1-((k:ℝ)+1)*((k:ℝ)+1+1)/22)*
        crossTerm 1 v (X F (9/10) (k+1)) (X F (9/10) (k+2)) = _
    rw [hX,hX0]
    rw [show crossTerm 1 v ((9/20:ℂ)^(k+1)) 0 = 0 by simp [crossTerm],mul_zero,add_zero,norm_pow]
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

/-- The actual weighted integral with its logarithmic part removed.
For j=1 that logarithmic integral is zero. The constant term is
included by 2*pi*K. All power sums are compared before integration;
no illicit interchange of two infinite sums is required. -/
theorem residual_integral_cap (g : ℂ → ℂ) (a : ℝ)
    (ha : (9/10:ℝ) < a) (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (v : ℂ) (hv : ‖v‖ ≤ 1) :
    2*Real.pi*(81/400/22)+(∫ t in (0:ℝ)..2*Real.pi,
      (SpectralEnergy.energy ((9/10)^2/(4*22))
        (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2))-
        Real.log (2*‖deriv g (circleMap 0 (9/10) t)‖)-(9/10)^2/(4*22))*
        WeightedQuadratic.W 1 v t) < 7/5 := by
  let d := fun k : ℕ => lead k/((k:ℝ)+1)
  let r := fun k : ℕ => Pair103Energy.remCap k/((k:ℝ)+1)
  have hD : HasSum d (-Real.log (1-81/400)- (81/400)/(22*(1-81/400)^2)) :=
    LeadingEnergy.diagonal (81/400) 22 (by norm_num) (by norm_num) (by norm_num)
  have hR : Summable r := rem_summable
  have hN := InversePowerEnergy.nested g a (9/10) 22 (by norm_num) ha
    (by norm_num) hg hm hg0 hn 1 v
  have hb (k : ℕ) :
      (∑' m : ℕ, (2*Real.pi/((k:ℝ)+1))*InversePowerEnergy.modeTerm g (9/10) 22 1 v k m)
        ≤ 2*Real.pi*(d k+r k) := by
    rw [tsum_mul_left]
    have h := mul_le_mul_of_nonneg_left (power_sum g a ha hg hg0 hg1 hg2 hp k v hv)
      (show 0 ≤ 2*Real.pi/((k:ℝ)+1) by positivity)
    dsimp [d,r]
    convert h using 1
    ring
  have ht := hN.summable.tsum_le_tsum hb ((hD.summable.add hR).mul_left (2*Real.pi))
  rw [hN.tsum_eq,tsum_mul_left,hD.summable.tsum_add hR,hD.tsum_eq] at ht
  change _ ≤ 2*Real.pi*((-Real.log (1-81/400)- (81/400)/(22*(1-81/400)^2))+
    (∑' k : ℕ, Pair103Energy.remCap k/((k:ℝ)+1))) at ht
  rw [rem_total] at ht
  let E : ℝ := -Real.log (319/400)-(81/400)/22*((319/400:ℝ)⁻¹^2-1)+
    Pair103Energy.remCap 0+Pair103Energy.remCap 1/2+Pair103Energy.remCap 2/3
  have hc : 2*Real.pi*E < 7/5 := by
    apply Pair103Scalar.arithmetic_cap E (Pair103Energy.remCap 0)
      (Pair103Energy.remCap 1) (Pair103Energy.remCap 2) 0
    · norm_num [Pair103Energy.remCap]
    · norm_num [Pair103Energy.remCap]
    · norm_num [Pair103Energy.remCap]
    · norm_num
    · dsimp [E]
      simp
  have he : 2*Real.pi*E =
      2*Real.pi*(81/400/22)+2*Real.pi*((-Real.log (1-81/400)- (81/400)/(22*(1-81/400)^2))+
      (Pair103Energy.remCap 0+Pair103Energy.remCap 1/2+Pair103Energy.remCap 2/3)) := by
    dsimp [E]
    norm_num
    ring
  rw [he] at hc
  linarith only [ht,hc]

/-- The nonconstant Fourier weight has exact integral 2*pi. -/
theorem weight_integral (v : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, WeightedQuadratic.W 1 v t) = 2*Real.pi := by
  have hF : DifferentiableOn ℂ (fun _ : ℂ => (1:ℂ)) (closedBall 0 (9/10)) :=
    differentiableOn_const
  have hm := RealFourier.real_moment (fun _ : ℂ => (1:ℂ)) (9/10)
    (by norm_num) hF 1 (by norm_num) v
  have hz : (∫ t in (0:ℝ)..2*Real.pi, (v*RealFourier.mode 1 t).re) = 0 := by
    simpa [CauchyCoefficients.coefficient,iteratedDeriv_succ] using hm
  have hc : Continuous (fun t => (v*RealFourier.mode 1 t).re) :=
    Complex.continuous_re.comp (continuous_const.mul (RealFourier.mode_continuous 1))
  simp only [WeightedQuadratic.W,one_ne_zero,ite_false]
  rw [intervalIntegral.integral_add (continuous_const.intervalIntegrable _ _)
    (hc.intervalIntegrable _ _),hz]
  simp

/-- Recombine the actual logarithmic and constant terms. Continuity
of the energy is supplied by the actual model's continuous metric.
This is the full-circle analytic cap for arbitrary unit phase j=1. -/
theorem integral_cap (g : ℂ → ℂ) (a : ℝ)
    (ha : (9/10:ℝ) < a) (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (v : ℂ) (hv : ‖v‖ ≤ 1)
    (hE : Continuous (fun t => SpectralEnergy.energy ((9/10)^2/(4*22))
      (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2)))) :
    (∫ t in (0:ℝ)..2*Real.pi, SpectralEnergy.energy ((9/10)^2/(4*22))
      (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2))*
        WeightedQuadratic.W 1 v t) < 7/5 := by
  let K : ℝ := (9/10)^2/(4*22)
  let e : ℝ → ℝ := fun t => SpectralEnergy.energy K
    (2*‖deriv g (circleMap 0 (9/10) t)‖/(1-‖g (circleMap 0 (9/10) t)‖^2))
  let l : ℝ → ℝ := fun t => Real.log (2*‖deriv g (circleMap 0 (9/10) t)‖)
  let w := WeightedQuadratic.W 1 v
  have hw : Continuous w := InverseLogEnergy.W_continuous 1 v
  obtain ⟨L,hL,_,hre,_⟩ := InverseLogEnergy.logarithm g a
    (by linarith) hg hn hg1 hg2
  have hl : Continuous l := by
    have heq : l = fun t => (L (circleMap 0 (9/10) t)).re := by
      funext t
      exact (hre _ (closedBall_subset_ball ha
        (circleMap_mem_closedBall 0 (by norm_num) t))).symm
    rw [heq]
    exact Complex.continuous_re.comp (RealFourier.circle_continuous L (9/10)
      (by norm_num) (hL.mono (closedBall_subset_ball ha)))
  have he : Continuous e := hE
  have hlog : (∫ t in (0:ℝ)..2*Real.pi, l t*w t) = 0 :=
    (InverseLogEnergy.signed_moments g a (9/10) (by norm_num) ha hg hn hg1 hg2 v).2.1
  have hconst : (∫ t in (0:ℝ)..2*Real.pi, w t) = 2*Real.pi := weight_integral v
  have hr := residual_integral_cap g a ha hg hm hg0 hn hg1 hg2 hp v hv
  have hK : (81/400/22:ℝ) = K := by norm_num [K]
  rw [hK] at hr
  change 2*Real.pi*K+(∫ t in (0:ℝ)..2*Real.pi, (e t-l t-K)*w t) < _ at hr
  have heq : (∫ t in (0:ℝ)..2*Real.pi, (e t-l t-K)*w t) =
      (∫ t in (0:ℝ)..2*Real.pi, e t*w t)-2*Real.pi*K := by
    calc
      _ = ∫ t in (0:ℝ)..2*Real.pi, e t*w t-l t*w t-K*w t := by
        congr 1
        funext t
        ring
      _ = _ := by
        have h1 := he.mul hw
        have h2 := hl.mul hw
        have h3 := continuous_const.mul hw
        rw [intervalIntegral.integral_sub ((h1.sub h2).intervalIntegrable _ _)
          (h3.intervalIntegrable _ _),intervalIntegral.integral_sub
          (h1.intervalIntegrable _ _) (h2.intervalIntegrable _ _),
          intervalIntegral.integral_const_mul,hlog,hconst]
        ring
  rw [heq] at hr
  change (∫ t in (0:ℝ)..2*Real.pi, e t*w t) < 7/5
  linarith only [hr]

end
end Landau.Pair103Sum
