import Landau.CoverNormalization
import Landau.CoverStationarity
import Landau.Archive0526
import Landau.HolomorphicLog

namespace Landau
namespace CoherentCover

open Set Metric Filter SpectralAssembly SpectralReduction AnalyticBridge
open CoverDensity CoverNormalization RawMetricNormalization
open scoped Topology
noncomputable section

/-- The actual global cover and its local inverses must be retained
through the reduction. MetricData alone does not provide a global
holomorphic F whose logarithmic derivative has the archived moments. -/
structure GlobalData {U : Set ℂ} (M : MetricData U) where
  F : ℂ → ℂ
  diff : DifferentiableOn ℂ F (ball 0 1)
  maps : MapsTo F (ball 0 1) U
  zero : F 0 = 0
  nonzero : ∀ z ∈ ball (0:ℂ) 1, deriv F z ≠ 0
  density : ∀ z ∈ ball (0:ℂ) 1,
    M.rho (F z)*‖deriv F z‖ = 2/(1-‖z‖^2)
  inverse : ∀ a : ℝ, 0 < a → ball (0:ℂ) a ⊆ U →
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 a) ∧
      MapsTo g (ball 0 a) (ball 0 1) ∧ g 0 = 0 ∧
      EqOn (F ∘ g) id (ball 0 a)

def fromFamily {U : Set ℂ} (M : MetricData U) (C : Family U)
    (he : ∀ w ∈ U, M.rho w = rho C w) : GlobalData M := by
  let P := C ⟨0,M.zero_mem⟩
  refine ⟨P.F,P.diff,P.maps,P.zero,P.nonzero,?_,?_⟩
  · intro z hz
    rw [he _ (P.maps hz)]
    exact representation C P z hz
  · intro a ha hball
    have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
    exact P.lift id 0 a 0 0 differentiable_id.differentiableOn hball (mem_ball_self ha) h0 P.zero

theorem norm_deriv_zero {U : Set ℂ} {M : MetricData U} (G : GlobalData M) :
    ‖deriv G.F 0‖ = 2 := by
  have h := G.density 0 (mem_ball_self (by norm_num))
  rw [G.zero,M.at_zero,norm_zero] at h
  norm_num at h
  exact h

theorem derivative_cap {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) :
    (1-‖z‖^2)*‖deriv G.F z‖ ≤ 2 := by
  have h := G.density z hz
  have hmin := M.minimum (G.F z) (G.maps hz)
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz1)
  have hh := (eq_div_iff hp.ne').mp h
  have he := mul_le_mul_of_nonneg_right hmin
    (mul_nonneg (norm_nonneg (deriv G.F z)) hp.le)
  nlinarith only [hh,he]

/-- Rotate the same global cover and its inverse, not merely the
density. This is the exact rotation used in normalized pair data. -/
def rotateData {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (v : ℂ) (hv : ‖v‖ = 1) : GlobalData (AnalyticBridge.rotate M v hv) := by
  have hv0 : v ≠ 0 := by intro h; simp [h] at hv
  let F : ℂ → ℂ := fun z => G.F z/v
  have hD : ∀ z ∈ ball (0:ℂ) 1, HasDerivAt F (deriv G.F z/v) z :=
    fun z hz => (G.diff.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt.div_const v
  have he (z : ℂ) : v*F z = G.F z := by dsimp [F]; field_simp [hv0]
  refine ⟨F,fun z hz => (hD z hz).differentiableAt.differentiableWithinAt,?_,?_,?_,?_,?_⟩
  · intro z hz
    change v*F z ∈ U
    rw [he]
    exact G.maps hz
  · simp [F,G.zero]
  · intro z hz
    rw [(hD z hz).deriv]
    exact div_ne_zero (G.nonzero z hz) hv0
  · intro z hz
    change M.rho (v*F z)*‖deriv F z‖ = _
    rw [he,(hD z hz).deriv,norm_div,hv,div_one]
    exact G.density z hz
  · intro a ha hball
    have haU : ball (0:ℂ) a ⊆ U := by
      intro w hw
      have hh : w/v ∈ ball (0:ℂ) a := by
        simpa [mem_ball,dist_zero_right,norm_div,hv] using hw
      have h := hball hh
      change v*(w/v) ∈ U at h
      rwa [show v*(w/v)=w by field_simp [hv0]] at h
    obtain ⟨g,hg,hgm,hg0,hge⟩ := G.inverse a ha haU
    let h : ℂ → ℂ := fun w => g (v*w)
    have hmem : ∀ w ∈ ball (0:ℂ) a, v*w ∈ ball (0:ℂ) a := by
      intro w hw
      simpa [mem_ball,dist_zero_right,norm_mul,hv] using hw
    refine ⟨h,?_,fun w hw => hgm (hmem w hw),by simp [h,hg0],?_⟩
    · intro w hw
      have hd := (hg.differentiableAt (isOpen_ball.mem_nhds (hmem w hw))).hasDerivAt
      exact (hd.comp w ((hasDerivAt_id w).const_mul v)).differentiableAt.differentiableWithinAt
    · intro w hw
      have hh : G.F (g (v*w)) = v*w := hge (hmem w hw)
      change G.F (g (v*w))/v = w
      rw [hh]
      field_simp [hv0]

/-- Local inverse of this specific global covering. Both its
derivative and its density representation follow from the same
identity F(g(w))=w. -/
theorem inverse_density {U : Set ℂ} {M : MetricData U} (G : GlobalData M)
    (a : ℝ) (ha : 0 < a) (hb : ball (0:ℂ) a ⊆ U) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 a) ∧
      MapsTo g (ball 0 a) (ball 0 1) ∧ g 0 = 0 ∧
      EqOn (G.F ∘ g) id (ball 0 a) ∧ ‖deriv g 0‖ = 1/2 ∧
      (∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0) ∧
      (∀ w ∈ ball (0:ℂ) a, M.rho w = 2*‖deriv g w‖/(1-‖g w‖^2)) := by
  obtain ⟨g,hg,hm,hg0,he⟩ := G.inverse a ha hb
  have hd : ∀ w ∈ ball (0:ℂ) a, deriv G.F (g w)*deriv g w = 1 := by
    intro w hw
    have h := (G.diff.differentiableAt (isOpen_ball.mem_nhds (hm hw))).hasDerivAt.comp w
      (hg.differentiableAt (isOpen_ball.mem_nhds hw)).hasDerivAt
    have hev : G.F ∘ g =ᶠ[𝓝 w] id := by
      filter_upwards [isOpen_ball.mem_nhds hw] with x hx
      exact he hx
    simpa using h.deriv.symm.trans hev.deriv_eq
  have hn : ‖deriv g 0‖ = 1/2 := by
    have hh := congrArg norm (hd 0 (mem_ball_self ha))
    rw [hg0,norm_mul,norm_deriv_zero G,norm_one] at hh
    linarith
  refine ⟨g,hg,hm,hg0,he,hn,?_,?_⟩
  · intro w hw h
    have hh := hd w hw
    simp [h] at hh
  · intro w hw
    have h := G.density (g w) (hm hw)
    have hFg : G.F (g w) = w := he hw
    rw [hFg] at h
    have hprod := congrArg norm (hd w hw)
    rw [norm_mul,norm_one] at hprod
    calc
      M.rho w = (M.rho w*‖deriv G.F (g w)‖)*‖deriv g w‖ := by rw [mul_assoc,hprod,mul_one]
      _ = _ := by rw [h]; ring

/-- The logarithmic derivative of the actual global cover has the
precise real-part envelope used in the archived moment duals. -/
theorem log_derivative {U : Set ℂ} {M : MetricData U} (G : GlobalData M) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L (ball 0 1) ∧
      (L 0).re = 0 ∧
      (∀ z ∈ ball (0:ℂ) 1, Complex.exp (L z) = deriv G.F z/deriv G.F 0) ∧
      ∀ z ∈ ball (0:ℂ) 1, (L z).re ≤ -Real.log (1-‖z‖^2) := by
  let H : ℂ → ℂ := fun z => deriv G.F z/deriv G.F 0
  have h0 : (0:ℂ) ∈ ball 0 1 := mem_ball_self (by norm_num)
  have hd0 := G.nonzero 0 h0
  have hH : DifferentiableOn ℂ H (ball 0 1) :=
    (G.diff.deriv isOpen_ball).div_const _
  obtain ⟨L,hL,hE,_⟩ := HolomorphicLog.exists_disk_log H hH
    (fun z hz => div_ne_zero (G.nonzero z hz) hd0)
  have hnorm (z : ℂ) (hz : z ∈ ball (0:ℂ) 1) :
      Real.exp (L z).re = ‖deriv G.F z‖/2 := by
    have h := congrArg norm (hE z hz)
    simpa [H,Complex.norm_exp,norm_div,norm_deriv_zero G] using h
  have hL0 : (L 0).re = 0 := by
    have h := hnorm 0 h0
    rw [norm_deriv_zero G] at h
    norm_num at h
    apply Real.exp_injective
    simpa only [Real.exp_zero] using h
  refine ⟨L,hL,hL0,hE,?_⟩
  intro z hz
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball,dist_zero_right] using hz
  have hp := sub_pos.mpr (DiskSchwarzPick.norm_sq_lt_one z hz1)
  have hcap := derivative_cap G z hz
  have hh : Real.exp (L z).re ≤ (1-‖z‖^2)⁻¹ := by
    rw [hnorm z hz,← one_div]
    apply (div_le_div_iff₀ (by norm_num) hp).2
    nlinarith only [hcap]
  have hlog := Real.log_le_log (Real.exp_pos _) hh
  rw [Real.log_exp,Real.log_inv] at hlog
  exact hlog

/-- Stronger reduction that preserves the actual covering, so a
terminal may legitimately use global derivative and inverse jets. -/
def Construction : Prop :=
  ∀ f : ℂ → ℂ, Admissible f → ∀ s : ℝ, 0 < s → s < 1 →
    ∃ c : ℂ, ∃ tau : ℝ, 0 < tau ∧ tau ≤ 2/s ∧
      ∃ M : MetricData (DomainNormalization.normalize (f '' ball (0:ℂ) s) c tau),
        Nonempty (GlobalData M)

theorem construction (hcovers : FamilyConstruction) : Construction := by
  intro f hf s hs hs1
  let U := f '' ball (0:ℂ) s
  obtain ⟨hU,hconn,hb⟩ := DomainNormalization.shrunk_image f hf s hs hs1
  obtain ⟨C⟩ := hcovers U hU hconn hb
  let M := rawMetric C hU hb
  obtain ⟨c,hc,ht,hupper,hmin⟩ := RawMetricNormalization.attained_minimum f hf s hs hs1 M
  let tau := M.rho c
  let V := DomainNormalization.normalize U c tau
  let N := scaleFamily C c tau ht
  have hV : IsOpen V := DomainNormalization.normalize_open U c tau hU
  have hVb : Bornology.IsBounded V := by
    rw [show V = forward c tau '' U from normalized_image U c tau ht]
    obtain ⟨R,hR,hRb⟩ := hb.subset_ball_lt 0 c
    apply (show Bornology.IsBounded (ball (0:ℂ) (tau*R)) from isBounded_ball).subset
    rintro w ⟨v,hv,rfl⟩
    rw [mem_ball,dist_zero_right,forward,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos ht]
    exact mul_lt_mul_of_pos_left (by simpa [mem_ball,dist_eq_norm] using hRb hv) ht
  have hNmin : ∀ w ∈ V, 1 ≤ rho N w := by
    intro w hw
    rw [scaled_density C c tau ht w hw]
    exact (le_div_iff₀ ht).2 (by simpa [tau,M,rawMetric] using hmin (backward c tau w) hw)
  have hcusp : ∀ w ∈ V, ∀ p ∈ Vᶜ, (SpectralTerminal.H ‖w-p‖)⁻¹ ≤
      scaledRho M c tau w := by
    intro w hw p hp
    have h := CoverDensity.cusp N hV hVb hNmin p hp w hw
    rw [scaled_density C c tau ht w hw] at h
    exact h
  let S := normalizeMetric M c hc ht hmin hcusp
  have he : ∀ w ∈ V, S.rho w = rho N w := by
    intro w hw
    rw [scaled_density C c tau ht w hw]
    rfl
  exact ⟨c,tau,ht,hupper,S,⟨fromFamily S N he⟩⟩

theorem reduce_normalized {U : Set ℂ} (hU : IsOpen U) (M : MetricData U)
    (G : GlobalData M) (hno : ¬ ∃ y : ℂ, ball y radius ⊆ U) :
    ∃ z : PairData, ∃ P : PairModel z, Nonempty (GlobalData P.metric) := by
  obtain ⟨V,p,z,hV,hnoV,_hunit,hqa,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp,
    v,hv,hrot⟩ := NormalizedAngle.normalized_pair_data_with_rotation U hU (unit_ball M) hno
  have hex : ∃ MV : MetricData V, Nonempty (GlobalData MV) := by
    rw [hrot]
    exact ⟨AnalyticBridge.rotate M v hv,⟨rotateData G v hv⟩⟩
  obtain ⟨MV,hG⟩ := hex
  exact ⟨z,⟨V,p,MV,hV,hnoV,hqa,hp,hmin,hcone,hpmin,hb,hpi,hh,hgeom,hsharp⟩,hG⟩

theorem reduce_counterexample (hcovers : FamilyConstruction) (f : ℂ → ℂ)
    (hf : Admissible f) (s : ℝ) (hs : 0 < s) (hs1 : s < 1)
    (hno : ¬ ∃ y : ℂ, ball y (s*radius/2) ⊆ f '' ball (0:ℂ) s) :
    ∃ z : PairData, z.Geometry ∧ ∃ P : PairModel z, Nonempty (GlobalData P.metric) := by
  obtain ⟨c,tau,htau,htau',M,⟨G⟩⟩ := construction hcovers f hf s hs hs1
  have hU := (DomainNormalization.shrunk_image f hf s hs hs1).1
  have hV := DomainNormalization.normalize_open _ c tau hU
  have hn := DomainNormalization.no_disk_transfer _ c tau s radius htau hs
    (by norm_num [radius]) htau' hno
  obtain ⟨z,P,hG⟩ := reduce_normalized hV M G hn
  exact ⟨z,P.geometry,P,hG⟩

/-- Actual remaining terminal obligation, now only on a coherent
cover model. This replaces the overly broad arbitrary PairModel
premise, while retaining the exact archived rectangular coverage. -/
def TerminalObligation : Prop :=
  ∀ (z : PairData) (M : PairModel z), GlobalData M.metric →
    ∀ (i : Fin 21) (b : SpectralCover.Rect), b ∈ Archive0526.rects i →
      z.InSlab i → z.InRect b → False

theorem lower_bound (hcovers : FamilyConstruction) (hterminal : TerminalObligation) :
    SupLowerBound (263/500 : ℝ) := by
  apply SpectralAssembly.lower_bound_of_terminal_exclusion Archive0526.rects
    (fun z => ∃ M : PairModel z, Nonempty (GlobalData M.metric)) Archive0526.covers_all
    (reduce_counterexample hcovers)
  intro z i b hv _ hz hs hb
  obtain ⟨M,⟨G⟩⟩ := hv
  exact hterminal z M G i b hz hs hb

end
end CoherentCover
end Landau
