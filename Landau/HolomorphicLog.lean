import Landau.DiskSchwarzPick
import Mathlib.Analysis.Complex.BranchLogRoot
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

namespace Landau
namespace HolomorphicLog

open Set Metric Filter
open scoped Topology

/-- Turn the continuous logarithm supplied by the covering-map
lifting theorem into a holomorphic logarithm. The inverse derivative
rule applies to the actual local equality exp L = F. -/
theorem exists_log (F : ℂ → ℂ) (U : Set ℂ)
    (hU : IsOpen U) (hs : IsSimplyConnected U)
    (hF : DifferentiableOn ℂ F U) (hn : ∀ w ∈ U, F w ≠ 0) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L U ∧
      (∀ w ∈ U, Complex.exp (L w) = F w) ∧
      ∀ w ∈ U, HasDerivAt L (deriv F w / F w) w := by
  have hn' : 0 ∉ F '' U := by
    rintro ⟨w,hw,he⟩
    exact hn w hw he
  obtain ⟨L,hc,he⟩ := Complex.exists_continuousOn_eqOn_exp_comp hs hU hF.continuousOn hn'
  have hd : ∀ w ∈ U, HasDerivAt L (deriv F w / F w) w := by
    intro w hw
    have hc' := (hc w hw).continuousAt (hU.mem_nhds hw)
    have hF' := (hF.differentiableAt (hU.mem_nhds hw)).hasDerivAt
    have he' : Complex.exp ∘ L =ᶠ[𝓝 w] F := by
      filter_upwards [hU.mem_nhds hw] with v hv
      exact he hv
    have h := HasDerivAt.of_comp_left hc' (Complex.hasDerivAt_exp (L w))
      hF' (Complex.exp_ne_zero _) he'
    simpa only [show Complex.exp (L w) = F w from he hw] using h
  exact ⟨L,fun w hw => (hd w hw).differentiableAt.differentiableWithinAt,he,hd⟩

theorem exists_disk_log (F : ℂ → ℂ)
    (hF : DifferentiableOn ℂ F (ball 0 1))
    (hn : ∀ w ∈ ball (0:ℂ) 1, F w ≠ 0) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L (ball 0 1) ∧
      (∀ w ∈ ball (0:ℂ) 1, Complex.exp (L w) = F w) ∧
      ∀ w ∈ ball (0:ℂ) 1, HasDerivAt L (deriv F w / F w) w := by
  have : ContractibleSpace (ball (0:ℂ) 1) := Metric.contractibleSpace_ball (by norm_num)
  exact exists_log F _ isOpen_ball (show IsSimplyConnected (ball (0:ℂ) 1) from (inferInstance : SimplyConnectedSpace (ball (0:ℂ) 1))) hF hn

/-- A global branch with positive real part for a nonvanishing
bounded holomorphic map. In particular there is no principal-log
branch-cut assumption anywhere on the covering disk. -/
theorem positive_log (F : ℂ → ℂ) (p : ℂ) (D : ℝ)
    (hD : 0 < D) (hF : DifferentiableOn ℂ F (ball 0 1))
    (hn : ∀ w ∈ ball (0:ℂ) 1, F w ≠ p)
    (hb : ∀ w ∈ ball (0:ℂ) 1, ‖F w-p‖ < D) :
    ∃ W : ℂ → ℂ, DifferentiableOn ℂ W (ball 0 1) ∧
      (∀ w ∈ ball (0:ℂ) 1, (W w).re = Real.log (D/‖F w-p‖)) ∧
      (∀ w ∈ ball (0:ℂ) 1, 0 < (W w).re) ∧
      ∀ w ∈ ball (0:ℂ) 1, HasDerivAt W (-(deriv F w/(F w-p))) w := by
  let G : ℂ → ℂ := fun w => F w-p
  have hG : DifferentiableOn ℂ G (ball 0 1) := hF.sub_const p
  obtain ⟨L,hL,hE,hLd⟩ := exists_disk_log G hG (fun w hw => sub_ne_zero.mpr (hn w hw))
  let W : ℂ → ℂ := fun w => (Real.log D : ℂ)-L w
  have hRe : ∀ w ∈ ball (0:ℂ) 1, (W w).re = Real.log (D/‖F w-p‖) := by
    intro w hw
    have h := congrArg norm (hE w hw)
    rw [Complex.norm_exp] at h
    have hl := congrArg Real.log h
    rw [Real.log_exp] at hl
    have hnorm : ‖F w-p‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr (hn w hw))
    change Real.log D-(L w).re = Real.log (D/‖F w-p‖)
    rw [Real.log_div hD.ne' hnorm,hl]
  have hDer : ∀ w ∈ ball (0:ℂ) 1, HasDerivAt W (-(deriv F w/(F w-p))) w := by
    intro w hw
    have h := ((hF.differentiableAt (isOpen_ball.mem_nhds hw)).hasDerivAt.sub_const p).deriv
    have hd := (hLd w hw).const_sub (Real.log D:ℂ)
    simpa only [G,h] using hd
  refine ⟨W,fun w hw => (hDer w hw).differentiableAt.differentiableWithinAt,hRe,?_,hDer⟩
  intro w hw
  rw [hRe w hw]
  exact Real.log_pos ((lt_div_iff₀ (norm_pos_iff.mpr (sub_ne_zero.mpr (hn w hw)))).2 (by simpa using hb w hw))

end HolomorphicLog
end Landau
