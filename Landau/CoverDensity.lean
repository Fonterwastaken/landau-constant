import Landau.PunctureEstimate
import Landau.RawMetricNormalization
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

namespace Landau
namespace CoverDensity

open Set Metric Filter
open scoped Topology
noncomputable section

/-- Only holomorphic covering and lifting data, with no density
or analytic estimates assumed. A covering of a simply connected
disk lifts any holomorphic map of a disk through any chosen point. -/
structure PointedCover (U : Set ℂ) (c : ℂ) where
  F : ℂ → ℂ
  diff : DifferentiableOn ℂ F (ball 0 1)
  maps : MapsTo F (ball 0 1) U
  zero : F 0 = c
  nonzero : ∀ z ∈ ball (0:ℂ) 1, deriv F z ≠ 0
  lift : ∀ (G : ℂ → ℂ) (b : ℂ) (r : ℝ) (x y : ℂ),
    DifferentiableOn ℂ G (ball b r) → MapsTo G (ball b r) U →
    x ∈ ball b r → y ∈ ball (0:ℂ) 1 → F y = G x →
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball b r) ∧
      MapsTo g (ball b r) (ball 0 1) ∧ g x = y ∧
      EqOn (F ∘ g) G (ball b r)

abbrev Family (U : Set ℂ) := ∀ c : U, PointedCover U c.val

def rho {U : Set ℂ} (C : Family U) (w : ℂ) : ℝ := by
  classical
  exact if hw : w ∈ U then 2/‖deriv (C ⟨w,hw⟩).F 0‖ else 0

theorem rho_eq {U : Set ℂ} (C : Family U) (w : ℂ) (hw : w ∈ U) :
    rho C w = 2/‖deriv (C ⟨w,hw⟩).F 0‖ := by
  simp [rho,hw]

theorem positive {U : Set ℂ} (C : Family U) (w : ℂ) (hw : w ∈ U) :
    0 < rho C w := by
  rw [rho_eq C w hw]
  exact div_pos (by norm_num) (norm_pos_iff.mpr ((C ⟨w,hw⟩).nonzero 0 (mem_ball_self (by norm_num))))

theorem lift_deriv {U : Set ℂ} {c : ℂ} (P : PointedCover U c)
    (G g : ℂ → ℂ) (b : ℂ) (r : ℝ)
    (hg : DifferentiableOn ℂ g (ball b r))
    (hm : MapsTo g (ball b r) (ball 0 1))
    (he : EqOn (P.F ∘ g) G (ball b r))
    (z : ℂ) (hz : z ∈ ball b r) :
    deriv P.F (g z)*deriv g z = deriv G z := by
  have hd := ((P.diff.differentiableAt (isOpen_ball.mem_nhds (hm hz))).hasDerivAt.comp z
    (hg.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt)
  have he' : P.F ∘ g =ᶠ[𝓝 z] G := by
    filter_upwards [isOpen_ball.mem_nhds hz] with w hw
    exact he hw
  exact hd.deriv.symm.trans he'.deriv_eq

/-- The density of every covering is the same. Lift in both
directions and apply Schwarz–Pick at the corresponding points. -/
theorem representation {U : Set ℂ} (C : Family U) {c : ℂ}
    (P : PointedCover U c) (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) :
    rho C (P.F z)*‖deriv P.F z‖ = 2/(1-‖z‖^2) := by
  let Q := C ⟨P.F z,P.maps hz⟩
  have h0 : (0:ℂ) ∈ ball (0:ℂ) 1 := mem_ball_self (by norm_num)
  obtain ⟨g,hg,hgm,hgz,hge⟩ := Q.lift P.F 0 1 z 0 P.diff P.maps hz h0 Q.zero
  obtain ⟨h,hh,hhm,hh0,hhe⟩ := P.lift Q.F 0 1 0 z Q.diff Q.maps h0 hz Q.zero.symm
  have hdg := lift_deriv Q P.F g 0 1 hg hgm hge z hz
  have hdh := lift_deriv P Q.F h 0 1 hh hhm hhe 0 h0
  rw [hgz] at hdg
  rw [hh0] at hdh
  have hdg' := congrArg norm hdg
  have hdh' := congrArg norm hdh
  rw [norm_mul] at hdg' hdh'
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz1)
  have hgsp := DiskSchwarzPick.derivative_bound g z hg hgm hz1
  have hhsp := DiskSchwarzPick.derivative_bound h 0 hh hhm (by norm_num)
  rw [hgz,norm_zero] at hgsp
  norm_num at hgsp
  rw [hh0,norm_zero] at hhsp
  norm_num at hhsp
  have hq : 0 < ‖deriv Q.F 0‖ := norm_pos_iff.mpr (Q.nonzero 0 h0)
  have hP : 0 < ‖deriv P.F z‖ := norm_pos_iff.mpr (P.nonzero z hz)
  have hle : ‖deriv P.F z‖*(1-‖z‖^2) ≤ ‖deriv Q.F 0‖ := by
    calc
      _ = ‖deriv Q.F 0‖*(‖deriv g z‖*(1-‖z‖^2)) := by rw [← hdg']; ring
      _ ≤ ‖deriv Q.F 0‖*1 := mul_le_mul_of_nonneg_left hgsp hq.le
      _ = _ := mul_one _
  have hge : ‖deriv Q.F 0‖ ≤ ‖deriv P.F z‖*(1-‖z‖^2) := by
    rw [← hdh']
    exact mul_le_mul_of_nonneg_left hhsp hP.le
  have he := le_antisymm hle hge
  rw [rho_eq C _ (P.maps hz)]
  change (2/‖deriv Q.F 0‖)*‖deriv P.F z‖ = _
  apply (eq_div_iff hp.ne').2
  rw [div_mul_eq_mul_div,div_mul_eq_mul_div,mul_assoc,he]
  field_simp [hq.ne']

/-- Schwarz contraction for every actual holomorphic disk map,
not an extra field of the density. -/
theorem contract {U : Set ℂ} (C : Family U) (G : ℂ → ℂ)
    (hG : DifferentiableOn ℂ G (ball 0 1))
    (hm : MapsTo G (ball 0 1) U) :
    rho C (G 0)*‖deriv G 0‖ ≤ 2 := by
  have h0 : (0:ℂ) ∈ ball (0:ℂ) 1 := mem_ball_self (by norm_num)
  let P := C ⟨G 0,hm h0⟩
  obtain ⟨g,hg,hgm,hgz,hge⟩ := P.lift G 0 1 0 0 hG hm h0 h0 P.zero
  have hd := lift_deriv P G g 0 1 hg hgm hge 0 h0
  rw [hgz] at hd
  have hn := congrArg norm hd
  rw [norm_mul] at hn
  have hsp := DiskSchwarzPick.derivative_bound g 0 hg hgm (by norm_num)
  rw [hgz,norm_zero] at hsp
  norm_num at hsp
  have hp : 0 < ‖deriv P.F 0‖ := norm_pos_iff.mpr (P.nonzero 0 h0)
  rw [rho_eq C _ (hm h0)]
  change (2/‖deriv P.F 0‖)*‖deriv G 0‖ ≤ 2
  rw [← hn]
  calc
    _ = 2*‖deriv g 0‖ := by field_simp [hp.ne']
    _ ≤ 2*1 := mul_le_mul_of_nonneg_left hsp (by norm_num)
    _ = _ := by ring

/-- Local holomorphic lifts of every contained disk produce the
density identity, with derivative nonzero by the chain rule. -/
theorem lifts {U : Set ℂ} (C : Family U) (c : ℂ) (a : ℝ)
    (ha : 0 < a) (hball : ball c a ⊆ U) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball c a) ∧
      MapsTo g (ball c a) (ball 0 1) ∧ g c = 0 ∧
      (∀ w ∈ ball c a, deriv g w ≠ 0) ∧
      ∀ w ∈ ball c a, rho C w = 2*‖deriv g w‖/(1-‖g w‖^2) := by
  have hc := mem_ball_self ha (x := c)
  let P := C ⟨c,hball hc⟩
  have h0 : (0:ℂ) ∈ ball (0:ℂ) 1 := mem_ball_self (by norm_num)
  obtain ⟨g,hg,hm,hgc,he⟩ := P.lift id c a c 0 differentiable_id.differentiableOn hball hc h0 P.zero
  have hD : ∀ w ∈ ball c a, deriv P.F (g w)*deriv g w = 1 := by
    intro w hw
    simpa using lift_deriv P id g c a hg hm he w hw
  have hn : ∀ w ∈ ball c a, deriv g w ≠ 0 := by
    intro w hw h
    have hh := hD w hw
    simp [h] at hh
  refine ⟨g,hg,hm,hgc,hn,?_⟩
  intro w hw
  have h := representation C P (g w) (hm hw)
  have he' : P.F (g w) = w := he hw
  rw [he'] at h
  have hh := congrArg norm (hD w hw)
  rw [norm_mul,norm_one] at hh
  calc
    rho C w = (rho C w*‖deriv P.F (g w)‖)*‖deriv g w‖ := by rw [mul_assoc,hh,mul_one]
    _ = _ := by rw [h]; ring

/-- Logarithmic lower bound for all omitted points follows by using
the pointed covering centered at the evaluation point. -/
theorem log_lower {U : Set ℂ} (C : Family U) (p w : ℂ) (D : ℝ)
    (hp : p ∉ U) (hw : w ∈ U) (hD : 0 < D)
    (hb : ∀ v ∈ U, ‖v-p‖ < D) :
    (‖w-p‖*Real.log (D/‖w-p‖))⁻¹ ≤ rho C w := by
  let P := C ⟨w,hw⟩
  have h0 : (0:ℂ) ∈ ball (0:ℂ) 1 := mem_ball_self (by norm_num)
  have h := PunctureEstimate.density_lower P.F (rho C) p 0 D hD P.diff
    (fun z hz h => hp (h ▸ P.maps hz)) (fun z hz => hb _ (P.maps hz))
    h0 (positive C _ (P.maps h0)) (representation C P 0 h0)
  simpa only [P.zero] using h

theorem continuous {U : Set ℂ} (C : Family U) (hU : IsOpen U) :
    ContinuousOn (rho C) U := by
  intro w hw
  obtain ⟨a,ha,hball⟩ := Metric.isOpen_iff.mp hU w hw
  obtain ⟨g,hg,hm,_,_,hr⟩ := lifts C w a ha hball
  have hc : ContinuousOn (fun v => 2*‖deriv g v‖/(1-‖g v‖^2)) (ball w a) := by
    apply (continuousOn_const.mul (hg.deriv isOpen_ball).continuousOn.norm).div
      (continuousOn_const.sub (hg.continuousOn.norm.pow 2))
    intro v hv
    exact (sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one _ (by
      simpa [mem_ball,dist_zero_right] using hm hv))).ne'
  have he : rho C =ᶠ[𝓝 w] (fun v => 2*‖deriv g v‖/(1-‖g v‖^2)) := by
    filter_upwards [ball_mem_nhds w ha] with v hv
    exact hr v hv
  exact ((hc w (mem_ball_self ha)).continuousAt (ball_mem_nhds w ha)).congr_of_eventuallyEq
    he.symm |>.continuousWithinAt

/-- Boundary divergence follows from the actual logarithmic lower
bound, since d log(D/d) tends to zero from above. -/
theorem boundary {U : Set ℂ} (C : Family U) (hb : Bornology.IsBounded U)
    (p : ℂ) (_hpcl : p ∈ closure U) (hp : p ∉ U) (B : ℝ) :
    ∀ᶠ w in 𝓝 p, w ∈ U → B < rho C w := by
  obtain ⟨D,hD,hDb⟩ := hb.subset_ball_lt 1 p
  let L : ℝ → ℝ := fun d => d*Real.log D-d*Real.log d
  have hL : Continuous L := (continuous_id.mul continuous_const).sub Real.continuous_mul_log
  have hL0 : L 0 = 0 := by simp [L]
  let e := (max B 0 + 1)⁻¹
  have he : 0 < e := by dsimp [e]; positivity
  have hc : ContinuousAt (fun w : ℂ => L ‖w-p‖) p := by fun_prop
  have h0 : L ‖p-p‖ = 0 := by simp [hL0]
  have hev := hc.eventually (Iio_mem_nhds (show L ‖p-p‖ < e by rw [h0]; exact he))
  filter_upwards [hev] with w hw hwU
  have hd : 0 < ‖w-p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun h => hp (h ▸ hwU)))
  have hdD : ‖w-p‖ < D := by simpa [mem_ball,dist_eq_norm] using hDb hwU
  have hlog : 0 < Real.log (D/‖w-p‖) :=
    Real.log_pos ((lt_div_iff₀ hd).2 (by simpa using hdD))
  have hl : L ‖w-p‖ = ‖w-p‖*Real.log (D/‖w-p‖) := by
    unfold L
    rw [Real.log_div (by linarith) hd.ne']
    ring
  rw [hl] at hw
  have h := log_lower C p w D hp hwU (by linarith)
    (fun v hv => by simpa [mem_ball,dist_eq_norm] using hDb hv)
  have heq : e⁻¹ = max B 0+1 := by simp [e]
  have hinv := (inv_lt_inv₀ he (mul_pos hd hlog)).2 hw
  rw [heq] at hinv
  exact (show B < max B 0+1 by linarith [le_max_left B 0]).trans (hinv.trans_le h)

def rawMetric {U : Set ℂ} (C : Family U) (hU : IsOpen U)
    (hb : Bornology.IsBounded U) : RawMetricNormalization.RawMetric U where
  rho := rho C
  positive := positive C
  continuous := continuous C hU
  boundary := boundary C hb
  contract := contract C
  lifts := lifts C

theorem chart {U : Set ℂ} (C : Family U) (hU : IsOpen U) (w : ℂ) (hw : w ∈ U) :
    LocalMetricComparison.ChartAt (rho C) w := by
  obtain ⟨a,ha,hball⟩ := Metric.isOpen_iff.mp hU w hw
  obtain ⟨g,hg,hm,hg0,hn,hr⟩ := lifts C w a ha hball
  refine ⟨g,hg0,?_⟩
  filter_upwards [ball_mem_nhds w ha] with v hv
  exact ⟨hg.differentiableAt (isOpen_ball.mem_nhds hv),
    by simpa [mem_ball,dist_zero_right] using hm hv,hn v hv,hr v hv⟩

/-- In a normalized domain, comparison now uses only the actual
covering lifts and boundedness. -/
theorem cusp {U : Set ℂ} (C : Family U) (hU : IsOpen U)
    (hb : Bornology.IsBounded U) (hm : ∀ w ∈ U, 1 ≤ rho C w)
    (p : ℂ) (hp : p ∉ U) :
    ∀ w ∈ U, (SpectralTerminal.H ‖w-p‖)⁻¹ ≤ rho C w := by
  obtain ⟨D,hD,hDb⟩ := hb.subset_ball_lt 1 p
  apply LocalCuspLift.compare_cusp_local U (rho C) p hU hp hm
    (continuous C hU) (boundary C hb) D hD
  · intro w hw _
    exact log_lower C p w D hp hw (by linarith)
      (fun v hv => by simpa [mem_ball,dist_eq_norm] using hDb hv)
  · exact chart C hU

end
end CoverDensity
end Landau
