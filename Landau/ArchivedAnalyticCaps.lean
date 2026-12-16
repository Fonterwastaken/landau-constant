import Landau.RankOneMoments

namespace Landau.ArchivedAnalyticCaps

open Set Metric MeasureTheory RankOneMoments
open scoped BigOperators ComplexConjugate
noncomputable section

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The actual analytic hypothesis for the logarithm of the normalized
covering derivative. The rows and residual bounds below are consequences,
not fields of this hypothesis. -/
def Envelope (F : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ F (ball 0 1) ∧ (F 0).re = 0 ∧
  ∀ z ∈ ball (0:ℂ) 1, (F z).re ≤ -Real.log (1-‖z‖^2)

theorem at_radius {F : ℂ → ℂ} (h : Envelope F) (r : ℝ)
    (hr : 0 < r) (hr1 : r < 1) :
    DifferentiableOn ℂ F (closedBall 0 r) ∧
    ∀ t : ℝ, (F (circleMap 0 r t)).re ≤ -Real.log (1-r^2) := by
  have hsub : closedBall (0:ℂ) r ⊆ ball 0 1 := by
    intro z hz
    exact mem_ball.mpr (lt_of_le_of_lt (mem_closedBall.mp hz) hr1)
  refine ⟨h.1.mono hsub,?_⟩
  intro t
  have hh := h.2.2 _ (hsub (circleMap_mem_closedBall 0 hr.le t))
  rw [norm_circleMap_zero,abs_of_pos hr] at hh
  exact hh

def vector (row : ArchivedMoments.Row) (k : ℕ) : ℝ := (ArchivedMoments.v row k : ℝ)
def rowRadius (row : ArchivedMoments.Row) : ℝ := (row.radiusNum : ℝ)/1000

theorem energy_cast (row : ArchivedMoments.Row) :
    (ArchivedMoments.energy row : ℝ) = energy (vector row) := by
  unfold ArchivedMoments.energy energy vector
  push_cast <;> rfl

theorem corr_cast (row : ArchivedMoments.Row) (j : ℕ) :
    (ArchivedMoments.autocorr row j : ℝ) = corr (vector row) j := by
  unfold ArchivedMoments.autocorr corr vector
  push_cast <;> rfl

theorem coeff_cast (n : ℕ) (row : ArchivedMoments.Row) (j : Fin 16) :
    (ArchivedMoments.coeff n row j : ℝ) =
      rowRadius row ^ (n*(j.val+1)) * corr (vector row) (j.val+1) /
        energy (vector row) := by
  unfold ArchivedMoments.coeff ArchivedMoments.s rowRadius
  push_cast
  rw [energy_cast,corr_cast]

def moment (F : ℂ → ℂ) (p : ℂ) (n : ℕ) (j : Fin 16) : ℝ :=
  (conj (p^(j.val+1))*CauchyCoefficients.coefficient F (n*(j.val+1))).re

def RowGood (row : ArchivedMoments.Row) : Prop :=
  0 < rowRadius row ∧ rowRadius row < 1 ∧ 0 < (ArchivedMoments.energy row : ℝ)

theorem archived_row (F : ℂ → ℂ) (h : Envelope F) (p : ℂ) (hp : ‖p‖ = 1)
    (n : ℕ) (hn : 0 < n) (row : ArchivedMoments.Row) (hg : RowGood row) :
    (∑ j : Fin 16, (ArchivedMoments.coeff n row j : ℝ)*moment F p n j)
      ≤ -Real.log (1-((row.radiusNum : ℝ)/1000)^2) := by
  let r := rowRadius row
  let v := vector row
  have hr : 0 < r := hg.1
  obtain ⟨hF,hbound⟩ := at_radius h r hr hg.2.1
  have hE : 0 < energy v := by
    change 0 < energy (vector row)
    rw [←energy_cast]
    exact hg.2.2
  let f : ℕ → ℝ := fun j => corr v (j+1)*r^(n*(j+1))*
    (conj (p^(j+1))*CauchyCoefficients.coefficient F (n*(j+1))).re
  have hc : (∑ j ∈ Finset.range 16, f j) ≤ -Real.log (1-r^2)*energy v :=
    rank_one_row F r _ hr hF h.2.1 hbound n hn v p hp
  have hc' : (∑ j : Fin 16, f j.val) ≤ -Real.log (1-r^2)*energy v := by
    rw [Fin.sum_univ_eq_sum_range f 16]
    exact hc
  change _ ≤ -Real.log (1-r^2)
  calc
    _ = (∑ j : Fin 16, f j.val)/energy v := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro j _
      rw [coeff_cast]
      unfold moment f r v
      ring
    _ ≤ _ := (div_le_iff₀ hE).2 hc'

/-- The uniform cap 22 for the exact phase-aligned real moments,
including all degrees of all archived rows. -/
theorem residual_bound (F : ℂ → ℂ) (h : Envelope F) (p : ℂ) (hp : ‖p‖ = 1)
    (n : ℕ) (hn : 0 < n) (hn5 : n ≤ 5) (j : Fin 16) :
    |moment F p n j| ≤ 22 := by
  obtain ⟨hF,hbound⟩ := at_radius h (99/100) (by norm_num) (by norm_num)
  have hj : j.val+1 ≤ 16 := by omega
  have hdeg : n*(j.val+1) ≤ 80 := Nat.mul_le_mul hn5 hj
  have hc := coarse22 F hF h.2.1 hbound (n*(j.val+1))
    (Nat.mul_pos hn (Nat.succ_pos j.val)) hdeg
  unfold moment
  calc
    _ ≤ ‖conj (p^(j.val+1))*CauchyCoefficients.coefficient F (n*(j.val+1))‖ :=
      Complex.abs_re_le_norm _
    _ = ‖CauchyCoefficients.coefficient F (n*(j.val+1))‖ := by
      simp [norm_mul,norm_pow,hp]
    _ ≤ 22 := hc.le

/-- Compose the analytic rows and residual bound with an arbitrary
exact archived rational dual certificate. No row inequalities are assumed. -/
theorem archive_cap (F : ℂ → ℂ) (h : Envelope F) (n : ℕ) (hn : 0 < n) (hn5 : n ≤ 5)
    (rows : Fin 16 → ArchivedMoments.Row) (target : ℚ) (hT : 0 < target)
    (hdata : ∀ i, RowGood (rows i))
    (hlog : ∀ i : Fin 16, -Real.log (1-((rows i).radiusNum/1000 : ℝ)^2) ≤
      (ArchivedMoments.b (rows i) : ℝ))
    (hgap : ArchivedMoments.gap n rows < target) :
    ‖CauchyCoefficients.coefficient F n‖ < (target : ℝ) := by
  let c := CauchyCoefficients.coefficient F n
  by_cases hc : c = 0
  · change ‖c‖ < _
    rw [hc,norm_zero]
    exact_mod_cast hT
  let p : ℂ := c/(‖c‖:ℂ)
  have hcn : 0 < ‖c‖ := norm_pos_iff.mpr hc
  have hp : ‖p‖ = 1 := by simp [p,Complex.norm_real,hcn.ne']
  have hR : (conj p*c).re = ‖c‖ := by
    unfold p
    rw [map_div₀ (starRingEnd ℂ),Complex.conj_ofReal,div_mul_eq_mul_div,Complex.conj_mul']
    have hh : ((‖c‖:ℝ):ℂ) ≠ 0 := by exact_mod_cast hcn.ne'
    have he : ((‖c‖:ℝ):ℂ)^2/((‖c‖:ℝ):ℂ) = (‖c‖:ℂ) := by field_simp [hh]
    rw [he,Complex.ofReal_re]
  have hcap := ArchivedMoments.certificate_bound n rows target (moment F p n)
    (fun i => archived_row F h p hp n hn (rows i) (hdata i))
    hlog (residual_bound F h p hp n hn hn5) hgap
  have he : moment F p n 0 = ‖c‖ := by
    change (conj (p^1)*CauchyCoefficients.coefficient F (n*1)).re = _
    rw [pow_one,mul_one]
    exact hR
  rwa [he] at hcap

theorem rows3_good (i : Fin 16) : RowGood (ArchivedMoments.rows3 i) := by
  fin_cases i <;> norm_num [RowGood,rowRadius,ArchivedMoments.energy,ArchivedMoments.v,
    Finset.sum_range_succ,ArchivedMoments.rows3]

/-- Magnitude cap for the actual degree-3 Taylor coefficient. -/
theorem cap3 (F : ℂ → ℂ) (h : Envelope F) :
    ‖CauchyCoefficients.coefficient F 3‖ < (↑(2893/1000 : ℚ) : ℝ) :=
  archive_cap F h 3 (by norm_num) (by norm_num) ArchivedMoments.rows3 _
    (by norm_num) rows3_good ArchivedMoments.logRows3 ArchivedMoments.gap3

theorem rows4_good (i : Fin 16) : RowGood (ArchivedMoments.rows4 i) := by
  fin_cases i <;> norm_num [RowGood,rowRadius,ArchivedMoments.energy,ArchivedMoments.v,
    Finset.sum_range_succ,ArchivedMoments.rows4]

/-- Magnitude cap for the actual degree-4 Taylor coefficient. -/
theorem cap4 (F : ℂ → ℂ) (h : Envelope F) :
    ‖CauchyCoefficients.coefficient F 4‖ < (↑(3966/1000 : ℚ) : ℝ) :=
  archive_cap F h 4 (by norm_num) (by norm_num) ArchivedMoments.rows4 _
    (by norm_num) rows4_good ArchivedMoments.logRows4 ArchivedMoments.gap4

theorem rows5_good (i : Fin 16) : RowGood (ArchivedMoments.rows5 i) := by
  fin_cases i <;> norm_num [RowGood,rowRadius,ArchivedMoments.energy,ArchivedMoments.v,
    Finset.sum_range_succ,ArchivedMoments.rows5]

/-- Magnitude cap for the actual degree-5 Taylor coefficient. -/
theorem cap5 (F : ℂ → ℂ) (h : Envelope F) :
    ‖CauchyCoefficients.coefficient F 5‖ < (↑(4721/1000 : ℚ) : ℝ) :=
  archive_cap F h 5 (by norm_num) (by norm_num) ArchivedMoments.rows5 _
    (by norm_num) rows5_good ArchivedMoments.logRows5 ArchivedMoments.gap5

end
end Landau.ArchivedAnalyticCaps
