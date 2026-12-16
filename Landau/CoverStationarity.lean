import Landau.Statement

namespace Landau
namespace CoverStationarity

open Set Filter
open scoped Topology

/-- At the density minimum, the normalized covering derivative A
satisfies A(0)=2 and (1-|z|²)|A(z)|<=2. Its actual complex derivative
at zero must vanish. This supplies F''(0)=0 without assuming it as
part of a Taylor majorant. -/
theorem derivative_zero (A : ℂ → ℂ) (A' : ℂ)
    (hA : HasDerivAt A A' 0) (h0 : A 0 = 2)
    (hcap : ∀ z : ℂ, ‖z‖ < 1 → (1-‖z‖^2)*‖A z‖ ≤ 2) :
    A' = 0 := by
  have axis (v : ℂ) (hv : ‖v‖ = 1) : (A'*v).re = 0 := by
    let B : ℂ → ℂ := fun z => A (v*z)
    have hB : HasDerivAt B (A'*v) 0 := by
      have hA0 : HasDerivAt A A' (v*0) := by simpa using hA
      have h := hA0.comp 0 ((hasDerivAt_id (0:ℂ)).const_mul v)
      simpa [B,Function.comp_def] using h
    let C : ℝ → ℝ := fun t => (1-t^2)*(B (t:ℂ)).re
    have hc0 : C 0 = 2 := by simp [C,B,h0]
    have hmax : IsLocalMax C 0 := by
      change ∀ᶠ t : ℝ in 𝓝 0, C t ≤ C 0
      filter_upwards [Metric.ball_mem_nhds (0:ℝ) (by norm_num : (0:ℝ)<1)] with t ht
      have ht' : |t| < 1 := by simpa [Metric.mem_ball,dist_zero_right,Real.norm_eq_abs] using ht
      have hvz : ‖v*(t:ℂ)‖ = |t| := by
        rw [norm_mul,hv,one_mul,Complex.norm_real,Real.norm_eq_abs]
      have hp : 0 ≤ 1-t^2 := by
        have hsq := sq_abs t
        nlinarith [mul_nonneg (sub_nonneg.mpr ht'.le) (show 0 ≤ 1+|t| by positivity)]
      have hRe : (B (t:ℂ)).re ≤ ‖A (v*(t:ℂ))‖ :=
        le_trans (le_abs_self _) (Complex.abs_re_le_norm _)
      have hh := hcap (v*(t:ℂ)) (by rwa [hvz])
      rw [hvz,sq_abs] at hh
      rw [hc0]
      change (1-t^2)*(B (t:ℂ)).re ≤ 2
      exact le_trans (mul_le_mul_of_nonneg_left hRe hp) hh
    have hBr : HasDerivAt (fun t : ℝ => (B (t:ℂ)).re) (A'*v).re 0 := by
      apply HasDerivAt.real_of_complex
      simpa using hB
    have hpoly : HasDerivAt (fun t : ℝ => 1-t^2) 0 0 := by
      simpa using ((hasDerivAt_id (0:ℝ)).pow 2).const_sub 1
    have hC : HasDerivAt C (A'*v).re 0 := by
      change HasDerivAt ((fun t : ℝ => 1-t^2) * fun t : ℝ => (B (t:ℂ)).re) (A'*v).re 0
      simpa using hpoly.mul hBr
    exact hmax.hasDerivAt_eq_zero hC
  have hre : A'.re = 0 := by simpa using axis 1 (by simp)
  have him : A'.im = 0 := by
    have h := axis Complex.I (by simp)
    simp [Complex.mul_re] at h
    exact h
  apply Complex.ext
  · simpa using hre
  · simpa using him

end CoverStationarity
end Landau
