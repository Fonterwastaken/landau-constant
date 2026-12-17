import Landau.LeadingCross
import Landau.ArchiveEnergyTail

namespace Landau.ArchiveLeading

open Set Metric QuadraticFourier TaylorAlgebra WeightedEnergyForm
open scoped BigOperators ComplexConjugate
noncomputable section

/-- Only the gap-two and gap-three leading edges survive. -/
def projection (g : ℂ → ℂ) (j : ℕ) (v : ℂ) : ℝ :=
  if 2 ≤ j then (conj v*c g (j+1)).re else 0

def lead (g : ℂ → ℂ) (r M : ℝ) (j : ℕ) (v : ℂ) (k : ℕ) : ℝ :=
  (1-((k:ℝ)+1)^2/M)*(r^2/4)^(k+1) +
  2*((k:ℝ)+1)*r^j*projection g j v*
    (1-((k:ℝ)+1)*((k:ℝ)+1+j)/M)*(r^2/4)^(k+1)

/-- Split the actual power series into its exact signed leading
contribution and the remainder starting two degrees later. -/
theorem power_split (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hM : 0 < M)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hg0 : g 0 = 0) (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (k j : ℕ) (hj : j ≤ 3) (v : ℂ) :
    (∑' m : ℕ, InversePowerEnergy.modeTerm g r M j v k m) =
      lead g r M j v k +
      (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) := by
  let f := InversePowerEnergy.modeTerm g r M j v k
  let F := InversePowerEnergy.power g k
  let t : ℝ := (r/2)^(k+1)
  have hgA := hg.analyticAt (isOpen_ball.mem_nhds (mem_ball_self (hr.trans hra)))
  have g0 : c g 0 = 0 := by rwa [coefficient_zero]
  have hscaled := (InversePowerEnergy.power_integral g a r M hr hra hM hg hg0 j v k).summable
  have hden : (k:ℝ)+1 ≠ 0 := by positivity
  have hf : Summable f := by
    have h := hscaled.mul_left ((2*Real.pi/((k:ℝ)+1))⁻¹)
    convert h using 1
    funext m
    dsimp [f]
    field_simp [Real.pi_ne_zero,hden]
  have hz (n : ℕ) (hn : n < k+1) : X F r n = 0 := by
    have h := PowerMajorants.below g hgA g0 k n hn
    change c F n = 0 at h
    change (r:ℂ)^n * c F n = 0
    rw [h,mul_zero]
  obtain ⟨hl,hn⟩ := PowerMajorants.leading g hgA g0 hg1 hg2 k
  change c F (k+1) = _ at hl
  change c F (k+2) = 0 at hn
  have hX : X F r (k+1) = (t:ℂ) := by
    change (r:ℂ)^(k+1)*c F (k+1) = (t:ℂ)
    rw [hl,←mul_pow]
    simp only [t,Complex.ofReal_pow,Complex.ofReal_div,Complex.ofReal_ofNat]
    congr 1
    ring
  have hX0 : X F r (k+2) = 0 := by
    change (r:ℂ)^(k+2)*c F (k+2) = 0
    rw [hn,mul_zero]
  have ht : 0 ≤ t := by dsimp [t]; positivity
  have htsq : t^2 = (r^2/4)^(k+1) := by
    dsimp [t]
    rw [←pow_mul, Nat.mul_comm (k+1) 2,pow_mul]
    congr 1
    ring
  have hNorm : ‖X F r (k+1)‖^2 = (r^2/4)^(k+1) := by
    rw [hX,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ht,htsq]
  have hCross : crossTerm j v (X F r (k+1)) (X F r (k+1+j)) =
      2*((k:ℝ)+1)*r^j*t^2*projection g j v := by
    by_cases h : 2 ≤ j
    · have hgap := LeadingCross.gap g hgA g0 hg1 hg2 j h hj k
      change c F (k+1+j) = _ at hgap
      let q : ℝ := 2*((k:ℝ)+1)*r^j*t
      have hY : X F r (k+1+j) = (q:ℂ)*c g (j+1) := by
        change (r:ℂ)^(k+1+j)*c F (k+1+j) = (q:ℂ)*c g (j+1)
        rw [hgap]
        dsimp [q,t]
        push_cast
        rw [pow_add (r:ℂ) (k+1) j,pow_succ (r:ℂ) k,pow_succ ((r:ℂ)/2) k,div_pow]
        rw [show (1/2:ℂ)^k=1/(2:ℂ)^k by simp [div_pow]]
        ring
      have hp : crossTerm j v 1 (c g (j+1)) = projection g j v := by
        simp [crossTerm,projection,h,show j≠0 by omega,Complex.mul_re]
      calc
        _ = crossTerm j v ((t:ℂ)*1) ((q:ℂ)*c g (j+1)) := by rw [hX,hY,mul_one]
        _ = _ := by rw [cross_scale,hp]; dsimp [q]; ring
    · have hj' : j=0 ∨ j=1 := by omega
      rcases hj' with rfl | rfl
      · simp [crossTerm,projection]
      · simp [crossTerm,projection,hX0]
  have hzero (n : ℕ) (hn : n < k) : f n = 0 := by
    have hx := hz (n+1) (by omega)
    simp [f,InversePowerEnergy.modeTerm,show X (InversePowerEnergy.power g k) r (n+1)=0 from hx,crossTerm]
  have hnext : f (k+1)=0 := by
    change (1-(((k+1:ℕ):ℝ)+1)^2/M)*‖X F r (k+2)‖^2+
      (1-(((k+1:ℕ):ℝ)+1)*(((k+1:ℕ):ℝ)+1+j)/M)*
        crossTerm j v (X F r (k+2)) (X F r (k+2+j))=0
    simp [hX0,crossTerm]
  have hlead : f k = lead g r M j v k := by
    change (1-((k:ℝ)+1)^2/M)*‖X F r (k+1)‖^2+
      (1-((k:ℝ)+1)*((k:ℝ)+1+j)/M)*
        crossTerm j v (X F r (k+1)) (X F r (k+1+j)) = _
    rw [hNorm,hCross,htsq]
    unfold lead
    ring
  have hpre0 : (∑ n ∈ Finset.range k, f n)=0 := by
    apply Finset.sum_eq_zero
    intro n hn
    exact hzero n (Finset.mem_range.mp hn)
  have hpre : (∑ n ∈ Finset.range (k+2), f n)=lead g r M j v k := by
    rw [Finset.sum_range_succ,Finset.sum_range_succ,hpre0,hlead,hnext,zero_add,add_zero]
  have hsplit := hf.sum_add_tsum_nat_add (k+2)
  rw [hpre] at hsplit
  exact hsplit.symm

/-- The diagonal and the signed cross series have exact closed forms.
No sum of absolute values of the leading cross weights is taken. -/
theorem leading_sum (g : ℂ → ℂ) (r M : ℝ) (j : ℕ) (v : ℂ)
    (hx : r^2/4 < 1) (hM : 0 < M) :
    HasSum (fun k : ℕ => lead g r M j v k/((k:ℝ)+1))
      (-Real.log (1-r^2/4)-(r^2/4)/(M*(1-r^2/4)^2)+
        2*r^j*projection g j v*LeadingEnergy.S (r^2/4) M j) := by
  have hx0 : 0 ≤ r^2/4 := by positivity
  have hD := LeadingEnergy.diagonal (r^2/4) M hx0 hx hM
  have hC := LeadingCross.series (r^2/4) r M j (projection g j v) hx0 hx hM
  convert hD.add hC using 1
  funext k
  unfold lead
  field_simp [show (k:ℝ)+1 ≠ 0 by positivity]

end
end Landau.ArchiveLeading
