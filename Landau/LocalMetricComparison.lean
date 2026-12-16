import Landau.MetricComparison
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Calculus.Deriv.Slope

namespace Landau
namespace LocalMetricComparison

open Set Filter
open scoped Topology

/-- Two local disk maps vanishing at the same point have ordered
moduli in a punctured neighbourhood if their derivative norms are
strictly ordered. This uses the genuine derivative limit. -/
theorem smaller_map (g h : ℂ → ℂ) (z : ℂ)
    (hg : HasDerivAt g (deriv g z) z)
    (hh : HasDerivAt h (deriv h z) z)
    (hg0 : g z = 0) (hh0 : h z = 0)
    (hlt : ‖deriv g z‖ < ‖deriv h z‖) :
    ∀ᶠ w in 𝓝[≠] z, ‖g w‖ < ‖h w‖ := by
  let a := (‖deriv g z‖+‖deriv h z‖)/2
  have ha : ‖deriv g z‖ < a := by dsimp [a]; linarith
  have hb : a < ‖deriv h z‖ := by dsimp [a]; linarith
  have hg' := hg.tendsto_slope.norm.eventually (Iio_mem_nhds ha)
  have hh' := hh.tendsto_slope.norm.eventually (Ioi_mem_nhds hb)
  filter_upwards [hg',hh',self_mem_nhdsWithin] with w hwg hwh hw
  have hwz : w ≠ z := by simpa using hw
  have hp : 0 < ‖w-z‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hwz)
  change ‖slope g z w‖ < a at hwg
  change a < ‖slope h z w‖ at hwh
  rw [slope_def_field,hg0,sub_zero,norm_div] at hwg
  rw [slope_def_field,hh0,sub_zero,norm_div] at hwh
  exact (div_lt_div_iff_of_pos_right hp).mp (hwg.trans hwh)

/-- A local minimum of the quotient of two pullbacks of the disk
density cannot have value less than one. No Laplacian computation
or curvature identity is assumed. -/
theorem impossible_min (g h : ℂ → ℂ) (z : ℂ) (a : ℝ)
    (hg : HasDerivAt g (deriv g z) z)
    (hh : HasDerivAt h (deriv h z) z)
    (hg0 : g z = 0) (hh0 : h z = 0)
    (hgn : deriv g z ≠ 0) (hhn : deriv h z ≠ 0)
    (ha : a = ‖deriv g z‖/‖deriv h z‖) (ha1 : a < 1)
    (hhol : ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ (fun w => deriv g w / deriv h w) w)
    (hdata : ∀ᶠ w in 𝓝 z,
      ‖g w‖ < 1 ∧ ‖h w‖ < 1 ∧ deriv h w ≠ 0 ∧
      a ≤ (‖deriv g w‖/‖deriv h w‖)*((1-‖h w‖^2)/(1-‖g w‖^2))) :
    False := by
  have ha0 : 0 < a := by rw [ha]; positivity
  have hlt : ‖deriv g z‖ < ‖deriv h z‖ := by
    rw [ha] at ha1
    have hhpos : 0 < ‖deriv h z‖ := norm_pos_iff.mpr hhn
    exact (div_lt_iff₀ hhpos).mp (by simpa using ha1)
  let A : ℂ → ℂ := fun w => deriv g w/deriv h w
  have hAz : ‖A z‖ = a := by rw [ha]; exact norm_div _ _
  have hstrict : ∀ᶠ w in 𝓝[≠] z, ‖A z‖ < ‖A w‖ := by
    filter_upwards [smaller_map g h z hg hh hg0 hh0 hlt,
      hdata.filter_mono nhdsWithin_le_nhds] with w hw hwd
    obtain ⟨hg1,hh1,hhnw,hm⟩ := hwd
    have hG : 0 < 1-‖g w‖^2 := by nlinarith [norm_nonneg (g w)]
    have hH : 0 < 1-‖h w‖^2 := by nlinarith [norm_nonneg (h w)]
    have hHG : 1-‖h w‖^2 < 1-‖g w‖^2 := by
      nlinarith [mul_pos (sub_pos.mpr hw) (show 0 < ‖h w‖+‖g w‖ by linarith [norm_nonneg (g w)])]
    have hratio : (1-‖h w‖^2)/(1-‖g w‖^2) < 1 :=
      (div_lt_one hG).2 hHG
    have hA : 0 < ‖deriv g w‖/‖deriv h w‖ := by
      by_contra! h
      have hh := mul_nonpos_of_nonpos_of_nonneg h (div_pos hH hG).le
      linarith
    have he := mul_lt_mul_of_pos_left hratio hA
    rw [mul_one] at he
    rw [hAz]
    change a < ‖deriv g w / deriv h w‖
    rw [norm_div]
    exact hm.trans_lt he
  have hlocal : IsLocalMin (norm ∘ A) z := by
    change ∀ᶠ w in 𝓝 z, ‖A z‖ ≤ ‖A w‖
    rw [eventually_nhdsWithin_iff] at hstrict
    filter_upwards [hstrict] with w hw
    by_cases he : w = z
    · simp [he]
    · exact (hw (by simpa using he)).le
  have hAn : A z ≠ 0 := div_ne_zero hgn hhn
  have hconst := (Complex.eventually_eq_or_eq_zero_of_isLocalMin_norm hhol hlocal).resolve_right hAn
  have he : ∀ᶠ w in 𝓝[≠] z, False := by
    filter_upwards [hstrict,hconst.filter_mono nhdsWithin_le_nhds] with w hw hcw
    rw [hcw] at hw
    exact (lt_irrefl _) hw
  exact he.false

end LocalMetricComparison
end Landau
