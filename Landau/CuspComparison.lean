import Landau.MetricComparison

namespace Landau
namespace CuspComparison

open Set Metric Filter SpectralTerminal MetricComparison
open scoped Topology

noncomputable section

def distanceCusp (p w : ℂ) : ℝ := cusp ‖w-p‖
def sigma (p w : ℂ) : ℝ := (distanceCusp p w)⁻¹

theorem distanceCusp_continuousAt (p z : ℂ) (hz : z ≠ p) :
    ContinuousAt (distanceCusp p) z := by
  have hd : ContinuousAt (fun w : ℂ => ‖w-p‖) z :=
    (continuous_id.sub continuous_const).norm.continuousAt
  have hn : ‖z-p‖ ≠ 0 := (norm_pos_iff.mpr (sub_ne_zero.mpr hz)).ne'
  unfold distanceCusp cusp
  exact hd.mul (continuousAt_const.sub ((Real.continuousAt_log hn).comp_of_eq hd rfl))

/-- The nontrivial puncture boundary condition: the unscaled
logarithmic lower bound has limiting ratio at least one against
the comparison cusp. This proof uses a finite epsilon cutoff. -/
theorem puncture_boundary (U : Set ℂ) (rho : ℂ → ℝ) (p : ℂ)
    (hp : p ∉ U) (D : ℝ) (hD : 1 < D)
    (hlog : ∀ w ∈ U, ‖w-p‖ < 1 →
      (‖w-p‖*Real.log (D/‖w-p‖))⁻¹ ≤ rho w)
    (C : ℝ) (hC : C < 0) :
    ∀ᶠ w in 𝓝 p, w ∈ U ∩ ball p 1 →
      C < Real.log (rho w / sigma p w) := by
  let e := Real.exp C
  have he : 0 < e := Real.exp_pos _
  have he1 : e < 1 := by simpa [e] using Real.exp_lt_exp.mpr hC
  let B := (Real.log D+2)/(1-e)
  have hDlog : 0 < Real.log D := Real.log_pos hD
  have hB : 0 < B := div_pos (by linarith) (sub_pos.mpr he1)
  have hB' : (1-e)*B = Real.log D+2 := by
    dsimp [B]
    field_simp [ne_of_gt (sub_pos.mpr he1)]
  filter_upwards [ball_mem_nhds p (Real.exp_pos (-B))] with w hw hwU
  let d := ‖w-p‖
  have hd : 0 < d := norm_pos_iff.mpr (sub_ne_zero.mpr (fun h => hp (h ▸ hwU.1)))
  have hd1 : d < 1 := by simpa [d,dist_eq_norm] using hwU.2
  have hds : d < Real.exp (-B) := by simpa [d,dist_eq_norm] using hw
  have hdl : Real.log d < -B := by
    have hh := Real.log_lt_log hd hds
    rwa [Real.log_exp] at hh
  have hL : 0 < Real.log (D/d) := Real.log_pos ((lt_div_iff₀ hd).2 (by linarith))
  have hlogeq : Real.log (D/d) = Real.log D-Real.log d :=
    Real.log_div (by linarith) hd.ne'
  have hmul := mul_lt_mul_of_pos_left (show B < -Real.log d by linarith) (sub_pos.mpr he1)
  rw [hB'] at hmul
  have hsmall : e*Real.log (D/d) < 1-Real.log d := by
    rw [hlogeq]
    nlinarith [mul_nonneg (sub_nonneg.mpr he1.le) hDlog.le]
  have hq : e < (1-Real.log d)/Real.log (D/d) := (lt_div_iff₀ hL).2 hsmall
  have hc : 0 < distanceCusp p w := cusp_pos d hd hd1.le
  have hb := mul_le_mul_of_nonneg_right (hlog w hwU.1 hd1) hc.le
  have heq : (d*Real.log (D/d))⁻¹*distanceCusp p w =
      (1-Real.log d)/Real.log (D/d) := by
    change (d*Real.log (D/d))⁻¹*(d*(1-Real.log d)) = _
    field_simp [hd.ne',hL.ne']
  change (d*Real.log (D/d))⁻¹*distanceCusp p w ≤ rho w*distanceCusp p w at hb
  rw [heq] at hb
  have hratio : e < rho w / sigma p w := by
    simp only [sigma,div_inv_eq_mul]
    exact hq.trans_le hb
  have h := Real.log_lt_log he hratio
  simpa [e] using h

/-- All other boundary points are handled by ordinary continuity
and divergence of the density. The only analytic premise left
for the maximum principle is the actual curvature identity. -/
theorem compare_cusp (U : Set ℂ) (rho : ℂ → ℝ) (p : ℂ)
    (hU : IsOpen U) (hp : p ∉ U)
    (hmin : ∀ w ∈ U, 1 ≤ rho w) (hcont : ContinuousOn rho U)
    (hboundary : ∀ z ∈ closure U, z ∉ U → ∀ C : ℝ,
      ∀ᶠ w in 𝓝 z, w ∈ U → C < rho w)
    (D : ℝ) (hD : 1 < D)
    (hlog : ∀ w ∈ U, ‖w-p‖ < 1 →
      (‖w-p‖*Real.log (D/‖w-p‖))⁻¹ ≤ rho w)
    (hcurv : ∀ z ∈ U ∩ ball p 1,
      Tendsto (laplaceQuotient (fun w => Real.log (rho w / sigma p w)) z)
        (𝓝[>] (0:ℝ)) (𝓝 (rho z^2-sigma p z^2))) :
    ∀ w ∈ U, (H ‖w-p‖)⁻¹ ≤ rho w := by
  let V := U ∩ ball p 1
  have hV : IsOpen V := hU.inter isOpen_ball
  have hB : Bornology.IsBounded V := isBounded_ball.subset inter_subset_right
  have hr : ∀ z ∈ V, 0 < rho z := fun z hz => by linarith [hmin z hz.1]
  have hs : ∀ z ∈ V, 0 < sigma p z := by
    intro z hz
    have hn : z ≠ p := fun he => hp (he ▸ hz.1)
    exact inv_pos.mpr (cusp_pos _ (norm_pos_iff.mpr (sub_ne_zero.mpr hn))
      (by have hh := mem_ball.mp hz.2; rw [dist_eq_norm] at hh; exact hh.le))
  have hf : ContinuousOn (fun z => Real.log (rho z / sigma p z)) V := by
    intro z hz
    have hn : z ≠ p := fun he => hp (he ▸ hz.1)
    have hc := (hcont z hz.1).continuousAt (hU.mem_nhds hz.1)
    have hsig : ContinuousAt (sigma p) z :=
      (distanceCusp_continuousAt p z hn).inv₀ (by
        have h := hs z hz
        exact fun he => by simp [sigma,he] at h)
    have hpos : 0 < rho z / sigma p z := div_pos (hr z hz) (hs z hz)
    exact ((Real.continuousAt_log hpos.ne').comp_of_eq (hc.div hsig (hs z hz).ne') rfl).continuousWithinAt
  have hbd : ∀ C : ℝ, C < 0 → ∀ z ∈ closure V, z ∉ V →
      ∀ᶠ w in 𝓝 z, w ∈ V → C < Real.log (rho w / sigma p w) := by
    intro C hC z hz hzV
    by_cases hzp : z = p
    · subst z
      exact puncture_boundary U rho p hp D hD hlog C hC
    have hzU : z ∈ closure U := closure_mono inter_subset_left hz
    have hzball : z ∈ closedBall p 1 :=
      closure_minimal (inter_subset_right.trans ball_subset_closedBall) isClosed_closedBall hz
    have hzd : 0 < ‖z-p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hzp)
    have hzd1 : ‖z-p‖ ≤ 1 := by simpa [mem_closedBall,dist_eq_norm] using hzball
    have hcz : 0 < distanceCusp p z := cusp_pos _ hzd hzd1
    have hcd := distanceCusp_continuousAt p z hzp
    by_cases hzU' : z ∈ U
    · have hnot : z ∉ ball p 1 := fun hh => hzV ⟨hzU',hh⟩
      have hge : 1 ≤ ‖z-p‖ := by
        by_contra! h
        exact hnot (by simpa [mem_ball,dist_eq_norm] using h)
      have he : distanceCusp p z = 1 := by
        have hh : ‖z-p‖ = 1 := le_antisymm hzd1 hge
        simp [distanceCusp,cusp,hh]
      have hR : 0 < rho z*distanceCusp p z := by rw [he,mul_one]; linarith [hmin z hzU']
      have hfc : ContinuousAt (fun w => Real.log (rho w*distanceCusp p w)) z :=
        (Real.continuousAt_log hR.ne').comp_of_eq
          (((hcont z hzU').continuousAt (hU.mem_nhds hzU')).mul hcd) rfl
      have hC' : C < Real.log (rho z*distanceCusp p z) := by
        rw [he,mul_one]
        exact hC.trans_le (Real.log_nonneg (hmin z hzU'))
      filter_upwards [hfc.eventually (Ioi_mem_nhds hC')] with w hw _
      simpa only [sigma,div_inv_eq_mul] using hw
    · let A := distanceCusp p z/2
      have hA : 0 < A := by dsimp [A]; linarith
      have hAc : A < distanceCusp p z := by dsimp [A]; linarith
      filter_upwards [hcd.eventually (Ioi_mem_nhds hAc),
        hboundary z hzU hzU' A⁻¹] with w hw hwr hwV
      have h1 := mul_lt_mul_of_pos_right (hwr hwV.1) hA
      rw [inv_mul_cancel₀ hA.ne'] at h1
      have h2 := mul_le_mul_of_nonneg_left (show A ≤ distanceCusp p w from hw.le)
        (show 0 ≤ rho w by linarith [hmin w hwV.1])
      have h3 : 1 ≤ rho w / sigma p w := by
        simp only [sigma,div_inv_eq_mul]
        exact h1.le.trans h2
      exact hC.trans_le (Real.log_nonneg h3)
  have h := MetricComparison.compare V rho (sigma p) hV hB hr hs hf hbd hcurv
  intro w hw
  by_cases hd : ‖w-p‖ < 1
  · have hh : w ∈ V := ⟨hw,by simpa [mem_ball,dist_eq_norm] using hd⟩
    simpa [H,hd,sigma,distanceCusp] using h w hh
  · simpa [H,hd] using hmin w hw

end
end CuspComparison
end Landau
