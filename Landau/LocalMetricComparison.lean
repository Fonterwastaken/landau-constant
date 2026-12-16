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
    simpa only [one_mul] using (div_lt_iff₀ hhpos).mp ha1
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
    change A w = A z at hcw
    rw [hcw] at hw
    exact (lt_irrefl _) hw
  obtain ⟨_,hf⟩ := he.exists
  exact hf

/-- Local normalized disk pullback, using actual holomorphic functions. -/
def ChartAt (rho : ℂ → ℝ) (z : ℂ) : Prop :=
  ∃ g : ℂ → ℂ, g z = 0 ∧
    ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ g w ∧ ‖g w‖ < 1 ∧
      deriv g w ≠ 0 ∧ rho w = 2*‖deriv g w‖/(1-‖g w‖^2)

theorem eventually_deriv_differentiable (g : ℂ → ℂ) (z : ℂ)
    (hg : ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ g w) :
    ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ (deriv g) w := by
  obtain ⟨r,hr,hrg⟩ := Metric.eventually_nhds_iff_ball.mp hg
  have hd : DifferentiableOn ℂ g (Metric.ball z r) :=
    fun w hw => (hrg w hw).differentiableWithinAt
  have hD := hd.deriv Metric.isOpen_ball
  filter_upwards [Metric.ball_mem_nhds z hr] with w hw
  exact hD.differentiableAt (Metric.isOpen_ball.mem_nhds hw)

/-- A global comparison from local lifts and boundary escape.
The curvature equation is not a premise. -/
theorem compare (U : Set ℂ) (rho sigma : ℂ → ℝ)
    (hU : IsOpen U) (hb : Bornology.IsBounded U)
    (hrho : ∀ z ∈ U, 0 < rho z) (hsigma : ∀ z ∈ U, 0 < sigma z)
    (hF : ContinuousOn (fun z => Real.log (rho z / sigma z)) U)
    (hboundary : ∀ C : ℝ, C < 0 → ∀ z ∈ closure U, z ∉ U →
      ∀ᶠ w in 𝓝 z, w ∈ U → C < Real.log (rho w / sigma w))
    (hcharts : ∀ z ∈ U, ChartAt rho z ∧ ChartAt sigma z) :
    ∀ z ∈ U, sigma z ≤ rho z := by
  intro p hp
  by_contra! hbad
  let F : ℂ → ℝ := fun z => Real.log (rho z / sigma z)
  have hneg : F p < 0 := by
    unfold F
    exact Real.log_neg (div_pos (hrho p hp) (hsigma p hp))
      ((div_lt_iff₀ (hsigma p hp)).2 (by simpa using hbad))
  let C := F p
  let K := MetricComparison.sublevel U F C
  have hc : IsCompact K := MetricComparison.compact_sublevel U F hU hb hF C
    (hboundary C hneg)
  obtain ⟨z,hz,hmin⟩ := hc.exists_isMinOn ⟨p,hp,le_rfl⟩
    (hF.mono (fun _ hw => hw.1))
  have hzmin : IsLocalMin F z := by
    change ∀ᶠ w in 𝓝 z, F z ≤ F w
    filter_upwards [hU.mem_nhds hz.1] with w hw
    by_cases h : F w ≤ C
    · exact hmin ⟨hw,h⟩
    · exact le_trans hz.2 (le_of_lt (lt_of_not_ge h))
  have hzn : F z < 0 := lt_of_le_of_lt hz.2 hneg
  let a := rho z / sigma z
  have ha1 : a < 1 := by
    by_contra! hh
    exact (not_lt_of_ge (Real.log_nonneg hh)) hzn
  obtain ⟨⟨g,hg0,hg⟩,⟨h,hh0,hh⟩⟩ := hcharts z hz.1
  obtain ⟨hgd,hgn,hgdz,hgr⟩ := hg.self_of_nhds
  obtain ⟨hhd,hhn,hhdz,hhr⟩ := hh.self_of_nhds
  have ha : a = ‖deriv g z‖/‖deriv h z‖ := by
    dsimp [a]
    rw [hgr,hhr,hg0,hh0,norm_zero]
    norm_num
    field_simp [norm_ne_zero_iff.mpr hhdz]
  have hhol : ∀ᶠ w in 𝓝 z, DifferentiableAt ℂ (fun w => deriv g w / deriv h w) w := by
    filter_upwards [eventually_deriv_differentiable g z (hg.mono fun _ hw => hw.1),
      eventually_deriv_differentiable h z (hh.mono fun _ hw => hw.1),hh] with w hwg hwh hhw
    exact hwg.div hwh hhw.2.2.1
  have hdata : ∀ᶠ w in 𝓝 z,
      ‖g w‖ < 1 ∧ ‖h w‖ < 1 ∧ deriv h w ≠ 0 ∧
      a ≤ (‖deriv g w‖/‖deriv h w‖)*((1-‖h w‖^2)/(1-‖g w‖^2)) := by
    change ∀ᶠ w in 𝓝 z, F z ≤ F w at hzmin
    filter_upwards [hzmin,hg,hh,hU.mem_nhds hz.1] with w hw hwg hwh hwU
    obtain ⟨_,hg1,hgdw,hgrw⟩ := hwg
    obtain ⟨_,hh1,hhdw,hhrw⟩ := hwh
    refine ⟨hg1,hh1,hhdw,?_⟩
    have hm : a ≤ rho w / sigma w := by
      exact (Real.log_le_log_iff (div_pos (hrho z hz.1) (hsigma z hz.1))
        (div_pos (hrho w hwU) (hsigma w hwU))).mp hw
    have hgden : 0 < 1-‖g w‖^2 := by nlinarith [norm_nonneg (g w)]
    have hhden : 0 < 1-‖h w‖^2 := by nlinarith [norm_nonneg (h w)]
    rw [hgrw,hhrw] at hm
    have he : (2*‖deriv g w‖/(1-‖g w‖^2))/(2*‖deriv h w‖/(1-‖h w‖^2)) =
        (‖deriv g w‖/‖deriv h w‖)*((1-‖h w‖^2)/(1-‖g w‖^2)) := by
      field_simp [hgden.ne',hhden.ne',norm_ne_zero_iff.mpr hhdw]
    rwa [he] at hm
  exact impossible_min g h z a hgd.hasDerivAt hhd.hasDerivAt hg0 hh0 hgdz hhdz ha ha1 hhol hdata

end LocalMetricComparison
end Landau
