import Landau.ArchiveLeading

namespace Landau.ArchiveEnergyCap

open Set Metric MeasureTheory intervalIntegral QuadraticFourier TaylorAlgebra
open scoped BigOperators ComplexConjugate
noncomputable section

def energy (g : ℂ → ℂ) (r M t : ℝ) : ℝ :=
  SpectralEnergy.energy (r^2/(4*M))
    (2*‖deriv g (circleMap 0 r t)‖/(1-‖g (circleMap 0 r t)‖^2))

def logDeriv (g : ℂ → ℂ) (r t : ℝ) : ℝ :=
  Real.log (2*‖deriv g (circleMap 0 r t)‖)

def crossCap (r M : ℝ) (j : ℕ) : ℝ :=
  if 2 ≤ j then r^j*PowerMajorants.archiveP (j+1)*
    ((j:ℝ)+1+2*|LeadingEnergy.S (r^2/4) M j|) else 0

def base (r M : ℝ) : ℝ :=
  -Real.log (1-r^2/4)-(r^2/4)/M*((1-r^2/4)⁻¹^2-1)

/-- Integrate all inverse powers with their original phase. The only
upper inputs are the per-power remainder bounds, with the exact
leading diagonal and cross terms supplied by ArchiveLeading. -/
theorem residual (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hr1 : r < 1) (hM : 0 < M)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (j : ℕ) (hj : j ≤ 3) (v : ℂ)
    (R : ℕ → ℝ)
    (hR : Summable (fun k : ℕ => R k/((k:ℝ)+1)))
    (hTail : ∀ k : ℕ,
      (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) ≤ R k) :
    (∫ t in (0:ℝ)..2*Real.pi,
      (energy g r M t-logDeriv g r t-r^2/(4*M))*WeightedQuadratic.W j v t) ≤
      2*Real.pi*((-Real.log (1-r^2/4)-(r^2/4)/(M*(1-r^2/4)^2)+
        2*r^j*ArchiveLeading.projection g j v*LeadingEnergy.S (r^2/4) M j)+
        ∑' k : ℕ, R k/((k:ℝ)+1)) := by
  have hx : r^2/4 < 1 := by nlinarith [mul_pos (sub_pos.mpr hr1) (show 0<1+r by linarith)]
  have hL := ArchiveLeading.leading_sum g r M j v hx hM
  have hN := InversePowerEnergy.nested g a r M hr hra hM hg hm hg0 hn j v
  have hs := (hL.add hR.hasSum).mul_left (2*Real.pi)
  have hbound (k : ℕ) :
      (∑' m : ℕ, (2*Real.pi/((k:ℝ)+1))*InversePowerEnergy.modeTerm g r M j v k m) ≤
        2*Real.pi*(ArchiveLeading.lead g r M j v k/((k:ℝ)+1)+R k/((k:ℝ)+1)) := by
    rw [tsum_mul_left,ArchiveLeading.power_split g a r M hr hra hM hg hg0 hg1 hg2 k j hj v]
    have h := mul_le_mul_of_nonneg_left (add_le_add (le_refl (ArchiveLeading.lead g r M j v k)) (hTail k))
      (show 0 ≤ 2*Real.pi/((k:ℝ)+1) by positivity)
    calc
      _ ≤ (2*Real.pi/((k:ℝ)+1))*(ArchiveLeading.lead g r M j v k+R k) := h
      _ = _ := by ring
  have h := hN.summable.tsum_le_tsum hbound hs.summable
  rw [hN.tsum_eq,hs.tsum_eq] at h
  exact h

theorem weight_integral (j : ℕ) (hj : j ≤ 3) (v : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, WeightedQuadratic.W j v t)=2*Real.pi := by
  by_cases h0 : j=0
  · simp [WeightedQuadratic.W,h0]
  · have hF : DifferentiableOn ℂ (fun _ : ℂ => (1:ℂ)) (closedBall 0 1) :=
      differentiableOn_const
    have hm := RealFourier.real_moment (fun _ : ℂ => (1:ℂ)) 1
      (by norm_num) hF j (by omega) v
    have hz : c (fun _ : ℂ => (1:ℂ)) j = 0 := by
      interval_cases j <;> norm_num [c,CauchyCoefficients.coefficient,iteratedDeriv_succ]
    have hzero : (∫ t in (0:ℝ)..2*Real.pi, (v*RealFourier.mode j t).re)=0 := by
      simpa [hz] using hm
    have hc : Continuous (fun t => (v*RealFourier.mode j t).re) :=
      Complex.continuous_re.comp (continuous_const.mul (RealFourier.mode_continuous j))
    simp only [WeightedQuadratic.W,h0,ite_false]
    rw [intervalIntegral.integral_add (continuous_const.intervalIntegrable _ _)
      (hc.intervalIntegrable _ _),hzero]
    simp

/-- All four signed log channels, expressed in the same phase
convention as the leading inverse-power cross term. -/
theorem log_integral (g : ℂ → ℂ) (a r : ℝ)
    (hr : 0 < r) (hra : r < a) (hg : DifferentiableOn ℂ g (ball 0 a))
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (j : ℕ) (hj : j ≤ 3) (v : ℂ) :
    (∫ t in (0:ℝ)..2*Real.pi, logDeriv g r t*WeightedQuadratic.W j v t) =
      2*Real.pi*((j:ℝ)+1)*r^j*ArchiveLeading.projection g j v := by
  obtain ⟨h0,h1,h2,h3⟩ := InverseLogEnergy.signed_moments g a r hr hra hg hn hg1 hg2 v
  interval_cases j
  · simpa [ArchiveLeading.projection,logDeriv] using h0
  · simpa [ArchiveLeading.projection,logDeriv] using h1
  · change _ = 2*Real.pi*((2:ℝ)+1)*r^2*(conj v*c g 3).re
    rw [show (fun t => logDeriv g r t*WeightedQuadratic.W 2 v t) =
      fun t => Real.log (2*‖deriv g (circleMap 0 r t)‖)*InverseLogEnergy.W 2 v t from rfl,h2]
    ring
  · change _ = 2*Real.pi*((3:ℝ)+1)*r^3*(conj v*c g 4).re
    rw [show (fun t => logDeriv g r t*WeightedQuadratic.W 3 v t) =
      fun t => Real.log (2*‖deriv g (circleMap 0 r t)‖)*InverseLogEnergy.W 3 v t from rfl,h3]
    ring

theorem cross_bound (g : ℂ → ℂ) (r M : ℝ) (hr : 0 < r)
    (j : ℕ) (hj : j ≤ 3) (v : ℂ) (hv : ‖v‖ ≤ 1)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i) :
    r^j*((j:ℝ)+1+2*LeadingEnergy.S (r^2/4) M j)*ArchiveLeading.projection g j v ≤
      crossCap r M j := by
  by_cases h : 2 ≤ j
  · rw [crossCap,ite_eq_left h,ArchiveLeading.projection,ite_eq_left h]
    let p : ℝ := (conj v*c g (j+1)).re
    let s : ℝ := LeadingEnergy.S (r^2/4) M j
    let b : ℝ := PowerMajorants.archiveP (j+1)
    have hpb : |p| ≤ b := by
      calc
        _ ≤ ‖conj v*c g (j+1)‖ := Complex.abs_re_le_norm _
        _ = ‖v‖*‖c g (j+1)‖ := by rw [norm_mul,Complex.norm_conj]
        _ ≤ 1*‖c g (j+1)‖ := mul_le_mul_of_nonneg_right hv (norm_nonneg _)
        _ ≤ b := by simpa [b] using hp (j+1) (by omega)
    have hj0 : 0 ≤ (j:ℝ)+1 := by positivity
    have hs : |(j:ℝ)+1+2*s| ≤ (j:ℝ)+1+2*|s| := by
      have hh := abs_add ((j:ℝ)+1) (2*s)
      rw [abs_of_nonneg hj0,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] at hh
      exact hh
    change r^j*((j:ℝ)+1+2*s)*p ≤ r^j*b*((j:ℝ)+1+2*|s|)
    calc
      _ ≤ |r^j*((j:ℝ)+1+2*s)*p| := le_abs_self _
      _ = r^j*|(j:ℝ)+1+2*s| * |p| := by
        rw [abs_mul,abs_mul,abs_of_nonneg (pow_nonneg hr.le _)]
      _ ≤ r^j*((j:ℝ)+1+2*|s|)*b :=
        mul_le_mul (mul_le_mul_of_nonneg_left hs (pow_nonneg hr.le _))
          hpb (abs_nonneg _) (by positivity)
      _ = _ := by ring
  · simp [crossCap,ArchiveLeading.projection,h]

/-- Common energy cap for all four ordinary Fourier frequencies.
Every remaining arithmetic datum is an independently bounded tail;
no additional analytic majorant is assumed. -/
theorem ordinary (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hr1 : r < 1) (hM : 0 < M)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (j : ℕ) (hj : j ≤ 3) (v : ℂ) (hv : ‖v‖ ≤ 1)
    (hE : Continuous (energy g r M))
    (R : ℕ → ℝ)
    (hR : Summable (fun k : ℕ => R k/((k:ℝ)+1)))
    (hTail : ∀ k : ℕ,
      (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) ≤ R k) :
    (∫ t in (0:ℝ)..2*Real.pi, energy g r M t*WeightedQuadratic.W j v t) ≤
      2*Real.pi*(base r M+(∑' k : ℕ, R k/((k:ℝ)+1))+crossCap r M j) := by
  let K : ℝ := r^2/(4*M)
  let W := WeightedQuadratic.W j v
  have hW : Continuous W := InverseLogEnergy.W_continuous j v
  obtain ⟨L,hL,_,hre,_⟩ := InverseLogEnergy.logarithm g a (hr.trans hra) hg hn hg1 hg2
  have hlogC : Continuous (logDeriv g r) := by
    have he : logDeriv g r = fun t => (L (circleMap 0 r t)).re := by
      funext t
      exact (hre _ (closedBall_subset_ball hra (circleMap_mem_closedBall 0 hr.le t))).symm
    rw [he]
    exact Complex.continuous_re.comp (RealFourier.circle_continuous L r hr
      (hL.mono (closedBall_subset_ball hra)))
  have hres := residual g a r M hr hra hr1 hM hg hm hg0 hn hg1 hg2 j hj v R hR hTail
  have hlog := log_integral g a r hr hra hg hn hg1 hg2 j hj v
  have hw := weight_integral j hj v
  have he : (∫ t in (0:ℝ)..2*Real.pi, (energy g r M t-logDeriv g r t-K)*W t) =
      (∫ t in (0:ℝ)..2*Real.pi, energy g r M t*W t)-
        2*Real.pi*((j:ℝ)+1)*r^j*ArchiveLeading.projection g j v-2*Real.pi*K := by
    calc
      _ = ∫ t in (0:ℝ)..2*Real.pi,
        energy g r M t*W t-logDeriv g r t*W t-K*W t := by
        congr 1
        funext t
        ring
      _ = _ := by
        have h1 := hE.mul hW
        have h2 := hlogC.mul hW
        have h3 := continuous_const.mul hW
        rw [intervalIntegral.integral_sub ((h1.sub h2).intervalIntegrable _ _)
          (h3.intervalIntegrable _ _),intervalIntegral.integral_sub
          (h1.intervalIntegrable _ _) (h2.intervalIntegrable _ _),
          intervalIntegral.integral_const_mul]
        change _ - (∫ t in (0:ℝ)..2*Real.pi, logDeriv g r t*WeightedQuadratic.W j v t) -
          K*(∫ t in (0:ℝ)..2*Real.pi, WeightedQuadratic.W j v t) = _
        rw [hlog,hw]
        ring
  change (∫ t in (0:ℝ)..2*Real.pi, (energy g r M t-logDeriv g r t-K)*W t) ≤ _ at hres
  rw [he] at hres
  have hbase : K+(-Real.log (1-r^2/4)-(r^2/4)/(M*(1-r^2/4)^2))=base r M := by
    have hx : r^2/4 < 1 := by nlinarith [mul_pos (sub_pos.mpr hr1) (show 0<1+r by linarith)]
    dsimp [K,base]
    field_simp [hM.ne',show 1-r^2/4≠0 by linarith]
    ring
  have hcross := mul_le_mul_of_nonneg_left (cross_bound g r M hr j hj v hv hp)
    (show 0 ≤ 2*Real.pi by positivity)
  have hcap : (∫ t in (0:ℝ)..2*Real.pi, energy g r M t*W t) ≤
      2*Real.pi*(base r M+(∑' k : ℕ, R k/((k:ℝ)+1))+
        r^j*((j:ℝ)+1+2*LeadingEnergy.S (r^2/4) M j)*ArchiveLeading.projection g j v) := by
    nlinarith only [hres,congrArg (fun y : ℝ => 2*Real.pi*y) hbase]
  calc
    _ ≤ _ := hcap
    _ ≤ _ := by linarith only [hcross]

/-- Only four inverse powers can have positive remainder. -/
def four (B : Fin 4 → ℝ) (k : ℕ) : ℝ :=
  if h : k < 4 then B ⟨k,h⟩ else 0

theorem four_summable (B : Fin 4 → ℝ) :
    Summable (fun k : ℕ => four B k/((k:ℝ)+1)) := by
  apply (summable_nat_add_iff 4).mp
  have he : (fun k : ℕ => four B (k+4)/(((k+4:ℕ):ℝ)+1)) = fun _ => 0 := by
    funext k
    simp [four,show ¬k+4<4 by omega]
  rw [he]
  exact summable_zero

theorem four_total (B : Fin 4 → ℝ) :
    (∑' k : ℕ, four B k/((k:ℝ)+1)) = B 0+B 1/2+B 2/3+B 3/4 := by
  have h := (four_summable B).sum_add_tsum_nat_add 4
  have he : (fun k : ℕ => four B (k+4)/(((k+4:ℕ):ℝ)+1)) = fun _ => 0 := by
    funext k
    simp [four,show ¬k+4<4 by omega]
  rw [he,tsum_zero,add_zero] at h
  norm_num [Finset.sum_range_succ,four] at h
  linarith only [h]

/-- End of the ordinary analytic reduction. Four checked finite
certificates suffice; the infinite remaining powers are nonpositive. -/
theorem ordinary_four (g : ℂ → ℂ) (a r M : ℝ)
    (hr : 0 < r) (hra : r < a) (hr1 : r < 1) (hM : 0 < M) (hM28 : M ≤ 28)
    (hg : DifferentiableOn ℂ g (ball 0 a))
    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)
    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)
    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)
    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)
    (j : ℕ) (hj : j ≤ 3) (v : ℂ) (hv : ‖v‖ ≤ 1)
    (hE : Continuous (energy g r M))
    (B : Fin 4 → ℝ)
    (hTail : ∀ k : Fin 4,
      (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k.val (n+(k.val+2))) ≤ B k) :
    (∫ t in (0:ℝ)..2*Real.pi, energy g r M t*WeightedQuadratic.W j v t) ≤
      2*Real.pi*(base r M+(B 0+B 1/2+B 2/3+B 3/4)+crossCap r M j) := by
  have hAll (k : ℕ) :
      (∑' n : ℕ, InversePowerEnergy.modeTerm g r M j v k (n+(k+2))) ≤ four B k := by
    by_cases hk : k < 4
    · simpa only [four,dite_eq_left hk] using hTail ⟨k,hk⟩
    · simpa only [four,dite_eq_right hk] using
        ArchiveEnergyTail.beyond_four g a r M hr hra hM hM28 hg k j (by omega) hj v hv
  have h := ordinary g a r M hr hra hr1 hM hg hm hg0 hn hg1 hg2 hp j hj v hv hE
    (four B) (four_summable B) hAll
  rw [four_total] at h
  exact h

end
end Landau.ArchiveEnergyCap
