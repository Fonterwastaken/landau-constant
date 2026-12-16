import Landau.DomainNormalization

namespace Landau
namespace MetricComparison

open Set Filter
open scoped Topology

noncomputable section

def sublevel (U : Set ℂ) (F : ℂ → ℝ) (C : ℝ) : Set ℂ :=
  {z ∈ U | F z ≤ C}

/-- Escape from every fixed sublevel near the boundary suffices for
compactness; no global continuous extension across the boundary
is assumed. -/
theorem compact_sublevel (U : Set ℂ) (F : ℂ → ℝ)
    (hU : IsOpen U) (hb : Bornology.IsBounded U)
    (hF : ContinuousOn F U) (C : ℝ)
    (hboundary : ∀ z ∈ closure U, z ∉ U →
      ∀ᶠ w in 𝓝 z, w ∈ U → C < F w) :
    IsCompact (sublevel U F C) := by
  have hclosed : IsClosed (sublevel U F C) := by
    apply IsSeqClosed.isClosed
    intro x z hx hz
    have hxU : ∀ n, x n ∈ U := fun n => (hx n).1
    have hzcl : z ∈ closure U :=
      isClosed_closure.mem_of_tendsto hz
        (Eventually.of_forall (fun n => subset_closure (hxU n)))
    by_cases hzU : z ∈ U
    · have hcont := (hF z hzU).continuousAt (hU.mem_nhds hzU)
      have hlim := hcont.tendsto.comp hz
      exact ⟨hzU, le_of_tendsto hlim (Eventually.of_forall (fun n => (hx n).2))⟩
    · have he := hz.eventually (hboundary z hzcl hzU)
      obtain ⟨n,hn⟩ := he.exists
      exact False.elim ((not_lt_of_ge (hx n).2) (hn (hxU n)))
  have hsub : sublevel U F C ⊆ U := fun _ hz => hz.1
  exact (hb.subset hsub).isCompact_closure.of_isClosed_subset hclosed subset_closure

/-- A continuous density on a bounded open set has a minimum if its
sublevel sets escape the boundary. -/
theorem minimum_attained (U : Set ℂ) (F : ℂ → ℝ)
    (hU : IsOpen U) (hb : Bornology.IsBounded U) (hne : U.Nonempty)
    (hF : ContinuousOn F U)
    (hboundary : ∀ z ∈ closure U, z ∉ U → ∀ C : ℝ,
      ∀ᶠ w in 𝓝 z, w ∈ U → C < F w) :
    ∃ z ∈ U, ∀ w ∈ U, F z ≤ F w := by
  obtain ⟨p,hp⟩ := hne
  let K := sublevel U F (F p)
  have hc : IsCompact K := compact_sublevel U F hU hb hF (F p)
    (fun z hz hnot => hboundary z hz hnot (F p))
  obtain ⟨z,hz,hmin⟩ := hc.exists_isMinOn ⟨p,hp,le_rfl⟩
    (hF.mono (fun _ hw => hw.1))
  refine ⟨z,hz.1,?_⟩
  intro w hw
  by_cases h : F w ≤ F p
  · exact hmin ⟨hw,h⟩
  · exact le_trans hz.2 (le_of_lt (lt_of_not_ge h))

/-- The two-dimensional symmetric second quotient, on the real and
imaginary coordinate axes. -/
def laplaceQuotient (F : ℂ → ℝ) (z : ℂ) (t : ℝ) : ℝ :=
  (F (z+(t:ℂ))+F (z-(t:ℂ))+F (z+(t:ℂ)*Complex.I)+
    F (z-(t:ℂ)*Complex.I)-4*F z)/t^2

/-- The limiting Laplacian is nonnegative at a local minimum.
The symmetric quotient formulation uses only the genuine limit,
so the assertion does not hide a differentiability assumption. -/
theorem laplace_nonneg_at_min (F : ℂ → ℝ) (z : ℂ) (D : ℝ)
    (hmin : IsLocalMin F z)
    (hlim : Tendsto (laplaceQuotient F z) (𝓝[>] (0:ℝ)) (𝓝 D)) :
    0 ≤ D := by
  change ∀ᶠ w in 𝓝 z, F z ≤ F w at hmin
  have h1 : Tendsto (fun t : ℝ => z+(t:ℂ)) (𝓝[>] (0:ℝ)) (𝓝 z) := by
    have hc : Continuous (fun t : ℝ => z+(t:ℂ)) := by fun_prop
    have hh := hc.continuousAt (x := (0:ℝ))
    simpa using hh.tendsto.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun t : ℝ => z-(t:ℂ)) (𝓝[>] (0:ℝ)) (𝓝 z) := by
    have hc : Continuous (fun t : ℝ => z-(t:ℂ)) := by fun_prop
    have hh := hc.continuousAt (x := (0:ℝ))
    simpa using hh.tendsto.mono_left nhdsWithin_le_nhds
  have h3 : Tendsto (fun t : ℝ => z+(t:ℂ)*Complex.I) (𝓝[>] (0:ℝ)) (𝓝 z) := by
    have hc : Continuous (fun t : ℝ => z+(t:ℂ)*Complex.I) := by fun_prop
    have hh := hc.continuousAt (x := (0:ℝ))
    simpa using hh.tendsto.mono_left nhdsWithin_le_nhds
  have h4 : Tendsto (fun t : ℝ => z-(t:ℂ)*Complex.I) (𝓝[>] (0:ℝ)) (𝓝 z) := by
    have hc : Continuous (fun t : ℝ => z-(t:ℂ)*Complex.I) := by fun_prop
    have hh := hc.continuousAt (x := (0:ℝ))
    simpa using hh.tendsto.mono_left nhdsWithin_le_nhds
  apply ge_of_tendsto hlim
  filter_upwards [h1.eventually hmin,h2.eventually hmin,h3.eventually hmin,h4.eventually hmin] with t ht1 ht2 ht3 ht4
  unfold laplaceQuotient
  exact div_nonneg (by linarith) (sq_nonneg t)

/-- Maximum principle for two curvature-minus-one densities: once
their actual curvature identity and boundary ratio are established,
the inequality follows without any extra maximum-principle axiom. -/
theorem compare (U : Set ℂ) (rho sigma : ℂ → ℝ)
    (hU : IsOpen U) (hb : Bornology.IsBounded U)
    (hrho : ∀ z ∈ U, 0 < rho z) (hsigma : ∀ z ∈ U, 0 < sigma z)
    (hF : ContinuousOn (fun z => Real.log (rho z / sigma z)) U)
    (hboundary : ∀ C : ℝ, C < 0 → ∀ z ∈ closure U, z ∉ U →
      ∀ᶠ w in 𝓝 z, w ∈ U → C < Real.log (rho w / sigma w))
    (hcurv : ∀ z ∈ U,
      Tendsto (laplaceQuotient (fun w => Real.log (rho w / sigma w)) z)
        (𝓝[>] (0:ℝ)) (𝓝 (rho z^2-sigma z^2))) :
    ∀ z ∈ U, sigma z ≤ rho z := by
  intro p hp
  by_contra! hbad
  let F : ℂ → ℝ := fun z => Real.log (rho z / sigma z)
  have hneg : F p < 0 := by
    unfold F
    exact Real.log_neg (div_pos (hrho p hp) (hsigma p hp))
      ((div_lt_iff₀ (hsigma p hp)).2 (by simpa using hbad))
  let C := F p
  let K := sublevel U F C
  have hc : IsCompact K := compact_sublevel U F hU hb hF C
    (hboundary C hneg)
  obtain ⟨z,hz,hmin⟩ := hc.exists_isMinOn ⟨p,hp,le_rfl⟩
    (hF.mono (fun _ hw => hw.1))
  have hzmin : IsLocalMin F z := by
    change ∀ᶠ w in 𝓝 z, F z ≤ F w
    filter_upwards [hU.mem_nhds hz.1] with w hw
    by_cases h : F w ≤ C
    · exact hmin ⟨hw,h⟩
    · exact le_trans hz.2 (le_of_lt (lt_of_not_ge h))
  have hd := laplace_nonneg_at_min F z _ hzmin (hcurv z hz.1)
  have hzn : F z < 0 := lt_of_le_of_lt hz.2 hneg
  have hlt : rho z < sigma z := by
    by_contra! h
    have hdiv : 1 ≤ rho z / sigma z :=
      (le_div_iff₀ (hsigma z hz.1)).2 (by simpa using h)
    have hlog := Real.log_nonneg hdiv
    exact (not_lt_of_ge hlog) hzn
  have hsq := mul_pos (sub_pos.mpr hlt) (show 0 < sigma z+rho z by
    linarith [hrho z hz.1,hsigma z hz.1])
  nlinarith

end
end MetricComparison
end Landau
